-- 8 Türkçe kitap (kaynak: Vikikaynak ve archive.org, kamu malı). Tekrar çalıştırılabilir.
-- Dosya 1/2 — dosyaları SIRAYLA çalıştır. Bu dosyada: icimizdeki-seytan, antigone, orhan-veli, nasreddin-hoca, yunus-emre, mehmet-akif
begin;
-- icimizdeki-seytan (31 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('icimizdeki-seytan', $kitap$Sabahattin Ali$kitap$, array['roman', 'klasik']::text[], '#2A2A3A', '#F2ECE4', null, $kitap${"tr": "Ömer ile Macide'nin İstanbul'da başlayan aşkı ve kendi zaaflarını hep \"içimizdeki şeytan\"a yükleyen bir kuşağın hikâyesi. Türkiye'de en çok okunan romanlardan (1940).", "en": "The love of Ömer and Macide in Istanbul, and a generation that blames its own weaknesses on \"the devil within\". One of the most widely read novels in Turkey (1940).", "uz": "Umar va Mojidaning Istanbulda boshlangan muhabbati va oʻz zaifliklarini doim «ichimizdagi shayton»ga yuklagan avlod haqida (1940)."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('icimizdeki-seytan', 'tr', $kitap$İçimizdeki Şeytan$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'icimizdeki-seytan' and lang = 'tr' and idx >= 31;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 0, $kitap$1. Bölüm$kitap$, $kitap$Öğleden evvel saat on birde Kadıköy'den Köprü'ye hareket eden vapurun güvertesinde iki genç yan yana oturmuş konuşuyorlardı. Deniz tarafında bulunanı şişmanca, açık kumral saçlı, beyaz yüzlü bir delikanlı idi. Bağa bir gözlüğün altında daima yarı kapalı gibi duran ve eşya üzerinde ağır ağır dolaşan kahverengi miyop gözlerini vakit vakit arkadaşına ve solda, güneşin ziyası altında uzanan denize çeviriyordu. Düz ve biraz uzunca saçları, arkaya atılmış olan şapkasının altından dökülerek sağ kaşını ve gözkapağının bir kısmını Örtüyordu. Çok çabuk konuşuyor ve söz söylerken dudakları hafifçe büzülerek ağzı güzel bir şekil alıyordu.

Arkadaşı ise ufak tefek, zayıf, kolları sinirli hareketlerle mütemadiyen oynayan, gözleri her şeye keskin bir bakış fırlatan, soluk yüzlü bir gençti.

Her ikisi de yirmi beş yaşından fazla göstermiyorlardı ve boyları ortaya yakındı. Şişmancası, gözlerini denizden çevirmeyerek anlatıyordu:

“Kendimi tutmasam kahkahayı koparacaktım. Tarih müderrisi sualleri birbiri arkasına sıraladıkça kız şaşırıyor, dört tarafından yardım ister gibi başını çeviriyordu. Bir kere bile notları açıp okumadığını bildiğim için bal gibi çaktı dedim. Bir de gözüm arkasında oturan ümit'e ilişti, ne göreyim, kaşıyla, gözüyle profesöre işaretler yapıyor. İstediği de oldu azizim, hoca birkaç sudan şey sorup cevaplarını kendisi verdi ve kızı mezun etti.”

“Ümit'e pek mi tutkun?”

“Her kıza tutkun... Biraz yüzüne bakılır olursa...” Sonra elini arkadaşının dizine vurarak, hikâyesine devam ediyormuş gibi bir eda ile:

“Hayat beni sıkıyor...” dedi. “Her şey beni sıkıyor. Mektep, profesörler, dersler, arkadaşlar... Hele kızlar... Hepsi beni sıkıyor... Hem de kusturacak kadar...”

Bir müddet durdu. Eliyle gözlüğünü oynattı ve devam etti: “Hiçbir şey istemiyorum. Hiçbir şey bana cazip görünmüyor. Günden güne miskinleştiğimi hissediyorum ve bundan memnunum. Belki bir müddet sonra can sıkıntısı bile hissedemeyecek kadar büyük bir gevşekliğe düşeceğim. İnsan bir şey yapmalı, öyle bir şey ki... Yoksa hiçbir şey yapmamalı. Düşünüyorum: Elimizden ne yapmak gelir? Hiç!.. Milyonlarca senelik dünyada en eski şey yirmi bin yaşında... Bu bile biraz palavralı bir rakam. Geçen gün bizim felsefe hocasıyla konuşuyordum. Lafı gayet ciddi tarafından açtım ve “hikmeti vücudumuz'u araştırmaya çalıştım. Dünyaya ne halt etmeye geldiğimiz sualine o da cevap veremedi. Yaratmak zevkinden, hayatın bizatihi bir hikmet olduğu hakikatinden dem vurdu, fakat çürük. Ne yaratacaksın? Yaratmak yoktan var etmektir. En akıllımızın kafası bile bizden evvelkilerin depo ettiği bir sürü bilgi ve tecrübenin ambarı olmaktan ileri geçemez. Yaratmak istediğimiz şey de bu mevcut malları şeklini değiştirerek piyasaya sürmekten ibaret. Bu gülünç iş bir insanı nasıl tatmin eder bilmiyorum. Bize ziyasını beş bin senede gönderen yıldızlar varken, en kabadayısı elli sene sonra kütüphanelerde çürüyecek ve nihayet beş yüz sene sonra adı unutulacak eserler yazarak ebedi olmaya çalışmak, yahut üç bin sene sonra, kolsuz bacaksız, bir müzede teşhir edilsin diye, ömrünü çamur yoğurmak ve mermere kalem savurmakla geçirmek bana pek akıllı işi gibi gelmiyor.”

Sesine mühim bir eda vererek ağır ağır mırıldandı:

“Bana öyle geliyor ki, hakikaten yapabileceğimiz bir tek iş vardır, o da ölmek. Bak, bunu yapabiliriz ve ancak bu takdirde irademizi tam bir şey yapmakta kullanmış oluruz. Ben ne diye bu işi yapmıyorum diyeceksin! Demin söyledim ya, müthiş bir gevşeklik içindeyim. Üşeniyorum. Atalet kanunu icabı sürüklenip gidiyorum. Eeeeh.”

Ağzını müthiş bir surette açıp esnedi. Ayaklarını uzattı. Karşısında oturarak Ermenice bir gazete okuyan yaşlıca bir adam bu genişleme karşısında hemen toplandı ve genç adama ters bir bakış fırlattı.

Arkadaşı bütün bu sözlere, belki onuncu defa dinlediği için pek kulak asmamış, gözlerini etrafta gezdirmeye ve kafasında birtakım fikirleri toparlamak ister gibi ara sıra kaşlarını çatarak mırıldanmaya devam etmişti.

Yanındakinin nutku bitince manalı bir tebessümle; “Ömer” dedi. “Paran var mı? Bu akşam bir rakı içelim.” Ömer biraz evvelki derin sözlerine pek yakışmayan pişkin bir tavırla:

“Yok ama, birini kafesleriz. Ben bugün daireye uğrasam kolaydı, fakat hiç niyetim yok.”

Zayıf genç mühim bir tavırla başını sallayarak:

“Seni yakında sepetlerler. Bu kadar asmak olur mu? Zaten bütün daireler darülfünuna'? devam eden memurları yakalarından atmak için bahane arıyorlar. Senin gibi postanede çalışanların vaziyeti büsbütün berbat. Orada vakit her yerden pahalıdır. Yahut böyle olması icap eder.”

Sonra gülerek ilave etti:

“Tevekkeli değil, Beyazıt'tan gönderdiğimiz mektuplar Eminönü'ne kırk sekiz saatte varıyor. Senin gibi gayretli memurlar sağ olsun.”

Ömer gayet sakin cevap verdi:

“Benim mektuplarla alakam yok. Ben muhasebedeyim. Akşama kadar defter dolduruyorum. Akşamları da ara sıra veznedara yardım ediyorum. Para saymak tatlı bir şey Nihatçığım.”

Nihat birdenbire canlanmış gibi:

“Enteresan şey...” dedi. “Umumiyetle para enteresan bir şeydir zaten. Çok kere cebimden bir lira alır, önüme koyarak onu saatlerce seyrederim. Hiçbir fevkaladeliği yok. Birtakım hünerli çizgiler, tıpkı mektepler deki resmi hatti? vazifeleri gibi. Belki biraz daha ince ve karışık... Sonra bir resim. Birkaç satır muhtasar yazı ve bir iki imza... Üzerine biraz fazla eğilince insanın burnuna ağır bir yağ ve kir kokusu da vurur. Fakat ne muazzam şeydir bu kirli kâğıt azizim, bir düşün!”

Bir müddet gözlerini yumdu.

“Mesela herhangi bir gün müthiş bir iç sıkıntısı seni boğar. Hayat sana karanlık, manasız gelir. İnsan, biraz evvel senin zırvaladığın gibi felsefeler yapmaya başlar. Hatta yavaş yavaş onu da yapamaz ve canı ağzını açmayı bile istemez. Hiçbir insanın, hiçbir eğlencenin seni canlandıramayacağını sanırsın. Hava sıkıcı ve manasızdır. Ya fazla sıcak, ya fazla soğuk, ya fazla yağmurludur. Gelip geçenler suratına salak salak bakarlar ve on para etmez işlerin peşinde, bir tutam otun arkasından koşan keçiler gibi dilleri bir karış dışarı fırlayarak dolaşırlar. Aklını başına derleyip bu pis ruh haletini tahlil etmek istersin. İnsan ruhunun çözülmez düğümleri bir muamma gibi önüne serilir. Kitaplarda okuduğun depresyon kelimesine bir cankurtaran simidi gibi sarılırsın. Çünkü nedense hepimizde, maddi olsun, manevi olsun, bütün dertlerimize bir isim takmak merakı vardır, bunu yapamazsak büsbütün çılgına döneriz. Mamafih insanlarda bu merak olmasa doktorlar açlıktan ölürlerdi. Bu depresyon kelimesine yapışıp iç sıkıntısının uçsuz bucaksız denizinde bocalarken karşına uzun zamandan beri görmediğin bir ahbap çıkar. Kılık kıyafetinin düzgünce olduğunu görür görmez derhal aklına kendi meteliksizliğin gelir ve gafil dostundan, talihin varsa, bir iki lira borç alırsın... İşte ondan sonra mucize başlar. Şiddetli bir rüzgâr ruhundan bir sis tabakasını sıyırıp götürmüş gibi içinin birdenbire aydınlandığını, bir hafiflik, bir genişlik duyduğunu görürsün. Eski sıkıntı pır deyip uçmuştur. Gözlerin etrafa memnuniyetle bakar ve sen de gevezelik edecek bir arkadaş aramaya başlarsın. İşte, iki gözüm, ciltlerle kitabın, saatlerce tefekkürün yapamadığı işi iki kirli kâğıt başarır. Sen ruhumuzun bu kadar ucuz bir bedel mukabilinde takla atmasını haysiyetine yediremediğin için belki daha asil sebepler peşinde koşarsın, gökyüzünde birkaç yüz metre daha yükselen bir bulut, yahut ensene doğru esen serince bir rüzgâr, yahut o esnada aklına gelen zekice bir fikir, sana bu değişmenin sebebi gibi görünmek ister. Fakat söz aramızda, iş bunun tamamıyla aksinedir, cebimize giren iki lira sayesindedir ki havanın biraz açıldığını görmek, rüzgârın serinliğini hissetmek, hatta akıllıca şeyler düşünmek mümkün olmuştur... Kalk, iki gözüm, iskeleye geldik. Günün birinde ya çıldıracağız, ya dünyaya hâkim olacağız. Şimdilik bir rakı parası bulmaya çalışalım ve parlak istikbalimizin şerefine birkaç kadeh içelim.”$kitap$, 439) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 1, $kitap$2. Bölüm$kitap$, $kitap$Nihat sözlerini bitirip ayağa kalkınca Ömer'in yerinden kımıldamadığını gördü. Elini onun omzuna dokundurdu; Ömer biraz irkildi, fakat vaziyetini bozmadı. Öteki, acaba uyudu mu diye bakmak için biraz eğilince arkadaşının, gözlerini mukabil taraftaki kanepelerden birine dikerek, fevkalade meraklı bir şey seyreder gibi etrafla alakasını kesmiş olduğunu gördü. Başını o tarafa çevirip gözleriyle araştırdı. Hiçbir şey göremedi. Elini tekrar Ömer'in omzuna koyarak:

“Hadi, kalksana!” dedi.

Ömer cevap vermedi, yalnız kendini rahat bırakmasını isteyen bir ifade ile yüzünü buruşturdu.

“Ne var yahu! Nereye bakıyorsun?” Ömer, nihayet başını çevirmeye karar vererek: “Sus ve otur!” dedi.

Nihat bu emre itaat etti. Yolcular yavaş yavaş yerlerinden kalkarak çıkılacak kapılara doğru yürümeye başlamışlardı. Ömer bunların arasından karşı tarafı görebilmek için başını yukarıya, sağa, sola çevirip duruyordu. Arkadaşı onu dürterek söylendi:

“Eee! Sıktın artık. Söylesene, nereye bakıyorsun?”

Ömer ağır ağır başını çevirdi, bir felaket haberi veriyormuş gibi: “Şurada genç bir kız oturuyordu, gördün mü?” dedi. “Görmedim, ne olmuş?”

“Şimdiye kadar ben de görmemiştim!”

“Saçmalıyor musun?”

“Şimdiye kadar böyle bir mahluk görmemiştim diyorum!”

Nihat canı sıkılmış gibi yüzünü buruşturdu, tekrar ayağa kalkarak:

“Sen bütün büyük laflarına ve dillere destan olan zekâna rağmen asla ciddi bir insan olamayacaksın!” dedi.

Bu cümleden sonra dudaklarının kenarında kalan bir istihza çizgisi birkaç saniye kadar devam etti, sonra yerini lakayt bir ifadeye bıraktı. Ömer de kalkmıştı. Boynunu uzatıp ayaklarının ucuna kalkarak aranıyordu. Bir aralık Nihat”a döndü:

“Daha oturuyor!” dedi. Sonra gözlerini arkadaşının yüzüne dikerek:

“Gevezeliği bırak. Şu anda ömrümün en ehemmiyetli dakikalarını yaşıyorum. Hislerim beni şimdiye kadar asla aldatmamıştır. Müthiş bir şey oldu veya olacak. Şurada gördüğüm genç kız, bana, daha dünyaya gelmeden, daha dünyanın, daha kâinatın teşekkül ettiği sıralardan tanıdığım birisi gibi geldi. Sana nasıl anlatabilirim. “İlk görüşte deli gibi âşık oldum, yanıyorum, tutuşuyorum!? gibi laflar mı söyleyeyim? Fakat işin tuhaf yanı bunlardan başka da söyleyecek sözüm yok. Hatta burada seninle nasıl durup çene çaldığıma hayret ediyorum. Bundan sonra ömrümün bir dakikasının bile ondan uzakta geçmesi benim için ölüm demektir. Demin pek göklere çıkardığım ölüme şimdi müthiş bir şey gibi bakmama da hayret etme, ne diye mi hayret etmeyeceksin? Ne bileyim ben? Sana izahat verecek değilim ya... Ne lüzumu var! Yalnız ukalalık etmeden bana bir akıl öğret! Ne yapayım? Korkunç bir vaziyet karşısındayım. Onu bir kere gözden kaybedersem ölünceye kadar ömrüm yalnız aramakla geçer; ve herhalde bu müddet pek kısa olur. Of be! Saçmalıyorum. Fakat fevkalade doğru söylüyorum. Onu bir daha hiç görmemek ihtimali en feci ve maalesef en akla yakın olanı. Düşün ki şu anda çehresini hatırlayamıyorum bile, fakat hafızamdan daha derin bir yerde onun bir taşa hakkedilmiş'** kadar keskin bir tasvirinin, akılların almayacağı kadar eski zamanlardan beri mevcut olduğuna eminim. Şu kalabalığın içine gözlerim kapalı olarak karışsam bir kuvvet beni muhakkak hiç şaşırtmadan doğru ona götürecektir.”

Fevkalade süratle söylediği bu sözlerden sonra hakikaten gözlerini kapayarak bir adım ilerledi. Sol eliyle hâlâ Nihat'ın bileğini tutuyordu. Nihat zangır zangır titreyen bu kolun sahibine hayretle baktı. Onun her türlü çılgınlığına alışık olduğu halde bu şiddetli heyecan kendisine biraz yabancı geliyordu. Söyleyecek bir şey bulamayarak:

“Sen ne biçim mahluksun Ömer?” dedi. Ömer'in terli avcu Nihat'ın bileğini daha çok sıktı: “Bak, bak, hâlâ orada... Görmüyor musun?” Nihat başını Ömer'in baktığı tarafa çevirince, tamamen boşalan kanepelerden birinde oturan siyah saçlı bir genç kız gördü. Yanında yaşlıca ve şişman bir kadın daha vardı ve bir şeyler konuşuyorlardı. Kız bir elinde kalın bir paket halinde bir sürü notalar tutuyor, ötekiyle yanına dayanıyordu. İnce boynunun üstündeki kıvırcık saçlı başını zarif bir hareket ettirişi vardı. İlk göze çarpan hususiyeti çenesinin meydana vurduğu kuvvetli bir irade ifadesiydi. Nihat'ın bulunduğu yerden işitilmeyen sözlerinin arasında, kati bir hüküm vermiş gibi susuyor, sonra yeniden, gene bir hüküm bildiriyormuş gibi söze başlıyordu. Bakışları biraz karanlık fakat tabiiydi. Zaten bütün duruşu ve hali tam bir tabiilik gösteriyordu. Ara sıra dayandığı yerden kalkarak bir işaret yaptıktan sonra yavaşça kanepenin muşambasına uzanan eli, zayıf denecek kadar ince parmaklı ve soluk renkli idi. Tırnakları dibinden kesik ve ince uzundu. Nihat bir müddet gözlerini kızın üzerinde dolaştırdıktan sonra başını Ömer'e çevirdi ve “Eh, ne olmuş? Ne var bunda?” der gibi onun yüzüne baktı.

Ömer sayıklıyormuş gibi bozuk bir sesle:

“Hiçbir şey söyleme! Ne cevher yumurtlayacağın suratından belli!” dedi. “Ben kararımı verdim. Derhal gidip kızı kolundan tutacağım ve...”

Bir müddet sustu, düşündü; sonra mırıldandı:

“Ve... bir şeyler söyleyeceğim herhalde. Belki de o benden evvel söylemeye başlayacak. Muhakkak ki beni görür görmez tanıyacaktır. Başka türlü olmasına imkân yok. Ve tanıyınca bunu saklayamayacak. Gel istersen beraber gidelim, sen biraz arkamda dur. Bizi dinle. Aslını bilmediğimiz âlemlerde o tanıştığımız bir kızla konuşmamız herhalde alelade olmayacaktır.”

Bunları söyleyerek Nihat'ı kolundan çekti. O elini kurtararak: “Vapurda rezalet çıkarmak niyetinde misin?” “Ne gibi?”

“Kız derhal polisi çağırır ve polis senin gibi bir serseriyi karakola götürmekte tereddüt etmez. Sen dünyayı kafanın içi gibi ipsiz sapsız

şeylerle dolu mu zannediyorsun Allah aşkına? Bir türlü kendine ve insanlara gözlerini açarak bakamayacak mısın? Bütün Ömrün tasavvurlar, hayaller, don Kişotça emeller peşinde koşup kendini aldatmak ve aleladeliklerden başka hiçbir şey yapılmayan bu dünyada kendinin ve başkalarının fevkaladelikler yapacağını vehmetmekle mi geçecek? Daha demin dünyada bir insan hiçbir şey yapamaz diyordun, şimdi dünyada pek az insanın yapabileceği hafifliklere kalkıyorsun. Senin alelade bir mecnundan farkın nedir anlamıyorum!”

Ömer hakarete uğramış gibi boynunu gerdi:

“Şimdi görürsün. Senin kuş beynin insanlar arasındaki karanlık ve derin münasebetleri anlayamaz. Burada bekle.”

Bu sözleri söyleyerek genç kıza doğru yürüdü. Nihat başını gayri ihtiyari denize doğru çevirerek “Eyvah!” dedi ve kopacak rezaletin ilk gürültülerini beklemeye başladı.

Gözlerini genç kıza dikerek ağır ağır yürüyen Ömer birdenbire uykudan uyanıyormuş gibi başını silkti. Tam kıza yaklaştığı sırada kulağının dibinde bir kadın sesi: “O!... Ömer, nasılsın?.. Hiç görünmüyordun!” dedi. Başını o tarafa çevirince, genç kızın yanında uzak akrabalarından Emine hanımın oturduğunu gördü.

Emine hanım devam etti:

“Ayol, deminden beri buraya bakıyorsun, geleceksin diye oturup kaldım, bir türlü çeneyi kesemedin. Haydi vapurda kalacağız.”

Her iki kadın doğrularak yürüdüler. Ömer ne söyleyeceğini şaşırmış, kendini toplamaya çalışıyordu:

“Vallahi ne bileyim... teyzeciğim. Derslerden, işten vakit oluyor mu? Hem siz beni bilirsiniz canım, kusuruma bakacak değilsiniz ya!” dedi. Emine teyze güldü:

“Ayol, senin kusuruna kim bakar! Anasına babasına bile senede bir kere olsun mektup yazmayan insandan kime hayır gelir! Hadi bakalım, nasılsa buluştuk, anlat bari, ne âlemdesin?”

Ömer gözlerini genç kızdan ayırmayarak cevap verdi: “Hep eskisi gibi. Vaziyette bir yenilik yok!”

Bu sırada köprüye çıkmışlardı. Hep beraber İstanbul tarafına doğru yürüdüler. Ömer'in, teyzesinin şişman ensesinden kaydırdığı gözleri hiç lafa karışmadan yanlarında giden genç kızın bakışlarıyla karşılaştı. Kız bir müddet, bir şey hatırlamak ister gibi devamlı ve dalgın bir bakışla ve gözlerini hiç kırpmadan karşısındakini süzdükten sonra başını ileri çevirdi. Ömer bir müddet de onun uzun kirpiklerinin gözlerinin altına düşen gölgesini seyrettikten sonra teyzesine dönerek başıyla: “Bu kim?” demek isteyen bir işaret yaptı. Emine hanım, uzun müddet İstanbul'da oturan Anadolululara mahsus bir kibarlıkla:

“Ah!.. Tanıştırmadım mı? Siz birbirinizi tanırsınız da!.. Macide'yi bildin mi bakayım? Annenin büyük dayısının torunu ayol. Öyle ya, sen Balıkesir'den çıktığın zaman o daha şu kadarcıktı. Altı aydan beri bizde. Piyanoya çalışıyor, bir mektebe de gidiyor.”

Başını çevirerek Macide'ye baktı. Bu sırada Ömer'in elini sıkan kız:

“Konservatuvara gidiyorum!” dedi ve gözlerini tekrar ileri çevirdi. Ömer kafasını yorarak adedi yüzleri aşan ve bugün İstanbul, Balıkesir ve daha birçok yerlere yayılmış bulunan akrabaları arasından annesinin büyük dayısını ve onun torununu bulup çıkarmaya çalışıyordu. Gözleri Emine teyzeye ilişince onun yüzünün biraz kederli ve şaşkın bir ifade almış olduğunu fark etti. Sordu; o:

“Bunun yanında söylenmez!” manasına birtakım işaretler yaptı.

Ömer. merakla başını eğince, şişman kadın zayıf bir sesle çabucak mırıldandı:

“Sus! Sorma başımıza geleni! Bize uğra da anlatırım!”

Gözleri birçok şeyler söylemek ister gibi oynadı. Bakışlarında kıza karşı alaka ve acınmayı anlatmak isteyen bir ifade vardı. Sağında giden Macide'ye süratle bir göz attıktan sonra Ömer'e dönerek:

“Zavallıcığın daha haberi yok... Bir türlü söyleyemiyorum, bir hafta evvel babası öldü... Ne yapacağım bilmem” diye mırıldandı.

Ömer içinde birdenbire sevince benzer bir şey parladığını hissetti ve gene bir anda bu histen dolayı müthiş bir utanma duydu. Bu ölümü kendisine yardım edecek bir hadise olarak telakki etmenin pek dürüst bir şey olmadığını düşündü. Fakat içimizde, bizim “ahlak” tarafımızda hiçbir şekilde münasebete geçmeyerek hadiseleri muhakeme eden, neticeler çıkaran ve tedbirler alan bir “hesabi” tarafımız vardı ve lafta değilse bile fiilde daima o galip çıkıyor ve onun dediği oluyordu.

Bunları düşünürken geçen birkaç saniyelik sükütu Ömer'in bir akraba ölümü karşısında duyduğu teessüre hamleden** Emine teyze:

“Bugünlerde bize uğra, uzun meseledir, sana anlatırım” dedi.

Eminönü'ndeki tramvay durak yerine gelmişlerdi. Kadın ve genç kız Ömer'den ayrıldılar. Delikanlı bir müddet onların arkalarından baktı ve kendisine itiraf etmediği halde, Macide'nin başını çevirmesini bekledi.

Fakat o, ince ve güzel vücuduyla, alçak ökçeli iskarpinlerinin üzerinde, süzülür gibi gitti ve o sırada gelen bir tramvaya atlayarak Emine teyzeye elini uzattı.

Gözleriyle hâlâ onları takip eden Ömer, omzuna hızla vuran bir elin tesiriyle sıçradı. Nihat kavga edecek gibi bir tavır alarak ondan izahat bekliyordu. Ömer'in ağzını açmadığını görünce:

“Amma adamsın yahu!” dedi. “Vapurda çıkaracağın kepazeliği görmemek için size arkamı dönmüştüm, bir de baktım ortada yoksunuz. Sonra köprüde onlarla ahbapça konuşup giderken gördüm, arkanızdan geldim. Kız galiba o yolun yolcusu? Ha? Şişman karıda da tam esnaf kılığı

* * *

var ya!.. Ömer güldü:

“Sen zaten başka türlü düşünmezsin ki; o mübarek kafan her şeyi mevcut bir ölçüye uydurmadan rahat edemez. Bu adam şu kadını tanımıyordu, gitti, konuştu. Kadın polise vermedi, demek ki o yolun yokuşuydu. Oldu bitti. Başka bir şey olamaz. Hayatta fevkalade hiçbir hadise yoktur. Her şey birbirinin aynıdır. İşte bu kadar...”

Eliyle arkadaşının kafasını dürterek:

“Böyle dümdüz bir beynim olacağına hiç olmamasını tercih ederdim. Muhayyile namına bir şey yok yahu!..”

Nihat bu sözlere ehemmiyet bile vermeden sordu:

“Peki, iki gözüm, ne oldu öyle ise? Sen yanına gider gitmez kız: Vay, nereden çıktın, kâinatın teşekkülü esnasında karanlık âlemlerde eş olduğum insan, diye boynuna mı sarıldı? Buna inansam bile o şişman karının bu metafizik aşinalığı pek sükünetle karşılayacağına inanamam!”

Ömer bir sır veriyormuş gibi:

“Akraba çıktık azizim!..” dedi. “Ben kıza bakmaktan dünyayı görmemişim, yanındaki kadın bizim mahut Emine teyze imiş. Küçükhanım da yakın akrabadan Macide hanım. Konservatuvara gidiyormuş. Bir hafta evvel babası, ölmüş. Daha kendisinin haberi yokmuş.”

-Nihat başını sallayarak:

“Allah bakilere ömür versin!” dedi. Sonra alaylı bir bakışla Ömer'e sordu:

“Mevcut ölçülerin dışındaki fevkalade tanışma bu mu? Oğlum, sen dünyada ne kadar antikalık yapmak istersen hayat da önüne o kadar gündelik hadiseler çıkarıyor. Korkuyorum ki bu, ömrünün sonuna kadar böyle devam edecek ve sen dünyanın parmağını ağzında bırakacak bir iş beceremeden rahmeti rahmana kavuşacaksın. Bayıldım doğrusu, demek daha kâinatın teşekkülü sıralarında ahbaplık tesis ettiğini söylediğin taze, akrabadan imiş! (Çocukluğunuzda ihtimal beraber oynadınız. İhtimal hafızanın bir köşesinde o eski çocuk çehresinin birkaç çizgisi canlandı. Ve senin o daima kırk bir derece-i hararette çalışan dimağın işi derhal esrarengiz örtülere bürüdü. Komik adamsın vesselam!”

Ömer başını salladı:

“Evet, tanışmamız hakikaten pek harcıâlem bir şekilde oldu, fakat ona karşı duyduğum hisler hep aynı halde. Onunla beni bizim iradelerimizin üstünde bir bağın bağladığına eminim. Göreceksin, bundan sonra Emine teyzenin evini ne kadar sık ziyaret edeceğim!..”

Nihat kahkahayı bastı:

“Ve bu çok orijinal aşkınız bir akraba sevişmesi halinde sona erecek değil mi? Dünyada teyzezadesini baştan çıkaran yegâne delikanlı diye anılacaksın. Ne diyelim, Allah muvaffakıyet versin!”

Ömer cevap vermedi. Sözü değiştirdiler ve akşam nerede içeceklerini konuşarak Beyazıt'a doğru yürüdüler.$kitap$, 731) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 2, $kitap$3. Bölüm$kitap$, $kitap$Macide birkaç günden beri evdekilerin kendisine karşı olan muamelelerinin tuhaflaştığını fark etmiyor değildi. Bunun hayırlı bir şeye alamet olmadığını da seziyordu. Fakat kime sordu ise: “Yok canım ne var ki ne saklayalım, senin evhamın!” cevabıyla karşılaştı. Emine teyze birkaç kere yanına sokuldu, bir şey söyleyecekmiş gibi tavırlar aldı, sonra saçma sapan söylenerek ayrıldı.

Emine teyzenin kızı Semiha ile zaten arası pek iyi değildi. Daha doğrusu Semiha Macide'nin kendini pek beğendiğini zannediyor ve ona karşı küçük mevkide kalmamak için kendini ağır almak icap ettiğini sanarak lüzumsuz bir soğukluk yaratıyordu.

Yağ iskelesi civarındaki mağazasından geç vakit yorgun ve argın dönen Galip amca, ev halkı ile konuşmak itiyadını senelerden beri kaybetmişti. Yemeği yer yemez eline gazeteyi alır, kendisini kısa zamanda ümmilikten okur yazarlığa çıkaran iri Latin harflerini büyük bir sabırla hecelemeye başlardı.

Gedikli çavuş mektebinin son sınıfında bulunan Emine teyzenin oğlu Nuri ise, eve ancak haftada bir kere, hatta bazan daha seyrek uğradığı için ondan bir şey öğrenmek hiç mümkün değildi.

Macide, altı aydan beri aynı evde yaşadığı halde henüz hiçbiriyle içlidışlı olamadığı bu akrabalarına daha fazla ısrarla bir şey sormuyordu. Zaten buradaki hayatı bir pansiyondakinden farksızdı. Sabahlan notalarını alıp gidiyor, akşamüzerleri, henüz ortalık kararmadan gelip odasına kapanıyordu. Semiha'nın ona bu kadar içerlemesine sebep de belki bu uzak duruştu. Emine teyze kendi âleminde, kendi dostlarıyla ve eğlenceleriyle meşgul olduğu için evinde yaşayıp giden bu sakin genç kıza pek fazla dikkat etmiyordu. Onu, ekseriya gündüzleri gelen misafirlerine, ailelerinin askerliğine bir misalmiş gibi, anlatıp methediyor, “musikiye aşina” olduğunu bilhassa zikrediyor, fakat bazı geceler evde toplanıp erkekli kadınlı saz yapan ve oldukça alaturka bir şekilde eğlenen meclislere bir kere

bile sokulmamış, o kadar ısrara rağmen müzikteki hünerlerinin bir parçasını bile göstermemiş bulunan Macide'nin müzisyenliğinden en başta kendisi şüphe ediyordu.

Yağ iskelesindeki mağaza, son senelerde pek o kadar iyi işlemediği için, etrafa belli etmeseler ve memleketten gelen tanıdıkları gene bazan haftalar ve aylarca misafir etmekte devam etseler bile, oldukça sıkıntı çekiyorlar ve bunun için, Macide'nin babasından aydan aya gelen bir miktar parayı çok kere sabırsızlıkla bekliyorlardı.

Hatta Galip amca Macide'ye bu kırk liranın gelmesinin sebebi olmaktan başka bir gözle bakmamıştı. Fakat eşraf evi temposuyla yürümeye alışmış olan bu evin gidişatı böyle kırk elli liralarla düzelecek soydan değildi. Bir kere içine daldığı borçlar her gün biraz daha sıkışarak elini kolunu sarıyor, hâlâ otuz sene evvelki esnaf metotlarıyla bunun içinden sıyrılmaya çalışan adamcağızı büsbütün şaşırtıyordu.

Eskiden her sıkıntıdan çabuk kurtulmaya alışmış olduğu için henüz ümidini kesmiş değildi. Fakat bugün ne kendisinde o gençlik demlerinin enerjisi ne de etrafında o zamanların hep kendine benzeyen tüccarları vardı. Piyasa, bilhassa yağ ve sabun ticareti kurnaz, bilgili, genç ve bilhassa zengin kimselerin elindeydi. Adımını onlara uyduramayan esnaf ezilip kenara atılıyordu, ve aşağı yukarı on seneden beri devam eden bu mücadele Galip efendinin elindeki birkaç parça arazi ile birkaç yüz ağaç zeytini eritmekle kalmamış, Şehzadebaşı'nın arka sokaklarının birinde yan yana duran üç evin, içinde oturduğundan maada diğer ikisini alıp götürmüştü.

Emine teyzenin beşibirliklerinden, incilerinden bir kısmı da son günlerde sandal Bedesteni'nin yolunu tutmuştu. Mamafih vaziyetlerinin bozukluğuna dair her laf açılışında oturup ağlayan ve bir eşraf karısının bir türlü tükenmeyen mücevherlerinden birisini daha satmaya mecbur olunca başına ağrılar gelip çatkılar çatan Emine teyzenin teessürü yirmi dört saatten fazla sürmüyor, ilk fırsatta etrafına İstanbullu ve çenesine kavi dalkavuklarını toplayarak çalgılı âlemler yapıyordu.

Eski ve bol zamanlarda ailece bunlardan geçinen, şimdi vaziyetin bozukluğunu sezdikleri halde, bir türlü uzaklaşmayan bu ahbaplar, iki birbirine zıt hissin tesiri altında idiler: Hem eski velinimetlerini sıkıntılı

zamanlarında bırakıp gitmeyi doğru ve insanlığa yaraşır bir hareket bulmuyorlar, hem de onların henüz bütün membalarının kurumadığını bildikleri için, son kırıntıyı yemeden kapılanacak başka bir yer aramayı istemiyorlardı.

Zaman zaman Balıkesirden kalkıp gelen ve oradaki eski tufeyliliklerini!2 birkaç ay da İstanbul'da yiyip içip eğlenerek yâd etmeyi fena bulmayan hemşeriler ise evin, çökmeye yüz tutmuş bütçesine birer balyoz darbesi gibi oturuyorlardı.

Macide bütün bunları görüyor, anlıyor fakat fevkalade bulmuyordu. Kendini bildi bileli babasının Balıkesir'deki büyük evinde de aynı şeyleri görüp işitmiyor muydu? Orada da hep sıkıntıdan, bu sene mahsul kaldırılmadığından, falanca tarlanın ipotek edildiğinden, filanca bağın satıldığından başka ne laf edilirdi? Kendi annesi de bir beşibirlik bozdurunca başını çatkılar, kendi babası da akşamları eve gelince hiç konuşmadan dizlerini dikip oturarak tespih çekmeye ve zihnen, içinden çıkılmaz hesaplar yapmaya dalardı.

Çocukluğundan beri bitip tükenmeyen bu dertlerden ziyade onu hayrete düşüren başka bir şey vardı: Bu ne sonu gelmez tarla, bağ, ev, zeytinlik ve beşibiryerdeydi! Nesilden nesile biriken ve değişen zamanın değirmeninde erimeye başlayan bu servetler bir türlü bitmek bilmiyordu. Borçlar alınıp verilir, tarlalar satılır veya ekilirken, eskilerini aratmayan düğünlerle kızlar gelin ediliyor, akraba düğünleri için kenardan köşeden elmas küpeler, inci gerdanlıklar bulunup çıkarılıyordu.

Bu karmakarışık hayat içinde Macide daha ziyade tesadüflerin şevkiyle büyümüş ve okumuştu. Çocukluğunda evi yoklayıp geçen çeşit çeşit hastalıklardan biriyle ölmediyse bir tesadüf, ilk mektebi bitirdikten sonra evde alıkonmayıp orta mektebe gönderildiyse, bu da bir tesadüftü. Babası kendini çıkmaz işlerin içinde bu kadar kaybetmiş olmasa, kendisine kızını okutmasını tavsiye eden birkaç mektep mualliminin sözüne belki kanmaz ve onu da, ablası gibi, on beş yaşında kocaya verirdi.

Macide'nin hayatı tesadüflerin oyuncağı olmaktan ancak orta mektebin ikinci sınıfında kurtuldu. Kendisini mektebe biraz geç, dokuz yaşında

gönderdikleri için yedinci sınıfa gelince on altıya basmış, oldukça serpilmişti.

Bir eşraf evinin ağırbaşlı havası ve mütehakkimi? edası tavırlarında göründüğü için arkadaşları ona pek sokulmuyorlardı. Sadece dersleriyle uğraşıyor ve tamamıyla kendine bırakılmış bir hayat sürüyordu. Ne çalışmasıyla alakadar olan, ne de şu yolda hareket et diye kendisine bir şey diyen vardı. Annesi ara sıra elbiselerinin açık veya kapalı, dar veya bol olduğuna dair bir şeyler söylemeye kalkıyor, sonra ne üstüme vazife der gibi omuzlarını silkip odasına gidiyordu. Hemen hemen bütün aileler kızlarını okuttukları için Macide'nin okumasında bir fevkaladelik bulmuyor, fakat onun hemen bir kocaya gitmesini tercih edeceğini kendinden saklamıyordu.

Loş bir taşlık etrafında birkaç oda ve kilerle üst katta geniş bir sofanın etrafına dizilmiş gene kocaman bir sürü odadan ibaret olan eşraf evi Macide'nin gözünde günden güne yabancı bir şekil alıyordu. Mektepteki hayat, okuduğu kitapların ve dinlediği derslerin anlattığı şeyler onun, elli sene evvel taş kesilip olduğu yerde kalmış gibi hakikatten uzak olan evinden ve oradaki yaşayıştan tamamen ayrıydı.

Odasının şurasına burasına dağılı duran elbiseleri, göğüslükleri, kapıları yontmalı yerli ceviz dolapların raflarında karmakarışık yığılı duran kitapları buraya hiç yakışmıyordu. Birbiri arkasına okuduğu ve birçoğunu elinden garip bir tiksinti ile attığı bir sürü roman ve hikâye kitapları kafasının içinde, iyiliği veya fenalığı hakkında bir hüküm veremediği, fakat başkalığını ve içinde bulunduğundan daha hakiki olduğunu sarahatle gördüğü bir hayatı canlandırıyorlardı.

Mektepte diğer arkadaşlarıyla teması oldukça azdı. Bu, biraz yalnızlığı sevmekten biraz da onların konuştukları şeyleri hoş bulmamaktan ileri geliyordu. Yaşları on üçle on altı arasındaki bu çeşit çeşit kızlar, aralarında, yetişkin bir insanı kıpkırmızı edecek bahisler açıyorlar, sınıf arkadaşları olan oğlan çocukları hakkında, onları görünüşte daima istihfaf etmelerine?” rağmen, pek vâkıfane mütalaalar yürütüyorlardı. Macide bu mükâlemeleri:8 hâkim olamadığı bir merak ile dinlese bile, yalnız kalır kalmaz büyük bir tiksinti duyuyor, arkadaşlarının yanma hiç sokulmamaya karar veriyordu.

İlk zamanlarda bu tiksintide biraz da anlamamazlık karışıktı. Mektebin bahçesinde grup grup başbaşa vererek Ahmet'in dudaklarının kalın, Mehmet'in ellerinin beyaz ve yumuşak olduğunu, şu muallimin bu kıza biraz şaşı baktığını, dikiş hocasının asla koca bulamayacağını daima bir dudak büküşüyle birlikte söyleyen ve bütün düşünceleri bunlara benzer mevzular etrafında dönen arkadaşlarını anlayamıyordu. Bu bahisler ona manasız ve lüzumsuz geliyordu.

Sonraları, bilhassa birçok kitaplar okuyup kafasında birtakım hayaller, yeni yeni dünyalar teşekkül ettikten sonra bu kabil mübahaseleri!2 i&renç bulmaya başladı. Arkadaşlarının her sözü, hatta istikbale ait her hülyası onun geniş muhayyilesinin doğurduğu güzel dünyalardan birini kirletiyordu. Kendisi de gözünün önünden türlü türlü istikbal levhaları geçirdiği halde bunları kıymetli birer eşya gibi saklıyor, hatta sık sık düşünerek şekillerini bozmaktan bile korkuyordu.

Tam bu sıralarda, yedinci sınıfın ortalarında geçirdiği bir macera, onu büsbütün etrafından ayırdı. Fakat tamamıyla kendi içinde doğup büyüyen ve en ufak bir alameti bile dışarı sızmayan bu vakaya macera demek bile doğru değildi.$kitap$, 514) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 3, $kitap$4. Bölüm$kitap$, $kitap$Macide ilk mektepten beri sesinin güzelliği ve musikiye istidadı ile göze çarpmıştı. Beşinci sınıfta iken musiki muallimleri Necati bey isminde, Balıkesir'in aşağı yukarı bütün mekteplerini dolaşan, yaşlıca bir zattı. Sınıfa girince kutusundan klarnetini çıkarıp yeknesak mektep havaları çalar ve çocukları gelişigüzel bağırtırdı.

Macide, ara sıra kendisi de besteler yapmaya özenen ve edebiyata hevesli bazı mektep müdür ve muallimlerinin yazdığı vezin, kafiye ve manası bozuk satırları bir türlü aleladenin üstüne çıkamayan müziklerle birleştiren bu adamın nasılsa gözüne çarptı. İçinde gizliden gizliye bir sanat ihtirası tutuşan, fakat istidatsızlığının boyunduruğunu bir türlü kıramadığı için zamanla kalenderleşmiş ve dünyaya küsmüş bulunan Necati bey Macide'yle meşgul olmayı kendine iş edindi. Babasıyla konuştu, akşamları mektep zamanından sonra, diğer bir iki hususi talebesiyle beraber onu muallimler birliğine götürerek akordu bozuk bir piyanoda çalıştırmaya başladı. Macide kısa zamanda arkadaşlarını bile hayrete düşürecek bir terakki gösterdi. İlk mektebi bitirdiği sene son sınıfın verdiği müsamerede ona tek başına piyano çaldırdılar. Sekiz aylık bir müptedinini: elinden gelebilecek en büyük hüneri gösterdi. Salonda bulunanlar çocuk velileriyle birkaç muallimden ve birkaç memurdan ibaret olduğu ve içlerinde müzik hakkında en küçük fikri olan bir kişi bile bulunmadığı için onu adamakıllı ve samimi bir hayranlıkla alkışladılar. Macide orta mektebin birinci sınıfında da bu şekilde ders almaya devam etti. Necati beyin kendisi de pek iyi piyano çalamadığı için iki sene kadar süren bu dersler, ekseriya olduğu gibi, talebenin yarım yamalak bir musiki ukalası olmasıyla neticelenmedi, ileri götürücü bir çalışma halinde devam etti.

Orta mektebin ikinci sınıfına geçtikleri sırada Necati bey başka bir memlekete nakledildi. Macide tatilde piyanoyla hiç denecek kadar az meşgul olabildi. Yalnız başına muallimler birliğine gitmeyi hem istemiyor, istese bile bunun muhiti tarafından hoş görülmeyeceğini biliyordu.

Mektep açılınca yeni ve genç bir musiki muallimi gelmiş olduğunu gördü. Bu, Bedri isminde uzun boylu, siyah ve kısa saçlı, yuvarlak çehreli bir gençti. Yüzünün hep gülümsüyormuş gibi bir ifadesi vardı ve bu hal kızların ilk günden itibaren onu alaya almalarına sebep oldu.

Bedri ilk günlerde buna fena halde kızdı. Derslerde yüzü kıpkırmızı kesiliyor, dakikalarca bir şey söylemeden duruyor ve dudaklarını kemiriyordu. Fakat biraz sonra yüzü tekrar o mütebessim halini alıyor, gözlerini talebelerin üzerinde tekrar tekrar gezdirerek anlatmaya devam ediyor ve piyanonun başına geçiyordu.

Büyük ve daima soğuk olan müzik dershanesi çocukların kendilerini kapıp koyvermeleri için en münasip yerdi. Erkek çocuklar en serbest el şakalarını yapmaya, genç kızlar konuşup konuşup sonra mendillerini ağızlarına tıkamaya çalışarak kahkaha ile gülmeye burada imkân bulurlardı. En ağır sözü:

“Rica ederim, size yakışır mı?” demekten ileri geçmeyen genç muallim gürültüyü piyanoya daha şiddetle vurarak veya derhal hep beraber söylenecek bir şarkıya başlayarak bastırmak isterdi. Böyle zamanlarda bazan mektep müdürü Refik bey sınıfın camekânlı kapısında görünür, isthfaf dolu gözlerle bu inzibatsız muallime bakar, çatık kaslarıyla çocukları süküta davet eder ve yılışık sırıtmalarla karşılaşırdı.

Yavaş yavaş Bedri bunları tabii bulmaya başladı. Çocukların ekserisi o kadar şımarık ve fena yetiştirilmiş mahlüklardı ki, bunları güzel sözler ve ricalarla yola getirmeye imkân yoktu. Zaten müthiş dayak atan bir tarih hocasıyla sıfırcı diye ismi çıkmış bulunan bir lisan mualliminden başka dersi sükünetle geçen kimse yoktu. Müdürün kendi dersleri bile bir curcuna idi. Şehrin diğer mekteplerinde de aynı halin mevcut olduğunu öğrenen Bedri işi kalenderliğe vurdu ve ancak dersiyle alakadar olan birkaç kişi ile ciddi şekilde meşgul olarak diğerlerini kendi haline bırakmayı tercih etti.

Macide bu meraklılar arasındaydı, ilk zamanlarda sessiz sessiz bir kenarda durduğu için pek göze çarpmamıştı, fakat kısa bir müddet sonra Bedri'nin bütün alakasını üzerinde topladı. Genç adam mektep müdürüne olsun, diğer muallimlere olsun, bir şey keşfetmiş gibi heyacanla, bu fevkalade istidatlı talebeden bahsediyor ve onu muhakkak yetiştirmek lazım

geldiğini söylüyordu. Bu sözleri büyük bir merak ve tasvip ile dinleyen muallimler onun arkasından ya gülümsüyorlar, yahut da manalı gözlerle birbirlerine bakıyorlardı.

Macide ise, Necati beyden ders aldığı zamanlardan kalma bir itiyatla, belki bir kere bile hocasının yüzüne dikkatli bakmamıştı. Beraber oldukları zaman gözleri ve aklı tamamen notalarda, Bedri'nin parmaklarında veya zaman zaman dalıp gittiği vuzuhsuz'”' hayallerin peşindeydi. Konuştukları şey, üzerinde çalıştıkları parçanın dışına hemen hemen hiç çıkmıyordu. Her ikisinde de, sanatın herhangi bir şekline bağlanan ve şuurlu veya şuursuz bir sanat ihtirasını içlerinde taşıyan insanların körlüğü vardı. Etrafları, hatta çok kere kendi kendileri tarafından enayilik diye telakki edilen bu gaflet bu muallimle talebe arasında belki devam edip gidecekti, fakat mektep müdürü Refik bey her ikisinin de gözlerini ve düşüncelerini müzikten başka hususlara da çevirmelerine yardım etti.

Bir gün akşamüzeri çocuklar evlerine giderken Bedri muallim odasında oturmuş, İstanbul'da bulunan annesine mektup yazıyordu. Koridorda çocukların ayak sesleri seyrekleştiği bir sırada acele mektubu zarfa yerleştirip kapadı, üstünü yazdı, dışarı fırlayarak bir talebe aradı. Kendisi mektepte yattığı ve bu akşam dışarı çıkmaya niyeti olmadığı için mektubu, yolu postane önünden geçen çocuklardan birine vermek istiyordu. Sokak kapısından bahçeye doğru bakındı. Herkes gitmişti. Kendisi gitmek için geri dönüp şapkasını aldı, bu sırada kulağına müzik odasından piyano sesleri geldi:

“Macide burda galiba; onunla göndereyim!” dedi.

O tarafa yürüdü. Kapıyı açtığı sırada Macide piyanonun kapağını kapamış, çantasını almıştı.

“Biraz çalıştım efendim!” diyerek çıkmak istedi.

Bedri ona yol verdi ve:

“Postanenin önünden geçerken şunu atıver!” dedi.

Genç kız zarfı çantasına yerleştirdi, hafifçe dizlerini kırarak:

“Allahaısmarladık” dedi.

“Mektubu çantada unutmayasın!” “Unutmam efendim!”

Macide bahçeye çıkarak kumlu yolda hızlı hızlı yürüdü, o sırada muallim odasına dönen Bedri, müdürün koridorun karanlık bir köşesinden fırlayarak süratle yanından geçtiğini ve bahçeye koştuğunu gördü. Refik beyin telaşı ve kendisini fark etmemiş gibi yanından geçişi onu hayrete düşürmekle beraber bunun üzerinde fazla düşünmedi.

Ertesi akşam Macide'nin ders günüydü. Paydostan sonra bir saat beraber çalışacaklardı. Müzik odasına giden Bedri, bu şekilde hususi olarak ders verdiği altı talebenin de orada olduklarını gördü.

“Bugün sizin gününüz değil, ne diye kaldınız?” dedi. Fakat onların bu fazla alakalarına içinden memnun da oldu.

Kızlar birbirlerine manalı bir şekilde bakıştılar. Macide, Bedri'nin yakınında, kıpkırmızı olarak başını önüne eğmişti.

İki erkek talebeden biri:

“Müdür bey emretti, bundan sonra ayrı ayrı ders almayacakmışız. Hep beraber çalışacakmışız!” dedi.

Bedri bir an ne demek istediklerini anlamayarak karşısındakilere baktı. Sonra omuzlarını silkerek notaları açtı ve evvela Macide'yi sonra diğerlerini dinledi, geri kalanlara:

“Siz de yarın akşam!” diyerek odadan dışarı çıktı. Müdürü görerek bu yeni emrin sebebini sormak istiyordu. Onu odasında bulamayınca geri döndü, biraz hava almak için dışarı çıktı.

Ders verdiği yedi çocuk ellerinde çantaları ile beş on adım ilerden gidiyorlardı. Onlara yaklaştı. Bir müddet beraber yürüdüler. Her zamankinin aksine olarak bu akşam hepsi de susuyorlardı. Bedri:

“Derslerde hepiniz beraber olursanız tabii daha faydalıdır. Fakat dikkat etmek ve gevezeliğe başlayıp büsbütün zararlı olmamak şartıyla!” dedi.

Çocuklar susmakta devam ettiler. Bedri, Macide'ye dönerek, laf olsun diye:

“Mektubu unutmadın ya!” dedi.

Genç kız birdenbire kıpkırmızı oldu. Müthiş bir şaşkınlığa düştü. Öteki çocuklar da önlerine bakıyorlar, hem kızarıyor, hem de gülmemek için dudaklarını ısırıyorlardı. Macide duyulur duyulmaz bir sesle:

“Mektubu müdür bey aldı efendim!” dedi. Bedri olduğu yerde kalarak sordu: “Ne münasebet?”

“Bilmiyorum efendim! Dün daha bahçe kapısından çıkmadan arkamdan koşup geldi. Sizin biraz evvel bana verdiğiniz mektubu istedi. Zarfı kendisine verirken “Ne var mektupta?” diye sordu. “Bilmiyorum, postaya atmak için Bedri bey verdi?” dedim. O zaman zarfın üstünü okudu. “Peki peki... Hadi git, bir daha böyle postaya mektup filan götürme!” dedi. Sonra mektubu üçüncü sınıftan Enver'le yollamış.”

Bedri sesini çıkarmadı, çarşıya gelmişlerdi:

“Hadi, güle güle!” diyerek talebelerinden ayrıldı. Ekseriya muallimlerin doldurdukları bir kahveye girdi.

Başka mekteplerin hocaları da dahil olmak üzere, bütün meslektaşları burada gibiydi. Kimisi pastra, kimisi tavla oynuyor, birkaç tanesi de oynayanları seyredip iki tarafa yardım ediyordu.

Uzaktaki bir köşede müdürün iskambil kâğıdı karıştırmakta olduğunu gördü. Sağ ayağını altına almış ve şapkasını yanına koymuştu. Ara sıra sol eliyle saçsız başını kaşıyor, sonra tekrar kâğıtlarla meşgul oluyordu. Bedri'yi uzaktan görünce evvela görmemezliğe geldi, fakat onun kendisine doğru ilerlediğini fark eder etmez o tarafa başını çevirerek: “Buyursanıza kardeşim! Şöyle gelin! Ne içersiniz?” diye ikramda bulundu. Bedri:

“Teşekkür ederim” dedi. “Bir şey içmeyeceğim. Yalnız sizinle hemen biraz konuşmak istiyorum!”

Diğer muallimler kahveye pek uğramayan bu oyunbozana iç sıkıntısı ile baktılar. Müdür:

“Baş üstüne kardeşim, istersen şu partiyi bitiriverelim!.. Acele mi? Pekâlâ!”

Yanındaki seyircilerden birine dönerek:

“Hadi bakalım, benim yerime bir el oynayıver. Dikkat et ha... İki partidir içerdeyim!” dedi.

Yerinden kalktı. Nispeten tenha bir köşeye gittiler. Bedri evvela söyleyecek bir şey bulamadı. Müdür daha çabuk davranarak:

“Galiba şu mektup meselesini soracaksınız. Sabahtan beri gelirsiniz diye bekledim, siz görünmeyince herhalde kendisi de hatasını anlamıştır dedim. İki gözüm, siz çok yer gezip çok şey görmüşsünüz ama, bizim de tecrübemiz fazla. Böyle ufak yerlerde insan adımını çok hesaplı atmalı, insanı tefe koyup çalıve-rirler. Burası Almanya değil... Siz Almanya'da bulunmuştunuz değil mi?”

“Hayır, Viyana'da.”

“Neyse, hepsi bir. Burası Avrupa değil. Gerçi Avrupa'ya benzemek istiyoruz ama, yavaş yavaş.”

Bedri sert ve asabi bir hareketle müdürün sözünü kesti:

“Bunları ne diye söylüyorsunuz?” dedi. Biraz durduktan sonra ilave etti: “Mektubu niçin aldınız? Yahut üstünü okuduktan sonra niçin tekrar vermediniz de başkasıyla yolladınız?”

Buraya müdürle adamakıllı kavga etmeye gelmişti. Bu anın yaklaştığını hissediyordu. Müdür elini onun omzuna koyarak, samimiye çok benzeyen bir sesle;

“Sizi müşkül vaziyetten, derhal ortalığa yayılacak olan dedikodulardan kurtarmak için!” dedi.

Bedri, sesi titreyerek: “Beni aptal yerine mi koyuyorsunuz” dedi. “Benim o kızla postaya mektup gönderdiğimi sizden başka kimse görmedi, görmüş olsalar da sizden başkasının aklına böyle bir münasebetsizliğin geleceğini tasavvur edemem...”

Yerinden fırladı. Yüzü sapsarı olmuştu:

“Bu mesele üzerinde konuşmak, size izahat vermek mecburiyetinde kalmak bile bana müthiş azap veriyor. Bu kadar bayağıca bir isnat altında kalmak...”

Müdür onu kolundan çekip oturttu. Sesinde hep o sakin ve samimi eda vardı:

“Belki asabileşmekte haklısınız!” dedi. “Yalnız benim vazifemden başka bir şey yapmadığıma emin olunuz. Hakkınızda hüsnüniyet dışında en küçük bir şey düşünmediğime emin olunuz, yalnız muhitin böyle olmadığını ve ekseriyetin suiniyet'. ile hükümler vereceğini göz önünde tutmaya mecburum.

“Talebe karşısında beni kepaze bir mevkie düşürdünüz!” “Böyle yapmasam daha fena mevkie düşecektiniz!” “Ben talebenin yüzüne nasıl bakacağım!”

“Yok canım, bunlar olağan şeylerdir. O kadar üzülmeye değmez. Bir parça dikkatli hareket etmek kâfidir.”

Ayağa kalktı. Gözüyle takip ettiği parti bitmiş, yerine bıraktığı arkadaşı oyunu kaybetmişti. Sözü kısa kesmek için:

“Yarın mektepte uzun uzun konuşuruz. Zamanla bana hak vereceksiniz” dedi. Sonra aklına gelmiş gibi ilave etti: “Ha, çocuklara akşamları teker teker ders vermeyi münasip bulmadım. Kulağıma birtakım lakırdılar geldi. Malum ya, muhteliti&: mektep. Ebeveynin itimadını sarsmaya gelmez. Müsaade!” diyerek uzaklaştı.

Oyuna başlarken kendisine sorucu gözlerle bakan arkadaşlarına:

“Hiç” dedi, “Herkesi aptal mı sanıyor nedir? Bizim elimizden neleri geçti... Böyle kurtları genç kızların arasına başıboş salmaya gelir mi hiç! Ara sıra gözümüzün kör olmadığını anlatmalıyız...”

Kâğıtları eline aldı, “Hadi bakalım, bu sefer hakkınızdan geleceğim” diyerek karıştırdı ve dağıtırken kendi kendine söylenir gibi mırıldandı:

“Bu kadar senedir müdürlük ediyorum, bulunduğum mektepte hiç vukuat vermedim. Bu yaştan sonra şu züppe için başımı derde mi sokacağım!”

Bedri, olduğu yerde kalmıştı. Yolda gelirken hazırladığı müthiş cümleler, ağır hakaretler, hatta çıkarmak niyetinde olduğu kavga suya düşmüştü. Aklının almadığı bir bayağılığı, düşünmekten bile utandığı bir iftirayı bu kadar tabiilikle müdafaa eden bir insana karşı değil kendini müdafaa etmek, ona küfretmek bile imkânsızdı. Her söyleyeceği sözün, mukabelesi imkânsız bir cevapla karşılaşacağını derhal anlamıştı. Suiniyeti esas olarak kabul eden ve bir insanın dürüst, samimi ve namuslu olabileceğine ihtimal vermeyen bir kimseye karşı kendini müdafaa edebilmenin hazin imkânsızlığı onun elini kolunu bağlamıştı. Süratle kahveden çıkarak mektebe döndü, canı bir şey çalmak istemiyordu. Bavulunu karıştırarak rastgele bir kitap aldı ve okumaya çalıştı.$kitap$, 730) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 4, $kitap$5. Bölüm$kitap$, $kitap$Macide arkadaşlarından ayrılıp eve dönünce derhal odasına çıktı. Çantasını yavaşça bir kenara bıraktı. Göğüslüğünü sükünetle çıkardı, yüzünü gözünü yıkadı, sonra tekrar çantasının başına giderek bir coğrafya kitabı aldı ve minderin üstünde çalışmaya koyuldu.

Aynı sayfayı iki defa okuduğu halde neden bahsettiğini anlamamıştı. Düşünceleri mütemadiyen sıyrılıp başka taraflara kaçıyordu. Birisiyle mücadele ediyormuş gibi dişlerini sıktı ve kaşlarını çattı. Göğsü süratle inip kalkıyor ve yumrukları titriyordu. Nihayet elindeki kitabı bir kenara fırlatarak mindere kapandı ve hıçkırarak ağlamaya başladı. Sesini duyurmamak için dişlerini hırsla ot yastığa geçiriyordu. Bu kendini sıkma onun hiddetini daha çok artırıyor, başına müthiş bir ağrı getiriyordu. Hırsından, yalnız hırsından ağlıyordu. Herkese, en başta Bedri olduğu halde, müdüre, arkadaşlarına, kendine ve etrafındakilere kızıyordu.

Ne haklan vardı? Onu küçük düşürmeye, onunla alay etmeye, bütün bu iğrenç hadiselere sebep olmaya ne hakları vardı? Mektebe gitmek ona korkunç bir şey gibi geliyor, gitmemek ve neden gitmediğinin sebebini söylemek veya başkaları arasında bu sebebin fısıldandığını düşünmek daha müthiş görünüyordu.

Dün akşam, müdürün o muamelesinden sonra, kendine hâkim olmaya çalışmış, muvaffak da olmuştu; fakat bugün mektepte arkadaşlarının ona karşı aldıkları tavır gözünden kaçmamıştı. Derhal mektebe yayılan hadise, Macide'nin sessizliğini kendini beğenme zannedenlerin veya onun istidadını çekemeyenlerin açıkça hücuma geçmelerine sebep olmuştu. Yanında, duyabileceği şekilde: “Vah vah!.. Neler oluyormuş da haberimiz yokmuş!.. Müdür bey sağ olsun!” gibi sözler söyleniyor, bakışlar beş on misli manalanıyordu.

Mağrur ve kendini beğenmiş değildi. Hiç değildi. Hatta belki de bunun aksine olarak nefsine itimadı henüz pek zayıftı. Fakat buna rağmen bu çocukların nasıl olup da başka birine bu derece ehemmiyet vererek bütün

kafalarını onunla alakadar edebildiklerini anlayamıyordu. Bir insanı kendisi kadar, kendi düşünceleri, dertleri, korkuları ve noksanları kadar ne meşgul edebilirdi? Halbuki bütün arkadaşlarının gözünde sanki sihirli bir gözlük vardı ve onların kendilerini görmelerine mâni oluyordu. Bu kadar ahmakça bir körlüğe başka türlü mana verilemezdi. Anasının düzgün ve boyalarını çalıp sürünerek mektebe gelen bir kızın başka bir kıza, tırnaklarını biraz sivriltmiş diye kinayeli laflar söylemesi; oğlan çocuklarla pazar günü gezmeye gidip bütün şehre yayılacak kadar kepazelik çıkaran ve bu yüzden daha iki gün evvel inzibat meclisine'” çıkıp bir hafta muvakkat tart alan bir zavallının hiç yüzü kızarmadan “Aman yarabbi! Hiç utanmak kalmamış... Ayşe'nin Ahmet'le gezişine bakın!” demesi sadece gevezelik ve düşüncesizlik olamazdı.

Macide etrafındakilerde hoşuna gitmeyen herhangi bir şey gördüğü zaman aklına ilk olarak: “Acaba ben de aynı şeyi yapmıyor muyum?” düşüncesi gelirdi. Fakat arkadaşlarından hiç birinin, ömründe bir defa olsun, kendini böyle bir sualin karşısında bırakmadığı muhakkaktı. Onlara karşı derin bir istihfaf duydu. Bu yüzden hayatının yolunu değiştirecek kadar heyecana düşmeyi nefsine karşı bir haksızlık saydı.

“Ne yaparlarsa yapsınlar, aldırış bile etmeyeceğim!” diyerek kalktı. Sofradaki muslukta yüzünü, gözünü yıkadı. Tekrar odasına gelip mindere oturunca biraz evvel elinden attığı kitabı aldı ve oldukça sükünetle yarınki dersi gözden geçirdi. Yalnız ara sıra gözleri dalıyor, kafasından hain yüzlü arkadaşlarının hayali geçiyor, yahut Bedri mahcup ve hiddetli tavrıyla karşısında dikilip duruyordu. Fakat Macide her defasında hafifçe başını silkip kaşlarını kaldırarak bunları önünden uzaklaştırıyor ve derslerine dönüyordu.

Ertesi günü mektep ona korktuğu kadar değişmiş görünmedi. Daha yolda iken içinde hiçbir sıkıntı bulunmadığını tespit etmişti. İyi bir haber almaya gidiyormuş gibi manasız bir hisle ayakları yolun bozuk kaldırımlarında çabucak sekiyordu. Sabahleyin derse girmeden evvel ve ders arasındaki teneffüslerde kızların kendilerine başka meşguliyetler bulduklarını, iki gün evvelki vakanın zannettiğinden çok daha erken unutulacağını gördü. Arkadaşları arasında hiçbir zaman mühim bir yer tutmadığını, hiçbir zaman

büyük ve devamlı bir alakanın merkezi olamayacağını belki biraz hüzünle, fakat müsterih bir nefes alarak hatırladı.

Birkaç gün içinde hayat eski şeklini aldı. Şimdi yedi kişi beraber müzik dersi görüyorlardı. Bedri eskisine nazaran biraz daha dalgın, biraz daha sinirliydi. Ara sıra, küçük sebeplerle bağırıveriyor, fakat biraz sonra, kendini affettirmek ister gibi yumuşak bakışlarla etrafını süzüyordu. Bilhassa Macide'ye karşı tavrı çekingen olduğu kadar müşfikti. Kendi yüzünden genç kızın ne kadar üzüldüğünü tahmin eder gibiydi. Ona hem ortada bir şey yokmuş hissini vermek, hem de olan işlerde kendisinin bir kabahati olmadığını anlatmak istiyordu. Ara sıra koridorda birbirlerine rast gelince pek kısa bir bakışla gözlerini birbirlerine dikiyorlar ve bu anda bazı hususlarda anlaştıklarını fark ediyorlardı. Çocuklar dersteyken Bedri ara sıra sınıfın önünden geçerdi. Macide bu sırada onun adımlarını yavaşlattığını ve camekânlı kapıdan sınıfa bakan gözlerinin kendini aradığını hissederdi.

Aralarında aynı haksızlığa uğrayan iki kişinin yakınlığı teessüs etmeye başlamıştı. Bilhassa Macide Bedri'nin ağır ve dalgın halinin tesiri altındaydı. Akşamüzerleri eve dönerken bazan arkada kalıyor ve herhangi bir iş için çarşıya inen Bedri'nin uzun boyu, biraz düşük omuzlan, daima öne eğilmiş başıyla, yokuşun alt tarafında kayboluşunu seyrediyordu. Kendi kendine bile itiraf etmek istemediği halde, onun başka kızlarla fazlaca konuşması adamakıllı canını sıkıyordu. Böyle zamanlarda: “Acaba müdür bey haklı değil miydi?” diye kendine soruyor, fakat bütün bu değişmelerin müdürün o müdahalesinden sonra başladığını hatırlayarak nefsine karşı temize çıkmaya çalışıyordu. Arkadaşları o hadiseyi unutmuş görünmekle beraber, Bedri ile Macide'nin herhangi bir vesile ile yan yana gelmelerini, birkaç kelime konuşmalarını manalı bakışlar için bahane yapmakta devam ediyorlardı. Bu hal Macide'yi büsbütün şaşırtıyor, fakat nedense, Bedri'ye daha çok yakınlaştırıyordu. Artık her derste gözü kapının camındaydı. Ve onun koridordan geçmesini yüreği hızla atarak bekliyor, dışarıda adımlar duyunca, ne vaziyette olursa olsun, başı çevriliyordu. Diğer çocukların dikkatine çarpacak herhangi bir şey yapmaktan adamakıllı korktuğu halde, Bedri?nin bakışlarına uzun müddet mukabele ediyor ve cesaretinden dolayı garip bir gurur duyuyordu.

Mamafih ne kendi tabiatı, ne de Bedri'nin hali bu hislerinin daha fazla artmasına müsaade edecek gibi değildi. Genç adam akşamları ders verirken olsun, teneffüslerde yahut mektep dönüşü yolda olsun, konuşmak fırsat ve imkânlarını asla kullanmıyor, buna mukabil, hiç umulmadık bir zamanda, hırsızlama gibi bir bakışla birçok şeyler ifade etmeye çalışıyordu.

O da artık lakayt değildi. Müdür onun gözlerini, istemeyerek, Macide'nin üzerine çevirmişti. Şimdi genç kızın insana hayret veren müzik istidadı kadar, onu alakadar eden bir boyu, bir çift eli ve içinde birçok şeyler saklı olan gözleri vardı. Ne sözlerinde, ne tavırlarında hiç yapmacık bulunmayan, bir kadında pek az görülen bir cesaret ve bir açıklıkla insana uzun uzun bakan gözlerinde birçok şeyler ifade eden, fakat aynı zamanda bunlara gene pek tabii bir irade ile hâkim olmayı bilen bu on altı yaşındaki genç kızı, mektebin diğer talebeleriyle karıştırmaya imkân yoktu.

Onunla ders yapacağı zamanları sabırsızlıkla bekliyor, fakat bir gece evvelden rüyasını gördüğü bu saatlerde diğer çocuklara gösterdiği alakanın yarısını bile Macide'ye göstermiyordu. Bunda belki sebepli bir korkunun, kıza laf gelmemesi arzusunun tesiri vardı. Her mektepte insanı kusturacak kadar bol görünen bir talebe ve hoca muaşakası'X: yapmak niyetinde değildi. Aynı zamanda Macide'nin diğer çocuklar gibi insanı saatlerce uğraştıracak derecede az istidatlı olmadığı da muhakkaktı. Fakat bütün bu sebeplerin yanında, bunlardan daha kuvvetli olarak onu kızdan uzaklaştıran ve hakikatte daha çok yaklaştıran bir şey vardı: Bedri hislerine her zaman hâkim olmaya alışmamış bir sanatkârdı. Âşık olmaktan, hakikaten ve deli gibi sevmekten korkuyordu. Elinden gelse bu tehlikenin önüne geçmek için kıza daha başka muamele ederek onu kendinden uzaklaştıracaktı. Fakat bu kadar ileri gidemiyor, kimsenin farkında olmadığını zannettiği anlarda Macide'yi sonsuz bir şefkat ve hayranlıkla süzmekten kendini alamıyordu. Bu zayıf anlarının kız tarafından hissedildiğini görmekle de asla bedbaht değildi.

Macide'nin hislerini belli etmemesi onu bilhassa sevindiriyordu. Çünkü genç kızın memnuniyet ifade eden herhangi bir hali onu muhakkak ki, isteksiz ve soğuk bir mukabele kadar üzecekti.

Kendilerini birbirine manen bu kadar sokulmuş bulan bu iki insan, biri yaşının, öteki sanatkârlığının çocukluğu içinde bocalar dururken sene sonu

gelmiş ve mektep tatil olmuştu. Bedri İstanbul'a annesinin yanına, Macide ahşap ve büyük evine döndü. Her ikisinde de mektebin bahçesinde veya beş mayıs gezintisinde diğer çocuklarla bir arada çektirilmiş birkaç fotoğraftan başka elle tutulur bir hatıra kalmamıştı. Ancak kafalarında, birbirinin hayali değil, bir zamanlar şiddetle duydukları hislerin kuvvetli hatırası, hatta biraz da devamı, uzun zaman kaldı.

Bedri istasyona giderken bir arabaya binmişti. Yolda birkaç arkadaşıyla beraber giden Macide'yi gördü. Çocuklar hocalarını başlarını eğerek selamladılar. Bedri olsun, Macide olsun, bu anda birbirlerine gözlerini çevirmekten bile kaçtıkları halde, uzun uzun bakıştıklarını zannettiler.

Eylülde mektepler açılınca başka bir musiki muallimi geldi. Bedri'nin İstanbul'da kaldığı söyleniyordu. O sene, Macide'nin kafasında hemen hemen hiçbir iz bırakmadan geçti. Gene pek genç olan yeni muallim çocukların hususi müzik derslerine devam etti. Macide, talebeden müteşekkil bir grupla beraber birkaç konser verdi ve alkışlandı. Kafasına neler ilave ettiğini bir türlü anlayamadığı birtakım derslerden imtihan verdi ve Fransızcadan başka hiçbir derste babasının iltimasını kullanmadan orta mektebi bitirdi.

Artık her şey tamamdı. Bundan sonra ne yapılacağını ne anası, ne babası, ne hocaları, ne de herhangi bir kızın anası, babası ve hocası biliyordu. Herkes gibi onun da akıbetini tesadüfler tayin edecekti. Belki bir müddet sonra bir kocaya vermek isteyecekler, o reddedecek, başka birini ortaya sürecekler, onu da istemeyecek, bu mücadele pek de uzun sürmeden genç kızın sebepsiz ısrarı sona erecek, o da nihayet, “ne olursa olsun” deyip boyun eğecek ve bir şeyler, bir şeyler olacaktı.

Demek hayat böyle iki adım ilerisi bile görülmeyen sisli ve yalpalı bir denizdi. Tesadüflerin oyuncağı olacak olduktan sonra ne diye bir irademiz vardı? Kullanamadıktan sonra göğsümüzü dolduran hisler ve kafamızda kımıldayan düşünceler neye yarardı? Yaşayışımıza ve etrafımıza şekil vermek arzusuyla dünyaya gelmekten ise hayatın ve muhitin verdiği şekli kolayca alacak kadar boş ve yumuşak olmak daha rahat, daha makul değil miydi?

Macide buna benzer şeyleri sisli bir şekilde düşünüp cevaplandırmaya çalışırken günler orağın biçtiği saplar gibi üst üste yığılıp kalıyorlardı. Kendini piyano ile avutmaya çalıştı. Bir zamanlar bir Rum'un evinden emvali metruke'S: idaresine geçen ve son günlerde ucuz bir fiyatla satılığa çıkarılan eski ve akortsuz bir piyanoyu, pek fazla ısrara lüzum kalmadan, babasına aldırmak mümkün olmuştu. Yukarı katın büyük sofasında bir kenara yerleştiren ve paslı şamdanlarıyla alçak tavanı işaret eden bu zavallı alet, Macide'ye sadece hüzün veriyordu. Şimdiye kadar aldığı müzik derslerinin, ancak dünyada insan ruhunu harekete getirmeye müsait bir müzik olduğunu ispat etmek gibi bir faydasını görmüş, fakat buna henüz ne kadar uzak olduğunu anlamakta gecikmemişti. Önüne bir nota açarak çalışmaya başladığı zaman kulağında bir zamanlar Bedri'den, hatta daha sonraları onun kadar kuvvetli olmayan diğer muallimden dinlediği nağmeler canlanıyor, hafızasının ve muhayyilesinin bu insafsızca oyunu karşısında çaresizce kapağı vurup kalkıyordu.

O, müziğe diğer arkadaşları gibi, bulacakları kocanın seviyesini bir derece yüksek tutmakta yardımcı olsun diye heves etmemişti. Ona, evlendikten sonra bir kenara atılacak bir genç kızlık elbisesi gözüyle bakmıyor, bütün ömrü müddetince, bu ömrün manası olarak yanında götüreceği yakın bir arkadaş diye sarılıyordu.

Yazın sıcak günlerini loş sofada uzanmak, uçsuz bucaksız düşüncelere dalmak, annesinin komşularla beraber tertip ettiği bağ ve bahçe gezmelerine giderek delişmen arkadaşların oyunlarına katılmak ve bu muvakkat'”.. “kendini unutma”dan daha kuvvetli bir iç sıkıntısı ile uyanmak suretiyle geçiriyordu.

Bu sırada, gene bir tesadüf, nasıl devam edecek diye düşünmekten bile yorulduğu hayatına, başka bir istikamet verdi: Hem gezmek, hem de satıp savacak şey kalıp kalmadığını bir daha gözden geçirmek için İstanbul'dan Balıkesir'e gelen Emine teyze, hoppa kızına hiç benzemeyen bu ağırbaşlı, güzel akrabaya meftun oluvermişti. Hele onun müziğe çalıştığını öğrenince ortalığı ayağa kaldırdı. Balıkesir'de kalmış olan akrabalarına biraz da merhametle baktığını hissettiren bir eda ile;

“İnan olsun Macide'yi burada bırakmam. Burada ziyan olacak kız mı bu? İstanbul'da hem okur, hem dünya görür, hem de burada patlayacağına

Semiha ile gezip eğlenir...” dedi. Sonra, kızın anasını ve babasını asıl canevinden yakalayarak:

“Kızınıza burada memurdan başka koca bulamazsınız ki... Halbuki o doktorlara, mühendislere layık... Hele birkaç sene bizde kalsın da görürsünüz” diye ilave etti.

Macide bu neşeli, cana yakın teyzeye bayılmıştı. Eve her gelip gidişinde yanaklarını sıkı sıkı öpen, ona İstanbul'dan, orada bulacağı arkadaşlardan bahseden ve Macide'nin:

“Acaba konservatuvara gidebilir miyim?” sualine:

“Aa! O da söz mü? İstediğin yere gidersin!” diye cevap veren Emine teyze Macide'nin gözüne gökten onu kurtarmaya gelmiş yaşlıca ve şişmanca bir melaike gibi görünüyordu.

Annesi ve babası pek itiraz etmediler. Mevsim sonbahara yaklaştığı için ellerinde mahsulden kalma biraz paraları vardı. Macide'ye birkaç kat “İstanbulluk” elbise yaptırdılar. Emine teyze ile ikisinin yanına bir teneke yeşil zeytin, birkaç teneke bal ve iki tane küçük halı kattılar ve bir daha görmeyecekleri çocuklarını trene bindirip yolladılar.

İstasyonda yalnız annesi ağladı, babası ara sıra yakalıksız gömleğini kurcalamakla ve tren kalktığı sırada kaşlarını çatıp başını hafifçe sallamakla iktifa etti:18,$kitap$, 777) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 5, $kitap$6. Bölüm$kitap$, $kitap$Nihat'la Ömer köprüden ağır ağır Babiâli Caddesi'ne doğru yürüdüler. Kitapçı camekânlarını seyrederek Beyazıt'a gitmek istiyorlardı. İki tarafında zevksiz kapaklar içinde iyili kötülü kitapların ve ciğer kebabı ile zeytinyağlı enginarın teşhir edildiği yokuşu hiç konuşmadan çıkıyorlardı. Postane yakınından geçerlerken Ömer'in içinden bugün şeytanın ayağını kırıp daireye uğramak geçti, fakat öğle paydosu yaklaşmıştı; gitmek gülünç olacaktı. Vazifeperverlikten geldiğini zannettiği ve manasız bulduğu garip bir üzüntü ile ayaklarını sürüdü. Bir tütüncünün tezgâhında, su musluğunun yanına sıralanmış duran mecmualardan birini 15 kuruş verip aldı; yazanların ismine bir göz attıktan sonra kıvırıp cebine koydu.

Nihat hep dalgındı. Bir öğle yemeğine yetecek kadar paraları olmadığı halde Ömer'in bir mecmuaya 15 kuruş verdiğini bile fark etmedi. Öğleden evvel çok tenha olan caddede hiçbir tanıdığa rastlamadılar. Beyazıt'a gelince caminin yanındaki kahvelerden birinde oturdular. Burada da kimseler yoktu. Uzaktaki köşelerden birinde iki tane zavallı fen fakültesi talebesi harıl harıl ders ezberlemekle meşguldüler. İlerde, caddeye yakın tarafta sakallı bir softa bozuntusu nargile içiyor ve kurmaz gözlerle etrafı süzüyordu.

Bir müddet oturup meydandan gelip geçenlere, tramvaylara, dilencilere baktılar. Nihayet Nihat rüyadan uyanıyormuş gibi başını kaldırarak:

“Para lazım azizim!” dedi.

“Malum. Birazdan yemeğe gelenler arasında bir ahbap bulur, isteriz... Bir lira yeter değil mi?” Nihat istihfaf ve hiddetle ona baktı:

“Öyle para değil, adamakıllı para... İş yapacak para!..” “Ticarete mi başlıyorsun?”

“Gevezeliği bırak azizim. Senin kafan da işte bunları anlamaz. Benimki nasıl senin semalarda dolaşan tefekküratını'2: kavramıyorsa... Ömrümün

sonuna kadar felsefe fakültesi talebesi kalmak niyetinde değilim herhalde...”

“Talebesi kalma da mezunu ol.” “Mezun olsam da bu beni tatmin eder mi sanıyorsun?” Ömer biraz ciddileşerek:

“Sahi, Nihat!” dedi. “Son günlerde sen biraz esrarengiz adam oldun. Garip sözler söylüyorsun, hiç görmediğim birtakım insanlarla ahbaplık ediyorsun, hele geçen gün yanındaki tatar suratlı herifi hiç beğenmedim. Nedir bunlar?”

Nihat şüpheli bir bakışla etrafını gözden geçirdi, sonra:

“Sus” dedi. “Sen gevezenin birisin, aklının ermediği şeylere burnunu sokma... Zekice sözler söylemekte ve hayaller kurmakta devam et. Akıllandığın ve realiteye döndüğün zaman seninle daha uzun konuşuruz...”

Bir müddet düşündükten sonra fikrini değiştirmiş gibi:

“Mamafih bugünlerde seninle konuşacağım. Yalnız şu kadarını söyleyeyim ki, paraya ihtiyacımız var...”

“İhtiyacınız mı var? Siz kimsiniz?.. Ne kadar lazım?”

“Kim olduğumuzu şimdilik sorma... İslediğimiz para da bir miktar değil... Her zaman ve hiç arkası kesilmeden para lazım.”

Ömer güldü ve: “Merak etmeye başladım!” dedi. Nihat eliyle mükâlemeyi!—: kesti:

“Yeter. Seninle konuşacağım dedim ya, bekle... Şimdi öğle yemeğini ve sonra da akşamı düşünelim!”

Saat ikiye kadar kahvenin karşısındaki lokantaya gelenleri gözden geçirdiler. Bunların arasında tek tük tanıdık bulunmakla beraber bir yemek ısmarlatacak kadar yakın kimse yoktu. Nihayet ümidi keserek birer simit ve birer çay ile karınlarını doyurdular.

Mekteplerin tatil zamanı olduğu için bu kahveleri memleketin muhtelif yerlerinden İstanbul'a eğlenmeye gelen muallimler dolduruyordu. Öğleden sonra birer ikişer gelip burada diğer arkadaşlarıyla buluşan ve akşama kadar vakitlerini tavla oynamakla geçiren bu “yazlık” müşteriler, gece nereye gideceklerine dair kararlar verdikten sonra gene geldikleri gibi grup grup kalkar ve Beyoğlu'nun ucuz birahanelerinin yolunu tutarlardı. Ortalık karardıktan sonra burada yalnız talebeler, bir de ders senesi esnasında tatil için para biriktirememiş olanlar kalırdı.

Ömer'le Nihat, güneşin tesiriyle ara sıra yer değiştirerek akşama kadar oturdular. Her ikisi de kendi âlemine dalmıştı. Nihat planlar, tasavvurlarla dolu kafasına Serbestçe yol veriyor, Ömer muayyen bir şey üzerinde durmadan birçok birbirine aykırı şeyler düşünüyordu. Birkaç kere elini cebine atarak biraz evvel aldığı mecmuayı okumak istedi. Fakat yazıların başlıklarından ileri geçemedi ve elinde kıvırdığı sayfalan masanın üzerine vurarak:

“Yarabbi... İnsanı bu iç sıkıntısından kurtaracak bir şey yok mu?” diye söylendi.

Çok kere böyle oluyordu. Bütün kafası birdenbire boşalıyor, göğsünün ve gırtlağının üstüne bir ağırlık çöküyor ve ne olduğunu bilmediği birtakım şiddetli arzuların hasretini duyuyordu. Nihat:

“Ne istediğini bilsen canın sıkılmaz!” dedi. Ömer, yalvarır gibi cevap verdi:

“Bana istenecek bir şey söyle, uğruna can verilecek bir şey söyle, hemen dört elle sarılayım...”

Nihat güldü:

“Gördün mü? Derhal sapıtıyorsun. Hayatta hiçbir şey, uğrunda ölmek için istenmez. Her şey yaşamamız için olmalıdır. Hatta biraz ileri gideyim, kendi yaşamamız için... Sen kafanın içindeki yokluğa o kadar saplanmışsın ki, derhal uğrunda can feda edecek bir şey arayarak ikinci bir yokluğa dalmak istiyorsun! Yaşamak, herkesten daha iyi, herkesten daha üstün yaşamak, insanlara hâkim olarak, kuvvetli, belki de biraz zalim olarak yaşamak... Dünyada bundan başka istenecek ne vardır? Hayatını bu gayeye

* * *

vakfet, görürsün, nasıl birdenbire canlanacaksın!” Nihat'ın zayıf yüzü birdenbire kırmızılaşmış, çabuk hareket eden gözleri parlamaya başlamıştı. Ömer gevşekliğini hiç bozmadan mırıldandı:

“Sen sahiden değişmeye başladın Nihat! Yahut ben seni pek iyi tanıyamamışım. Senin içinde meğer ne ihtiraslar saklıymış... Fakat fazla hodbin değil misin? Belki sözlerin doğru... Fakat içimde bunların doğru olmasını istemeyen bir yer var...”

Beyaz önlüklü bir garson elektrik düğmesini çevirdi. Ağaçların arasına gerilmiş tellere asılı duran bir sürü ampul birdenbire sarı bir ışıkla canlandı. Bu sırada dört kişi hararetli münakaşalar ederek geldiler, Ömer'le Nihat'ın masasının yanma oturdular. Nihat bunlara dönerek:

“Nereden teşrif, üstatlar?” dedi.

Yeni gelenlerin arasında kısa boylu ve sinirli hareketleriyle göze çarpan biri:

“Siz burada mısınız?..” diye başka bir sualle cevap verdi. Sonra: “Ne saçma sual, değil mi?” diye ilave etti: “İşte görüyoruz ki buradasınız. Ne diye sorarız acaba?.. Türkçenin kendine mahsus bir manasızlığı... Dünyada

hiçbir lisanda bu kabiliyet yoktur... Saatlerce konuşup hiçbir şey ifade etmemek kabiliyeti!”

Gene yeni gelenlerden ve gene kısa boylu birisi, kaim camlı gözlüklerinin altında ne renkte olduğu belli olmayan gözlerini kısarak:

“Sualinde Türkçenin bu kabiliyetini artırmakla meşgul olduğunun farkında mısın?” dedi.

Ömer yüzünü buruşturarak mırıldandı:

“Aman!.. Gene espriler başladı. Benim kafamın boş zamanları bana bu bitip tükenmez nüktelerden daha manalı görünüyor...”

Nihat aynı yavaş sesle:

“Düşün ki ikisi de bu memleketin meşhur adamlarıdır. Bir büyük şairin ve daha büyük bir muharririn sözlerinde herhalde bir keramet mevcuttur...” dedi ve Ömer'in kıs kıs gülmesine iştirak etti.

Gelenlerin arasında ilk konuşan iki kişiden başkası ağızlarını açmıyordu. Nihat bunlardan birine yavaşça sokuldu, bir-kaç kelime konuştular. Öteki başıyla evet makamında bir işaret yaptı. Nihat derhal Ömer'e dönerek:

“Oldu... Bu akşam emniyetteyiz...” dedi. Ömer içini çekti.

Bu havadisin onu pek sevindirmediğini gören Nihat:

“Ne o? Beğenmedin mi?” diye sordu.

“Ne kadar zavallı olduğumuzun farkında mısın?”

“Neden? Hiç ömründe anafor rakı içmemiş gibi konuşuyorsun!” “Allah aşkına sus. Bütün ömrüm... Bütün ömrümüz kepazelik...” “Meğer sen fazilet abidesiymişsin!”

“Değil... değil... fakat şu muhakkak ki bugün olduğum gibi olmak da istemiyorum. Büsbütün başka bir hayat, daha az gülünç ve daha çok manalı bir hayat istiyorum. Belki bunu arayıp bulmak da mümkün... Fakat içimde öyle bir şeytan var ki... bana her zaman istediğimden büsbütün başka şeyler yaptırıyor. Onun elinden kurtulmaya çalışmak boş... Yalnız ben değil, hepimiz onun elinde bir oyuncağız... Senin dünyaya hâkimiyet planların bile eminim ki onun mahsulü...”

Nihat daha fazla sabredemeyerek Ömer'in sözünü kesti:

“Allah aşkına bu mistik konferansları bırak. Ben senin derdini anlıyorum. Yalnız bunu yüzüne söylersem kızacaksın!”

“Söyle bakalım!” “Sen evlenmek istiyorsun!” Ömer tiksinir gibi oldu ve:

“Aptal!..” dedi. Sonra cebinden mecmuasını çıkararak karıştırmaya başladı. Nihat biraz evvel konuşan kalın gözlüklü zata dönerek:

“E, İsmet Şerif bey, bugünkü yazınız nefisti. Düşmanlarına sizin kadar keskin silahlarla ve kuvvetli mantıkla hücum eden başka muharririmiz yok. Her hafta makalelerinizi sabırsızlıkla bekliyoruz.”

Ömer mecmuadan başını kaldırarak: “Karii2£ mektubu mu okuyorsun?” dedi. ”Yanlış mı söylüyorum?”

“Hayır... Fakat şunu da ilave et ki, dostumuz İsmet Şerifin yere çaldığı düşmanların başında kendisi geliyor. Bir ay evvel söylediğinin bir ay sonra daima ve daha kuvvetle aksini iddia ettiğine göre ilk öldürdüğü hasım gene İsmet Şeriftir. Değil mi emin Kâmil?”

Demin Türk lisanının manasızlık kabiliyetinden bahseden ve her meselede İsmet Şerifle münakaşa halinde olduğu görülen büyük şair:

“Tabii, tabii” dedi.

İsmet Şerif, küçüklükte aldığı bir yara neticesinde sol omzuna doğru biraz eğrilmiş olan başını doğrultmaya çalışarak:

“Hayatın bir değişmeler silsilesi ve her değişmenin bir tekâmül olduğunu anlamayanlar yobaz kafalı insanlardır” dedi ve başka cevaba lüzum görmeyerek boynundaki yara yerini kurcaladı.

Balkan Harbi'nde babasıyla beraber Edirne'de bulunurlarken serseri bir mermi parçasının boynunda açtığı bu oldukça büyük yara İsmet Şerifin hayatının en mühim hadisesiydi. Bu onun, en büyük romanına mevzu olmakla kalmamış, bölüğüyle Edire'den bir çıkış hareketi yaparken kahramanca şehit olduğunu söylediği babasıyla beraber karakterinin ve kafasının teşekkülünde en mühim rolü oynamıştı.

Şimdi büyük gazetelerden birine haftada bir defa yazdığı makalelerle memleket içinde ve dışındaki bütün siyasi, iktisadi ve edebi meselelere temas ediyor ve her yazısını, akıllıca bir mantık silsilesini takip eden keskin bir hüküm ve çare ile bitiriyordu.

Bu büyük muharrir ve mütefekkirle'2. çok kere beraber gezen, beraber içen ve beraber düşünen, fakat aynı zamanda arkadaşının her fikrine, her sözüne itiraz etmeyi kendisine vazife addeden şair emin Kâmil iş güç sahibi olmayan bir mirasyediydi. Ömrünün büyük bir kısmını babasının Yeşilköy civarındaki çiftliğinde oturup avlanmak, köpek beslemek ve senede birkaç derin manalı şiir yazarak edebiyat meraklılarını mesut etmekle geçiriyordu.

Başka işi olmadığı için son senelerde Budizme merak sardırmış, saçlarını kökünden kestirip çiftlikte yalınayak dolaşarak Nirvana'ya varmak istemiş, sonra bundan vazgeçerek birkaç aydan beri Çinli Lao Tse'nin hayranı olmuştu. Elinde Çin felsefesine dair Fransızca kitaplarla dolaşıyor, hayatı ve insanları bunlara göre izah etmeye çalışıyordu. Zeki ve duygulu tarafı olduğu halde arkadaşları arasında pek ciddiye alınmamasından müteessirdi ve bunun acısını etrafını mağrur bir istihfaf ile: süzerek çıkarmaya çalışıyordu.

Nihat'la Ömer bir zamanlar bir gençlik mecmuası çıkarmışlar ve bu iki üstattan başmakale ve şiir istemek suretiyle onları tanımışlardı. Mecmua çoktan battığı ve yerine gene süratle batan yenileri çıktığı halde bu ahbaplık devam ediyordu; Ömer böyle şeylerle artık meşgul olmadığı halde Nihat'ın hâlâ birtakım mecmualarla alakası vardı. İsmet Şerif'in yazı yazdığı gazetelerde ara sıra “Gençlik hareketleri” diye makaleler neşreder ve ne kastettiği pek kolay anlaşılmayan ve açıkça söylemediği bir düşmana çatıyormuş hissini veren yazıları bazı gençler tarafından hararetle münakaşa edilirdi.

İsmet Şerif'le emin Kâmil'in yanında gelen gençler ise, tahsillerini yarıda bırakıp gazeteciliğe sülük etmişlerdi.*: Türkçeleri düzgün olmadığı ve hemen hemen hiçbir şey bilmedikleri için muhabirlikten ileri geçemiyorlardı. Üstatların meclisinde ses çıkarmadan otururlar ve onların hiç arkasını kesmeden savurdukları nüktelere hayran hayran gülmekle vakit geçirirlerdi.

İsmet Şerif, birdenbire yerinden fırlayarak emreder gibi: “Hadi gidelim!..” dedi.

Onun sık sık görülen bu mütehakkimi>: hali ile mazlum bir şekilde sol omzuna doğru yatan boynu hazin bir tezat teşkil ediyordu. Hep beraber yerlerinden kalktılar. Ömer içtiği çayın parasını teneke masanın üstüne bıraktı. Nihat da kendi parasını verdi. Diğerleri küçük bir münakaşadan sonra oraya yakın bir yerde, Koska taraflarında son zamanlarda keşfettikleri bir meyhaneye gidilmesini kararlaştırmışlardı. Hep beraber yürüdüler.

Dışarıdan bakılınca meyhaneden ziyade kalaycı dükkânını andıran bu basık tavanlı yerde, tıraşları uzamış birkaç yaşlı akşamcı ile iki üç esnaftan

ve tezgâhın yanında bir iskemleye oturarak udunu yanına dayayan siyah gözlüklü bir çalgıcı ile, ayağına çorapsız potinler giymiş on on iki yaşlarında bir çocuktan başka kimseler yoktu. Bunlar bir müddet çaldıktan sonra istirahat edere benziyorlardı. Uzun ve sarı yüzlü çocuk Ömer'in hemen gözüne çarptı. Halinde henüz atamadığı bir masumluk ile henüz tamamıyla benimseyemediği bir pişmanlık ve hilekârlık birbirine karışıyordu. Büyük kahverengi gözlerini etrafında gezdirirken, hasta ve merhamete muhtaç bir tavır almaya gayret ediyor, fakat ara sıra kendini unutarak endişeli gözlerle yanındaki udiye bakınca, yahut meyhaneci Ermeni'nin müşterilere taşıdığı türlü mezelere gözü takılıp hasretle içini çekince sahiden zavallı ve yürek parçalayıcı bir hal alıyordu.

Hep birden küçük bir masanın etrafına sıkıştılar. Meyhaneci hemen tepsi içinde bir karafa rakıyla beraber küçük börekler, fasulye piyazları, izmarit tavaları getirdi. Tekrar başlayan sazın gürültüsü arasında konuşmaya koyuldular. Şair emin Kâmil şarkı söyleyen oğlan üzerinde felsefe yapıyor, İsmet Şerif milli yaralarımızı bir makale edasıyla şerhe*?“* çalışıyor, gazeteci delikanlılar hürmetle susmakta devam ediyorlardı.

Bir aralık Nihat oradakilere Ömer'in bu sabah yaptıklarını anlatmaya başladı. Ömer canı sıkılmış bir eda ile tekrar mahut mecmuasını cebinden çıkardı, okumaya koyuldu. Nihat'ın hikâyesi masadakileri kahkaha ile güldürmeye başlamıştı ki, Ömer birdenbire, gözleri parlayarak, elindeki mecmuayı masaya vurdu.

“Bakınız... Bakınız!” dedi. “Burada bir şiir var... Beni deli eden şeyleri ne kadar açık söylüyor. Siz beni anlamıyorsunuz... Eminim ki bunu yazan beni anlayacaktır...” Mecmuayı tekrar masadan alarak okumaya başladı. Bu, tanınmış şairlerden birinin “Şeytan” adlı bir şiiri idi.

Ömer sesi titreyerek ve bütün içini dökmek isteyen bir adam gibi ikide birde karşısındakilerin gözüne bakarak okudu. Şiirde gölgesiyle bizi kovalayan, arkamızdan fısıldayan, buz gibi elleri ensemizde dolaşan ve bizi hiçbir yere kaçırmayıp sımsıkı yakalayan bir şeytandan, bizi sıska bir çocuk gibi karşısında ürpertip titreten bir kuvvetten bahsediliyordu. Ömer şiiri bitirdiği zaman alnı ter içindeydi.

“Bakın şu satırlara!..” diyerek şiirin ortasından birkaç mısraı tekrar okudu:

“Onu ben çocukluğumdan, ilk rüyalardan tanırım. Yalnız yürüdüğüm zaman Odur arkamdaki adım. Onun korkusu, içimde ürkek bir dünya yaratan...”

Ömer haykırır gibi tekrarladı:

“Evet, evet onun korkusu... İçimde bu ürkek dünyayı yaratan onun korkusu... Ben bu değilim... Ben başka bir şeyler olacağım... Yalnız bu korku olmasa... Hiçbir şeyi bana tam ve iyi yaptırmayacağına emin olduğum bu şeytandan korkmasam...”

Emin Kâmil başını sallayıp gözlerini sinirli sinirli kırpıştırarak:

“Neden kızıyorsun? Neden şikâyet ediyorsun?” dedi. “içinde şeytan dediğin o şeyin en kıymetli tarafın olmadığını nereden biliyorsun? Sizin gibi beş hissinden başka duygu vasıtası olmayanlar bu daimi korkudan kurtulamazlar. Asıl sebep ve illetlere'2: varabilseniz göreceksiniz ki en zayıf tarafımız dışımızdadır. Gözümüzü kör eden yedi renktir, kulağımızı sağır eden sesler, ağzımızı paslandıran yediklerimiz, kalbimizi önce coşturup sonra durduran sonsuz koşmalarımızdır. Yüksek insan dışına değil, içine kıymet verendir.”

Nihat kendini tutamayarak:

“Dışınızı da pek ihmal edere benzemiyorsunuz üstat... Laotse'nin bütün hikmetlerine rağmen tatlı tuzlu bir ömür sürüyorsunuz!”

Emin Kâmil cevap vermek üzereydi. Fakat İsmet Şerif daha evvel davrandı, Ömer'e dönerek:

“Fevkalade bir şey değil... Bu şeytan hepimizde vardır. Bizim sanatkâr tarafımız onun çocuğudur. Bizi gündelik hayatın dışına çıkaran, bize insanlığımızı, makine olmadığımızı idrak ettiren odur. Emin Kâmil'in

söyledikleri saçma... İç başka dış başka olmaz. Bunlar bir fikrin iki görünüşünden başka bir şey değildir...”

Ömer başka şeylere dalmıştı ve dinlemiyordu. Nihat kadehini ağzına götürerek:

“Mamafih emin Kâmil?'den pek ayrılan tarafınız yok!” dedi. “Bilhassa işi derhal ciddiye alıp felsefesini yapmak hususunda müştereksiniz... Hâlâ bizim Ömer'i öğrenemediniz. Küçük bir şey onu muazzam heyecanlara götürebilir. Küçük bir yaprağın arkasında bir dünya gördüğünü zanneder de koca dünyayı görmeden yaşar, içinde bir türlü aslını öğrenemediği bir kâinat bulunduğuna kanidir.” Sonra Ömer'e dönerek ilave etti:

“Hayata, realiteye, menfaatlerine döndüğün zaman içinde ne şeytan kalacak ne peygamber... Vücudunun ve ruhunun ne kadar basit bir makine olduğunu öğren, istediklerini tayin et ve bunlara doğru azimle ilerlemeye başla... göreceksin!”

Ömer başını salladı:

“Hiçbirinizi anlamıyorum. Verecek cevap da bulamıyorum. Fakat yanılmadığıma eminim: Bizi istemediklerimizi yapmaya çeken bir kuvvet var, bu muhakkak. Bizim daha başka, daha iyi olmamız lazım... Bu da muhakkak... Bunu nasıl birleştirmeli, bunu bilmiyorum...”

Nihat güldü: “Ömrünün sonuna kadar da öğrenemeyeceksin...”

Meyhane boşalmıştı. Üçüncü kadehten sonra eğri başı sallanmaya başlayan İsmet Şerif”le sinirli hareketleri daha çoğalan emin Kâmil hararetli bir münakaşaya dalmışlardı. Birbirlerinin sözünü ret mi, kabul mü ettikleri belli değildi. Her ikisi de büyük manalı kelimeler, girift cümleler kullanıyorlar, sözlerinin muayyen yerlerinde durarak yaptıkları tesiri kontrol ediyorlar, bazan da aynı zamanda söze başlayarak birbirlerini dinlemeden söyleniyorlardı. Ömer münakaşanın neye dair olduğunu anlamak istedi, kulağına gelen, idrak, tefekkür, kıstas, sistem, şuur gibi yüksek tabakadan kelimelere, kalıbımı basarım... fikir çığırtkanları, politika tellalı... mefkure bezirganı gibi münevver argosu numunelerinin karıştığını

fark etti. “Yarabbi... Bu adamlar ne kadar kendilerini tekrarlıyorlar” diye mırıldandı. Nihat:

“Ne dedin?” diye sordu.

Kafasından geçen her şeyi arkadaşına açmaya alışmış olan Ömer bu sefer ilk defa olarak düşündüklerini ona söylemeyi lüzumsuz buldu ve başını sallayarak:

“Hiç... Farkında değilim!” dedi.

Karşılarındaki altı köşeli tahta duvar saati on biri gösteriyordu. Ömer şapkasını yakalayarak:

“Ben şimdi geliyorum!” dedi ve sokağa fırladı. Hızlı adımlarla Laleli'ye kadar geldi, burada sağa dönerek yangın yerleri ve tek tük evlerin arasından geçen bozuk bir sokaktan Şehzadebaşı'na doğru yürüdü..

Meyhanede kalan Nihat, yanındaki gazeteciye telaşla sordu: “Yahu, bu akşamki masraf senden değil miydi?”

Öteki ağırlaşan gözkapaklarını ve başını kaldırmaya uğraşarak evet makamında başını salladı. Nihat derin bir nefes aldıktan sonra:

“Bizim deli oğlan ne diye kaçtı öyleyse?” diye mırıldandı.$kitap$, 1014) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 6, $kitap$7. Bölüm$kitap$, $kitap$Emine teyzelerin kapısını çaldığı zaman saat gece yarısına yaklaşmış bulunuyordu. Evin sokak üstündeki odalarının hepsi karanlıktı. Yalnız kapının üstündeki camekândan hafif bir ışık vuruyordu. “Herhalde sofada oturanlar var!” dedi.

Belki bir seneden beri uğramadığı bu akrabalarını böyle münasebetsiz bir saatte yoklamak kendisine pek garip gelmiyordu. Eskiden beri, hatta lisede okuduğu zamanlarda bile, mektebe dönemeyecek kadar geç kalınca buraya gelir, emektar hizmetçi Fatma'nın boş odalardan birine serdiği yatakta çocukluğunu hatırlatan rahat bir uyku uyur ve sabahleyin de ekseriya kimseye görünmeden çıkardı.

Bu sefer buraya gelmek kararını ani olarak vermişti. Meyhanede konuşulanlar ona anlatılamayacak kadar boş ve soğuk görünüyordu. Bu âlemden tamamıyla ayrı, daha olduğu gibi, daha toprağa yakın bir muhite gitmek arzusunu duydu. Teyzesinin sonradan görme evinin aradığı yer olmadığını biliyordu. Fakat onu buraya asıl çeken sebebi kendine bile itiraf etmek istemiyordu.

Kapıyı her zamanki gibi Fatma açtı. Otuz seneden beri bu evin kahrını çeken ihtiyar kız mutfak kokan elbiseleri, dajma gülümseyen gözleri ile karşısındaydı. Ömer'i görünce duyduğu samimi sevinç her halinden belli oluyordu.

“Buyur bakalım küçükbey... Daha yatmadılar...” dedi. Sonra “Sorma... Bu akşam vaziyet fena... Ama kendileri anlatsınlar, buyur!” diye yol açtı.

Ömer birkaç ayak merdiveni çıkınca muşamba döşeli sofada Galip amcayı ve Emine teyzeyi buldu. Galip efendi uyukladığı yerden doğrularak misafiri güler yüzle karşılamaya gayret ediyor, Emine teyze ise başındaki beyaz çatkısı ve kızarmış gözleriyle:

“Gel bakalım, gel Ömerciğim... sorma başımıza gelenleri!” diye sızlanıyordu.

Ömer derhal meseleyi anladı: “Söylediniz mi?” dedi.

“Söyledik... Söyledik... Zaten biz söylemesek de o anlamaya başlamıştı. Bu akşam boynuma sarıldı. Ben koskoca kızım, ne diye saklarsınız? dedi. Beni böyle şüphede bırakmak daha çok üzüyor, Allah aşkına ne varsa söyleyin, dedi. Ant verdi. Ben de ağzımdan kaçırdım. Kendimi zapt ederim diyen kızı bir göreydin! Yürekler acısı! Bağıra bağıra minderlere serildi. Sonra bir tesellimizi bile dinlemeden kaçtı, yukarıya odasına gitti, kapıyı arkasından kilitledi. Elektriği söndürdü. Biraz sonra da sesi kesildi.”

Ömer telaşla sordu: “Yanına gidip bakmadınız mı?”

“Bakmaz olur muyuz... Ama dedim ya, kapıyı kilitledi. Haydi bende bir telaş. Acaba canına mı kıyacak diye ödüm koptu. Kapıyı yumrukladım. Teyzeciğim, beni rahat bırakın, azıcık başım dinlensin, uyuyayım! diye cevap verdi. Ne bileyim ben, acayip bir kız. İnsan böyle dertli zamanında dert ortağı arar, halbuki o kaçacak yer arıyor.”

Elini tekrar yaşaran gözlerinde gezdirdi:

“Benim de sinirlerim ayaklandı. O zamandan beri başım çatlıyor. Ne de olsa baba ölümü... Ama elden ne gelir...”

Galip efendi: “Merhumun vaziyeti de bir hayli kötü idi...” diye mırıldandı.

Emine teyze ona, böyle yaslı zamanlarda bile “vaziyet” düşündüğü için kızdığını anlatan bir bakış fırlattı.

Ömer bu anda zavallı kıza sahiden acıdığını hissetti. Dört sene evvel ölen kendi babasını hatırladı. İstanbul?da leyli mekteplerde geçen ömrü, babasını adamakıllı tanımasına mâni olmuştu. Ona aydan aya para yollayan ve tatillerde evine gidilen biri nazarıyla bakmaya alıştığı halde ölüm haberi kendisini adamakıllı sarsmıştı, insan oturduğu odanın duvarlarından biri yok oluvermiş gibi bir noksanlık, bir çıplaklık duyuyor, bir gün evveline

kadar kolumuz, bacağımız gibi pek tabii surette mevcut olan bir şeyin birdenbire hiç olmasına inanmak istemiyordu. Ömer düşünceli bir tavırla:

“Bari tahsili yarım kalmasa!” dedi. Galip amca derhal uykusundan fırlayarak cevap verdi: “Bakalım vaziyetleri müsait olacak mı!”

Emine teyze biraz evvelki bakışını tekrarladı ve kocasının eski hovardalığının ve bir eşrafa yakışan eli açıklığının zamanın tesiriyle nasıl silinip yerini manasız bir hasisliğe bıraktığını bir daha düşündü. Emine hanım olmasa eve gelen misafirlere, hemşerilere bir lokma yemek bile çıkarılmayacaktı. Fakat o bütün kuvvet, bütün iradesiyle bu korkunç anı biraz daha geri itiyor, “Ben kan tükürürüm de kızılcık yedim derim. Misafire ikramda kusurum olacağına evcek oruç tutarız daha iyi!” diyordu. Mamafih henüz evcek oruç tutulduğu da yoktu.

İçliği rakılar Ömer'e garip bir ağırlık vermişti. Birkaç defa esnedi. Bir kenarda diz üstü oturan Fatma yerinden fırladı:

“Yukarıda yatağınız hazır küçükbey!..” Ömer gerinmeye çalışarak:

“Gideyim öyleyse!” dedi ve kalktı. Emine teyze sitemli bir eda ile:

“Sakın gene bize görünmeden gitme... Bu sefer darılırım!.. Allah rahatlık versin!” dedi.

Ömer tahta ve gıcırtılı merdiveni çıkarak sokak üstündeki küçük odaya girdi. Yere serilen büyük bir yatak odanın ortasını kaplıyordu. Elektriği açmak için düğmeyi aradı, sonra vazgeçti. Tam pencerenin önünde yanan sokak lambası odayı tamamıyla aydınlatıyordu. Kapıya yakın bir iskemleye çöktü. Başı ağrımaya başlamıştı, içinde sebepsiz bir üzüntü vardı. Gözlerini etrafta gezdirdi.

Eskiden tanıdığı bu odada hemen hemen hiçbir şey değişmemişti. Yayları çökmüş bir kanepe ile gıcırdayan dört iskemleden ibaret ucuz, fakat aşırı derecede fantezi oda takımı eski yerini muhafaza ediyordu. Yerde aynı eski,

fakat güzel Uşak halısı, pencerenin yanındaki sedirde aynı patiska örtüler ve ot yastıklar, duvarda aynı “besmele” levhası ve bir köşede küçük bir masanın üzerinde aynı portatif gramofonla yırtık kılıflı plaklar duruyordu.

Ömer bu karmakarışık eşya içinde daha çok sıkıldı. Sonra kederine rağmen gözlerinin sürmesini ve yanaklarının allığını unutmayan teyzesiyle şimdi herhalde odasında gamsız bir uyku uyuyan şişman teyzezadesini, Semiha'yı düşündü; ve onların buraya ne kadar uyduklarına şaştı. Onlar da bu oda gibi, bütün evleri gibi henüz nereye ait olduklarını bulamamışlardı. Onların içinde de besmele levhasıyla Sonya plağı yan yana duruyordu.

Oturduğu iskemleden kalkarak pencereye gitti, camı açtı. Serin bir bahar gecesiydi. İçeri giren soğuk havanın başındaki ağrıya faydası olacağını ümit etti. Şehrin ışıklarının kızarttığı gökyüzünde tek tük bulutlar koşuşuyor, birkaç sokak öteden tramvay tekerleklerinin gıcırtısı geliyordu. Gözlerini karşıya çevirince senelerden beri orada duran ve büyük bir konak bahçesini çeviren yüksek duvarların hiç değişmeden aynı yerde yükseldiklerini gördü ve hayret etti. Hayatında her şey o kadar çabuk değişiyordu ki, aradan bir müddet geçtikten sonra gene aynı halde kaldığını gördüğü eşya onu şaşırtıyor ve üzüyordu. Başının içindeki düşünceler tıpkı şu gökyüzündeki seyrek bulutlar gibi daimi bir hareket halinde, şekilsiz ve elle tutulamayacak kadar dağınıktı. Fakat yavaş yavaş daha çok derlenip toplandılar, birtakım hatıralar, istekler, ihtiraslar, ümitler halinde birbirini kovalamaya devam ettiler.

Bu sırada kendi kendine bir şeyler söylendiğini fark etti, bütün gayretine rağmen ne söylediğini hatırlayamadı. Kafasında onun iradesine tabi olmayan bir merkez işliyor ve o dikkatini buraya çevirmek isteyince derhal sisler içinde kayboluyordu. Başını pencerenin tahtasına dayadı. Gözleri yarı kapalıydı. Karşı konağın bahçesindeki birkaç ağacın duvarı aşan dalları bir bacadan fışkıran duman gibi yumuşak hareketlerle gecenin içinde sallanıyordu. Bir an için tramvay gürültülerinden, elektrik ışığından ve geceden uzaklaşıp yeşil ve aydınlık bir yere doğru sürüklendiğini hissetti. Kavak fidanları arasında ve dar bir yolda gidiyor, sağ tarafında bir adım genişliğindeki bir arktan köpüklü sular akıyordu. Sol tarafında aşağıya doğru uzanan hafif bir sırt ve bunun üzerinde, etrafı böğürtlen ve yabangülü çitleriyle sarılmış bağlar vardı. Çömelmiş insanlar gibi duran kütükleri

ve üzerlerinde kırmızı meyveleriyle kiraz fidanlarını gayet iyi görüyordu. Bir müddet sonra yol kısa bir yokuşa geldi. Şimdi iki tarafındaki ağaçlar ve çalılar etrafı göstermeyecek kadar sıklaşmış ve yükselmişti. Yokuşun sonunda genişçe bir meydan vardı. İri ceviz ve karaağaçlar gökyüzünü tamamen kapatıyor ve yaprakların arasından sızan ışıklar meydanın bir kenarındaki küçük bir havuzu daima değişen bir mozaikle süslüyordu. Geldiği yolun kenarından akan su demek buradan çıkıyordu. O tarafa yürüdü. Havuz yosunlu ve sarmaşıklı kayaların altında kayboluyordu. Etrafta yaprakların hışırtısından ve havuzun dibinden, kumlar arasından çıkan su habbeciklerinin tatlı şıpırtısından başka bir ses yoktu...

Bir tramvay tekerleğinin acı feryadı onu sıçrattı. Bir anda müthiş bir merak ile yanmaya başladı: Bu manzarayı, bu yeşil yolu ve kayaların içinden fırlayıp tabii bir havuz vücuda getiren suyu nerede görmüştü? Bütün hafızasını topladı. Çocukluğundan beri gezdiği yerleri, kafasında yer eden güzel manzaraları gözünün önüne getirmeye uğraştı. Burasını bir türlü hatırlayamıyordu. Neredeydi? Dursun bey ormanlarından Kazdağ çamlıklarına ve pınarlarına kadar her yeri araştırdı. Arabayla ve yayan gezdiği yerleri düşündü. Bu ağaçlı yolda yalnız mıydı, yanında başkaları da var mıydı? Bunu da hatırlamıyordu. Kafasını çatlatırcasına işletti. Gözünün önünde bu kadar teferruatla canlanan yerler bir hayal değildi. Buraları muhakkak gördüğünü biliyordu. Ama ne zaman?.. Acaba rüyalarımdan birinde mi gördüm, dedi. Hayır, bu rüya filan değildi. O yoldan geçmiş, kiraz ağaçlarını ve bağ kütüklerini gözleriyle görmüştü... İçinde orayı tekrar görmek için müthiş bir arzu uyanıyor, fakat neresi olduğunu hatırlamayarak çaresizlik içinde kıvranıyordu.

Bu muvaffakiyetsizlik canını sıkmıştı. Gözlerini tekrar odaya çevirdi. Bu hal çok kere başına geliyordu: Bir kitap okurken oradaki birkaç satırı tanır gibi oluyor, fakat nerede, nasıl öğrendiğini hatırlayamıyordu. Yahut birisine bir şey söylerken kafasının içindeki bir yer ona bu mükâlemeyi'—: aynı şahıslar ve aynı kelimelerle bir başka zaman gene yapmış olduğunu fısıldıyor ve Ömer sözlerini unutarak bunu araştırmaya başlıyordu. Birkaç kere bunları rüyalarında gördüğünü zannetmek istedi. Belki garip bir kuvvet ona bazı hadiselerin daha evvelden rüyasını gösteriyordu. Sonra bu düşünceyi gülünç buldu. Fakat birtakım hadiselerin, hayatında ilk defa yaptığı bazı işlerin ve söylediği veya duyduğu bazı sözlerin ona yabancı

olmadığı da muhakkaktı. Bunları tayin edemediği bir zamanda, fakat herhalde yaptığını, gördüğünü veya duyduğunu biliyordu.

Başını yorgun bir halde patiska örtülü ot yastığa dayadı. Evin içi sessizdi. Gözlerini kapayarak hayalinde bütün odaları dolaştı.

Fatma herhalde aşağıdaki muşamba döşeli sofaya yatağını sermiş ve o hafif uykusuna dalmıştı. Topukları çatlamış ayaklarından biri yorganın kenarından dışarı çıkmıştı. İş görmekten büyüyen ellerini, kimse dokunmadan küçülen ve pörsüyen memelerinin üstünde kavuşturmuştu. Siyah saçları kirli yemenisinden fırlayarak yastığa dağılıyordu. Göğsü sükünetle inip kalkıyor ve düşünmeyi unutan kafası belki de, yedi yaşından beri görmediği anasıyla babasına ait rüyalarla meşgul olarak, işleme kabiliyetini büsbütün kaybetmemeye çalışıyordu.

Alt katta bahçe üstündeki odada uyuyan Emine teyze ile Galip amcanın yatışlarını tasavvur etmek pek hoş değildi. İki kocaman yağ kütlesi halinde somyayı çökerten vücutlar birbirine arkasını dönmüştü. Galip amcanın beyaz ve önü işlemeli entarisi beline toplanmış ve sedef düğmeli pazen donunun bir parçası dizine kadar sıyrılmıştı. Emine teyze gerdanının kıvrımları arasında beliren hafif ter damlacıkları ve gözlerinin kenarından taşan sürme ve çapaklarla uyuyordu. Her ikisi de üzüntülü rüyalar görüyordu. Galip amcanın horultusu, karısının dudaklarından mı, burnundan mı çıktığı belli olmayan bir ıslığa karışıyordu.

Yukarıda, gene bahçe üstünde bir odada şişman, fakat genç vücuduyla Semiha yatıyordu. Kumral ve düz saçlarını işlemeli yastığa sermiş, bir elini yanağının altına, ötekini göğsüne koymuştu. Beyaz ve tombul bacakları, gerilmiş ve birbirinden ayrılmış olarak patiska çarşaflara sarılıyordu. Endişesiz kafasından belki otomobilli kocalar, ipekli elbiseler, bir yerde saç kıvırtmak rüyaları geçiyordu.

Ömer'in yanı başındaki odada ise...

Ömer evin bütün odalarına hayalen yaptığı bu gezintinin sırf buraya varmak için olduğunu kendisine itiraf etmek istememişti. Fakat şimdi anlıyordu ki, meyhaneden kalkıp gece yarısı buraya gelişinin sebebi de budur. Sabahleyin vapurda, kızı ilk defa gördüğü zaman hissettiği şeyler kafasından bir kere daha geçti.

“Aptal Nihat... Beni neredeyse olduğumdan başka türlü yapacak!..” diye söylendi. O zamana kadar aklından ve kalbinden geçen her şeyi olduğu gibi ortaya dökmekten bir nevi gurur ve zevk duymaya kendini alıştırmıştı. Bu, ona nefsine olan itimadının bir ifadesi gibi geliyordu.

Bu sefer de başka türlü hareket etmek için hiçbir sebep olmadığını düşündü. “İsmi neydi? Macide, evet, Macide!” dedi. “Pek de güzel bir isim değil. Herhalde babası bir memur çocuğunda duydu ve kızına bu adı verdi. Ne olursa olsun, ismine rağmen yarın onu görürsem kendisine deli gibi âşık olduğumu söylerim...”

Macide'yi hayalinde canlandırmaya çalıştı. Yüzünü bir türlü tamamıyla bulamıyordu. Yalnız tramvaya binmek için yanından ayrıldıkları zaman nasıl tatlı bir yürüyüşle ve bir kere bile arkasına bakmadan uzaklaştığını ve bir de siyah, kıvırcık saçlarıyla ince omuzlarının arasında ancak iki parmak kadar görünen harikulade güzel boynunu hatırladı. Gözleri ne renkteydi? Göze çarpan bir teni ve çenesi olduğu muhakkaktı, fakat ağzının ve dişlerinin şekli nasıldı?

“Nasıl olursa olsun!.. Bir benzerini bütün hayatımda görmediğim bir mahluk. Yarın... Yarın...”

Kendisi böyle hodbin tasavvurlarla uğraşırken zavallı kızın kim bilir ne halde olduğu aklına gelince utandı. Belki soyunmuş ve yatağına uzanmıştı. Belki de elbiseleri ile odanın bir köşesine büzülmüş oturuyordu. Fakat herhalde uyanıktı. Belki şu anda gözleri gökyüzünde koşan aynı buluta dikilmişti. Genç kız göğsünün içinde kalbi kim bilir nasıl burkularak atıyordu.

Ruhları insana yabancılardan daha uzak olan böyle akrabaların evinde on sekiz yaşında bir kızın gece yarısı karanlık bir odada yapayalnız uyanık durması ve iki saat evvel öğrendiği acıklı hakikatle mücadeleye çalışması hazin bir şeydi. Ömer böyle zamanlarda insanın nasıl aptallaşarak etrafında dert dökecek birini aradığını biliyordu.

“Yarın onu teselli etmeye çalışırım!” dedi. Fakat bu anda ne kadar bayağılaştığını görünce yüzünü buruşturdu.

Ona nasıl içini açacağına, onun nasıl tatlı ve muvafık cevaplar vereceğine dair hayaller kurmak isteyen kafasıyla mücadele etmeye başladı. Bu ana kadar olan tecrübeleri, hayalinde yaşattığı hadiselerin asla vaki olmadığını ona öğretmişti. Bunun sebebini emellerinin genişliğinde ve imkânsızlığında değil, talihin düşmanca oyununda buluyordu. Onun için bu sefer hiçbir şey düşünmemek istedi. Kızın kendisine nasıl müsait davranacağını tasavvur ederse yarın muhakkak aksiyle karşılaşacağına emindi. Halbuki bu sefer, her zamankinin zıddına olarak hayallerine değil, hakikate, kızın yarın sahiden alacağı vaziyete ehemmiyet veriyordu. Bunun müspet olmasını temin için şimdi menfi şeyler düşünmek gibi bir hileye sapmak istedi. Fakat saatlerden beri dört tarafa koşmaktan yorulan ve rakının tesirini henüz muhafaza eden dimağı yavaş yavaş sislendi ve Ömer açık pencerenin önünde, başı ot yastıklarda uyuyakaldı.$kitap$, 820) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 7, $kitap$8. Bölüm$kitap$, $kitap$Daha ortalık aydınlanmadan uyandı. Karşı konağın bahçesindeki ağaçların arkasında hafif bir beyazlık başlamıştı. Vücudunu hareket ettirdi. Biraz boynu ağrıyordu. O da yastıkta rahatsız yatmaktandı. Gecenin serinliği genç adalelerine tesir edememişti. Yalnız yüzünde ve ellerinde hoş olmayan bir yaşlık vardı. Cildinin uyku esnasında çıkardığı ifrazdan'> mı, yoksa havanın rutubetinden mi geldiğini bilmediği bu ıslak tabakayı mendiliyle sildi. Aynı mendille uzun uzun gözlüğünü de temizledi. Herkes uykuda iken musluğa gidip gürültü yapmak istemiyordu. Oturduğu yerden ayrılmak da hoş bir şey değildi. Karşı bahçede cinsini anlayamadığı bir sürü kuş cıvıldayıp duruyordu. Yapraklan henüz minimini olan ağaçlar tatlı bir rüzgârın tesiriyle kımıldanıyorlar ve duyulur duyulmaz bir ses çıkarıyorlardı. Gökteki yıldızların teker teker söndüğünü görmek fevkalade güzel bir şeydi. Kirli ve yosunlu kiremitlerin gitgide artan bir ışık altında nasıl canlanıp hareket eder gibi olduklarını, ağaçlardan ve çatılardan yükselen tül gibi bir buğunun nasıl bu aydınlığın içinde eriyip kaybolduğunu görmek insana cesaret veriyordu. Ömer:

“İlkbahar gibi bir mevsimi olan bu dünya, üzerinde yaşanmaya değer... Ne olursa olsun...” diye mırıldandı.

Yavaş yavaş sokaklarda hareket başladı. İlk tramvayların o feci gıcırtıları dalga dalga etrafa yayıldı. Birkaç evin bahçesinden takunya ve tulumba sesleri geliyordu. Sokağın biraz ilerisindeki hâlâ kafesli evlerden birinin camı gürültüyle yukarı sürüldü. Bir otomobil, homurdanarak geçti ve tramvay caddesine çıktı...

Ömer yalnız bu akrabalarının, yalnız onların evinin değil, bu şehrin de yamalı bir şey olduğunu düşündü. Tabiatla teknik, yüz sene öncesiyle bugün burun buruna gidiyordu. Güzelle yapmacık, lüzumlu ile özenti birbirine sürtünerek yaşamaktaydı.

Bu arada alt kat sofasında ayak tıpırtıları oldu. Herhalde Fatma kalkmış, kahvaltı sofrası hazırlıyordu. Ömer aynanın önüne giderek boyunbağını ve

saçlarını düzeltti. Biraz daha bekledikten sonra muslukta yüzünü ıslatmak ve kana kana bir su içmek istiyordu.

Yanındaki odada sesler duyuldu. Kapı açıldı. Ömer derhal yerinden fırladı. Hiçbir şey düşünmeden süratle sofaya çıktı. Macide elinde havlusu ile apteshane aralığındaki musluğa girmişti. Yarı aralık duran kapıdan beyaz geceliği ve dağınık saçları görünüyordu. Ömer derhal:

“Demek soyunmuş ve yatmış!” dedi. Sanki elbiseyle sabahlamak matem icabı imiş gibi bunu biraz garip buldu.

Macide yüzünü yıkamış, kurulayarak çıkıyordu. Ömer şaşkınlıkla etrafına bakındı ve kendi kapısının yanındaki iskemlenin arkalığına bırakılmış olan küçük ve pembe havluyu alarak elinde kıvırmaya ve sallamaya başladı. Başını kaldıran genç kız evvela tanıyamamış gibi karşısındakini süzdükten sonra gayet lakayt bir tavırla:

“Siz misiniz? Bonjur!” dedi.

Ömer kıvırıp iki kat ettiği havlu ile sağ dizini dövüyordu. Küçük bir çocuk gibi heyecanla:

“Evet, benim... Geç vakit geldim... Siz yatmıştınız.. Yani erken çekilmiştiniz, göremedim... Geçmiş olsun... şey, yani başınız sağ olsun...” dedi.

Macide'nin gitmek için bir hareket yaptığını görerek acele acele konuşuyor, onu bir müddet daha orada tutmak istiyordu. Genç kızın geceyi uykusuz geçirdiği muhakkaktı. Gözleri şiş ve kırmızı, yüzü sapsarı ve düşkündü. Ömer onun yatıp uyuduğunu düşünmekle biraz evvel haksızlık ettiğini gördü. Bir taraftan da karşısındakini baştan aşağı süzüyordu. Uzun ve beyaz bir gecelik giymiş olan Macide, daha uzun boylu ve ince duruyordu. Kırmızı kadife terliği ile entarisinin eteği arasında kalarak görünen dört parmak genişliğindeki ayağı fildişi gibi beyaz, düz ve hareketsizdi. Omuzlarını örten kıvrımlar arasından fırlayarak iki yanına uzanan kolları da hareketsiz ve beyazdı. Havluyu tutan elinin üst tarafında, bileğinden parmaklarına doğru yelpaze şeklinde dağılan ince ve belli belirsiz mavi damarlar vardı. Kesik kıvırcık saçları kulaklarının arkasına atılmıştı ve ıslak tarafları yer yer parlıyordu.

Ömer söyleyecek başka bir şey bulamadı. Kızın gecelik kıyafetiyle, fakat hiç sıkılmadan ve gayri tabii bir telaş göstermeden karşısında duruşu ve cesaretli gözlerle bakışı onu büsbütün şaşırtıyordu. Macide yapmacık bir heyecanla kızarmaya, şurasını, burasını örterek kaçmaya kalksa Ömer belki: “Ne o, küçükhanım...” diye başlayan harcıâlem şakalar yapacak ve yüzsüzleşecekti. Fakat karşısındaki kendisinden daha tabii, yani daha kuvvetliydi.

Ömer bir yutkundu ve: “Evet... çok üzüldüm. Başınız sağ olsun!” dedi. Macide, gene aynı lakayt tavrıyla, fakat hiç nezaketsiz olmayarak: “Teşekkür ederim” dedi ve odasına girdi.

Ömer de kendi odasına girmek için döndü, fakat o zaman dışarı çıkışının ne kadar gülünç olacağı aklına gelerek musluğa gitti, gözlüğünü bir eline aldı; öteki eliyle yüzünü biraz ıslattı ve avcunda bir tura gibi bükülmüş duran havluya kuruladı. Ağzı büsbütün kuruduğu halde su içmeyi unutmuştu. Odasında bir müddet ayakta kaldı. İçinde her şeyi daha fena yaptığına, genç kızın karşısında gülünç ve zavallı bir hal aldığına inanan bir taraf vardı.

“Tuu Allah belasını versin. Ne kadar salaklaştım. Galiba kıza da yiyecek gibi baktım. Belli etmedi ama, muhakkak fena halde içerlemiştir. Ben kız olsam benim tipimde erkeklerden istikrah ederdimi—” diye söylendi.

Gidip sedire oturamıyor, küçük odada aşağı yukarı dolaşmak istese, bununla telaşını ispat edeceğini, belki de bitişik odadan duyulacağını düşünüyor, kararsızca ortada dikilip kalıyordu. “Hayat sahiden yaşanmaya değmeyecek kadar küçüklükler ve bayağılıklarla dolu!..” diye mırıldandı. Sonra:

“Adam sen de!” diyerek geriye döndü, dışarı çıktı ve merdivenlerden alt kata, sofaya indi.

Beyaz muşamba örtülü sofra hazırlanmıştı. Fatma ıslak ellerini birer birer yanlarına kurulayarak bahçe tarafından geldi. Bir elindeki emaye kapta iri yeşil zeytin taneleri vardı. Bunu masanın üzerine, gömeçli bal tabağının yanına koydu ve:

“Siz oturun beyim... bizimkiler geç kalkarlar!..” dedi.

Ömer bugün de ev halkını görmeden gideceğini, mamafih onların buna gene darılmayacaklarını düşündü. Yalnız:

“Eniştem gitti mi?” diye sordu. “Hayır... daha kalkmadı!”

Demek Galip efendi de artık işlerin yakasını bırakmıştı. Yağ iskelesindeki dükkâna sabah namazından evvel gitmenin bir faydası olmadığını nihayet o da anlamış ve on altı yaşındaki çırağın namusuna güvenerek sabah uykusu kestirmeyi daha akıl kârı bulmuştu.

Bir iskemle çekip oturdu. Önündeki beyaz cam fincana Fatma çay dolduruyordu. Yukarıdaki odanın kapısı açıldı. Sofada ayak sesleri oldu. Ömer lakayt olmaya çalışan bir sesle:

“Semiha galiba!..” dedi.

“Değildir, değildir... Küçükhanım öğle olmadan kalkmaz... Herhalde Macide hanım olacak. Mektep vaktidir. Dün gitmemişti. Kadıköy'de bir ahbapta idiler. Ama bugün nasıl gidecek?..”

Yukarıda ayak tıpırtıları devam ediyordu. Macide herhalde ayakkabılarını giymekle meşguldü. Fatma, Ömer'in yanma sokularak kulağına fısıldadı:

“O mektep çalgılı, türkülü bir yermiş... Böyle günde gidilir mi?..” Sonra başını sallayarak ilave etti:

“Ama burada kapanıp da ne yapsın?.. Belki hava alır da içi açılır... Pek acıyorum kızcağıza...”

Macide merdivenlerden inmeye başladı. Yeşil kareli ve kiremit renginde spor bir etek ve kahverengi yünden bir kazak giymişti. Başında aynı renkte bir bere vardı. Ömer'in gözleri ona çevrildi. Yüzünü gülümsemeye benzer bir şey buruşturdu. Macide de yüzünde tatlı bir tebessümle geliyordu. Loş sofada gözlerinin kırmızılığı ve yüzünün solgunluğu pek belli olmuyor, sadece biraz süzgün duruyordu.

Ömer onun tebessümünü fevkalade acı buldu. Böyle zamanlarda gülmenin doğru olmadığını düşünerek değil... Macide'nin ne kadar ıstırap içinde olduğunu fark etmemek için kör olmak lazımdı... Fakat bu garip genç kız etrafındakilere kederini bile göstermek istemeyecek kadar kendine güvenen bir mahluktu. Dudaklarındaki oldukça muvaffak tebessüm, ona yaklaşmak isteyenleri itiyor gibiydi. Ömer içinden: “Başıma büyük bir iş sardırmak üzereyim, inşallah sonu iyi olur!..” diye söylendi.

Macide, Ömer'in tam karşısına geçti. Fincanını alarak birkaç yudum içti. Canı hiçbir şey istemiyor, fakat herhangi bir fevkaladelik yapmış olmamak için sıcak çayını bitirmeye çalışıyordu. Bir aralık gözleri Ömer'inkilerle karşılaştı. Kumral saçları beyaz alnına dökülen delikanlının hali ona biraz gülünç, fakat çok samimi geldi. Macide'nin yüzünü de içten gelen sıcak bir hava sardı ve gözkapaklarını hafifçe kapayarak içini çekti.

Bu anda bütün duruşu: “Halimi görüyorsunuz ya!” der gibiydi. Ömer bunu derhal anladı. Karşısındakine sabit gözerle bakarak derin bir nefes aldı. Bir kompartımanda oturan ve birbirinin dilini bilmeyen iki insan gibi yavaş yavaş ve çekingen tebessümlerle anlaşmaya çalışıyorlardı. Ömer birkaç kere ağzını açarak ileri doğru eğildi. Bir şey söyleyecek gibi oldu. Sonra vazgeçti. Macide bunu fark etmemiş görünüyordu. Nihayet her ikisi de aynı zamanda ayağa kalktılar. Ömer Fatma'ya:

“Teyzemle enişteme selam söyle! Bak, bekledim, hâlâ kalkmadılar. Kabahat benden gitti” dedi. Sonra gülümseyerek ilave etti: “Semiha'nın da gözlerinden öperim!”

Şapkasını aldı. Macide de notalarını almış ve açık renk pardösüsünü sırtına geçirmişti. Ömer ehemmiyetsiz bir tavırla sordu:

“Siz de çıkıyor musunuz?” “Evet... görüyorsunuz!” Ömer: “Bu kızın karşısında hokkabazlık yapılmayacak” diye düşündü.

Pişkin metotlar, mektep arkadaşı olan kızları hayran bırakan hoş küstahlıklar, hatta bazan hayasızlığa kadar varan şuh nükteler ölü cisimler halinde kafasında yatıyordu. Buna mukabil, arzuları eskiden duyduklarıyla kıyas edilemeyecek kadar şiddetliydi. Macide'nin, kapıdan çıkarken eline

dokunan parmakları Ömer'i kıpkırmızı etmişti. Uzun ve siyah kirpiklerinin altında o mağrur tebessümü muhafazaya çalışan kederli gözleri delikanlının üstünde dolaştıkça onu büsbütün şaşırtıyor ve manasızca etrafına bakınmaya ve susmaya sevk ediyordu. Ara sıra Ömer'in gözleri de yanındakini süzüyor, onun kahverengi kazağın altında beliren göğsü, önünü iliklemediği pardösüden dışarı fırlamaya çalışırken genç adam dişlerini sıkıyor ve süratle nefes alıyordu.

Tramvay caddesine geldikleri zaman birbirlerine bakıştılar. Ömer hemen sordu:

“Nereye gideceksiniz? Konservatuvara mı? Saat daha sekiz... Benim bir saat daha vaktim var. İsterseniz yürüyelim.”

Macide, evet makamında başını sallayarak yoluna devam etti. Beyazıt'a, oradan Bakırcılar'a doğru geldiler. Her ikisinde de aynı sıkıntı devam ediyordu. Ömer içinden söylenmeye başladı:

“Dut yemiş bülbül gibi dilim tutuldu. Kendimde ilk defa tespit ettiğim bir hal. Mamafih vaziyet de tuhaf. İlk defa tanıştığım ve bir gün evvel babasının ölümünü duymuş matemli bir kıza da hemen ilanı aşk edilmez ya... Ancak teselli verilir... Benim de ömrümde yapmadığım şey. Ne kimse beni teselli etmeli, ne de ben kimseyi... Riyakârlık tesellide son haddini bulur. Bu anda çehrelerin aldığı yalancı teessür ifadesi, o biraz yukarı kalkıp birbirine yaklaşan kaşlar, o hafif hafif ve anlayışlı bir tavırla sallanan baş ve o derinden çıkarılmaya çalışılan matemli ses insanı deli eder. Bu kızın da aynen benim gibi düşündüğüne eminim. Muhakkak böyle şeylerden hoşlanmayacaktır. Hiçbir şey olmamış gibi kalkıp mektebine gidişinden belli... Peki ama, ne halt etmeli? Ağzı süt kokan iki orta mektep talebesi gibi bakışıp süzülmek de pek akıl kârı değil. Bu da bir başka soğukluk... Şimdi elimi uzatıp allahaısmarladık diyerek kaçıversem ne olur?.. Ben bu kadar sıkıntıya gelemem... Fakat neden yapamıyorum?.. Muhakkak beni burada ona bağlayan bir şey var... Yandan görünüşü harikulade... Ne beyaz yüzü var... Biraz sarımtırak... Acaba uykusuzluktan mı, yoksa hep böyle mi? Ben bu kızı muhakkak tanıyorum. Yani ruhunu tanıyorum. Aramızda bir şeyler var... Ah, aptal Nihat!.. Beni bir gün deli edecek... “Sen onu belki çocukken gördün, zihninde bir hatırası kaldı... onu büyütüyorsun” diyordu. Yalan... Bu öyle bir çocukluk hatırası falan değil... Fakat bir kere işi bu hale

soktu. Böyle bir ihtimali ortaya attı. İmkânı yok kendimi kurtaramıyorum. İnsanlar hadiseleri basitleştirmeye, bayağılaştırmaya ne kadar meraklı... Bütün hayallerimi bir aptalca laf berbat ediyor... Nihat'ı zaten bu son günlerde beğenmiyorum. Karanlık işlere girip çıkıyor. Fakat iyi arkadaştır. Benim için ölmeyi bile göze alır... Ama ne malum? Bu da benim zannım, belki de tırmağını bile kesmez. Mamafih, şimdiye kadar olan arkadaşlığımızda fedakârlık yapmak hep ona düşüyordu... Maddi fedakârlık... Bakalım daha ileri gidebilecek mi? Beni eskisi kadar sarmıyor... Bütün etrafındaki herifler de öyle... Yalnız tuhaf bir cazibeleri olduğu da muhakkak. İyi veya kötü, bir sürü dimağların bir şeyler göstermek için hummalı bir makine halinde çalışmaları insanı bağlıyor.”

Gözleri tekrar Macide'ye ilişti. Kız da birtakım düşüncelere dalmıştı. Kaşları çatılmış, gözleri ileri dikilmiş, yüzünün bir hattı bile oynamadan yürüyordu. Sağ kolunun altında tuttuğu birkaç cilt nota arkaya doğru kaymıştı. Kısa ökçeli kahverengi iskarpinleri kaldırımlarda maharetle sekiyordu. Ömer onun bir erkek gibi büyük ve serbest adımlar attığına dikkat etti. Birçok kızların minimini adımlarla zıplaya zıplaya yürümeleri onun içinde her zaman garip bir merhamet hissi doğururdu. Onun için Macide'nin kendisine ayak uydurmasını takdire başladı.

Köprü'ye gelmişlerdi. Koşar gibi yürüyen bir kalabalık vardı ve her taraftan uğultu halinde sesler geliyordu. Haliç tarafındaki kaldırıma geçtiler. Arada sırada sarı sulara, irili ufaklı kayık ve mavnalara bakıyorlardı. Dubalardan birinin bir köşesine on yaşlarında kadar bir çocuk oturmuş, yanına koyduğu teneke kutunun içinden aldığı solucanları oltaya takıyor, biraz öteye fırlatıyor, sonra muntazam darbelerle çekiyordu. Bir müddet onu seyrettiler. Çıplak ve kirli ayaklarını dubadan aşağı sallayan ve gözlerini oltasının ipinden ayırmayan çocuğun sebat ve iradesi Ömer'i düşündürdü. Kendisi hiçbir işe bu kadar dikkatle ve bu kadar kendini vererek sarılamayacağını zannediyordu.

Bu sırada Macide'nin notalarından biri yere düştü. Ömer hemen eğilerek aldı, elini uzatarak:

“Verin, ötekileri de ben götüreyim!” dedi.

Macide hiç ses çıkarmadan uzattı. Sadece gözlerinde teşekküre benzeyen bir şey dolaştı. Onun bu hali Ömeri büsbütün bağlıyordu. Kendi kendine:

“Ne tuhaf şey!” dedi. “Birçok bayıldığım kızların birçok büyük iltifat ve müsaadeleri beni bu kızın manasını bile iyice anlayamadığım bir bakışı kadar sevindirmiyor. Evet, sadece bir bakış ve belki de biraz merhametle karışık... Fakat bunun hiç olmazsa lakayt bir bakış olmaması beni yerimden sıçratıyor. İçimde müthiş bir hafiflik, bir genişlik duyuyorum. Belki de hakikaten sevmek budur. Belki de ben şimdiye kadar sahiden sevmenin ne olduğunu bilmiyordum. Acaba kendimi kapıp koyuversem mi?.. Ne zaman irademe müracaat edersem büyük bir yorgunluk duyuyorum... Kendimi hadiselerin eline bırakayım mı? Acaba şu anda o ne düşünüyor? Herhalde beni değil... Niçin?.. Onun kafasında bir müddet yaşamak için neleri feda etmem ki?.. Her şeyi.. Bana şimdi bir işaret versin, derhal, bir an düşünmeden şu tramvayın altına atlarım. Acaba atlar mıyım?..” Macide:

“Ne oluyorsunuz?” diye Ömer'in koluna yapıştı. Genç adam şaşkın şaşkın etrafına bakmıyordu. Macide sordu:

“Karşıda birini mi gördünüz? Fakat tramvayın altında kalacaktınız!”

Ömer bulunduğu yere baktı. Yaya kaldırımında değildi. Demek ki Macide'nin önünden geçerek buraya gelmişti? Kendini toparladı: “Benzetmişim, kimse değilmiş!” dedi.

Sol kolunda, biraz evvel Macide'nin sımsıkı tuttuğu yerde garip bir ürperme duydu. “Niçin tutmuyor... Niçin bıraktı?..” diye mırıldandı. Yüzü bir çocuk gibi buruşmuştu. İçinde güçlükle zapt ettiği bir ağlamak ihtiyacı vardı. Nihayet dayanamadı:

“Koluma girsenize!” dedi.

Macide onun kolunu, biraz evvel tuttuğu yerden, fakat bu sefer daha hafif bir şekilde yakaladı. Bu sırada gözleri karşılaştı. Macide uzun uzun, bir şeyler hatırlamak ister gibi baktı. Onun dün Köprü'de de aynen bu şekilde kendini süzdüğü Ömer'in zihninden süratle geçti. Macide'nin gözleri böyle üzerinde kaldıkça şaşırıyordu. Genç kız bir şeyler görüyor, bunları kafasına yerleştiriyor, sonra yeni şeyler aramaya başlıyor gibiydi.

Ömer başını çevirdi. Tekrar yürümeye başladılar ve Karaköy'den sonra yokuşu hiç konuşmadan çıktılar. Her geçen saniyenin içlerinde bir değişiklik yaptığını, onları birbirlerine daha çok tanıttığını fark ediyorlardı. Her biri kendi kafasındaki bir yolu takip ediyor ve bu yolun, yanındakinin kafasında da, bir muvazisi' bulunduğunu kati olarak biliyordu.

Konservatuvarın önüne geldikleri zaman Macide sessizce elini uzattı. Ömer şaşırmıştı. Şimdi ondan ayrılmak ve haftalarca görmemek mümkündü. Tabii olan da buydu. Halbuki beş dakika için bile ondan ayrılmayı kafası almıyordu. Düşündüğünü söylemekten korktu, ancak:

“Şimdi nasıl çalışabileceksiniz?” diyebildi.

Macide o anlaşılmaz gülümsemesiyle:

“Ne diye soruyorsunuz?.. Böyle şeyler sorulur mu?” dedi. Ömer bütün cesaret ve iradesini toplayarak, mırıldandı: “Size birçok şeyler söyleyecektim!”

“Hiçbir şey söylemediniz!”

Ömer sitemli gözlerle baktı. Macide özür diler gibi bir sesle:

”Daha görüşürüz...” dedi. Karşısındaki derhal atıldı: “Ne zaman?” Macide omuzlarını silkti.

“Bu akşam sizi gelip buradan alayım mı? Teyzemlere beraber gideriz!..”

Genç kız düşünür gibi oldu, sonra kararını vererek: “Nasıl isterseniz!” dedi ve taş merdivenleri çıktı.$kitap$, 936) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 8, $kitap$9. Bölüm$kitap$, $kitap$Ömer yokuş aşağı koşar gibi iniyordu. Tüy gibi hafifti. İçinde köpürüp taşan bir saadet vardı. Etrafından geçen insanları kucaklamak, herkese: “Haydi, ne duruyorsunuz! Gülün, sevinin, hayat kadar tatlı şey var mı?” demek istiyordu.

Köprü'ye bir nefeste indi. Kalbi müthiş çarpıntı içindeydi. Saate baktı, ona geliyordu. “Gene geç kaldım!” diye düşündü. Fakat bu da onun neşesini bozmadı. Kendisini postaneye yerleştiren ve orada mühimce bir mevkii olan uzak akrabadan biri vardı: “Gidip bir elini öpeyim... Memnun olur ve bizim dairedekiler de onun odasından çıktığımı görünce çenelerini tutarlar” diye söylendi.

Aydan aya kırk iki lira yetmiş beş kuruş ücret aldığı vazifesinin adını bile bilmiyordu. Muhasebede oturuyor ve hemen hemen hiçbir şey yapmıyordu. Ara sıra veznedar Hafız Hüsamettin efendi onu yardıma çağırır ve birtakım manasız defterlere manasız rakamlar yazmasını rica ederdi. Bu, ona hiç de sıkıcı gelmiyordu. Kendi kendine usuller icat ediyor, kolaylıklar buluyor, bazan da evvela birinci, sonra ikinci, sonra diğer haneler olmak üzere alt alta yazıyor; on on beş rakam okuduktan sonra kaç tanesini unutmadan yazabildiğini tecrübe ediyor ve kafasına bir nevi spor yaptırıyormuş gibi bunlardan zevk alıyordu.

Çalıştığı odada belki on tane masa vardı. Bunların her birinin arkasında mühim işlere dalmış gibi sessizce çalışan muhtelif yaştaki memurların hiçbiri vazifesine Ömer'den daha çok bağlı değildi. Kimisi maişet!” derdini, kimisi randevusunu, kimisi sinema filmlerini düşünüyor ve ekmek parası için katlandığı bu sıkıcı işe hiç durmadan küfür basıyordu.

Üzeri mürekkep lekeli küçük masaların her tarafı kocaman siyah defterler, çizgili kâğıtlar, birbirine iğnelenmiş evrak ile doluydu. Bundan maada'*, biraz daha büyükçe masalarda oturan iki memurun arkalarını kaplayan etajerlerde de aynı siyah ve iri defterler duruyordu. Genç bir memur önündeki sumenin ucunu kaldırmış, oraya sıkıştırdığı yuvarlak cep

aynasına bakarak briyantinli saçlarını, eskimiş suni ipek boyunbağım düzeltiyordu. Yeleğinin kenarları Frenk gömleğinin yaka tarafındaki yırtıkları ve yamaları örtmediği için eli sinirli bir hareketle ikide birde boynuna gidiyordu. Açık renk elbisesinin dizleri kirlenmeye başlayan pantolonu pek keskin ütülüydü, belki üçüncü pençeyi taşımaya çalışan kanarya sarısı iskarpinlerinin burun tarafındaki kıvrımlarda terden hasıl olma lekeler vardı.

Onun yanında orta yaşlı ve saçlarını fırça gibi kestirmiş bir diğer memur masasının sağ tarafındaki çekmeceyi açmış, içine eğilerek eski bir akşam gazetesinin tarihi romanını okuyordu.

Diğer masaların sahipleri de, önlerinde resmi bir iş olduğu halde, kenarda köşede bir delik bulup hususi ve şahsi hayatlarına kavuşmaya çalışıyorlar, hiç olmazsa, iki üç satır yazı yazdıktan veya hesap yaptıktan sonra iskemlelerinin arkalığına dayanıp başlarını geriye atarak uzun düşüncelere dalıyorlardı. Onların bir müddet böyle durduktan sonra biri tarafından dürtülmüş gibi silkinerek masanın üzerine eğilmeleri ve işleriyle meşgul oluyormuş gibi yapmaları Ömer'e dolap beygirlerinin ara sıra durup başlarım havaya kaldırmalarını ve bağlı gözlerinin arkasında bir şeyler sezmeye çalıştıktan sonra tekrar dönmeye koyulmalarını hatırlatıyordu.

Yanı başlarındaki küçük bir odada ve pirinç parmaklıklı bir kafesin arkasında çalışan veznedar Hafız Hüsamettin efendi dairede belki yegâne iş gören adamdı. Bazan herkes gittikten sonra da odasında kalır; beş altı türlü deftere ayrı ayrı kayıtlar yapar, kasasını üç dört muhtelif anahtarla kilitler ve pek az kimse ile konuşurdu. Ömer buraya ilk geldiği günlerde onunla ahbap olmuştu. Daima sakalları biraz uzamış olarak gezen, henüz 45 yaşında bile olmadığı halde, yarı ağarmış, yarı dökülmüş saçlarıyla altmışlık gibi görünen bu adamın hiç de basit bir insan olmadığını hemen anlamıştı. Kendine mahsus ve yeni nükteler yapıyor, etrafındakilerden bahsederken biraz keskin, fakat isabetli hükümler veriyordu. Büyük odaya pek az uğradığı halde oradaki bütün memurların hususiyetlerini nasıl bildiğine Ömer bir türlü akıl erdirememişti.

Ekseriya keyfi yerindeydi. İnce gümüş kenarlı gözlüklerle çalışır, birisiyle konuşacağı zaman onları alnına kaldırırdı. Daima gülümsüyormuş gibi duran açık ela gözleri insanı avcunun içine alıyor ve bir daha

bırakmıyordu. Bütün hareketleri ve sözleri, hiç endişesi ve hiçbir şeyden korkusu olmayan bir adam gibi açık ve tek manalıydı. Halbuki Ömer, onun hiç de yağ bal içinde yüzmediğini biliyordu. En büyüğü 18 yaşında beş çocuğu ve bir de karısı vardı. Aldığı maaşla ay başını pek zor bulanlardandı. İlk tanıştığı zamanlarda Ömer ona halinden şikâyete kalkmış, aldığı paranın hiçbir işe yaramadığını, Balıkesir'deki annesinden kırk yılda bir gelen birkaç liranın elbiselik bir kumaş almaya bile yetmediğini, bir kere tahsili bitirse herhalde işlerin başka türlü olacağını, fakat parasızlık yüzünden altı seneden beri fakülteye boşu boşuna devam ettiğini söylemişti. Halbuki derste devamsızlığı ve hâlâ mektebi tamamlayamaması parasızlıktan filan değildi. Okutulanlara ve bilhassa okutanlara karşı içinde yenilmez bir itimatsızlık, sebepsiz bir lakaytlık vardı. Bunun sebeplerini ne kadar dışarıda aramaya çalışsa da asıl illetin kendi acayip kafasında olduğunu biliyor, herkesten evvel kendini kandırmak için önüne gelene böyle masallar uyduruyordu.

Hafız efendi, onu ciddi bir yüzle dinledikten sonra: “Oğlum” dedi, “biz senin çağlarını geçirdik. İnsan bir kere öğrenmeye başladı mı, artık peşini bırakmamalı. Araya azıcık soğukluk girdi mi bu ilim dedikleri namert, adamı ürkütür. Hayat ile fazla ünsiyet'** muayyen bir yaştan sonra insanları çok şey öğrenmekten, yani usulü dairesinde öğrenmekten uzaklaştırıyor. Bundan sonra boşuna kendini yorma... Hayatına başka bir yol seç, bir bankaya filan girmeye bak, gençsin, muvaffak olursun...” Hatıralara dalmış gibi bir miktar düşündükten sonra, kendinden bahsetmeye başlamıştı:

“Ben de senin gibi tahsilimi yarım bıraktım, öyle darülfünundan falan değil, mektebi idadinin'>* son sınıflarından ayrıldım ve defterdar olan babamın yanında bir memuriyet aldım. Küçük evlendim. Dört beş sene sonra babam, arkasından karım öldü. Birdenbire kendimi kapıp koyuverdim. Pederden kalan birkaç kuruşu az zamanda ezdim. Sonra tekrar bir memuriyete kapaklandık, yeniden evlendik, çoluk ve çocuğa karıştık, sürüklenip gidiyoruz. Hayat dediğin başka nedir zaten? Ben şuna inanıyorum ki, üç buçuk günlük ömrümüzü kendimize zehir etmemek için ne mazideki hayatımıza ve kaçırdığımız fırsatlara ne de istikbalin olmayacak ohülyalarına kulak asmayarak bugünümüze hapsolup yaşamalıyız. Her hadisenin insanı eğlendirecek bir tarafı vardır. Ay başında bakkal, verdiğimiz paradan memnun olmayıp kapıya dayanınca bizim

hanım sinir nöbetlerine tutulur, halbuki ben bunda bile hoş taraflar bulurum. Bakkalın kapı aralığında nasıl hiddetle kasketini çıkarıp tekrar giydiğini, İstanbul şivesine uydurmaya çalıştığı dilinin nasıl dolaşıp anlaşılmaz hale geldiğini seyreder ve düşüncelere dalarım. Hayatta hiçbir şey bizim arzumuza tabi değildir. Gerçi bu bir felaket, lakin hilkat“: bize bu felaketi hafifletecek bir vasıta da vermiş: Etrafı çeşmi ibretle temaşa kabiliyeti... Bazan çocuklara kitap parası kalmaz... En büyüğü dayatıyor, gırtlağıma basıyor, ona vermeye mecbur oluyorum, fakat ötekilerin dördü de kız, ellerinden ağlamaktan başka bir şey gelmiyor. Ben onları karşıma oturtur, kitap dedikleri şeyin lüzumsuzluğuna dair vaaz ederim. Dersleri zihninize nakşedin, derim, sonra benim bile ciddi kastetmediğim bu laflara onların nasıl inanarak kulak verdiklerini gördükçe hem gülesim hem ağlayasım gelir. Bu dairede de böyle: Birkaç kurnaz ve işbilirin yanında bir sürü de Allah'ın mübarek koyunları var... Yaşamak ve yeryüzünde üç adımlık bir yer işgal etmekle mühim bir iş yaptıklarını zannederler. Kimisi gençliğine mağrurdur; kimisi ihtiyarlığına ve tecrübesizliğine dayanıp böbürlenir; kimisi eskiden neydim diye övünür; kimisi ilerde neler olacağını ihsas edereki-: itibar kazanmak ister. Hepsi birden mahiyetini asla anlamadıkları bu değirmenin içinde yuvarlanıp giderler ve kâinatın mihverinin'-2 kendilerinden geçtiğini vehmederler. Kimisinin de ihtiyarlıktan çenesi düşmüştür, benim gibi gevezelik edip durur.

Ömer onunla konuşmaktan garip bir zevk alıyordu. Hiçbir şeye inanmamak hususunda mutabık gibiydiler. Yalnız Hafız efendi, belki de yaşadığı senelerin tesiriyle, Ömer'in içini şekilsiz bir surette dolduran ihtiraslardan da kurtulmuştu. Bugünkü halin devamından başka bir şey istemiyordu. Ara sıra, Ömer'i hayrete düşüren bir tabiilikle ve hiç küçülmeden, hiç ezilmeden, genç adamdan bir lira borç ister ve Ömer ondan borç isteyince de, tereddüt bile etmeden cebinde ne varsa çıkarır verirdi. Böyle zamanlarda çok kere Ömer ondan çoluk çocuğunun ekmek parasını almış gibi bir hisle ayrılırdı.

Ömer bugün de masasında beş on dakika oturduktan sonra kalktı. Hafız'ın odasına gitti. İçinde büyük bir sabırsızlık vardı. Havadan sudan konuşacak birini arıyordu. Fakat veznedarın fevkalade meşgul olduğunu gördü. Önüne kocaman bir defter açmış, gözlüğünü indirmiş, içinden

çıkamadığı hesaplarla uğraşır gibi alnını buruşturmuştu. Ömer çıkmak için arkasını dönünce başını kaldırarak seslendi:

“Yemeği nerede yiyeceksin? Beklersen beraber çıkalım da bir kebapçıya gidelim. İçim sıkılıyor bugün. İki laf atarız!”

Ömer kendisinin söyleyeceğine benzer lafları ondan duyunca hayret etti. Hafız efendinin “İçim sıkılıyor!” demesi fevkalade bir şeydi.

Tekrar masasına döndü. Yanında okuyacak kitap ve gazete olmadığı için önüne bir defter açtı, çekmecelerden birinden aldığı arkası matbu bir müsvedde kâğıdına yazılar yazmaya, şekiller çizmeye, resimler yapmaya başladı. Sonra başka bir kâğıdı çeşit çeşit imzalar ve alt alta sıraladığı kendi ismiyle doldurdu. Bir aralık gene alt alta “Macide” imzası attı, sonra bu imzaların pek de tesadüfi olmayarak “Ömer'lerin başına gelmiş olduğunu fark etti ve hepsini karaladı.

Öğle paydosunda gidip veznedarı aldı. Hafız efendi mutadının hilafına!” olarak bu sefer süküt ediyordu. Bahçekapı taraflarında basık tavanlı bir kebapçıya giderek ucuz bir yemek yediler Ömer birkaç kere karşısındakinin yüzüne baktı ve bir şeyler sormak istedi. Hüsamettin efendi ise ağzının iki yanını aşağı çekerek başını sallamakla iktifa etti. Sonra her ikisinin de paralarını vererek kalktı. Küçük bir kahveye girip birkaç gazete karıştırdılar. Konuşmak niyetiyle çıktıkları halde ikisi de kendi âlemlerine dalmışlardı.

Ömer içindeki sonsuz saadet hissinin ve hafifliğin nihayet hazin bir neticeye varacağını, talihin kendisiyle alay ettiğini sandığı için yanındakinin, sebebini bilmediği durgunluğuna iştirak ederek bir nevi manevi sigorta yapmak istiyordu. Çocukluğundan beri etrafında duyduğu sözler, gördüğü insanlar onda neşe ve saadetten korkmak, bunların şeameti” getirici bir şey olduğuna inanmak itiyadını yaratmıştı. “Çok gülmenin arkası ağlamaktır!” gibi sözler sarsılmaz kanaatler halinde ruhuna yerleşmişti. Herhangi memnun edici bir hadise, ilk sevinç ihtizazları' geçer geçmez, sebepsiz bir korku ve hüzün yaratıyor ve Ömer ancak birtakım gülünç hilelerle bundan kurtulmaya çabalıyordu.

Bu sefer de, farkında olmadan, veznedarın durgunluğuna tamamen iştirak etmiş, düşünceli bir tavır almış, canı sıkılmaya başlamıştı. Derin bir nefes

aldıktan sonra: ”Ne var ne yok Hafız bey?” dedi. “Sorma evladım...” “Ne o? Siz de mi dünyaya aldırış etmeye başladınız?”

“Bu sefer şakaya gelir tarafı yok. Bir biçimsiz işe takıldık ki sonunu Allah hayır eyleye...” dedi; tekrar uzun bir süküta daldı.

Ömer devam edecek diye karşısındakinin yüzüne bakıyordu. Halbuki o, bir müddet daha sustuktan sonra ağır ağır doğrularak:

“Vakit geldi. Çilehaneye gidelim” dedi.

Ömer'i adamakıllı bir merak sarmıştı. Fakat yanındakinin huyunu bildiği için ısrar etmiyordu. Bütün açıklığına rağmen veznedar, kendisinin bahsetmediği hususi işlerine kimsenin burunu sokmasını istemezdi. Dairenin merdivenlerini çıkarken:

“Evladım. Benim nazarımda genç olmakla ihtiyar olmak arasında bir fark yoktur. Belki ihtiyarlık, bu manasız sürüklenmeyi sona yaklaştırmış olmak bakımından, daha da iyidir; fakat bazı şeyler var ki, onları yüklenmek için yaşlı omuzlar kâfi gelmeyeceğe benziyor. Bakalım...” dedi. Sonra birdenbire eski haline dönerek:

“Amma da esrarlı konuşuyorum, değil mi?” dedi. “Bir münasip zamanda sana meseleyi açarım. Bana akıl öğretecek halde olmadığını bilirim, zaten öğrenme akılla düzelecek işlerden değil... Ama insan patlayacak gibi oluyor. Evde karıdan sakla, dairede herkesten sakla, bir gün sapıtıvereceğim.”

Başka bir şey söylemeden odasına girdi. Ömer de büyük salona, masasının başına geldi. Fakat duracak halde olmadığını seziyordu. İçinde zapt edilmez bir sabırsızlık vardı. Kendi kendine söyleniyordu:

“İkimiz de aynı şehirdeyiz ve birbirimize varmamız için yarım saatten daha az bir zaman yeter. Buna rağmen o orada, ben buradayım. Neden? Sebep yok... Ben burada ne yapıyorum? Kendimi ve etrafımdakileri sıkmaktan başka ne işim var? Onun da orada pek lüzumlu şeylerle

uğraşmadığı muhakkak. Böyle bir günde oturup piyanoya çalışacak değil ya... Dünyada şimdi onunla yan yana bulunmamamız kadar mantıksız ve lüzumsuz ne vardır acaba? Hayat bir tesadüfler silsilesi imiş, âlâ! Fakat tesadüfün de kendine göre bir mantığı olmalı değil mi ya?”

Göze çarpmamak için şapkasını asılı olduğu yerde bıraktı ve yavaşça dışarı çıktı. Merdivenleri atlayarak indi. Ne tarafa gideceğinde biraz tereddüt ediyordu. Vakit daha erkendi. “Kız fazla üstüne düştüğümü zannetmesin!” dedi. Bu fikrin çocukça olduğunu, Macide'nin böyle hilelere kanmayacağını kendisi de biliyordu. Zaten onun karşısında oyun oynanamayacağı düşüncesi Ömer'e hem endişe, hem de sükün vermekteydi. İçindeki kepaze tarafları saklayamayacağından korkuyor, bir yandan da, söylemeye cesaret edemeyeceği şeyleri onun kendiliğinden anlayacağını düşünerek, müsterih oluyordu.

Zamanı öldürmek için Balıkpazarı tarafına yürüdü. Dar sokaklarda arabalar, hamallar birbirine sürtünerek geçiyordu. Yaz kış çamurlu olan dar yaya kaldırımlarında muvazenesini kaybetmemeye çalışarak yürüyordu. Biraz sonra yağ iskelesine geldi. Demir kanatlı pencereleri yarı açık duran esmer, dümdüz taş binalar insanı aralarında ezecek kadar birbirine yakındı. Her dükkânın önünde sokağın kenarındaki su yoluna doğru uzanan kirli yağ sızıntıları vardı. İnsanın burun deliklerini yapışkan bir koku sarıyor ve yakındaki durgun denizden bu sokaklara pis ve rutubetli bir hava yayılıyordu.

Ömer, Galip amcanın (nedense bu eniştesine küçükten beri amca demeye alışmıştı) küçük dükkânını tamdı. Karanlık bir bodrumdan ibaret olan bu ticarethanenin içinde kimin bulunduğu görülmüyordu. Yalnız kirli camekânın arkasında birkaç numunelik zeytinyağı şişesi ve kapıya yakın bir yerde üzeri yağla karışan tozlardan vıcık vıcık çamur olmuş, kocaman bir varil vardı. Ömer düşündü:

“Burada, bu mahzende nasıl olur da koskoca bir ömür hapsedilir? Daha iyi, daha aydınlık bir yere varılacağına inanılmadan nasıl olur da bu yol yürünür? Halbuki Galip amca daha başka şeyler de görmüştür. Onun da çocukluğu ve delikanlılığı güneşli bahçelerde, geniş, alabildiğine geniş topraklarda geç-mistir. Şimdi buraya bir fare gibi tıkılmış bekliyor. Neyi?

Ölümü! Bu korkunç şeyi beklemek için bile daha güzel bir yer intihap etmek! elimizde değil...”

Sokağın loşluğu ona vaktin çok geç olduğunu zannettirdi. Geriye dönerek Köprü'ye, oradan Beyoğlu'na doğru yürüdü.$kitap$, 834) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 9, $kitap$10. Bölüm$kitap$, $kitap$Saat henüz dörttü. Konservatuvarın önüne gelince ne yapacağını şaşırdı. Kati olarak ne bir zaman, ne de bir yer tayin etmiş değillerdi. Kapının önünde mi bekleyecekti, içeri girip soracak mıydı? Ne zaman? Dersler bitince mi? Dersler ne zaman bitiyordu?..

“Hep böyle küçük şeyler yüzünden üzülürüm” diyerek kendi kendine söylenmek itiyadını ele aldı: “Bayağı bir randevu alır gibi, falan saatte falan yerde buluşalım, demeye dilim varmadı. Şimdi burada garip garip bekliyor ve içeri girip çıkanlara eğlence oluyorum. Halbuki insan yalnız esas meseleleri halletmek için kafasını yormalı ve teferruat kendiliğinden iyi bir şekilde halledilmelidir. Hayatta mantık olsa böyle olur. Acaba dünyada benim kadar manasız şeyler düşünen var mıdır? Bir de utanmadan akıllı geçiniyoruz!”

İçeri girmeye karar verdi. Merdiveni çıktıktan sonra oldukça geniş bir koridor geliyordu. Kulağına muhtelif aletlerin sesi çarptı. Kadınlı erkekli gruplar, ellerinde keman kutuları ve notalarla çıkıyorlardı. Ömer bunlardan birine yaklaşarak:

“Talebeden Macide hanımı arıyorum. Nerede bulunduğunu kime sorayım?” dedi.

Kızlar birbirlerine anlayışlı bir gülüşle baktılar. “Hangi Macide?” diye sordular ve uzun uzadıya tarif ettirip izahat aldıktan sonra tanımadıklarını söylediler ve uzaklaştılar. Ömer oralarda bir hademe aramaya koyuldu, fakat bu sırada arkasındaki odalardan birinin kapısı açıldı ve o, ensesinden biri çekiyormuş gibi geriye döndü. Genç kız çabuk adımlarla yanına kadar geldi ve:

“Buralara mı çıktınız? Çok aradınız mı? Sesinizi benzettim; galiba beni soruyordunuz!” dedi.

Ömer onun gözlerinin içine baktı. Nereden bulduğunu bilmediği bir cesaretle ve hiç tereddüt etmeden sordu:

“Beni bekliyordunuz değil mi?”

Genç kız onun bakışına bir müddet mukabele ettikten sonra dalgın bir tavırla başını salladı:

“Evet!..”

Elini Ömer'e uzattı. Bir müddet böyle durdular. İkisinin de avuçları buz gibiydi. İkisinin ağzından aynı zamanda:

“Gidelim!” kelimesi çıktı.

Merdivene doğru yürüdüler. Macide, Ömer'in kolunu aynen sabahleyin tuttuğu yerden yakalamıştı. Bir basamak geride kaldığı halde onu bırakmıyordu. Sokakta bir müddet konuşmadan yürüdüler. Ömer sabahki manasız sükütun başlamasından korkarak mırıldandı.

“Size bir şeyler söyleyecektim!” “Evet!”

Pek de cesaret vermeyen gözlerle Ömer'e baktı. Delikanlının kumral saçları büsbütün alnına dökülerek gözlüğünün kenarlarına dokunuyordu. Bu haliyle küçük bir çocuk kadar şirin ve manalıydı. Gözlüğünün kirli camları arkasında derine kaçmış gibi duran küçük gözleri hiç kımıldamıyordu. Macide başını çevirerek tekrarladı:

“Evet...” Ömer bir an tereddüt ettikten sonra:

“Dün sabah ben vapurda sizin yanınıza gelirken teyzemi görmemiştim!..” dedi.

Macide gözlerini buruşturarak ona baktı. Ne demek istediğini anlamamıştı. Ömer sordu:

“Size hepsini anlatayım mı? Hepsi dediğime bakmayın... Pek uzun değil. Yalnız muhakkak söylemek istiyorum. Hem şimdi... Başka zamana bırakırsam bu cesareti bulamayacağımdan korkuyorum. Niçin bu tereddüdü uzatayım? Siz açık bir insana benziyorsunuz. Benimle oynamayacağınızdan eminim... İçimde beni şu anda anlayacağınıza dair bir his var... Sözlerim ne

kadar çocukça, ne kadar alelade olursa olsun, alelade şeyler kastetmediğimi sezeceksiniz...”

Bir türlü bitiremiyordu. Macide onun şişmanca yanaklarına, terli dudaklarına baktı: Genç adamın biraz kalın olan kumral kaşları alnına doğru dağılmış ve saçlarına karışmıştı. İçinde şiddetle ihtizaz edent© birtakım tellerin aksi gözlerine vurmuş gibi hummalı bakışları vardı. Genç kız şu karşısında duran insanın, bu anda içinde olanları ortaya dökmek için nasıl yandığını ve nasıl her türlü yalandan uzak bulunduğunu anlıyordu. İnsanlara karşı ruhunu kaplayan buzun elinde olmayarak çözülmeye başladığını hissetti. Karşımıza her şeyiyle çırılçıplak serilen bir insanın üzerimizde yaptığı mukavemet edilmez tesir onu da yakalamıştı. Maskesini, gizli maksatlarını ve bütün rollerini, bir an için bile olsa, üzerinden atmış olan biri ile yan yana bulunmak ona cesaret ve emniyet veriyordu. Kendi içinde hapsettiği şeyler de dışarı fırlamak, nihayet bir insan kulağına çarpmak için kımıldamaya başlamıştı. Ruhundaki bu yeni hareket onda tatlı bir heyecan ve buna sebep olan insana karşı sarih'** bir minnettarlık doğuruyordu. Ömer'in söyleyeceklerini belki teker teker merak etmiyor, fakat onun, kafasında ve ruhunda olan şeyleri, hiçbir maniaya çarpmadan ortaya döküşünü seyretmek için sabırsızlanıyordu:

“Benimle ne kadar açık konuşuyorsunuz!” dedi.

Macide, bu sözle ne kastettiğini anlayamayan Ömer'in bir şey sormasına meydan vermeden devam etti:

“Benimle açık konuşmak isteyen, hatta sadece konuşmak isteyen ilk insan galiba sizsiniz... İçimden öyle geliyor ki, bana fena şeyler söyleyemezsiniz... Neden devam etmiyorsunuz?”

Ömer büyük bir tehlikeden kurtulan bir insan gibi ağzını açarak derin nefesler alıyor ve gülümsüyordu.

“Size fena şeyler söyleyebilir miyim?.. Sizi sevdiğimi, deli gibi, ölecek gibi sevdiğimi söylemek fena bir şey mi? Şaşırmayın... İhtimal kulaklarınız böyle sözlere alışık değil... Fakat yalnız kulaklarınız... Kendinize itiraf etmeseniz bile, ruhunuzun bu sözlerime yabancı olmadığını tasdik edeceksiniz... Bakın, bağırmıyorsunuz... Yanımdan kaçmıyorsunuz... Yüzünüz nefret ifade etmiyor... Beni anlıyorsunuz!.. Sonuna kadar, en

küçük noktasına, en gizli köşesine kadar ruhumu görüyorsunuz ve bunlar size yabancı gelmiyor... değil mi? Sizden cevap istediğim yok... Beni sadece dinlemenizi istiyorum. Daha dün gördüğünüz ve toptan iki saat bile konuşmadığınız bir insanı dinlemenizi isterken ne yaptığımın farkındayım... Fakat bir ses bana mütemadiyen doğru yaptığımı fısıldıyor. Hayatımda hiçbir zaman bu kadar açık olmamıştım. Buna cesaret edememiştim. Halbuki şimdi bütün mevcudiyetimi gözlerimi kapatarak size teslim edecek kadar büyük bir emniyet duyuyorum ve alay edeceğinizden, reddedeceğinizden korkmadan konuşuyorum. Bu emniyet, bu kanaat bana sizi ilk gördüğüm andan itibaren geldi. Demin ne demiştim: Vapurda yanınıza gelirken orada teyzemin oturduğunun farkında bile değildim. Sizi görmüş, sonra başka hiçbir şey görmez olmuştum. Sizi tanımıyordum, buna rağmen büyük bir emniyetle o kalabalığın içinde yanınıza kadar geldim. Size hitap etmek üzereydim, teyzem söze karıştı. Bunları anlatmaya bile lüzum yok. Zaten anlatmak istediğim bir şey var, bin bir şekle sokup söylemek arzusuyla yandığım bir tek şey: O da sizi sevdiğim. Bunun dünyanın teşekkülünden beri kaç milyar defa tekrar edildiğini unutmuyorum, fakat siz söyleyin, canlılığından bir şey kaybetmiş mi? Kâinatta hiçbir mevcudun olamayacağı kadar taze ve olgun değil mi?.. Bu öyle bir kelime ki, doğuyor ve doğuşuyla beraber kemali de içinde getiriyor. Sizi seviyorum... Başka ne söyleyeyim? Siz de cevap vermeye kalkmayın. Bir insanın bütün varlığı ile, karmakarışık ruhu, esrarı çözülmemiş vücudu, arzuları, itiyatları, ihtirasları, hulasa her şeyi ile size teslim olması, size iltihak etmesi'S: ne muazzam bir şeydir! Bunu tamamıyla anladığınızı biliyorum. Bunun karşısında lakayt kalamayacağınızı da biliyorum. Hiçbir insan seven bir insanın karşısında alakasız olamaz. Dünyanın bu en harikulade hadisesi karşısında kimse hareket ihtiyarına'“: malik değildir. Buna hakkı yoktur. Nasıl muhtaç olduğumuz havayı istemem demeye, mekân içinde bir yer işgal etmekten vazgeçmeye kuvvetimiz yoksa, bize verilen bir aşkı almamaya da iktidarımız yoktur. Sizi seviyorum... Hem nasıl seviyorum yarabbi... Şu anda bir tarafımı kesseniz acı duymam. Sizin için herhangi bir şeyi yapmak istediğim zaman beni durduracak kuvvet tasavvur etmiyorum. Ölüm bile buna muktedir değildir. Bakın, etrafımızdan bir sürü insanlar geçiyor, birçoğu dönüp dönüp bize bakıyorlar, daha doğrusu bana bakıyorlar. Hangisini isterseniz yakalar ve öldürürüm. O buna karşı koymak istese bile, bunun bir aşk için lüzumlu olduğunu öğrenince

kolları gevşeyecek, mukavemeti kırılacaktır. Bakın, nasıl siz de aynen benim gibi sarsılıyorsunuz. Hayatınızda böyle bir şeyin ilk defa olduğu muhakkak, söyleyin bana, içinizde hiç yabancılık var mı? Bütün bunlar sizin için malum şeyler değil miymiş? Yalnız bu anda kafanızda bir örtü açılıyor ve ruhunuzun en zengin tarafları önünüze seriliyor. Hiç yanılmadan biliyorum ki, siz de benim gibi şu anda bozuk kaldırımlar üzerinde yürümekte değilsiniz. Siz de vücudunuzun elli veya altmış kilo ağırlığından kurtularak ilerliyorsunuz... Bakın, Beyazıt'a gelmişiz... Nasıl? Ne kadar zamanda? Bunları bilmiyoruz. Zamanın olduğu yerde kaldığını ve bizi huşu içinde dinlediğini fark etmiyor musunuz?.. Elinizi bana verin... Nabzınız benimki kadar, belki daha hızlı atıyor. Bileğinizin terleri elimi yakıyor. Güzel göğsünüzün altındaki minimini kalbinizi görüyorum. Şu anda yok oluversek herhangi bir teessür duyar mısınız? Hayattan ayrılmayı istemeyiz, çünkü tatmin edilmemiş birçok arzularımız vardır. Fakat şu anda hiçbir istek bizi yere bağlamıyor. Ruhlarımızın dopdolu olduğunu hissetmiyor musunuz?.. Bileğiniz insanı çıldırtan bir teslimiyetle parmaklarımın arasında duruyor. Bütün vücudunuz ince dallardaki yapraklar gibi titriyor. Bana bu anı yaşattığınız için size minnettarım. Hayata, tesadüfe, beni dünyaya getirenlere, herkese, her şeye minnettarım. Artık evinize geldik. Ben girmeyeceğim. Sizi tekrar görünceye kadar bu anları kafamda yaşatmaya çalışacağım. Ne yapacağımı bilmiyorum. Belki şehrin dışına çıkarak sabaha kadar koşar ve şafakla beraber buraya gelirim, belki de burada, duvarın dibinde oturur ve sizden etrafa yayılan havayı yakından koklamak isterim. Bana hiçbir şey söylemeden içeri girin. Sizin yanınızda bulunduğum her dakika beni baş döndürücü bir süratle daha büyük bir saadete doğru götürüyor... Artık korkuyorum. Saadetin bizi korkutacak kadar çok ve kesif olması nedir bilir misiniz? Şimdi şuracığa düşmekten korkuyorum. İçimde biriken hislerin birdenbire patlayarak beni zerreler halinde dağıtacağından korkuyorum. Allahaısmarladık. Yarın sabah sizi tekrar gelip alacağım... Allahaısmarladık...”

Ömer hummalı bir hasta gibi terlemişti. Macide'nin elini yakalayarak ağzına doğru götürdü, fakat öpemeden tekrar aşağı indirdi. Gözleri Macide'nin yüzündeydi, karşısındakini görmüyormuş gibi uzak bir bakışı vardı. Bir an böyle bekledi, sonra birdenbire arkasını dönerek çabuk adımlarla uzaklaştı ve sokağın köşesinde kayboldu.

Macide iki ayak merdiveni yavaşça çıkarak kapıyı çaldı. Fatma'ya yorgun ve karının tok olduğunu, hemen odasına gidip yatacağını söyledi. Sokak üstündeki küçük odası, ortalık kararmaya başladığı ve pencerenin önündeki lamba henüz yanmadığı için, adamakıllı loştu. Genç kız kolunun altındaki notaları bir iskemlenin üstüne bıraktıktan sonra küçük, beyaz karyolasının kenarına oturdu. Yüzünü ellerinin arasına alarak düşünmeye, daha doğrusu hatırlamaya çalıştı.

Nabzı hâlâ hızlı atıyor, başı hâlâ uğulduyordu. Kendini toparlayarak Ömer'in sözleri üzerinde düşünmek istedi. Aklına bunların bir kelimesi bile gelmiyor, buna mukabil dağınık kumral saçları, gözlüklerinin altında ateş parçaları gibi yanan ve parlayan gözleri, konuşurken fevkalade güzelleşen ağzı ve insanın ruhuna sert fakat tatlı bir rüzgâr halinde yayılan sesi ile hep Ömer'i görüyordu: Çabuk adımlarla yanında gidiyor, elleriyle az, küçük fakat manalı ve mukavemeti kıran hareketler yapıyor ve konuşuyordu. O zamana kadar genç kızın hiç duymadığı bir sesle, hiç aklına getirmediği şeyleri söylüyordu. İşin asıl korkunç tarafı, genç adamın sözlerinin doğru olmasıydı. Şimdiye kadar Macide'nin hiç düşünmediği bu şeyler Ömer tarafından söylendiği andan itibaren artık ona yabancı değildi. Evet, içinde birtakım örtüler kalkıyor ve bunların altından yeni ve insanı sarhoş eden şeyler çıkıyordu. Fakat onun sözleri doğru olmasa, kelimeleri, manasız şekilde yan yana getirilmiş hecelerden ibaret olsa bile gene dayanılmayacak kadar tesirli idi. Bir damarını keserek kanını dışarı akıtan bir adam da ancak bu kadar içini verebilirdi.

Bugün başından geçenlerin üzerinde düşünemeyeceğini, sakin hükümler veremeyeceğini anladı. Şu kadarını muhakkak biliyordu ki, artık hayatının yeni bir devresi başlamıştır. Artık her şey çizilen muayyen yollarda yürümeyecektir.

“Bir şeyler... Bir şeyler olacak... Ne yapabilirim?” diye mırıldandı. Fakat bu olacak “bir şeyler”den çekinmediğini, hatta aksine olarak, ekseriya bir atı çok hızlı koştururken duyduğuna benzeyen, korkuyla karışık müthiş bir heyecan hissettiğini hayretle kendine itiraf etti.

Ne olacağı, nereye varacağı malum olmayan hayatının artık bir mana almaya başladığını görüyordu. Bundan sonra kafası, üzerinde düşünülecek şeyler bulmakta güçlük çekmeyecek; hisleri, koparılmadan kuruyan

meyveler gibi, içinde buruşup kalmayacaktı. Sabahları kalktığı zaman “Bugün de her gün gibi. Niçin uyandım?.. Niçin bana kendimi unutturan uykum sürüp gitmedi?” demeyecek, sokaklarda yürürken ayakları isteksiz şekilde kaldırımlarda sürüklenmeyecekti.

Bu Ömer ne biçim bir çocuktu? Buna dair hiçbir şey bilmiyordu. Onu daha dün sabah görmüş, belki biraz süzmüş fakat üzerinde hiç düşünmemiş ve kimseye sormamıştı. Onun hareketlerini, sözlerini şimdi bir daha gözden geçirerek hükümler vermek isteyince aczini tekrar itirafa mecbur oldu. Ömer üzeri terlemiş dudaklarıyla ona tekrar yakıcı sözler söylemeye başladı ve kâh titreyen kâh hükmeden sesiyle onu teslim olmaya mecbur etti. Yatağının üzerine elbiseleriyle uzandı, gözlerini tahta oymalı tavana dikti ve bir müddet sonra uyuyakaldı.$kitap$, 712) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 10, $kitap$11. Bölüm$kitap$, $kitap$Sabahleyin erkenden kalktı ve hazırlandı. Hemen sokağa çıkmak istiyordu. İçinde garip bir üzüntü vardı. Akşamki hislerinden ancak büyük bir korku kalmıştı. Yeni girdiği bu karışık, bu hareketli ve sürükleyici hayatın nasıl devam edeceğini bilmiyor ve şimdiye kadar her işinde onu sevk eden iradesi başını kaldırarak tekrar hükmünü yürütmeye çalışıyordu. Buna rağmen evden erken çıkmak ve Ömer'e rastlamadan mektebe gitmek tasavvurunu tatbik edemedi. Odada aşağı yukarı dolaştı; ara sıra pencereden sokağa hırsızlama bakışlar attı; aşağıya inerek birkaç lokma bir şey yemeye çalıştı; tekrar odasına çıktı ve nihayet dün evi beraberce terk ettikleri zamana kadar bekledikten sonra sokağa fırladı.

Ömer oralarda yoktu. Genç kız iki tarafına süratle baktı ve tramvay caddesine doğru yürüdü. Bunu, yani Ömer'in gelmemesini beklediği ve istediği halde şimdi büyük bir teessüre kapıldığını gördü. Kaşları çatıldı, içinde birbirini çaprazlayan bir sürü hisler vardı. Kendi kendine söylendi:

“Daha iyi... Onu görmekten korkuyorum. Çünkü hiçbir sözüne itiraz edecek, hatta cevap verecek kuvveti kendimde bulamıyorum. Ne kadar çok... ve güzel konuşuyor... Ama tehlikeli... Mesela dünkü sözlerini herhalde dinlememeliydim. Birdenbire ne olduğumu anlayamadım... Sözlerini kabul ettiğim için değil, şaşırdığım için ters cevap veremedim. Halbuki susmasını söyleyebilirdim. O zaman da kızar ve bırakıp giderdi... Öyle ya... Onda öyle bir hal var... İnsana azıcık darılsa hemen yanından kaçacak gibi bir hal... Ben bunu da istemem. Yanımda yürüyen birisi ne diye bana darılıp kaçsın... Hem fena bir şey söylemedi ki... Daha fena da ne söyleyebilirdi... Beni sevdiğini söyledi...”

Macide bir müddet düşündü ve sonra olduğu yerde kalarak gözlerini yarı kapadı. Kafasına dolan birtakım fikirlerle pençeleşiyor gibiydi, tekrar mırıldandı:

“Beni sevdiğini söyledi... Bir insan tarafından sevilmek bu kadar fena mı? Beni şimdiye kadar kim sevdi? Annem, babam... Belki... Ama bu ne

biçim bir sevgiydi? Zavallı babacığım... Demek öleli iki ay olmuş... Teyzem herhalde beni düşündüğü için bunu sakladı. Kim bilir, belki de evde tatsızlık olmasın diye böyle yapmıştır... Acaba annem ne halde?.. Ablam herhalde onu yanına almıştır. Belki de bu haberi tatile kadar benden saklamalarını o yazdı... Zavallı anneciğim... Kim bilir nasıl dövünmüştür... İyi ki ben Balıkesir'de değildim... Orada olup babacığımı son defa öpmem, annemi teselli etmem daha doğru olmaz mıydı? Elbette... Halbuki ben iyi ki yoktum diyorum. Acaba ben fena huylu bir kız mıyım?.. Hele dün o lafları da dinledim... Ama ne kadar güzel söylüyordu... Ne güzel dudakları vardı...”

Macide kıpkırmızı oldu. Düşüncelerinin ortasında tekrar yürümeye başlamış ve caddede bir hayli ilerleyerek Beyazıt'a yaklaşmıştı. Kolundaki saate baktı; dokuza geliyordu.

“Tramvaya bineyim!” dedi.

Notalarını evde unuttuğu aklına geldi. Geriye dönüp alsam mı, yoksa böyle gideyim mi, diye düşündü. Sonra garip bir gülüşle, sanki bir şey çalışacakmışım gibi, dedi. Bu sırada başını kaldırıp etrafına bakındı ve dün yolda olduğu gibi her tarafı titremeye başladı. Tutunacak bir şey aradı. Dişlerini sıktı. Başını, kaçmak ister gibi, sağa sola döndürdü ve sonra, arkasından uzun zamandan beri geldiğini derhal anladığı Ömer'e iki elini birden uzattı.

Derin bir oh demiş gibi içi tekrar yatışmaya başlamıştı. Yalnız olduğu zamanki bütün mücadelesi ani olarak durmuş, iç ve dış hayatına ait her şey, yanında sessizce yürümeye başlayan delikanlının hükmü altına girmişti. Analarının kanatları altına saklanan civcivlerin duyduğu emniyet ve gönül rahatına çok benzeyen bu kendini teslim etme hissi, Macide'nin hiç de gururunu hırpalamıyordu. Bir kimseye bu kadar kolaylıkla hatta böyle kısmen de istemeyerek tabi olmanın kendine niçin ağır gelmediğini bir aralık düşünmeye kalktı. Fakat kafasında derhal şu sual kendini gösterdi:

“Acaba istemeyerek mi? Sahiden istemiyor muyum?”

Sanki bu suale derhal cevap veriyormuş gibi Ömer'in kolunu yakaladı. Onun, kısa ve teşekkür eden bir bakıştan sonra bir şey söylemeden yoluna devam edişi Macide'yi adeta sersemletti...

“Niçin istemiyormuşum!” diye, birine cevap veriyormuş gibi, isyanla düşündü... “Niçin istemiyormuşum!.. Bu çocuğun yanımda yürümesinden, bana dokunmasından ve bana doğruluğundan bir an bile şüphe etmediğim sözler söylemesinden memnun olmadığımı nasıl iddia ederim?.. Niçin kendimi aldatmaya çalışıyorum? İstiyorum işte... Hatta onun tekrar konuşmaya başlamasını, ağzından alev gibi dökülen sözlerinin beni tekrar sarmasını ve başka her şeye karşı kör ve sağır etmesini istiyorum. Gene adımlarımın altında kaldırımları duymamak, gene o dünkü sıtmaya tutulmak istiyorum.”

O söylediği sıtmanın yavaş yavaş geldiğini hissetti. Böyle anlarda hiç sebepsiz ağlamak ister gibi oluyor ve çenesi titriyordu. Kendini toplamak için sordu:

“Bu gece ne yaptınız?” “Size birçok şeyler anlatacağım... Fakat nereye gidiyoruz?” Macide tereddütle:

“Bilmem!” dedi, sonra, kendini de hayrete, hatta biraz korkuya düşüren bir cesaret ve bir arzu ile ilave etti:

“Ben notalarımı almamışım, bugün mektebe gitmesem de olur...”

Ömer sol kolunu Macide'nin elinden yavaşça çekti, öbür tarafa geçerek onun koluna girdi. Birkaç adım sonra bu ona fevkalade soğuk ve çocukça göründü. Her iki elini süratle ceplerine sokarak yoluna devam etti. Beyazıt meydanını geçince biraz durakladı.

“Haydi, deniz kenarına bir yere gidip dolaşalım... Bugün canım insan yüzü görmek istemiyor; geniş, uçsuz bucaksız bir şeye... ve sana bakmak isüyorum!” dedi. Sonra: “Dün akşam böyle soğuk değildim... Böyle yaveler yapmıyordum, ne oldu bana!..” diye düşündü. Birdenbire yanındakine dönerek:

“Birbirimize ne zaman sen diyeceğiz?..” dedi. “Ne zaman isterseniz!”

Ömer bir kahkaha attı:

“Bakın, diliniz varmıyor! Peki, bunun kendiliğinden gelmesini bekleyelim, yalnız ara sıra, demin olduğu gibi, dilimden kaçarsa kusura bakmayın. Baksanız da ehemmiyeti yok. Bana öyle geliyor ki, sizin gülmenizle kızmanız, iltifat etmenizle azarlamanız arasında hiçbir fark yoktur... Size ait hiçbir şey çirkin olamaz sanıyorum.”

Divanyolu?'na amut sokaklardan rastgele birine daldılar, dik yokuştan inip ahşap evlerin arasından, demiryolunun altından ve yangın yerlerinden geçtiler, nihayet yıkık duvarların üzerinde fışkıran otlara ve biraz ötedeki denize geldiler.

Etrafta kimseler yoktu. Az dalgalı deniz sahildeki iri ve yosunlu taşlan örtp açıyor, epeyce yükselmiş olan güneşin altında hakiki rengini göstermeden kımıldıyordu. Uzaklardan birkaç irili ufaklı vapur ve daha ilerlerde şişirilmiş tulumlar gibi yalan adalar vardı. Ömer:

“Burası da, görüyorsun ki, uçsuz bucaksız bir yer değil!.. Burada da gözümüze bir hudut çiziliyor. Okyanuslarda bile başka türlü olmasa gerek... Acaba bu kâinatta yerle göğün birbirine kavuşmadığı bir taraf yok mu? Alabildiğine sonsuzluğa doğru giden bir taraf...”

Bu sefer dünkü gibi dilsiz kalmamaya niyet etmiş olan Macide gözlerini hayretle açarak mırıldandı:

“Ne kadar büyük arzularınız var!..”

Ömer aklını başına toplamaya çalıştı. Şimdiye kadar olduğu gibi başıboş konuşmanın bu kız üzerinde iyi tesir yapmayacağını düşündü. Kendi kendine söylendi:

“Dün onun üzerinde adamakıllı müessir olmuştum! Neden? Çünkü samimiydim. Halbuki şimdi zihnimden türlü münasebetsiz şeyler geçiyor. Buraya başka zamanlarda, başka kimselerle beraber de gelmiştim. Allah göstermesin... Galiba son defa da bir Ermeni kızı ile beraber... Ne kadar iri memeleri vardı. Hiç de çirkin değildi... Halbuki Macide'nin hiç göğsü yok gibi... Belki de elbiseden... Öyle ya, dün kazak giyince bir şeyler kendini gösteriyordu. Acaba kafamı bir çalı süpürgesiyle temizlemek mümkün müdür?.. Yalnız temiz şeyler kalsın... Fakat süpürge çöplerinden başka bir şey kalmamasından korkarım... Dün akşam ne yaptınız diye sordu... Ne

diyeyim? Çünkü ne kırlara gidip koştum, ne de penceresinin altında sabahladım. Hava adamakıllı ayazdı. Kirli battaniyeme sarıldım ve horul horul uyudum.”

Dağınık bekâr odası, pansiyon sahibesi madam, sokakta sabaha kadar arkası kesilmeyen gürültüler aklına gelince derhal keyfi kaçtı. Teyzesinin besmeleli ve gramofonlu küçük odası ona daha sıcak ve daha yakın göründü. Macide'nin bu odaya bitişik yattığını hatırladı ve sordu:

“Siz bu gece ne yaptınız?”

“Hiç... Uyudum!”

“Ben de!”

Gülüştüler.

Ömer laf olsun diye ağır ağır başladı:

“Sizi eve bıraktıktan sonra tekrar caddeye çıktım. Caddedeki kalabalık beni sahiden sıktı. Ben ikide birde böyle oluyorum, bazan bütün insanları boyunlarına sarılıp öpecek kadar seviyorum, bazan da hiçbirinin yüzünü görmek istemiyorum. Bu nefret filan değil... İnsanlardan nefret etmeyi düşünmedim bile... Sadece bir yalnızlık ihtiyacı. Öyle günlerim oluyor ki, etrafımda küçük bir hareket, en hafif bir ses bile istemiyorum. Taşıp dökülecek kadar kendi kendimi doyurduğumu hissediyorum. Kafamda, hiçbir şeyle değişilmesi mümkün olmayan muazzam hayaller, bana her şeylerden daha kuvvetli görünen fikirler birbirini kovalıyor... Fakat sonra birdenbire etrafımda bana yakın birini arıyorum. Bütün bu beynimde geçen şeyleri teker teker, uzun uzun anlatacak birini. O zaman ne kadar hazin bir hal aldığımı tasavvur edemezsiniz. Kış günü sokağa atılmış üç günlük bir kedi yavrusu gibi kendimi zavallı hissediyorum. Odamdaki duvarlar birdenbire büyüyüveriyor. Pencerelerin dışındaki şehir ve hayat bir anda, insanı içinde boğacak kadar kudretli ve geniş oluyor... Zannediyorum ki, tasavvuru bile baş döndüren bir süratle hiç durmadan koşup giden bu hayat ve bir avuç toprağının bile doğru dürüst esrarına varamadığımız bu karmakarışık dünya beni bir buğday tanesi, bir karınca gibi ezip geçi verecek... Böyle acz içindeyken odamda her şey bana küçüklüğümü ve zavallılığımı haykırıyor. Sokağa fırlıyorum. Bir tek yakın çehre görsem de

yanında yürüsem, hiç ses çıkarmadan yürüsem diyorum. Halbuki ara sıra karşılaştığım ahbapları görmemezliğe geliyorum. Hiçbiri bana bu anda yardıma çağrılacak kadar yakın görünmüyor. Bilmem beni anlıyor musunuz?.. Dün size bir sürü şeyler söyledim. Onların manasına bakmayınız... İçimde senelerin biriktirdiğini boşaltmak istemiştim. Siz bana şimdi bahsettiğim bu yakın çehre gibi göründünüz... Vapurda sizi görür görmez: İşte, dört tarafa koşup aradığın, yanına sokulup sessizce yürümek istediğin, işte, hayatın müddetince istediğin insan! dedim. Katiyen yanılmadım. Yanılmış olsam şimdi yanımda bulunmazdınız... Sizin rast gelen delikanlıyla deniz kenarında gezmeye gidecek bir insan olmadığınızı anlamak için zeki olmaya lüzum yok... Buna rağmen, bakınız, yan yana oturuyoruz...”

Biraz durdu. Sonra başını genç kıza çevirerek sordu: “Bundan memnun musunuz?”

Macide güzel, kahverengi gözlerini genç adamın üzerinde tuttu. Onun böyle hüküm beklermiş gibi kımıldamadan duruşu o kadar hoşuna gitti ki, farkında olmadan elini Ömer'in eline dokundurdu ve:

“Memnunum!” dedi.

Bir müddet daha orada, rutubetli taşların üstünde oturdular. Sonra kalktılar ve Saraybumu istikametinde yürümeye başladılar. Bazan gittikleri yol birdenbire tıkanıveriyordu. O zaman geriye dönerek başka bir tarafa sapıyorlar ve tekrar aynı istikameti tutturuyorlardı. Yolda rastladıkları bir simitçiden iki simit aldılar. Ayakları taşlar arasından yeni fışkırmaya başlayan otların arasında kaybolarak ve bazan teneke kutulara çarpıp gürültü ederek bir hayli ilerlediler. Artık ikisi de konuşuyordu. Macide bir müddet Balıkesir”den, Ömer'in annesinden, akrabalarından, tanıdıklarından bahsetti. Kendi evinden ve babasının ölümünden hiçbir şey açmıyor ve Ömer'in de bu mevzua dokunmamasından büyük bir minnet duyuyordu.

Vakit hayli ilerlemiş, güneş arkalarındaki minarelerin hizasına gelmişti. Onlar ara sıra yer değiştirerek hâlâ dolaşıyorlardı. Nihayet yıkılmış bir sur parçasının üstüne tırmandılar. Taşların arasından fırlayan birkaç yabani incir fidanı otomurcuklanmaya çalışıyordu. Elleriyle oyapıştıkları ( taşlar parmaklarında beyaz ve kumlu harç parçaları bırakıyordu.

Burada ta ortalık kararıncaya kadar kaldılar. Sonra başka sokaklardan ve birkaç kere yollarını kaybedip dolaştıktan sonra eve döndüler. Ömer onu gene kapıda bıraktı. Bu sefer sakin ve müsterihtiler. İkisi de gülümsüyordu.

* * *

Sabahlan Ömer'in erkenden Macide'yi karşılaması, onu mektebine bıraktıktan sonra akşamüzeri tekrar alarak eve getirmesi, ara sıra geç vakitlere kadar dolaşıp bazan sakin ve şundan bundan, bazan hummalı konuşmaları günlerce ve hiç aksamadan devam etti.

Ev halkının halinde bir başkalık olduğu Macide'nin gözünden kaçmıyordu. Onlarla fazla temas etmemesine içerledikleri için böyle yaptıklarını farz etmek istedi. Fakat Galip amca gibi ağzını pek nadir açan bir adamın bile bir akşam yemeğinde:

“E, kızım, ne yapmayı düşünüyorsun?” diye sorması onu şaşırttı. Ne yapacağını hiç düşünmemişti. Annesinin herhalde ablalarına taşındığını ve kendisini Balıkesir'e çağırtmak için bir sebep olmadığını zannediyordu. Tatile kadar burada kalacak, sonra Balıkesir'e gidecek ve gelecek sene için belki bir pansiyon, yahut başka bir çare aramaya çalışacaktı.

“Bilmem... Dün anneme mektup yazdım. Cevap bekliyorum!” dedi. Galip amca canı sıkılmış bir tavırla;

“Daha çok beklersin!” diye cevap verdi. “Biz de bir buçuk aydan beri mektup bekliyoruz ama bir şey çıktığı yok... Annenin ne biçim insan olduğunu bilmez misin?.. Ablanla enişten ise aldırış edecek soydan değildir... Şimdiki zamanda herkes derdi üstünden atmaya bakıyor.”

Macide ablasının da, annesinin de ne biçim insanlar olduğunu bilirdi. Büyükçe bir manifatura tüccarı olan eniştesi ise Macide'nin en sevmediği insanlardandı. Ve Macide bu muhabbetin karşılıklı olduğunun farkındaydı. Buna rağmen ailesi hakkında Galip amcanın bu şekilde sözler sarf etmesi, belki hiç alışmadığı için, belki böyle bir münasebetle söylendiği için, onu fena halde müteessir etti. Kendisine hâkim olmasa sofrayı bırakıp kalkacaktı. Fakat böyle yaparsa ufak tefek dargınlıklar çıkarıp yemekten yarım kalkmayı âdet eden şımarık teyzezadesi Semiha'ya benzeyeceğini

düşündü ve dudaklarını ısırarak oturdu. O gece hiçbir şey konuşmadan odasına çekildi ve annesine kısa bir mektup daha yazdı.

Bunu takip eden birkaç günde Macide Ömer'le beraber dolaşmanın sarhoşluğu ile ev halkının ve bilhassa Semiha'nın tavırlarının ayıltıcı soğukluğu arasında mektebe gidip geldi. Kendisine karşı müşfik muameleyi elden bırakmamaya çalışan Emine teyze bile değişmişti. Akşamları “Nereden teşrif küçükhanım?” diye imalı sualler soruyor, karşısındakinin sükütu üzerine: “Eskiden gezip dolaşmaktan hiç hoşlanmadığını söylerdin... Bugünlerde İstanbul seni sardı galiba... Öyle ya, baharda insanın kanı kaynarmış!” diyordu.

Macide kıpkırmızı kesiliyor ve alaycı gözlerle kendisine bakarak: “Nasılsın kardeşim?” diye laf atan Semiha'ya yalancı bir tebessümle: “İyiyim kardeşim!” dedikten sonra hemen ortalıktan kayboluyordu.

Adamakıllı yaz havasını hatırlatan bir günün sonunda gene Ömer'le buluştular. Genç adam dalgınlıktan iki gündür tıraş bile olmamıştı. Bir hafta içinde adamakıllı değişmiş ve zayıflamış görünüyordu. Macide onun “uyuyorum!” demesine rağmen geceleri çok kere yatmadığını tahmin etti ve bu ihtimal onu, Ömer'e karşı duyduğu bütün alakaya rağmen, belki de doğrudan doğruya bu alaka dolayısıyla, memnun etti.

Köprüye indikten sonra Ömer: “Haydi, bir kayık tutup gezelim. Bu gece mehtap var!” dedi. Birkaç hafta evvel bir kıza böyle bir teklifte bulunmak ona dayanılmaz derecede soğuk gelirdi. Şimdi ise bunu gayet tabii buldu.

“Mehtapta gezmekten hep hoşlanırız. Bu sırada yanımızda biri bulunmasını da müthiş surette isteriz, fakat iki aptal herif, romanlarında mehtaplı aşk sahnelerinden bahsettikleri için bu muazzam zevki, bu şiddetli ihtiyacı gülünç buluruz. Görülüyor ki hamakat'”* sade ahmaklara değil, akıllı olduklarını sananlara da hükmediyor!” diye düşündü.

Fındıklı taraflarına yürüdüler. Ortalık kararmıştı. Kayık kiralanan bir yer bulmak için bir hayli dolaştılar. Ara sıra denize doğru sapan dar sokaklardan birine dalıp sahile çıkıyorlar, sandala benzer bir şey göremeyerek tekrar dönüyorlardı. Bir hayli yürüdükten sonra yol birdenbire deniz kenarını takibe başladı. Buralarda büyükçe ve havuz gibi yerler ve

bunların içinde küçük, biçimsiz tekneler gördüler. Ömer ceketini kayıkçıya rehin bırakarak saati on beş kuruştan bir sandal kiraladı. Hemen açıldılar.

Deniz sakindi. Vakit henüz erken olduğu için yanlarından ikide birde ışıklar içinde şirket vapurları geçiyor ve küçük tekneyi hoplatıyordu. Ömründe ilk defa kayığa binen Macide adamakıllı korkuyor, bunu göstermemek için bütün kuvvetiyle dişlerini sıkıyordu. Ömer'in yüzüne ara sıra sahilin ışıkları vurmakta, bazan da her ikisi birden oralarda demirlemiş iri bir vapurun gölgesine girerek zifiri denecek bir karanlığa gömülmekteydi.

Şehirden ve gelip geçen vasıtalardan dökülen sarı, fersiz ışıklar etrafı adamakıllı görmeye mâni oluyor ve suları kirli ve ürkütücü bir renge boyuyordu. Macide elini sandalın kenarından uzatacak oldu fakat yapışkan ve pis bir şeye dokunmuş gibi derhal geri çekti.

Biraz daha açıldıktan sonra Köprü'yü ve iki taraftaki sırtlara tırmanan şehri tamamen gördüler. Manzaranın ihtişamı her ikisini de yerlerinden kımıldamaya ve gözlerini kırpıştırmaya mecbur etti. Anadolu yakasının nispeten fakir ışıklarına karşı Beyoğlu ve İstanbul taraflarında soluk kırmızı noktalar hemen hemen hiç boş yer bırakmamışlardı. Bu noktalardan gökyüzüne doğru adeta aydınlık bir sis yükseliyordu. Asıl rengini belli etmeyen denizi üç dört taraftan saran ve kocaman bir ateşböceği yığınına benzeyen şehir sanki gündüzkinin iki misli büyümüştü. Kulakları, muazzam bir fabrikanın uzaktan gelen gürültüsüne benzeyen uğultular dolduruyordu. Haliç'e doğru uzanan denizi ikiye bölen Köprü, bir zencinin koluna takılmış pırlantalı bir bilezik gibiydi. Her şey usta bir ressam tarafından çizilmiş gibi muntazam ve yerli yerindeydi. Denizin sathını bembeyaz diliyle yalayıp geçen vapur projektörleriyle küçük kayıkların zavallı soluk fenerleri arasında bile bir ahenk vardı. Karanlık her şeyi birbirine uydurmuş, birbirinin içinde eritmişti.

Anadolu sahillerinin üzerinde birdenbire yükseliveren ay bu manzaraya daha esrarlı bir çehre verdi. Bütün ışıkların parıltısı derhal azaldı, fakat güzelliklerinden hiçbir şey kaybetmediler, hatta üzerlerine açık mavi bir tül atılmış gibi daha tatlı, daha mahrem bir hüviyet aldılar.

Kayıktakilerin ikisi de susuyordu. Böyle bir gecenin ancak gençken ve ancak bir defa yaşanabileceğini ikisi de sezmiş gibiydiler. Bir müddet daha kararsızca çalkalandılar. Yavaş yavaş vapurlar seyrekleşmiş ve ay daha yükseklere çıkmıştı. Şehrin fabrikayı andıran uğultusu da azalıyordu. Ömer ara sıra kayığa istikamet vermek için küreklere dokunuyor, sonra başını kaldırıp etrafına ve daha çok gökyüzüne bakmaya devam ediyordu.

Macide bir aralık gözlerini ona çevirdi. Ömer'in sakallı yüzü ay ışığında gümüş bir heykel gibi parlıyor, her zamanki gibi alnına dökülen saçları olduğundan daha açık görünüyor ve denizin esrarlı kımıldamaları gözlüğünün camlarında aksediyordu.

Ömer kürekleri bırakarak duyulur duyulmaz bir sesle konuşmaya başladı: “Böyle bir geceyi bütün varlığımızla içemeyişimizin sebebi kafamızı birçok saçma şeylerin doldurmuş olmasıdır. On bin yirmi bin sene evvelki insanlar gibi olabilsek, tabiatı onların gözüyle görsek muhakkak ki şimdi burada böyle sükünetle oturamazdık. Onlar güneşi, ayı, falanca büyük tepeyi veya filan bulutu ve yıldırımı babalarının hayrına mı Allah yaptılar? Onlar tabiatta saklı duran ruhu bizden iyi anlamışlardır. Halbuki bizim bunu yapmamıza imkân yok. Minimini kafalarımızı ukalaca kitaplar, birbirinden çürük bilgiler, neticesi olmayan hesaplar ve Allah kahretsin, karmakarışık menfaat düşünceleri dolduruyor... Söyle, hangi ilim, hangi şiir, hangi aşk, hangi devlet bu manzaradan daha güzel, daha muhteşemdir? Buna rağmen burnumuzu kaldırmadan bozuk kaldırımlarda yürüyüp gitmekte devam ediyoruz. Dünyadaki insanların acaba kaç binde biri şu anda başını aya çevirmiştir? Halbuki o her şeyi, herkesi görüyor ve gafletimizin üstüne o tatlı, o iyi tebessümünü serpiyor. Dikkatle baksam onun parlak çehresi üzerinde birçok şeyler göreceğimi zannediyorum. Şu dakikada sarı nehir üzerindeki kayıklarında uyuyan yorgun Kulileri, iri Hindistan cevizi ağaçlarının dalları arasında tüneyen papağanları, başlarını Nil'in kırmızı sahillerine yaslayarak dinlenen timsahları ve herhangi büyük bir şehrin herhangi bir eğlence bahçesindeki sevgilisini belinden kavrayan sarhoş kibarzadeleri aydınlatan hep aynı ışıktır. Halbuki ne kadar masum bir yüzü var; harp meydanlarında bağırsaklarını avuçlayarak ölenleri, apartman kapılarının önüne bırakılan çöp tenekelerini karıştırıp gıda arayanları, aynı gecede ikinci âşıkını pencereden içeri almaya çalışanları gördüğü halde güzelliğini ve saffetini muhafaza edebiliyor. Bizler, her gördüğümüz

fenalığın ve rezaletin bir parçasını ruhumuzda ebediyen beraber taşımaya mahküm insanlar, onun yanında ne kadar zavallı ve küçük şeyleriz... Bak, karşıdan dağınık bulutlar geliyor. Çiçek açmış bir erik dalı gibi minimini ve birbirine sokulmuş bulut parçacıkları... Biraz sonra daha çok yaklaşarak ayla çapkınca bir oyuna girişecekler... Bu bulutlan üstümüze doğru sürükleyen rüzgârı gözünüzle görmüyor musunuz? Ben görüyorum, bize doğru geldiğini, bizi de şimdi yerimizden alarak uçurmaya başlayacağını sanıyorum. Aynen sizinle ilk konuştuğumuz akşamdaki gibi hafifim... Her şey bana başka türlü görünüyor; size öyle değil mi? Her şey bizim ruhumuza tabi... Demin korkunç görünen sulara bakın, nasıl insanı çeken bir yüz almışlar. (İrkmek şöyle dursun, derhal bunlara gömülmek istiyorum. Suların dibine doğru yapılacak bir seyahatin bana, çocukluğumdan beri muhayyilemi odolduran harikalı Odünyalardan birini göstereceğini zannediyorum. Aşağıya doğru tatlı bir süzülüşle kayarken tesadüf edeceğim şekilsiz ve yumuşak mahlukları, yeni doğmuş bir kuzuya dokunur gibi, ihtimamla okşayacağımı, irili ufaklı balıklarla göz göze gelip gülüşeceğimizi ve dipteki yosunları kadın saçları, taş ve kumları mücevher taneleri gibi avuçlarımda tutacağımı biliyorum. Niçin bu sözlerime gülmüyorsunuz? Benden hiç korkmuyor musunuz? Halbuki omuzları üzerinde benimki kadar hummalı bir baş taşıyan insanlardan korkulmalıdır... Onlar dünyanın en fena ve en iyi mahluklarıdır. Fakat niçin insanlardan ve kafalarından, ah, kafalarından bahse başladım. Bunları bırakalım ve etrafımıza bakalım. Her şey nasıl birbiri içinde erimiş gibi. Şu anda şu kayığı denizden aşırmak mümkün müdür? Parmakların ele bitiştiği gibi bu yumuşak sulara yapışmamış mı? İnsan nasıl olur da şu karşımızdaki ışıkların küçük bir hareketle söndürülebileceğine inanır? Bulundukları yere ebediyen mıhlanmış gibi durmuyorlar mı?.. Ve biz... Kendimizi bu geceden ayırmaya muktedir miyiz? Fakat ne garip, şimdi küreklere sarılarak sahile dönmeye ve insan kokan sokaklardan geçerek evlerimize gitmeye mecburuz. Hatta bunu hemen yapmamız lazım. Çünkü vakit geçti. Sevgili teyzelerimiz, amcalarımız var...” Burada ağlar ve haykırır gibi bir sesle devam etti: “Dostlarımız, âmirlerimiz, işlerimiz, derslerimiz var... Allah kahredesi hayatımız var!..” Yerinden fırladı. Küçük sandal birdenbire çalkalandı ve Ömer tekrar oturarak iki yanma tutundu. Sonra yavaş bir sesle, başını ileri doğru uzatarak:

“Ne yapıyorsunuz? Niçin ağlıyorsunuz?” diye sordu. “Görmüyor musunuz, bu geceden ve bu tabiattan ayrılmak sizi ağlatıyor. Sakın elinizi gözlerinize götürmeyiniz... Ay altında ağlayan gözlere dokunmaya hiç kimsenin, hatta sizin bile hakkınız yoktur. Bu gecenin bu kadar harikulade bir sonu olacağını ben bile tahmin edememiştim. Yanınıza gelip sizi yakından görmek istiyorum.”

Tekrar ayağa kalktı. Kürek çektiği yerin üzerinden ayağını aşırarak Macide'nin önüne oturdu, genç kızın yüzü, evvelce de birkaç kere gördüğü gibi, tamamen hareketsizdi. Gözleri dümdüz ileri bakıyor ve kirpiklerinden soluk yanaklarına muntazam fasılalarla yaşlar süzülüyordu.

Ömer onun ellerini yakalayarak baktı. Beyaz, dar ve oldukça zayıftı. Bu el birçok güzel kadınlarda gördüğü yumuşacık, pembe fakat şişirilmiş bir eldiven gibi şekilsiz ve kemiksiz ellerden değildi. Parmakların ele bitiştiği yerde çukurlar değil, hafif kabarıntılar vardı. Bilekten parmaklara doğru adaleler, incecik damarlar uzanıyor ve biraz dokununca kemikler hissediliyordu. Kesik tırnakları ne bir söğüt yaprağı kadar uzun, ne de bir gelincik yaprağı kadar genişti. Uçlarına doğru incelen parmakların nihayetine gayet tabii şekilde yerleşmişlerdi. Ömer hiçbir şey söylemeden Macide'nin iki elini birden ağzına götürdü ve parmaklarının ucunu yavaşça, dudaklarını değdirmekten korkar gibi öptü. Macide elinin birini usulca çekti, delikanlının yumuşak ve kumral saçlarında uzun müddet gezdirdi.

Sahile döndükleri zaman sandalcıyı telaşla kendilerini bekler buldular. Ömer kaç saat bindiklerini filan sormadan elli kuruş verdi ve kayıkçı ses çıkarmadan Ömerin ceketini iade etti.

Yavaş yavaş yürümeye başladılar. Sokaklar tenhaydı. Bütün dükkânlar kapandığına göre saat dokuzu geçmiş olacaktı. Caddenin iki tarafındaki birkaç kahvede esnaf kılıklı adamlar, ameleler, tayfalar oturuyorlar, baş başa verip konuşmak, yahut kâğıt oynamakla vakit geçiriyorlardı. Ara sıra gecenin sessizliğini parçalayan müthiş gürültüler yaparak yanı başlarından geçen tramvaylarda tek tük yolcular vardı. Karaköy'e yaklaştıkları sırada yan sokaklardan gramofon sesleri ve pek kuvvetli olmayan münakaşalar duyuldu. Her ikisi de önlerine bakarak yürüyorlardı. Sokak lambalarının ışığı altında yan yana uzanan ve ince su yollan gibi parlayan tramvay raylarına ve Sayısız ayak ve tekerleğin aşındırdığı esmer parkelere gözlerini

dikmişlerdi. Kaldırımların yeknesak manzarasını bazan kapağı açık yatan boş bir cıgara paketi, bazan da herhangi bir yerde herhangi bir sebeple açılmış bir çukur bozuyordu. Köprü'yü ve Yenicami kemerini geçtikten sonra sokaklar daha tenhalaştı. Güzel vitrinli karanlık dükkânlar pis tahta kepenklerin arkasına saklanmışlardı. Macide'yle Ömer'in ayak sesleri birbirine karışıyor ve iki taraflarındaki duvarlara sürtünerek etrafa yayılıyordu. Beyazıt meydanına gelince bir an durdular ve havuzda zavallı bir halde yatan mehtaba baktılar. Biraz evvelki muhteşem ahbaplarının bu hazin hali onları şaşırt. Hatta Ömer bile söyleyecek söz bulamıyordu. Oralara dizilmiş kanepelerin üzerinde birkaç serseri ve birkaç “gece kızı” uyuşmaya çalışıyorlardı. Mırıltı halindeki sesleri, yerlerinden kımıldadıkça ayaklarının altında ezilen fıstık kabuklarının çıtırtılarına karışıyordu. Saçı sakalı dağınık, sefil bir ihtiyar havuzun kenarına oturmuş, göğsünü açmış, elektrik lambasıyla mehtabın müşterek ziyası altında bitleniyordu. İki sıska çocuk büyük bir ağacın dibinde ve birbirlerinin kucağında uyumuşlardı. Biraz aşağıdaki kahvelerde hâlâ münakaşa eden ve sarhoşluklarından ayılmaya uğraşan avare münevverler görünüyordu.

Macide, Ömer'in koluna asılmış gidiyordu. Kafasında hiçbir şey yoktu. Daha doğrusu, bir şey düşünmüyor, sadece muhayyilesinde birbirini kovalayan levhaları seyrediyordu. Maddi hayatla bir tek alakası vardı: Şu anda Ömer'in kolunda olduğunu ve bu kolu sımsıkı tuttuğunu biliyordu. Gözleri yarı kapalıydı. İçinde hâlâ deminki ağlamanın verdiği hafiflik ve onu takip eden bir saadet hissi devam ediyordu. Böyle konuşmadan yürümenin de uzun sözler kadar birbirlerine ruhlarını açmaya yardımı olduğu muhakkaktı.

Şehzadebaşı'na geldikleri zaman sağdaki yollardan birine saptılar. İleride görünen eski ve kocaman su kemerlerinin dibine, yıkılacak gibi duran, esmer ve küçük evler yaslanmıştı. Bunların yosunlu kiremitlerinde boğulan ay, pencerelerin minimini camlarında tekrar canlanmaya çalışıyor ve kemerlerin üzerinde çıkan bir sürü irili ufaklı nebatı, gökyüzüne yapıştırılmış kabartmalar haline getiriyordu.

İki katlı ahşap evin önüne gelince bir müddet durdular. Her ikisinde de garip bir sıkıntı vardı. Konuşmak istiyorlar, fakat söyleyecek söz

bulamıyorlardı. Sanki akşamdan beri gördükleri ve hissettikleri şeyler omuzlarına çökmüş onları eziyordu.

Ömer, Macide'nin elini yakaladı. Onunla oynamak, onu okşamak ve bu esnada aklına geleceğine emin olduğu ayrılık cümlelerini fısıldamak arzusundaydı. Fakat Macide onun bu hareketini, belki de bile bile, yanlış anladı ve Ömer'in elini kuvvetle sıkarak:

“Peki, allahaısmarladık...” dedi.

Ömer hiç sesini çıkarmadan genç kızın yüzüne baktı. Bir şeyler düşündüğü ve söylemek istediği belliydi. Sonra vazgeçmiş gibi gülümsedi ve:

“Allahaısmarladık” diyerek elini çekti.

* * *

Macide'ye kapıyı açan Fatma:

“Aman, küçükhanım, nerede kaldınız?.. Sizi bekliyorlar... Enişteniz pek hiddetli!” dedi.

Macide omuzlarını silkti. Eniştemin hiddetinden bana ne, demek isüyordu. Fakat Fatma sözüne devam etti:

“Yukarı kat sofasında oturuyorlar. Galiba bugün annenizden mektup gelmiş... Aralarında okudular, konuştular, bir daha okudular... Küçükhanım bile uyanık...”

Macide merak etmeye başlamıştı. Yeni ve fena bir haber mi acaba, diye düşündü. Merdivenleri süratle çıkarak yukarı kat sofasına geldi.

Alçak bir sedirde Emine teyze ile Galip amca oturmuşlar, lakayt görünmeye çalışan bir tavırla bekliyorlardı. Ortadaki küçük masanın başında, elindeki romana dalmış gibi duran Semiha vardı. Emine teyze Macide'yi bir müddet keskin gözlerle süzdükten sonra:

“Kızım, bana baksana!” dedi. “Bu vakitte nereden geliyorsun? Vakit gece yarısını geçti...”

Macide şaşkın şaşkın etrafına baktı. Semiha romanına daha çok dalmış, Galip amca gözlerini döşemenin pek ehemmiyetli bir çivisine dikmişti. Emine teyze devam etti:

“Kaç zamandır sesimi çıkarmıyorum. Bir sonu gelecek herhalde diyorum, ama, maşallah bizim uslu, ciddi kızımız gün günden beter oldu. Sanki evimizde pişen yemekler kendine layık değilmiş gibi dışarlarda karın doyurmalar, gece yarısı kimselere görünmeden gelip sabahleyin kimselere görünmeden sıvışmalar. Komşular gelip gelip seni anlatmaya başladılar; kimisi Beyoğlu'nda bir delikanlı ile gördüğünü, kimisi yaşlı bir beyle saza gittiğini söylüyor. Ne yalan söyleyeyim, evvela inanasım gelmedi. Soyun sopun malum. Ailemizden elhamdülillah şimdiye kadar dile gelmiş kimse yoktur. Velakin bütün Müslümanlar yalancı değil ya... Yemin kasem ederek anlattılar... Bir değil, beş değil... Sen aklını başına toplayasın diye bekledik... Ama daha fazlasına müsaademiz yok. Allah rahmet eylesin, merhum babanın iki eli yakamdadır. Namusunu bize emanet etti. Ben ne bileyim! Hiç böyle olacağa benzemezdin...”

Emine teyze sözünün sonunu getiremiyordu. Galip amcaya “hadi, sen söyle!” der gibi birkaç kere baktı. Yaşlı adam yerinde biraz kımıldayıp düşündü. Bu sırada sofada derin bir süküt hüküm sürüyordu. Macide ayakta durarak bekliyor, ara sıra etrafına bakıyor ve boyuna dudaklarını ısırıyordu. Galip amcanın bir türlü ağzını açamadığını gören Emine hanım tekrar söze başladı:

“Bak kızım, baban merhum öldü. Allah gani gani rahmet eylesin. Artık eski günler geçti... Bugün annenden mektup aldık. Dertli kadın, ne yazdığını bilmiyor...”

Galip efendi mırıldandı:

“Evet, bizim yazdıklarımıza bir cevap yok. Aman kızım üzülmesin, bir şeyler duyurmayın deyip duruyor...”

Emine teyze insafsız bir alayla:

“Aman, merak etmesin, kızının üzüldüğü filan yok...” dedi. Macide bu sırada Semiha'nın hafif hafif fıkırdadığını duydu. Biraz evvelden beri içini dolduran tiksinme hissi son haddini buldu. Bu münakaşanın, ne şekilde

olursa olsun, ne pahasına olursa olsun bir an evvel bitmesini istiyordu. Sakin olmaya çalışan bir sesle:

“Mektubu görebilir miyim?” dedi.

Emine hanım Galip efendi ile sözleştikten sonra:

“Görüp ne yapacaksın?.. Bize yazılmış... Birbirini tutmaz sözler.” Macide sinirlendi:

“Fakat görmem lazım değil mi?”

“Pek merak ediyorsan gider uzun uzun konuşursun!”

Galip amca hemen atıldı:

“Öyle ya... Öyle ya... Hemen Balıkesir'e döner, her şeyi öğrenirsin!”

Macide kafasına doğru bir şeylerin yükseldiğini hissetti. Boğulacak gibi oldu. Verecek cevap bulamıyor, odasına kaçıp sükünetle düşünmek istiyordu. Fakat bir taraftan da bu işin şu anda bir neticeye bağlanması lazımdı. Bunların ağızlarının altındaki baklayı çıkarmalarını beklemeliydi. Bu gece böyle karşılanmasının sebebi herhalde sadece geç gelmesi değildi. İtidalini toplamaya çalışarak sordu:

“Annem Balıkesir'e dönmemi yazıyor mu?”

Emine hanı m boş bulunarak:

“Hayır!” dedi, sonra tashihe çalıştı...

“Şey, yani bir şeyler yazıyor... Ama sonu ona varıyor...” Galip amca gene homurdandı:

“Tabii, sonu ona varıyor. İnsan İstanbul'da hava ile yaşamaz ki... Valide hanımın bunlardan bahsettiği yok. İki aydır...”

Emine teyze keskin bir göz atarak kocasını susturdu ve kendisi söze devam etti:

“Mesele burada değil... Böyle şeylerin lafı mı olur?.. Evimizde iki lokma yemeğimiz var Allah'a şükür... Sen bize yük olacak değilsin ya... Allah

göstermesin, aklına sakın böyle şeyler gelmesin...” Galip amca tasdik etti:

“Tabii, tabii... Bir boğazın ne ehemmiyeti var ki... Zaten annen de yazıyor. Babanın hesapları tasfiye edilince her şeyi düzeltiriz, diyor...” Sonra kendi kendine mırıldandı: “Merhumun hesapları da pek tasfiye edilecek soydan değildi ya... Hem bu tasfiyeden sonra bakalım ortada bir şey kalacak mı?”

Emine hanımın yeni ve daha keskin bir işaretiyle sustu ve içini çekti. Macide gözlerini teyzesine dikmişti. İptidai zekâsıyla karşısındakini kandırmaya, asıl maksadını saklamaya çalışan ve bunda pek az muvaffak olan ihtiyar kadın Macide'ye bu âna kadar hiç böyle iğrenç görünmemişti. Düşündüklerini saklamayarak dışarı vuruveren zavallı Galip amca, karısına nazaran çok daha dürüsttü. Emine teyze aynı yapmacık hassasiyetle tekrar söze başladı:

“Dedim ya, mesele böyle şeylerde değil... Fakat ortada ailemizin şerefi var... Doğrusunu istersen, ben annene yazacağım ve kızının yaptıklarından haberin olsun, gönlün razı ise burada bırak, değilse çaresine bak, diyeceğim...”

Macide bir müddet daha ayakta durdu. Evvela önüne, sonra oradakilerin yüzüne baktı. Halinde kararlı bir sükünet vardı. Semiha kitabını masanın üzerine bırakmış, saklamaya lüzum görmediği bir memnuniyet ve tebessümle teyzezadesini seyrediyordu. Galip amca çenesini gere gere esnedi. Macide hiçbir şey söylemeden döndü ve odasına girdi.

Dışardaki ayak tıpırtılarından sofadakilerin de hemen kalkıp odalarına gittiklerini anladı. Pencere kenarına oturdu. Ay adamakıllı yükselmişti. Macide başını cama yaklaştırarak ona baktı. Soluk ve lakayt ışığını rastgele her tarafa dağıtan ve yeryüzünün en korkunç hadiseleri karşısında bile alaycı sükütunu muhafaza eden bu parlak cisim, biraz evvel denizde Ömer'le beraber seyrettikleri ve insanı kendinden geçecek kadar sarhoş eden o güzel ve manalı ay mıydı?

Yavaşça yerinden kalktı. Evin her tarafını derin bir sessizlik kaplamıştı. Ayaklarının ucuna basarak yatağının yanma geldi, diz çöktü ve karyolanın

altından küçük, siyah meşin bavulunu aldı. Birkaç parçadan ibaret eşyasını onun içine gayet muntazam şekilde yerleştirdi. Sırtındaki entariyi de çıkararak oraya koydu ve kahverengi kazağı ile kareli eteğini giydi. Halinde hiç heyecan ve telaş yoktu. Pardösüsünü sırtına geçirdikten sonra bir müddet daha odada kalıp etrafına bakındı. Yatağının ayakucunda duran notaları alarak, tekrar açtığı bavula koydu. Bir daha buraya ayak basmak istemediği için lüzumlu bir şeyi unutmaktan korkuyor ve sokaktaki lamba ile ayın pek az aydınlattığı odada her tarafı gözleriyle araştırıyordu. Hiçbir şey bırakmadığına emin olduktan sonra tekrar pencerenin yanına gidip oturdu ve çantasındaki paraları saydı. Yirmi lirası ve bir miktar ufaklığı vardı.

Kalktı, oldukça ağırlaşan bavulunu yakalayarak dışarı çıktı. Kimseyi uyandırmaktan korkmuyordu. Hatta bunu biraz da istiyordu. Şimdiye kadar hiçbir yerde, hiç kimseden görmediği bu muamelenin hasıl ettiği şaşkınlık ve sersemlik geçmiş, yerini dişlerini sıkan bir iradeye bırakmıştı. Ev halkını düşündükçe derin bir istihfaf duyuyor ve dudaklarının arasından sadece:

“Terbiyesizler!” kelimesi çıkıyordu. Biraz evvelki lafları hatırlamaktan bile tiksiniyordu.

Merdivenleri yavaş yavaş, elektriği açmadan indi. Alt kat sofasında yatan Fatma karanlıkta başını kaldırarak:

“Siz misiniz küçükhanım?.. Gidiyor musunuz?” diye sordu. Macide kısaca:

“Evet.” dedi ve sokak kapısına inen merdivene yürüdü. Fatma gömleğiyle kalkmış, arkasından geliyor ve mırıldanıyordu:

“Vah vah küçükhanım!.. Bu vakitte nereye gidilir ki!.. Ama doğru... O laflardan sonra insan taş olsa yerinde duramaz... Allah yardımcınız olsun...”

Macide kapıyı açtı. İçeri sokak lambasının ışığı vurdu ve Fatma'nın iri, çatlak ayaklarını aydınlattı. Macide elini uzatarak:

“Allahaısmarladık Fatma!..” dedi.

Yaşlı hizmetçi kız onun elini acemice sıktıktan sonra başını yakalayarak yanaklarından öptü.

“Allah selamet versin küçükhanım, Allah selamet versin!” dedi. Macide kapıyı arkasından çekti.$kitap$, 1963) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 11, $kitap$12. Bölüm$kitap$, $kitap$Kapıdan sokağa inen merdivenlerde bir müddet durup bekledi. Ne yapacağını, nereye gideceğini bilmiyordu. Cebindeki para onun bir iki gün otelde kalmasına ve sonra... Balıkesir'e gitmesine yeterdi.

Birdenbire durakladı. Ne hazırlanırken, ne de evden çıkarken Balıkesir'e dönmeyi aklına bile getirmemiş olduğunu fark etti... Yalnız gitmek, bu evden kaçıp gitmek istemişti... Nereye?.. Bunu hâlâ bilmiyordu. Balıkesir aklına gelince tüyleri ürperdi. Orası daha mı iyiydi?.. Ne münasebet! Artık kendi evleri yoktu ki... Eniştesinin yanma gidecekti... Annesiyle beraber orada kalacaktı.. Demek babasının işleri tasfiye halindeydi. Herhalde Galip amca, tasfiyeden sonra ortada bir şey kalacak mı, derken boş laf etmiyordu.

Genç kızın kafası, biraz evvel yukarıda teyzesinin laflarını dinlerken olduğu gibi, sislenmeye, zonklamaya başladı. Yorgun bir şekilde kapadığı gözlerinin önünden birçok levhalar geçiyordu. Yılışık ve sonradan görme tavırlarıyla manifaturacı eniştesini, herkesi, hatta anasını ve kardeşini bile kıskanan ablasını ve bir aralık da denizi gördü... Akşam kayıktayken kendisine evvela korkunç gelen, sonra, mehtabın ve Ömer'in sözlerinin tesiriyle daha tatlı bir yüze bürünen ve derinlerini merak ettiren denizi...

Kesik ve sık nefesler alıyordu. Dizleri dermansızlaşmıştı. Oraya, basamakların üstüne oturmak üzereydi. Birdenbire garip bir ürpermeyle gözkapaklarını kaldırdı. Sesi boğazına takılarak, fakat sebebini anlayamadığı bir sevinç ve hafiflikle:

“Siz burada mıydınız?.. Ne yapıyordunuz? Nereden geldiniz?” dedi.

Ömer bir şey söylemeden bakıyordu. Dudaklarının kenarında o zamana kadar Macide'nin hiç görmediği hazin bir gülümseme vardı... Kolunu uzattı. Macide elini verdi ve merdivenleri indi. Yüzleri, birbirlerinin nefesini hissedecek kadar birbirine yakındı. Göz gözeydiler. Bu esnada, saatlerce konuşmanın başaramayacağı kadar çok şeyler üzerinde anlaştılar.

Macide gözlerini yere çevirerek tekrar sordu:

“Beni mi bekliyordunuz?” “Evet...” Ömer bir müddet sustu. Sonra:

“Bu akşam sizin tekrar geleceğinizi biliyordum” dedi. Yürüdüler. Ömer ancak tramvay yoluna geldikleri zaman:

“Ben ne sersem mahlukum yarabbi!” diyerek Macide'nin elinden ağır bavulu almayı akıl etti. Bir müddet konuşmadan ilerlediler. Sokaklar, biraz evvel geçtiklerinden daha tenha ve daha sessizdi. Artık son tramvaylar da yerlerine çekilmişler ve parkelerin arasında bıçakla açılmış dört yarık gibi parlayan raylarını birkaç saatlik bir istirahate terk etmişlerdi.

Ömer bavulu yanına bırakarak durdu:

“Nasıl olduğunu kendime bile izah edemiyorum” dedi. “Fakat bir his bana bu gece civarınızdan ayrılmamamı söyledi. Birkaç kere köşeye kadar gittiğim halde tekrar dönüp geldim. Her akşam, sizi evinize, daha doğrusu o eve bıraktıktan sonra içimde hoş olmayan bir his belirirdi. Emine teyzelerin evinde, hele sizin gibi bir insanın uzun müddet kalamayacağını, bu kalışın bir akşam çirkin bir sona varacağını seziyordum. Şimdi ev halkı uyanıksa acaba Macide'ye nasıl gözlerle bakarlar, diye düşünüyor ve sizin yerinizdeymiş gibi ürperiyordum. Sizi bırakıp dönerken içimi hep bu his doldururdu, fakat hiç bu geceki kadar kuvvetli ve böyle kanaat halinde olmamıştı...”

Bavulu alarak tekrar yürümeye başladı... Gözleri ilerde, konuşmasına devam etti:

“Bir türlü ayrılıp gidemedim. Ya bana muhtaç olursa, dedim! En küçük bir hadisenin bile, ne zaman olursa olsun, size hemen evi terk ettireceğini biliyordum. Hayret etmeyin... Ben sizi kendim kadar tanıyorum. Belki de daha iyi...”

Bavulu bir elinden öbür eline aldı ve başını Macide'ye çevirerek güldü:

“İşte görüyorsunuz ki, hislerim beni aldatmamış” dedi. “Ruhlarımızın birbirine ne kadar bağlı olduğunu anlıyor musunuz!..”

Macide sadece:

“Hayret ediyorum!” dedi. Ömer sebepsiz kızararak: “Ben de” diye mırıldandı.

Ve derhal düşünmeye başladı:

“Ne halt ediyorum?.. Niçin böyle aptalca sözler söylüyorum? Evet, bu gece onu bekledim. Evet... Bu sefer hakikaten bir şey bana buralardan ayrılmamamı söyledi. Bu kadarı iyi., doğru... Fakat bundan istifadeye kalkmak, bütün sükünetine rağmen bu anda muhakkak ki dimağında fırtınalar geçen kızı, böyle en zayıf anında en cahili olduğu taraflarından avlamaya çalışmak... Ne bayağılık... Sizi kendim kadar tanıyorum... Bundan daha büyük bir zırva olur mu? Kendimi ne kadar tanıyorum ki?.. Ne basit lıilelere başvurdum: Bu gece bana muhtaç olacağınız içime doğdu... Yani bana malum oldu... Aman yarabbi... Demek ki içime doğdu... Şu halde ruhlarımız birbirine ne kadar bağlıymış görünüz... Eğer ruhların bağlılığı böyle ispat ediliyorsa vay o ruhlara... Ne lüzumu vardı... Bu hilelere muhtaç mıydım? Bak yanımda ne kadar sükünetle ve itimatla geliyor... Böyle bir insanı ahmakça kafese koymaya çalışmak neden? O, bu kadar kolay inananlardan değil ki... Nitekim “Hayret ediyorum!” dedi. Neden? Bu tesadüfe mi hayret etti acaba? Yoksa... benim böyle sözlere müracaat edişime mi?.. Bu daha akla yakın... Bu “Hayret ediyorum!” sözünde bana yüzde yüz itimat yoktu... Manevi hayatımızda, bizim pek de haberimiz olmadan, birtakım hadiseler cereyan ediyor... Bu doğru... İnsan ruhları arasında, şuurun pek de karışmadığı bazı münasebetler var... Bu da doğru... Buna benzer daha birtakım şeyler var ki, hadi onlara da doğru diyelim... Fakat bunları arzularımızın hizmetkârı olarak kullanmaya kalkmak, tam hâkimi olmadığımız şeyleri hilelerimize alet etmeye çalışmak... Onların mahiyeti hakkında en küçük bir fikrimiz olmadığına delil değil midir?”

Kaşlarını çatmış, düşündüklerini tasdik eder gibi başını sallayarak yürüyor ve kafasının her tarafını araştırarak hücum edilecek noktalar bulmaya ve nefsini ithama devam etmeye çalışıyordu:

“Daha ileriden başlayalım... Bu akşam Macide'nin bana muhtaç olabileceği düşüncesi nereden geldi? Her akşam ayrılırken içimde böyle endişeli fikirlerin dolaştığını söyledim... Yalan değil... Ben Emine teyzemi bilirim. Bu kızcağızın birkaç kere eve geç gelmesi onlara iğneli laflar söylemek fırsatını verebilir... Babasının ölümü üzerine gayet tabii olarak alınganlığı artan Macide'nin, küçük bir sözü büyütüp neticesi ağır kararlar vermesi pek muhtemeldir... Verdiği kararı yapmakta hiç tereddüt etmeyecek bir insan olduğu da belli... Fakat bu akşam nasıl oldu?.. Her zamanki gibi ayrıldık. Ağır ağır geri döndüm ve tramvay caddesine çıktım... Burada birdenbire o fikir kafama geldi... Daha doğrusu o korku: Ya bu gece bir şeyler olursa ve Macide yalnız kalırsa... Fakat nereden geldi? Her zamanki gibi geri dönüp yürüdüm... Hiçbir başkalık yok muydu?.. Evet, hiçbir fevkaladelik yok muydu?.. Ah yarabbi, nasıl yoktu... İşte...”

Yüzü güldü. Bu, memnuniyetten ziyade kendini istihfaf&: eden bir gülüştü.

“Her akşam ne yapardım? Evin önünden tramvay caddesine kadar olan kırk elli metreyi ağır ağır yürür, arada sırada durur, şimdi merdivende... şimdi odasının kapısında, şimdi odasında, diye tahminlerde bulunurdum... Ben onu muhayyilemde odasına soktuğum anda ekseriya garip bir tesadüfle Macide'nin elektriği de yanardı... Bu akşam gene aynı şeyi yaptım... Fakat “Şimdi odasında!” dediğim zaman dönüp bakınca elektrik yanmadı. Biraz bekledim, gene yanmadı. Ben kendi kendime: Herhalde vakit geç olduğu için karanlıkta soyunup yattı, dedim. Fakat genç kız odasına girmeden evvel herhangi biri tarafından alıkondu ise o zaman da ışık yanmayabilirdi... Ben bunu düşünmedim... Fakat ne malum, belki de düşündüm. Muhakkak olan taraf, içimdeki telaşın bu andan itibaren başlamış olmasıdır. Her akşam yanan ışığın bu akşam yanmaması bir fevkaladelik miydi? Tabii... Şu halde kafam benim haberim olmadan bunun üzerinde durdu, bu fevkaladeliğin sebeplerinin belki başka şeyler olacağını düşündü ve beni o nereden geldiğini anlayamadığım telaşa, korkuya düşürdü... Bunun harikuladelik neresinde?.. Bunun ruhların yakınlığı ile münasebeti ne? Acaba Nihat haklı mı? Ben sahiden topraktan uzak mı düşünüyorum? Fakat zannetmem... Herkes aşağı yukarı böyle... Kusurlarımı başkalarında da görmekle ne değişecek sanki...”

Bavulu tekrar bir elinden öbürüne aldı ve bu sırada: “Acaba nereye gidiyoruz?” diye düşündü. “Herhalde bize... Pek tabii olarak bize... Başka ne yapabiliriz? Hayatlarımızın birleşmesi mukadderdi. Böyle beklenmedik bir şekilde birleşmesi daha iyi oldu. Ah yarabbi... Onu ne kadar seviyorum... İşte benim yanımda... Elleri bana dokunuyor, adımlarında en küçük bir tereddüt bile olmadan bana geliyor, benim evime, benim yatağıma geliyor... Bundan daha harikulade ne olabilir? Nasıl sabrediyorum, nasıl oluyor da hemen boynuna sarılıp yüzünü, gözünü ağlayarak, teşekkür ederek öpmüyorum? Hayatımın bundan sonraki kısmını düşünmek bile beni korkutuyor... Şu saadet karşısında duyduğum korku... Onu bir an evvel kollarımın arasında tutmak... Yahut sadece yüzüne bakmak, uzun uzun ellerini okşamak ve artık beraber, her zaman için beraber olduğumuzu bilerek karşı karşıya oturmak... Bu artık bir hakikattir, halbuki ben şimdiye kadar bunu tahayyül etmekten bile çekiniyordum. Fakat şimdi de fazla ileri gitmek doğru olmaz. Meselenin çirkin ve adi olmaya istidat gösteren bir tarafı var. Babası ölen ve akrabasının evinden aşağı yukarı pek arzusu ile çıkmamış olan bir kızı himayeme almış sayılırım.. Bu lütuftan dolayı ondan bir şeyler istemeye hakkım olduğunu düşünürsem, yahut ona böyle bir şeyler düşündüğüm hissini verirsem çok feci olur... Vay, vay, vay... Ne kadar düşünüyorum... Kafamdan neler, ne sefil şeyler geçiyor. Bu kız benim içimi bütün çirkinliğiyle beraber görürse, bir gün bile oturmaz...” Birdenbire Macide'ye dönerek:

“Yoruldunuz mu? Benim evim epey uzak... Daha gideceğiz.. Ta Beyoğlu'nda, Taksim'e yakın!” dedi.

Benim evim derken gözünün önünde beliren manzara onu iğrendirdi. Madam, son zamanlarda onun minimini odasını düzeltmeye bile tenezzül etmiyordu. İçinde bir kişinin zor dolaştığı bu perişan, bu sefil, bu karanlık odaya ne cesaretle bir başka insanı da alıp götürebiliyordu?

“Ben çılgınım... Ben ne halt ettiğimi bilmiyorum... Bir insanın mukadderatını kendime bağlarken bunun sonunun nereye varacağını bir an bile düşünmüyorum... Yarın o benim karım olacak... Yanımda otuz beş kuruşum var... Otuz beş kuruş... Bir kişiye bir öğle yemeği zor yedirir... Yarından itibaren ev besleyeceğim... Bir karım olacak ve ben ona bakacağım... Hem nasıl bir karım?.. Şimdi, bir küçük işaretiyle derhal

ölebileceğimi yüzde yüz bildiğim bir karım olacak... Halbuki ben ona, canımı falan vermeyi bırakalım, doğru dürüst bir sabah kahvaltısı bile temin edemeyeceğim... Buna rağmen aldım, hiçbir şeyden haberi olmayan bu güzel, bu zavallı mahluku yanımda sürükleyip götürüyorum... Benim evim epey uzak, dedim... Hiç ses çıkarmadı... Demek bize gittiğini biliyor ve bunu kabul ediyor... Bu kadar kolay kabul etmesi de pek hoş değil... Acaba mukadderatın kendisine oynadığı oyunlara kızdı da talihinden bir nevi intikam almak için kendini kurban mı ediyor? Onun zihninden böyle bir şey geçtiğim bilsem derhal yanımdan iter ve başımı alıp kaçarım... Ben sadaka istemem... Beraber gelmesinde beni sevmesinden, her şeyi unutacak kadar beni sevmesinden başka en küçük bir sebep daha varsa her şey bitti demektir. Hemen bunu soracağım.”

Başını genç kıza çevirdi ve heyecandan sesi kısılarak sordu:

“Niçin benimle beraber geliyorsunuz? Bana hemen söyleyin, bir tek kelimeyle... Deli olacağım!”

Macide hazin bir gülümsemeyle: “Ne yapabilirim?” dedi, sonra ilave etti: “İstemiyor musunuz?”

Bu “İstemiyor musunuz?” kelimesinde, genç kızın nefsine hâkimiyetinde, bütün gururuna rağmen öyle hazin ve çaresiz bir eda vardı ki, Ömer biraz evvel düşündüklerinin hepsini unutarak haykırdı:

“İstemiyor muyum?.. Bunu nasıl söylüyorsunuz? Ben hayatta sizden başka hiçbir şey istiyor muyum?.. Sizden başka ne var ki ne isteyeyim?.. Böyle söylemeyin... Münasebetlerimizde, emin olun ki, siz daima veren ve ben daima borçlu olan tarafız... Hiçbir zaman, hiçbir suretle aklınıza böyle şeyler getirmeyin... Sizin için ölsem bile, bana uğrunuzda ölmek müsaadesi verdiğiniz için yine size minnettar olmalıyım... Fakat söyleyin... Niçin benimle beraber geldiğinizi bir kere daha söyleyin!”

Ömer bavulu bırakarak ellerini ona uzatmıştı. Macide delikanlının ellerini yakaladı, onu kendine doğru çekti, ona sokuldu ve kulağına fısıldar gibi:

“Sizden başka hiç kimseye inanamıyorum... ve... sizi seviyorum!” dedi.

Bu sözlerden sonra yüzünü göstermekten utanır gibi başını Ömer'in omzuna Sakladı. Ömer ilk defa olarak onun ellerinden başka bir yerini, saçlarını ve biraz da şakaklarının saçlara bitiştiği yerleri öptü.

Bir müddet bavulun üzerine yan yana oturarak dinlendiler. İçlerinde çalkalanan denizin durulmasını bekliyor gibiydiler. Ömer ara sıra bir kolunu genç kızın omuzlarına uzatıyor, boynundan dolaştırdığı eliyle çenesinden tutarak yüzünü kendine çeviriyor ve sokağın yarı karanlığında mat bir renk alan bu güzel ve ince çehreye bakıyordu. Her ikisi de gülümsüyorlardı. Bu tebessümlerinde, şu anda duydukları nihayetsiz saadet hissinden başka hiçbir şey yoktu. Macide Ömer'le beraber yürüdükleri ilk akşamı hatırladı. O zaman genç adamı dinlerken vücudunu kaplayan, çenesini kilitleyen sıtmayı yine hissetmeye başlamıştı. Her tarafı titriyor, damarları kızgın teller halinde etlerinin arasına yayılıyor ve delikanlıya karşı müthiş bir arzu duyuyordu. Her şeyi, dünyayı, insanları, kendini unutarak bir tek hisse, bu bir tek arzuya teslim olmak istiyordu. Böyle anlarda gözlerini kapasa bile, Ömer'in konuşurken insanı çıldırtacak bir şekil alan dudaklarını kafasından uzaklaştırmaya muktedir olamıyordu. Akşamki düşünceleri, hayata karşı bıkkınlığı ve çaresizliği uçup gitmişti. Şimdi kendine güveniyor, iradesinin hayatına istediği şekilde istikamet verecek kudrette olduğunu görüyor ve olgun bir insan, bir kadın gibi düşünüyordu.

“Her şeyi düzeltebilirim, onu da, kendimi de kurtarabilirim. Neden olmasın? Ben hayata bağlanmak için ona muhtacım, o idare edilmek için bana muhtaç... Ben onu görmeden evvel hayatın manasını bilmiyordum, bulamamıştım. Şimdi görüyorum ki, o da bensiz yaşayamayacak... Söyledikleri doğru, en az doğru görünenleri bile doğru... Birbirimize rastlamadan evvelki hayatımız sahiden birbirimizi aramaktan başka bir şey değilmiş... Ne aradığımızı bilmeden aramak... Şimdi içim rahat, aradığını bulan ve başka bir şey istemeyen biri gibi sükünet içindeyim... Dünyada bundan büyük bir saadet olur mu? Böyle en felaketli günümde beni en mesut insan olduğuma inandıran bu hislere fena, çirkin şeyler diyebilir miyim? Herkes ne diyecek?.. Fakat bu ana kadar herkesten ne gördüm ki... Bana en yakın olanlar dahil olmak üzere, bu herkes dedikleri şey beni üzmekten, hayatımı manasız bir hale sokmaktan başka ne yaptı? Bu yaşıma kadar en iyi zamanlarım tam manasıyla yalnız kalabildiğim günler olmuştu. Ömer yakınlığıyla beni memnun eden, bana saadet veren ilk insan... Herkes

kim? Emine teyzeler mi? Ahlaksız eniştem mi? Hiçbir şeyden haberi olmayan zavallı anneciğim mi?.. Bunların uğrunda bugüne kadar çok şeylere katlandım, şimdiden sonra beni rahat bırakabilirler... Ben de onları rahat bırakırım... Beni öldü farz etsinler...” Burada güldü ve Ömer'in ellerini sıktı: “Tam yaşamaya başladığım bu andan itibaren beni öldü saysınlar...”

Tenha sokaklara, sabahın yaklaştığını haber veren bir serinlik çökmüştü. Macide, sırtında paltosu filan olmayan Ömer'in ürpermeye başladığını hissederek, doğruldu:

“Haydi, kalkalım” dedi. “Üşüyeceksin!”

Macide ona ilk defa olarak “Sen” diye hitap ediyordu. Bu söz, hiç kimse tarafından ve hiçbir zaman bu kadar yerinde kullanılamazdı. Ömer yerinden sıçradı, küçük bir çocuk gibi yüzünden ve gözlerinden neşe taşarak Macide'nin rutubetten donmuş yanaklarını öptü.

Bavulu yakalayarak tekrar yola düzüldüler. Biraz sonra dar ve dik merdivenli bir evin önünde durdular. Ömer cebinden çıkardığı anahtarla üst tarafı parmaklıklı ve buzlu camlı demir kapıyı açtı ve içeri girince arkalarından kapadı. Macide'nin gözleri karanlığa alışmadığı için iki eliyle Ömer'in koluna yapışmış duruyordu. Ömer mırıldandı:

“Merdivenlerde elektrik yanmıyor, ev sahibi altı aydan beri: “Ufak bir bozukluk var, yaptıracağım!” diyor, fakat ben artık ümidi kestim. Mamafih böylesi daha iyi. Bu pis merdivenleri insan gözlerinden saklamak için her şey yapılmalıdır. Hatta gündüzleri kapının üst tarafındaki kirli camdan sızan hafif ışığı bile bir çaresini bulup kapatmalı... Bizim madam uyumuştur. Zaten dört odadan ibaret bir ev, birinde kendi oturuyor, üçünü kiraya veriyor. Benden başka iki Rum terzi kızı var... Beraber oturuyorlar... Ara sıra odalarında yemek pişirirler ve kokusu dünyayı kaplar... Odaların bir tanesi bugünlerde boşaldı ve henüz tutulmadı... Size bunları niçin mi anlatıyorum? Sebebi var!.. Bir türlü yukarı çıkıp perişan odama sizinle beraber girmeye cesaretim yok... Orayı gördükten sonra benden tiksineceksiniz sanıyorum...”

Macide Ömer'in kolunu daha çok sıktı ve sadece:

“Hadi, çıkalım!” dedi.

Temizlik veya kirlilik düşünecek halde değildi. Bir an evvel gidecekleri yere varmak istiyordu.

Dar merdiveni birbirlerine tutunarak çıkmaya başladılar. Basamakları örttüğü anlaşılan yumuşak bir halı Macide'nin içini gıcıklıyor ve yırtık yerleriyle kızın ayağına takılarak ikide birde sendelemesine sebep oluyordu. Senelerden beri güneş görmeyen yerlere mahsus garip bir küf kokusu eski ve kirli eşya kokularına karışarak hafif bir baş dönmesi veriyordu. Ömer'in ayakkabıları her adımda biraz gıcırdıyor ve ara sıra duvara veya basamaklara çarpan bavul boğuk bir ses çıkarıyordu. Bir aralık Ömer:

“Geldik!” dedi.

Gene karanlıkta birkaç adım attıktan sonra el yordamıyla bir kapı tokmağı bularak açtı. Kapının kilitli olmayışı Macide'yi hayrete düşürdü.

Ömer genç kızın elini bırakmış, elektriği açmıştı, ilk göze çarpan şeyler hiç de iyi intiba bırakacak soydan değildi. Ortada bir masa ve üzerinde rengini kaybetmiş kalın bir örtü vardı. Yıkanmamış bir tıraş takımı, üzerinde kurumuş sabunlarla, hâlâ orada duruyordu. Sönük bir ampul, kirli pembe ipekten bir abajurun altında, ancak masayı ve civarını aydınlatıyor, odanın diğer taraflarını loş bırakıyordu. Hemen kapının arkasına gelen bir karyola, üzerinde tepinilmiş gibi darmadağınıktı. Ayak tarafında duran yorganla beyaz bir pikenin uçları yere kadar sarkıyordu. Macide korka korka bir adım daha ilerledi. Ömer elindeki bavulu bir kenara bırakarak kumaş kaplı tahta bir iskemleyi genç kıza göstermiş ve hemen ortalığı toplamaya koyulmuştu. Acele hareketlerle tıraş takımını, bunların yanında duran bir kelebek boyunbağıyla bir elbise fırçasını karyolanın altına sürdü. Yatağa koştu. Yastıkların altından birtakım kirli mendiller, bir pijama pantolonu çıkardı ve bunları genç kızdan saklamaya çalışarak karşı taraftaki eski ve dışardan aynalı bir elbise dolabının alt gözüne yerleştirdi. Dolap, karyola ve masa odayı tamamen doldurduğu için her gelip geçişinde Macide'ye sürtünüyor, onun iskemlesini yerinden oynatıyor ve göz göze geldikçe mahcup bir tebessümle özür dilemeye çalışıyordu.

Macide bu sırada hem etrafı tetkike devam ediyor, hem de türlü şeyler düşünüyordu. Odanın, ne tarafa baktığını bir türlü kestiremediği

penceresinde kalın, tüylü ve kahverengi ile gri arası perdeler ve bunların insan boyu kadar yüksek olan yerlerinde elle tutulmaktan tüyleri dökülmüş ve yağlanmış kısımlar vardı. Yerin muşambasını kısmen örten eski ve keçeleşmiş bir halı, aynen biraz evvel merdivende görmeden tiksindiği şey gibi, ayaklarını gıcıklıyordu. Bu esnada kendi kendine: “Hiç kimse tarafından görülmeden buraya kadar geldik. Acaba her zaman böyle yanına birini alarak mı gelirdi? Belki de... Olsun... Bir zamanki Ömer'le bugünkü Ömer'i birbirine karıştırmak doğru değil... Sanki ben eski Macide miyim? Ne gezer... Artık onunla hiç münasebetim yok... Kendimi kendim bile tanıyamıyorum... Ömer'in de hiç olmazsa bu kadar değiştiği muhakkak... Şu halde eski şeyleri düşünmek manasız...”

Ömer yatağın çarşafını tersyüz etmiş, yastığın üzerine dolaptan aldığı temiz ve beyaz bir örtüyü sermişti. Yorganın kenarlarını dikkatle muayene ettikten sonra çaresizlikle başını salladı. Sonra gidip aynı dolaptan bir kat da temiz pijama çıkardı, yastığın üzerine koydu.

Macide tekrar ve bu sefer kalbi şiddetle çarparak düşündü:

“Eyvah!.; şimdi yatacağız ha!.. Beraber mi? Tabii beraber... Sanki buraya gelirken bunu bilmiyor muydum? Bilerek ve isteyerek geldim. Neden korkuyorum?.. Senelerden beri hiçbir insanla birlikte yatmamıştım. Fakat bu başka... Beni kollarının arasına alacak ha? Sonra güzel dudaklarını yakından, ta yanı başından göreceğim.... Hatta öpebileceğim... Evet... Hem nasıl öpeceğim... Aman yarabbi, ne kadar utanmazca şeyler düşünüyorum... Neden utanmazca olsun... Ben artık bir kadın sayılırım... Bir kadın böyle şeylerden utanır mı? Onun halinde bir heyecan görmüyorum. Acaba aynı şeyleri düşünmüyor mu? Belki de odasının hali onu mahcup etti ve şaşırttı. Fakat bu dağınıklığın ne ehemmiyeti var? Ben her şeyi bilerek geldim. Yarın her şeyi düzeltirim. Ben onun temiz ve tertipli karısı olacağım... Ne demek? Karısıyım. Fakat nikâh olmadık ki... Ah, bu yaptığım hiç doğru değil... Herkesin nasıl ağzında dolaşacağım?.. Fakat herkesten bana ne demiştim!.. Öyle ya, bara ne!.. Sonra nikâh da oluruz... Olacağız tabii. Fakat bu anda bu nasıl söylenir? Aklına neler gelir?.. Bunu sonra düşünürüz... Saçları gene gözlerine düşmüş, bunları her sabah ıslatıp taramalı... Fakat böyle daha güzel değil mi?”

Ömer bu sırada ceketini ve ayakkabılarını çıkarmış, terliklerini giyip dolaptan aldığı küçük ve temizce bir havluyu omzuna atarak yavaşça dışarı çıkmıştı. Macide düşüncelerini keserek yerinden fırladı. Bavulunu acele acele karıştırdı ve bir gecelik çıkardı; derhal soyunmaya başladı. Sadece gömleğiyle kaldığı zaman yüreği müthiş bir korkuyla çarpıyordu. Ömer bu anda içeri giriverse Macide avaz avaz bağıracak ve kaçacak yer arayacaktı. Buna rağmen geceliğini giymeden kendini bir kere dolabın tozlu aynasında görmek arzusunu yenemedi. Dizlerinden yukarıda kalan beyaz gömleği ince ve düzgün bacaklarını meydanda bırakıyordu. Macide'nin gözleri aynadaki hayali üzerinde süratle dolaştırdıktan sonra saçlarına takılıp kaldı. Eliyle onları düzeltti. Hayaliyle göz göze gelince dudaklarının kenarında hafif bir tebessüm belirdi. Aynı zamanda biraz da veda ifadesi taşıyan bu tebessüm, Macide geceliğini giyip yatağa atlayıncaya kadar devam etti. Hatta yatağın bir kenarına büzülüp yorganı üstüne doğru çektikten ve heyecandan dermansızlaşarak, kapalı gözlerle Ömer'i beklemeye başladıktan sonra bile yüzünde bu çocukluğa veda gülümsemesini muhafaza ediyordu.$kitap$, 1230) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 12, $kitap$13. Bölüm$kitap$, $kitap$Ömer gözlerini açtığı zaman Macide'nin çoktan uyanmış, hatta yataktan kalkıp giyinmiş olduğunu gördü. Genç kız dün akşam çıkardığı elbiseleriyle masanın yanındaki iskemlede oturuyor ve dalgın bir halde önüne bakıyordu. Ömer bir müddet onu seyretti. Taranıp kulaklarının arkasına doğru atılan saçlarının altında parlayan ince boynunun ne kadar güzel olduğunu şimdi fark ediyordu. “Onu niçin kalkarken ve giyinirken göremedim?” diye bir an içi yandı. Sonra vaktin ne kadar geç olduğunu düşündü. “Gene daireyi asacağız galiba. Biz de pek aşırı gidiyoruz. Tam bugünlerde kapı dışarı ederlerse yandık!” diye söylendi. “Ne olursa olsun, bugün muhakkak uğramalıyım. Bizim mühim akrabayı görüp konuşmak lazım. Vaziyeti anlatırım, evlendim, yahut daha iyisi evlenmek üzereyim derim. Belki münasip bir iş bulur. Kırk iki lira ile ev idare olmaz. Fakat ben asıl bugünü düşünmeliyim. Galiba cebimde otuz beş kuruş kadar bir şey vardı. Bununla ne yapılır? Ona bunları nasıl söyleyeyim?”

Azıcık kımıldadı ve karyolanın çıkardığı ses Macide'nin başını o tarafa çevirtti. Genç kız onun uyanmış olduğunu görünce gülümsedi. Bu, onun beyaz ve şimdi biraz zayıflamış gibi duran yüzüne dayanılmaz bir cazibe veriyordu. Hiçbir sözün ifade edemeyeceği kadar kuvvet ve samimiyetle: “Sana teşekkür ederim. Seni seviyorum. Beni saadete götürdün!” diyen bu tebessüm delikanlının içine bir çiçek kokusu gibi yayılıyor ve onu derin derin nefes almaya sevk ediyordu.

Yerinden fırladı. Kirli halıya yalınayak basarak Macide'yi kucakladı ve yüzünü onun yüzünde dakikalarca tuttu. Biraz evvel güzelliğini tespit ettiği boynunu okşuyor ve parmaklarını ensesindeki kıvırcık saçların arasına sokarak genç kızın başını kendine doğru çekiyordu.

Birbirlerinden ayrıldıktan sonra Ömer acele giyindi. Tabii olmaya çalışan bir sesle;

“Ben hemen daireye gidip para bulmaya çalışayım!” dedi.

Macide tekrar gülümsedi:

“Benim yanımda biraz bir şey var... Ay başına kadar idare ederiz... Zaten çok da kalmadı!”

Ömer dışarı çıktı. Bir müddet sonra madamla beraber gelerek: “İşte karım!.. Bizim ev sahibi madam!” diye takdim etti.

Kırk beş elli yaşlarında görünen madam siyah elbiseli, kır saçlarını başının arkasında topuz yapmış asık suratlı bir kadındı. Hiçbir şey söylemeden Macide'yi uzun uzun süzdükten sonra bir kere de Ömer'e baktı ve bozuk bir Türkçe ile:

“Pek memnun oldum!” dedi, Macide'ye dönerek ilave etti: “Size yanınızdaki boş odayı vereyim. Biraz daha geniştir. Şimdi temizler, süpürürüz, hemen bugün geçersiniz!”

Ömer Macide'yle beraber küçük bir lokantada yemek yedi ve tramvaya atlayarak postaneye gitti. Genç kız ise odayı değiştirmek üzere madamın yanına döndü.

Ömer taş merdivenleri atlayarak çıkıp daireye geldiği zaman ortalıkta kimselerin bulunmadığını gördü. Herkes yemeğe gitmiş ve daha dönmemişti. Masasına geçip oturdu, önünde duran beş on kâğıdı defterlere kaydetti, birçoğunun neye ait olduğunu unuttuğu diğer defterleri karıştırarak yapılacak iş aradı, içinde bundan sonra vazifesine dört elle sarılması ve aldığı parayı hak etmesi lazım geldiğini söyleyen bir his vardı. Hayatta tabanlarını sıkı olarak basabileceği bir yeri olmalıydı. O zamana kadar duymadığı bu ihtiyaç onu evvela sevindirdi, sonra düşündürdü. Bu kadar çabuk değişmeye mi başlıyorum, dedi. Bu sırada tek tük gelmeye başlayan memurlar devamlılığı ile şöhret bulmuş olmayan Ömer'i odada görünce hayret ediyorlar, kısaca selam verdikten sonra yerlerine gidiyorlardı.

Ömer kalkıp onlara teker teker: “Evlendim... Bugün evlendim. Artık aile sahibiyim... Birçoklarınız gibi artık ben de ekmek parası düşüncesiyle buraya gelip gideceğim ve âmirlerimi kızdırmaktan kaçacağım!” demek istedi. Sonra: “Ne evlenmesi? Ortada ne nikâh var, hatta ne de bir nişan yüzüğü... Bana gülerler. Hem ne diye söyleyeyim? Dünyada insanlar kendilerinden başkasının işiyle alakadar olurlar mı? Belki dedikodu için ara sıra...” dedi.

Fakat veznedara meseleyi açmadan duramayacaktı. Hem ondan birkaç lira da borç isteyebilirdi. Macide'nin ay başına yetecek kadar parası olsa bile, tramvay parasını da ondan alacak değildi ya.

Kalktı ve Hüsamettin efendinin odasına gitti. Kapıdan girer girmez bir an şaşaladı. Belki bir haftadan beri görmediği veznedar adamakıllı değişmişti. Tıraşı her zamankinden fazla uzamış, gözleri çukura kaçmış ve yüzünün ifadesi harap, hatta biraz da vahşi bir mana almıştı. Ömer ilk söz olarak:

“Ne o Hafız bey? Seni iyi görmedim?” dedi.

Veznedar gözlüğünü alnına kaldırarak genç adamı birkaç dakika süzdü. Fakat Ömer onun bakışlarının kendi üzerinde olmadığını, sadece aklını toparlamak için gözerini rastgele bir yere çevirdiğini fark etti. Tekrar sordu:

“Bir haftadır görüşemedik... Size mühim havadislerim var.” Hafız efendi: “Otur, anlat bakalım!” dedi.

Fakat bunu laf olsun diye söylediği, zihninin bu işlerle meşgul olmayıp başka yerlerde dolaştığı belliydi.

“Daha evvel sen anlat... Bir şeye canınız sıkılıyor galiba?” “Haydi, beni sorma da, lafına bak... Ne var?”

Ömer içinden: “Allah, Allah!.. Bizim Hafız'a ne oluyor?.. Geçen gün de bir acayipti. Fakat bugün büsbütün tuhaf. Neyse, nasıl olsa dayanamaz, söyler...” dedi ve Hafız'a döndü:

“Ben evlendim. Biliyor musun?”

Hüsamettin efendi biraz canlandı, merakla sordu:

“Ne zaman? Kiminle? Nerede? Hiç haberimiz yok yahu?” Ömer güldü:

“Haberiniz olacak gibi değildi. Ben bile nasıl olduğunun hâlâ farkında değilim, hakikat olan bir şey varsa, bugün evimde bir karım bulunduğu ve benim elime baktığıdır!”

Hüsamettin efendi onu merhamet ifade eden gözlerle süzdü:

“Allah bahtiyar etsin... Sonunuz hayırlı olsun. Ben seni aklı başında bir çocuk bilirim...”

Ömer onun “bilirdim” demek üzereyken kendini topladığını fark etti. Güldü.

“Fena mı yaptım?” “Yok canım, herhalde iyidir.”

Ömer birkaç kelimeyle başından geçenleri anlatmaya çalıştı. Birçok yerleri değiştirerek söylüyor ve kendisine bunu: “Kızı fena vaziyete düşürmek doğru değil, gıyabında da olsa hiç kimse onun hakkında münasebetsiz şeyler düşünmemelidir” diye izaha çalışıyordu.

Hikâyesinin sonlarında Hafız Hüsamettin'in tekrar düşüncelere daldığını, hiçbir şey dinlemediğini gördü. Canı sıkılarak kalktı, odasına döndü ve akşama kadar masasında gayret ve çalışkanlık hisleriyle dolu olarak boş oturdu. Birkaç kere kalem âmirine giderek defterler hakkında birtakım izahat istedi. Muhatabı bu malumatı: “Adam mı kandırıyorsun iki gözüm? Senin ne mal olduğunu ve burada kime dayanarak durduğunu pekâlâ biliriz!” diyen bir gülümseme ile veriyordu.

Etraftaki memurların çekmecelerini açıp kapayarak gidiş hazırlığına başlamalarından akşam paydosunun yaklaştığı anladı. Eve dönmek aklına gelince içinden bir sevinç ürpermesi geçti. Macide onu bekliyordu. Rum madamın pansiyonunu hatırlamak bu sefer ilk defa olarak onun yüzünü buruşturmadı. Vazifeperverliğini bir yana bırakıverdi. Hemen çıkmak ve koşa koşa eve gitmek istiyordu. Odanın kapısında veznedarla karşılaştı. Ondan borç istemek niyetinde olduğu aklına geldi.

“Size geliyordum!” diye yalan söyledi. “Ben de seni alacaktım. Haydi beraber çıkalım!”

Veznedar sokağa çıkıncaya kadar ağzını açmadı. Sirkeci tarafına yürüdüler, birkaç adım attıktan sonra Hafız:

“Bana baksana oğlum!” dedi. “Bugün anlattıkların ciddi miydi?”

Ömer gülmekle mukabele etti: “Sen şimdi bunu ciddi mi söylüyorsun?”

“Ne bileyim?.. Pek çabuk iş gören cinsindenmişsin!” Birkaç adım daha attıktan sonra:

“Yeni güveyleri ayartmak iyi değildir ama, haydi şeytana uy da benimle beraber gel, surda iki kadeh atalım. Sana söyleyecek sözlerim var. Bu sefer ciddi. Ne kadar kötü vaziyette olduğumu şundan anla! Sana bile akıl danışacak hale düştüm!”

Ömer'in hiç değilse bu akşam, böyle bir davete razı olmaya niyeti yoktu. Fakat veznedarın görünüşü insanı telaşa düşürecek gibiydi. Zaten Ömer, bütün patavatsızlığına rağmen, kendisinden bir şey isteyen bir insana ret cevabı vermeyi hemen hemen asla beceremeyen kimselerdendi. Çok kere acele bir iş için yolda giderken herhangi geveze bir arkadaşı onu lafa tutabilir ve yarım saat saçma sapan konuştuğu halde Ömer onu bozmaya ve “yeter, işim var!” demeye muktedir olamazdı. Şimdi Hüsamettin efendinin söyleyeceklerini merak da ediyordu. Kararını verdi:

“Haydi, gidelim ama, ben içmem!” dedi.

Tramvay yolunda küçük bir meyhaneye girdiler. Solda yüksek bir tezgâh, sağda arka arkaya dizilmiş üç küçük masa vardı. Bunların bir tanesinde çolak ve bir gözü sakat bir adam oturmuş, tek eliyle yakaladığı kadehleri birbiri arkasına yuvarlıyor ve her yudumdan sonra bütün yüzünü harekete getirerek garip işaretler yapıyordu.

Veznedar birkaç yudum rakıyı acele acele içtikten ve ilk kararına rağmen bir kadeh getirten Ömer'in de bir yudum almasını bekledikten sonra, mukaddeme filan yapmadan:

“Bu iş yeni değil, iki gözüm!” diye başladı: “İki aydan beri bocalıyorum. Sen benim ufak tefek şeylere metelik verir soydan olmadığımı bilirsin... Dünyayı bir pula satmaya her zaman amadeyim. Fakat bu yaşıma kadar yapmadığım, belki tesadüfen, fakat ne olursa olsun yapmadığım bazı şeylerin, istemeyerek faili olmak beni sarstı. İtidalimi kaybetmekten korkuyorum. Bu takdirde işin içinden sıyrılmak için binde bir ihtimal varsa onu da kaybedeceğim. Kimseden akıl danışmak âdetim değildir. Ama senin

genç aklın belki bir cevher yumurtlar. Neyse, uzatmakta mana yok. Sana baştan itibaren bir hulasa yapayım: Bilmem şimdiye kadar hiç bahsettim mi? Benim bir kayınbiraderim vardır. Buralarda, Sirkeci taraflarında emlak komisyonculuğu yapar. İsmi emlak komisyoncusu... Burnunu sokmadığı iş yoktur. Arsa alıp satımından tut da, evlere hizmetçi, barlara artist, kumpanyalara aktris bulmaya kadar her şey elinden gelir. Bir gün zengin olur, bize otomobille misafir gelir, bir gün iki sivil polisin arasında karakola giderken görülür... Benimle arası pek iyi değildir. Fakat akraba... İki tane de nur topu gibi kızı var hınzırın, kendi çocuklarım gibi severim. Babaları herhangi işte top atıp meteliksizlik, açlık devresi başladı mı anneleriyle beraber bize göçerler, üç beş ay sonra İsmail bey kardeşimiz, yani kayınbirader, ekseriya ben evde yokken yine otomobille gelir, hepsini alır götürür. On beş seneden beri bu böyle sürüp gidiyordu. Bu defa uzun zamandan beri haberini almamıştım. İki ay kadar evvel daireye garip bir adam geldi. Dava vekiliyim, kayınbiraderiniz mevkuftur, sizi görmek istiyor, dedi. Allah Allah dedim, izin alıp tevkifhaneye gittim. Kayınbirader uzun uzun bir şeyler anlattı: Birisine hizmetçi bulmuş, herif bekârmış, kızın yaşı ufakmış, bir şeyler olmuş, uzun lafın kısası, fuhşa teşvik cürmünden yaşlıca bir kadınla beraber bizim asilzade İsmail beyi içeri atmışlar. “Aman enişteciğim, bana yardım et. Benim bu işte bir alakam yok. Kâtibem bana haber vermeden birtakım işler çevirmiş. Ben nasıl olsa kurtulacağım!” dedi. Kerata palavrayı pek severdi. Kâtibem, vekilim, acentam demeden konuşmazdı. Böylece kendine mühim bir iş adamı süsü vermeye çalışıyordu. Neyse, derdini anladık... İki yüz lira kefalet istiyorlarmış... O zaman tahliye edilecekmiş: “Seksen yerde alacağım var, bankada param var, fakat mevkuf olduğum için alamıyorum. Bu rezaleti de kimseye duyurmak istemiyorum. Ne yapacağımı şaşırdım. Allah rızası için sen bir çaresine bak, çıktığım gün tabii mesele yoktur, derhal getiririm!” diyordu. Evvela aklım ermedi. Fakat edepsiz herif diller döktü, kâh darıldı, kâh ağlar gibi müteessir oldu, kâh bu kadar ehemmiyetsiz bir para için mırın kırın edişimi garip bulur göründü. Nihayet “Bir araştıralım bakalım!” dedim. “Aman, araştırmaya vakit yok. Bugün yarın çıkamazsam her işim mahvoldu. Taahhütlerim var, randevularım var, binlerce lira ziyan edeceğim!” dedi. Gaflet bu, inandım. Daireye gelip düşündüm, kimseden on para almaya imkân yoktu. İki yüz lira az bir şey değil ki... Lanet olsun, bir aralık çocukları gözümün önüne geldi, içim acıdı. Parayı çıktığı gün getireceğini

söylemişti. Üstü başı düzgünce olduğu için: “Herhalde bugünlerde tutuyor!” dedim. Kasadan iki yüz lira alıp adliyeye yatırdım. Ondan sonra facia başladı. İsmail efendi çıkar çıkmaz eski halini aldı, şu dalavereci, atlatıcı hâlini... Tevkifhaneden ayrılırken hemen: “Birader, derhal gidelim de, nereden bulacaksan bul, parayı ver, kasaya koyalım!? dedim. “Vakit geç oldu, yarın çaresine bakarız!” diye cevap verdi. Bu kadarı benim gözümü açmaya yetti... Bu onun eski ve malumum olan konuşma tarzıydı. Artık sonunun neye varacağını pek iyi sezdiğim bir mücadele başladı. Dedim ya, ümidim yoktu. Çünkü yazıhane dediği odasına gittiğim zaman vaziyetini gördüm. Seksen yerdeki alacaklar, bankadaki paralar hep atmasyondu! Piyasayı sabahtan akşama kadar dolaşsa on lira bulması imkânsızdı. Satacak, savacak bir şeyi olmadığı da muhakkaktı. Bu sefer boş yere ben ona yalvarmaya koyuldum. Düşün, benim gibi dünyada kimseye minnet etmemeye çalışan bir adam o aşağılık herife diller döktü: Çocuklarımdan, karımdan, yirmi senelik temiz memuriyet hayatımdan bahsettim. Herif insan değil ki... İnsan olsa da ne yapabilir? Şimdi beni atlatmakta mazurdu. Bunu imkânsızlıktan yapıyordu. O asıl namussuzluğu mevkuf iken beni kandırmak suretiyle yapmıştı. Bunlar tabii ve elinde olmayan neticelerdi. Ben ağlayacak hale gelip ısrar ettikçe: “Ne yapayım, kardeşim? Halimi sen görüyorsun!.. İşler ters gidiverdi. Sen başka bir yerden çaresine bak, bizim muhakeme bitince, tabii kefaleti iade ederler, mesele yoluna girer!” diyordu. Edepsiz, bir türlü benim başka yerden para tedarik etmeme imkân olmadığına inanmıyordu. Muhakemenin de biteceği yoktu. Hele öyle on on beş günde karara bağlanacak soydan değildi. Halbuki ben ay başından evvel parayı kasaya yatırmalıydım. Bu aralıkta bir müfettiş gelse yine mahvolduk demekti ama, ay başında rezaletin ortaya çıkması muhakkaktı. Nihayet o gün geldi. Artık ikide birde daireden ayrılmam da göze batmaya başlamıştı. Çaresizlik içinde kaldım. Büsbütün ümidimi kesmiş olsam müdüre gidip meseleyi açacaktım. Fakat Allah kahredesi bir ümit, muhakemenin kısa bir zamanda bitip paranın bana iadesi ümidi beni başka bir çareye başvurmaya sevk etti. Hesapları ve kasa mevcudunu devrettirirken defterlerde birkaç küçük yanlış, daha doğrusu, şunu ismiyle söyleyeyim: tahrif yaptım. İki yüz lirayı yatırırken düzeltirim, defterde silinti olsa bile, hesaplar doğru çıktıktan sonra ehemmiyeti yoktur, bir iki laf işitiriz, o kadar, dedim. İki aydır bu böyle devam edip gidiyor. Meydana çıkmaması için yeni yeni

tahrifler yapmaya mecbur oluyorum. Her gün biraz daha batağa saplandığımın farkındayım, fakat ne yapayım?”

Ömer burada sordu: “Muhakeme ne âlemde?”

“Muhakeme mi? Daha dün adliyeye çıkıp soruşturdum. Hayrabolu?'dan bir şahit ve Bartın'dan bir şahit ifadesi bekleniyormuş. Görünüşe nazaran İsmail efendi mahküm olacak, bunun için boyuna işi uzatıyor, halbuki benim kurtulmam için, lehte, aleyhte, her halde muhakemenin bitmesi lazım.”

Bir müddet düşündü. Sonra:

“Her şeyi itiraf etmek ve bu azaplı günlere bir nihayet vermek aklımdan geçiyor. Lakin çoluk çocuğu ne yapacağız, azizim? Hiçbiri ekmeğine sahip değil... Altı nüfus... Sonra en aşağı beş sene ceza yemek var... Bu yatılır mı? Ne dersin?”

Ömer bir an kaşlarını çatıp durdu, sonra:

“Sahiden fena vaziyet... Demek hiçbir yerden bir şey bulmaya imkân yok? O halde mümkün olduğu kadar bekleyip muhakeme bitince parayı almaktan başka çare kalmıyor...”

Hüsamettin efendi “Bunu ben de biliyorum!” makamında başını salladı. Kadehini dikerek ayağa kalktı. Dışarı çıktılar. Yolda tekrar söze başladı:

“Bana bir akıl öğretesin diye anlatmadım bunları... Biraz içimi dökmek istedim. Belki açılırım dedim. Fakat aksine oldu. Sana izah edeyim derken meselenin ne kadar feci olduğunu kendi gözümün önüne de sermiş bulundum. Demek ki bu ana kadar bundan kaçmışım... Ümitsizliğim büsbütün arttı. Vaziyetin düzelir tarafı olmadığını daha iyi görüyorum!” Sonra birdenbire sözü değiştirerek:

“Sen de galiba bana bir şey söyleyecektin! Nedir?” dedi. Ömer böyle bir arzusu olduğunu hatırlamayarak cevap verdi:

“Ne zaman? Haberim yok!..”

“Canım, daireden çıkarken beni görünce, ben de sana geliyordum, demiştin ya!.. Para mı isteyecektin?”

Ancak bu sözden sonra Ömer hatırladı ve cevap vermeyerek önüne baktı. Hafız sordu:

“Ne kadar?” “Bir iki lira... Fakat nasıl olur?” Öteki acı bir gülüşle:

“Merak etme...” dedi. “Maaştan kalma paradır, haram değil... Hem senin böyle şeylere kulak asmadığını da bilirim... Al!”

Cüzdanını çıkardı. Dört kâğıt lirası vardı. Üçünü ona verdi. Ayrıldılar.$kitap$, 917) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 13, $kitap$14. Bölüm$kitap$, $kitap$Ömer iki kadehten fazla içmemişti, fakat başı dönüyordu. Gece olmuştu. Sokaklar kalabalıktı. Vitrinlerden dışarı vuran ışıklar gelip geçenlerin yüzünde kımıldanıyor ve birinden ötekine sıçrıyordu. Herkes mühim işlerini bitirmiş, mühim alışverişlerini yapmış, mühim evlerine, mühim sofralarına ve mühim uykularına koşuyordu. Ortalık karınca yuvalarının önü gibi kaynaşıyordu. Yalnız biraz daha intizamsız ve çok daha manasızdı. Bir müddet ağır ağır ve gelen geçene çarparak yürüdükten sonra:

“Yahu, ben ne halt ediyorum? Eve geç kaldım!” dedi ve koşar gibi ilerlemeye başladı.

“Ben ne biçim bir insanım? Bugün evlendim ve bugün evli olduğumu unutarak şunun bunun peşine takıldım. Gerçi Hafız'ın derdi mühim... Fakat nasıl oldu da beni bekleyen biri olduğunu düşünmedim? Nasıl oldu da rakı içmeyi kabul ettim? Bunların ehemmiyeti yok... Yok ama, niçin? Ben Hafız'a, karar vererek tabi olsam yüreğim yanmazdı. O zaman yanlış bir iş yapmış sayılmazdım. Fakat ben onunla kalmayı münasip bulduğum için değil, herkesin teklifine razı olmayı itiyat edindiğim için o meyhaneye girdim. Beni istenilen yere çekip götürmek ne kadar kolay? İrademi bu hususta kullanmaya hiç alışmamışım. Sonra bu unutmak... Ah, bu manasız dalgınlık! Birdenbire dünya ile alakam kesiliveriyor ve ben boşluklarda uçmaya başlıyorum... Hepsini bir düzene koymak lazım. Bunu herhalde Macide yapacak. Ona bütün zayıf taraflarımı söyleyeceğim... Hem aldatmış olmamak, hem de tedavisine girmek için... Harikulade bir kız... Ne kadar olduğu gibi... Hiçbir sözü, hiçbir hareketi yok ki, kendisinin, Macide'nin malı olmasın!..”

Eve yaklaştıkça sabırsızlığı artıyordu. Merdivenleri çıktığı zaman koşmaktan nefesi kesilecek hale gelmişti. Yan karanlık salonda hemen

odasının kapısını buldu ve açtı, fakat tam bu sırada arkasından Nihat'ın sesini duyarak döndü.

Nihat:

“Yahu, neredesin? Bir saattir seni bekliyoruz!” diyordu. “Kaç zamandır ortadan kayboldun. Nihayet biz arayalım dedik. Madam evde olmadığını söyledi ve nedense bizi senin odaya koymadı. Biz de böyle zulmet'** içinde yolunu bekledik!”

Ömer sesin geldiği tarafa yürüdü. Elektriği açtıktan sonra Nihat'ın yalnız olmadığını fark etti:

“O, hoş geldiniz, Hikmet bey... Ne şeref!..” diye kanepelerden birinin içinde kaybolmuş gibi oturan ufak tefek bir zatın elini sıktı. Darülfünunda Şark dillerinden birini okutan bu Hikmet bey, muhitinde, insanı korkutacak kadar mükemmel olan çirkinliği, ve yüzü ile tezat teşkil ettiği rivayet edilen iyi huyları ile meşhurdu. Minimini bir suratın yarısını kaplayan iri ve biraz sola mail burnu, bir cilt hastalığını yeni atlatmış gibi pul pul derisi ve hele o küt parmaklarının ucundaki yarım santimden daha kısa, etlere gömülmüş ve kubbelenmiş tımaklarıyla karşısındakine ilk verdiği his, gözleri kapamak arzusu olurdu. Fakat tabiatın onun ruhunu bu kadar insafsızca yoğurmadığı söyleniyordu. Maraşlı idi; etrafında daima birkaç hemşerisiyle beraber gezer, onlara iş bulur, yardım eder, bir kısmını evinde yatırır ve tanıdıklarından herhangi birine bir yardımda, hiç olmazsa bir yardım teklifinde bulunabilmek için fırsat arardı. Boyu kısacıktı, başını ileri eğip kemik saplı bastonunu taşlara vura vura gezer ve kirpiksiz gözkapaklarını büzerek o karşısındakileri dinlerdi. Gece yarılarına kadar Beyazıt kahvelerinde talebeden ve münevverlerden mürekkep gruplarla oturup münakaşalar, mübahaseler'- yapar, yanındakilere Şark edebiyatı, tasavvuf, hamaset destanları hakkında izahat verir, kimsenin anlayıp anlamadığına, dinleyip dinlemediğine kulak asmadan, çipil gözlerini kapayarak, Taberi”den'* sayfalarca metni ezbere okurdu. Sesini bazan alçaltıp bazan da, mesela cenk tasvirlerinde, birdenbire yükseltivermesi, birbirine zincirlenmiş gibi arka arkaya sıralanan hoş ahenkli kelimeleri ağzına muhtelif şekiller vererek telaffuz edişi, muhitinde her zaman bir takdir ve hürmet kımıldaması yaratırdı. Herkes: “Görüyor musun ne bilgi, ne hafıza!” demek ister gibi birbirine bakar, bazan da coşuverip “Bravo üstat!” diye bağırırdı.

Ömer bir iskemle çekerek oraya oturdu:

“Nasılsınız?” diye misafirlerine sordu.

Nihat: “Nerelerdeydin?” dedi. Ömer birdenbire hatırlamış gibi yerinden sıçradı:

“Yahu haberiniz yok mu? Ben evlendim! Âşık oldum ve sonra evlendim!”

Ötekiler bir şey anlamayarak baktılar. Ömer devam etti:

“Ne şaşıyorsunuz? Hepsi bir hafta, on gün içinde oldu. Harikulade bir şey... Karımı görseniz beni tebrik edersiniz!”

Profesör Hikmet:

“Görmeden de mübarek olsun!” dedi.

Nihat hâlâ inanamıyordu. Sordu:

“Kim bu yahu? Ne zaman evlendin?”

“Dün akşam!”

“Fakat sen sarhoşsun!” Sonra profesöre dönerek:

“Atıyor canım... Çekmiş kafayı, zırvalıyor. Otur bakalım, biz seninle ciddi konuşacağız.”

Ömer:

“Durun karımı getireyim...” diye odasına doğru birkaç adım attı. Olduğu yerde birdenbire durdu. Biraz evvel açık bıraktığı kapının aralığından Macide'nin ince vücudu görünüyordu. İçerde ışık yandığı için saçları aydınlanıyor ve yüzü gölgede kalıyordu. Buna rağmen Ömer onun her zamanki gibi gülümsemediğini, ciddi ve düşünceli gözlerini kendisine dikmiş olduğunu fark etti, iyi bir şey yapmış olmadığını bilen her mahluk gibi çekingen bir tavırla yaklaştı. Laf olsun diye:

“Burada mısın?” dedi. Macide, “Nerede olacaktım?” der gibi ona baktı.

Ömer tevil etmeye!” çalıştı:

“Hani başka odaya taşınacaktık? Madam öyle söylemişti?” Macide onun bu süratli buluşunu takdir etti:

“Taşındık. Burada birkaç şey kaldı, onları götüreceğim. Sonra ampul yok... Senin gelmeni bekliyordum!”

Ömer, misafirlerini unutmuştu:

“Hemen gidip alayım!” dedi ve Macide'ye sokuldu. Genç kız odaya girip çantasını arayarak:

“Bir ampul kaç paradır?..” diye sordu. Ömer:

“Bende para var!” dedi. Kafasından derhal başka bir fikir geçti: “Ne demek? Bir ampul kaç paradır, ne demek? Bana ampul parasını tam verecek de fazla bir şey vermeyecek mi? Bütün para vermekten korkuyor mu? Garip!..” Sonra kendinden utanır gibi: “Ayıp... Benim böyle şeyleri düşünmem ayıp! Kızcağız gayet tabii bir alışkanlıkla bunu sordu” dedi. Bu anda Macide elindeki beş liralığı ona uzatarak, yavaş bir sesle:

“Sen otuz beş kuruşum var, diyordun! Belki yetmez... Bunu al!” dedi.

Ömer ağlayacak gibi oldu. Macide'yi içeriye iterek kendisi de arkasından girdi. Kapıyı ayağıyla kaparken iki kolunu birden genç kızın boynuna sardı:

“Macide... Karıcığım... Ben çok fena bir mahlukum... Beni sen adam edeceksin!” diye mırıldanıyordu. Macide hayretle sordu:

“Neden? Neyin var?”

Ömer biraz evvel zihninden geçenleri söylemeye cesaret edemedi. Bir yalan attı:

“Geç kaldım da onun için!..” Macide:

“Bunun için mi?” dedi ve bir an düşündükten sonra: “Niçin böyle yapıyorsun? Ne lüzumu var?” diye ilave etti.

Ömer bu sözlerin neyi kastettiğini derhal anlamıştı. Macide onun izahına ve geç kalmak bahanesine inanmıyordu. Böyle müşkül zamanlarda, ne yapacağını bilmediği ve düşünmek kendisine güç geldiği anlarda müracaat ettiği bir çare vardı: Kaçmak... Genç kızın verdiği parayı pantolonunun cebine sokarak:

“Ben gidip ampulü alayım; hemen öteki odaya geçelim!” dedi. Kapıyı açar açmaz gözü karşısında oturanlara ilişti.

“A, Macide, bak unutuyordum. Seni arkadaşlarımla tanıştırayım” diyerek karısını elinden tuttu ve dışarı çıkardı.

Nihat”la Profesör Hikmet oturdukları yerden fırlamışlar, yüzlerinde nazik bir tebessümle bekliyorlardı. Ömer:

“Karım... Profesör Hikmet... Arkadaşım Nihat!..” diye takdim etti. Macide'ye dönerek:

“Bir dakika burada otur, ben şimdi ampulü alır gelirim!” dedi ve merdivenlere koştu.

Macide bir müddet onun arkasından baktı. Sonra başını misafirlere çevirerek gülümsedi. Nihat bir an tereddüt ettikten sonra:

“Sizi ilk defa Ömer'le beraber vapurda görmüştüm!” dedi.

Macide kıpkırmızı olarak önüne baktı. Hangi vapurda olduğunu derhal anlamıştı. Aradan geçen zamanın kısalığı onu korkuttu. Daha iki hafta bile olmamıştı. Halbuki ne kadar çok şeyler değişmiş bulunuyordu! Bu on iki gün zarfında yaşadıklarını teker teker gözünün önünden geçirmek için birkaç senenin bile az geleceğini zannetti.

Başını biraz kaldırınca, gözlerini kendisine dikmiş olan Profesör'ü gördü. Yaşını tahmin etmeye imkân olmayan bu adamın bakışları onu şiddetle rahatsız etti ve demin sıktığı elin daima terliymiş hissini veren soğuk ıslaklığı aklına geldi.

Her üçünü de garip bir sessizlik sarmıştı. Hiçbirisi söyleyecek bir şey bulamıyor ve diğeriyle göz göze gelince iğreti bir gülümsemeye müracaat

ederek müşkül vaziyetten kurtulmaya çalışıyordu. Nihayet Profesör Hikmet:

“Siz nerelisiniz bakayım, kızım?” diye sükütu bozdu. “Balıkesirliyim!..”

Karşısındaki memnuniyetle başını sallayarak:

“Yani Anadolulusun!.. Çok iyi... Ömer de oralı galiba?” dedi. “Evet.”

“Ömer iyi çocuktur!”

Nihat lafa karıştı:

“yi arkadaştır. Yalnız, bir dalda durmaz. Onu idare etmek lazım!.. Biraz zıpırdır!”

Macide bu sözlere kızdı. Ömer'in ne olduğunu kendisi de biliyordu, başkalarının onun hakkında böyle şeyler düşünebileceğini de tahmin ederdi. Fakat bu sözleri kendisinin yanında söylemelerini münasebetsiz buldu.

Profesör Hikmet: “Aynı zamanda zekidir!” dedi ve Macide'nin yüzüne baktı. Nihat aynı patavatsızlıkla sözü aldı:

“Fakat zekâsını kullanmıyor... Bir işe sarf etmiyor... Bir gaye uğrunda çalıştırmıyor...”

Bu sırada merdivende Ömer'in ayak sesleri duyuldu. Üçü de başlarını çevirip o tarafa baktılar. Genç adam terli saçları yüzüne dökülmüş bir halde ve elinde ampulle göründü, Macide'ye doğru ilerleyerek:

“Al!” dedi.

Genç kız hemen yeni taşındıkları odaya döndü. Kapıyı açık bırakarak sofadan vuran ışığın yardımıyla lambayı yerine taktı, sonra ufak tefek eşyayı yerleştirmeye başladı. Bu sırada Ömer koltuklardan birisine oturmuş, yorgun bir halde düşüncelere dalmıştı. Nihat sordu:

“Neyin var? Dalgın duruyorsun!” “Bugün bir tanıdık can sıkacak şeyler anlattı... Ona üzülüyorum!”

Karşısındakilerin ısrarına hacet bırakmadan veznedarın hikâyesini anlattı. Profesör pek can kulağıyla dinlemiyor, gözlerini ara sıra karşı odada sağa sola gidip gelen Macide'ye kaydırıyor, fakat Ömer'i merakla takip ediyormuş gibi kaşlarını çatıyor ve başını sallıyordu. Nihat da ilk anlarda kendi düşünceleriyle meşguldü, fakat hikâyenin sonlarında birdenbire alakalandı. Yerinde doğrularak başını Ömer'e doğru uzattı ve bütün dikkatiyle dinlemeye başladı. Hatta birkaç yerde onun sözünü keserek izah ettirdi.

Ömer, Hafız Hüsamettin efendinin macerasını anlattıktan sonra: “Yazık zavallı adama!.. Ne kadar iyi bir insandır, bilseniz!” dedi. Profesör Hikmet:

“Yazık olur mu? Devlet parasına ne bahanesiyle olursa olsun el uzatanlara insaf etmemeli...”

“Fakat isteyerek yapmış değil ki!”

“Olsun... Bu bir mazeret değildir. Ben senin yerinde olsam derhal ihbar

ederdim!”

Ömer şaşırdı. Profesör Hikmet gibi iyiliği ve herkese yardım hevesiyle tanınmış bir insanın bu insafsızlığına akıl erdiremedi:

“Çoluk çocuk sahibi adam... Bu yaşa kadar temiz kalmış...” diye beylik sözlere başladı. Profesör onun lafını kesti:

“Böyle alçak herifleri müdafaa etme!.. Kafalarını ezmeli onların!” Ömer içinden:

“Bütün iyiliğine rağmen ne kadar anlayışsız...” dedi. Sonra yüksek sesle ilave etti: “Müşkül vaziyette kalan bir insan için böyle hükümler verilir mi? Asıl iyilik tanımadıklarımıza yaptığımız iyiliktir; halbuki biz bütün hüsnüniyetimizi dostlarımıza saklayıp bunların dışında kalanları bir çırpıda ve kısa bir hükümle fena addediyoruz!..”

Profesör Hikmet'in gözleri gene karşı odadaydı. Ömer Nihat'a bakınca onun birtakım düşüncelere dalmış olduğunu gördü ve sordu:

“Ne düşünüyorsun?”

“Bu veznedarın meselesi daha meydana çıkmadı mı?” “Hayır... Neden sordun? İhbar mı edeceksin?”

“Yok canım... Sordum...”

Bir müddet bekledikten sonra tekrar başladı:

“Sizin kasada çok para bulunur mu?”

“Bazan bulunur... Dört beş bin liraya kadar... Belki de daha fazla... Bunları ne yapacaksın?”

“Merak ettim yahu! Demek herif daha fazla da çalsa kimsenin haberi olmayacak!..”

Ömer hiddetlenmişti:

“Çalmak ne demek? Ne garip kelimeler kullanıyorsun, insanları anlamakta hâlâ pek gerisin... Zannediyorsun ki, hepimiz birer makineyiz ve evvelden kurulduğumuz gibi işleriz. Bir yerde bir bozukluk oldu mu, derhal orayı söküp atmak lazım!.. En kuvvetli insanın bile bazan ne kadar zayıf anları, istediğinin tam aksini yapmaya mecbur olduğu dakikaları bulunduğunu nasıl inkâr edebiliriz? Böyle hadiseler hiç kimseyi olduğundan daha fena, yahut daha iyi yapamaz!”

Nihat eliyle onu susturmak için bir işaret yaptı:

“Bırak bunları. Nerdeyse içimizdeki şeytan hikâyesine başlayacaksın! Benim kimseyi fena gördüğüm falan yok... Vaziyeti anlamak istiyorum. Yalnız şu kadarını söyleyeyim ki, insanların zaaflarını mazur görmeye taraftar değilim. Kuvvetli olmak her şeyin fevkindedir. Kuvvet her hareketi mazur gösterebilir. Acizlere acımak ise sersemliktir.”

Ömer cevap vermedi. Nihat'ın ekseriya böyle ateşlendiği ve atıp tuttuğu olurdu. Zaten aslında gayet iyi bir arkadaş, makul bir insan olduğu halde, ara sıra, bilhassa o mahut mecmua ve gazetelere yazdığı makalelerde, ufak

tefek vücudundan beklenmeyen bir hırs, pek sıhhatli olmayan bir sinirlilik gösteriyordu. Serbest ve tabii konuştuğu zamanlarda oldukça zeki, alaycı bir çocuktu. Böyle bir insanın nasıl olup da en kör bir taassubun ifadesi olan yazılar yazdığı, birtakım saf ve kendilerini bir şey zanneden cahil talebelerden başka kimseyi kandıramayacağı besbelli olan mantık oyunları ile taraftar toplamaya çalıştığı Ömer'i hayrete düşürüyordu. Bir gün bu fikirlerini ona açtığı zaman, Nihat:

“Ne malum? Belki ben asıl o saf ve cahil adamlarla iş yapmak niyetindeyim!” demişti.

Ömer, bu sözü o zaman ciddi telakki etmemiş ve gülmüştü. Fakat yavaş yavaş buna inanmak lazım geldiğini anlıyordu. Çünkü Nihat'ın son zamanlarda hep bu kuş beyinli kabadayılarla beraber olduğunu ve hiç sıkılmadan onlara uzun uzun nutuklar verdiğini görüyordu. Misafirlerin ikisi birden ayağa kalktılar. Nihat:

“Neyse, şimdilik allahaısmarladık. Ara sıra bizim taraflara uğra... Mamafih ben yakında gelip seni yine ararım. Uzun uzun konuşuruz. Bugün yeni güveyi rahat bırakmak lazım!” dedi.

Profesör Hikmet genç adamı omzundan tutup kendine doğru çekerek mahrem bir tavırla;

“Söyle bakayım, vaziyetin nasıl?” diye sordu. “Paraya ihtiyacın var mı? Bir isteğin olursa derhal bana söyle, arkadaşlara yardım vazifemiz... Şimdi birkaç lira bırakayım istersen?”

Ömer'in boynu bükük sükütunu görünce elini cüzdanına atarak: “Ne kadar lazım?” dedi. “Bu kadar yeter mi?” Ve bir on liralık gösterdi.

Ömer, aynı teslimiyet ile süküt etti ve elini tereddütle uzatarak parayı aldı. Misafirler kapısı aralık duran odaya doğru birkaç adım attılar ve dışarı çıkan Macide'nin elini sıkarak ayrıldılar.

Odada karşı karşıya birer iskemleye oturan ve etrafta gezdirdikleri gözleriyle yeni meskenlerinin vasıflarını bellemeye çalışıyormuş gibi görünen bu yeni karı koca birbirlerine bir türlü açamadıkları birtakım şeyler düşünüyorlardı. Ömer kendi kendine mırıldanıyordu:

“Heriften ne diye bu parayı aldım? Pek fazla ihtiyacım yoktu. Macide'nin parası, evi ve benim Hafız'dan aldığım birkaç lira beni idare ederdi. Buna rağmen dayanamadım, reddedemedim... Ne münasebet, hatta envai türlü roller yaparak halime açındırdım ve aldım. Herifin istediği şey!.. Beş on lirası gitsin, ne ehemmiyeti var? Kendisine bir minnettar daha kazanacak... Etrafında daha çok iyiliğinden bahsolunacak, onun da zevki bu!.. Seyyar fazilet abidesi halinde gezmek istiyor... Fakat bu fena bir şey mi? Keşke herkeste aynı illet olsa... Sonra ne malum? Belki de adam hakikaten iyilik etmek ihtiyacını duyan ve bunu hasbi'>: olarak yapan biridir!.. Kendimiz iyi olamıyoruz ve başkalarının iyiliğini küçük görmek için onlara reklamcı, hayır dua avcısı, hatta riyakâr diyoruz.”

Bu sırada Macide düşünüyordu:

“Acaba Ömer'e söylemek doğru olur mu? Ben onun bu ahbaplarından hoşlanmadım. Bir tanesi pek çirkindi... Bu onun kendi kabahati değil ama, ne yapalım, benim kabahatim de değil... Sonra insana ne kadar yapışkan gözlerle bakıyor... Öteki de öyle, onun bakışlarını da beğenmedim. İnsanı satın alacak gibi seyrediyorlar... Sonra ne münasebetsizlik! Ömer'in zıpırlığından benim yanımda bahsetmek ne demek? Fakat kaç dakika konuştuk ki? Ne olduklarını daha adamakıllı bilmediğim insanlar hakkında hükümler vererek Ömer'e onlardan şikâyet etmek doğru olmaz. Ne de olsa arkadaşları. Onlarda birtakım meziyetler bulunmasa arkadaşlık etmezdi. Hiçbir şey söylemeyeyim. Bu muhitlere alışmam lazım... Belki de yabancı olduğum için bazı şeyler beni ürkütüyor.”

Düşüncelerinin bu noktasında birbirlerine bakıştılar ve her şeyi unutarak yalnız bir şeyin farkına vardılar: Yeni ve oldukça tertipli bir odada karşı karşıyaydılar... Birbirlerinden başka hiçbir şey düşünmeyebilirlerdi... Bu fırsattan istifade etmek istediler.

Buna rağmen, birbirlerini tanıdıklarından beri ilk defa olarak düşündüklerini söylememeyi tercih ettikleri için, zihinlerinde hafif bir bulanıklık vardı. Bunun mevcut olduğunu kabul etmek istemeseler bile, vardı.$kitap$, 915) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 14, $kitap$15. Bölüm$kitap$, $kitap$Hayatları birkaç gün mühim bir değişiklik göstermeden geçti. Ömer işine gidip geliyor, eve geç dönmemeye çalışıyor ve son haddine kadar mesut olduğunu her gün kendi kendine tekrarlıyordu. Macide konservatuvara devama başlamıştı. Yalnız akşamları daha erken çıkıyor, birkaç dükkâna uğrayarak peynir, çay gibi kahvaltılık öteberi alıyor ve evde sofrayı hazırlayarak kocasını bekliyordu.

Ellerindeki parayı ne kadar tasarruf etmek isteseler, birtakım zaruri masraflardan kaçınamıyorlardı. Boyuna lokantada yemek başa çıkmayacağı için öğle yemeklerini dairede ve mektepte, bazan ucuz bir kebapçıda idare ediyorlar, akşamları da madamın mutfağında hazırladıkları çay ve kahvaltı ile geçiniyorlardı. Bunun için birkaç tabak, fincan, kaşık, bir tepsi ve daha bir sürü ehemmiyetsiz, ucuz fakat hep birden oldukça büyük bir yekün teşkil eden eşya almak icap etmişti. Ay başına on gün kadar olduğu halde ellerinde ancak altı liraları vardı.

Daha iyi bir işe geçmek, yahut maaşını artırmak için Ömer postanedeki akrabasını gördü, “Münasip bir şekil olursa seni düşünürüm!” yolunda bir vaat aldı. Bu zatın vaziyetinden, kendisi hakkında pek de hoş olmayan malumata sahip bulunduğunu sezdi ve “Bizim alçak müdür şikâyet etmiştir!” diye söylendi. “Halbuki bugünlerde ne kadar gayretimi artırmıştım. Bizde hüsnüniyet hiçbir işe yaramıyor!”

Bir seneden beri mektup yazmaya bile üşendiği Balıkesir'den para istemek imkânsız gibiydi. Belki de anası, oğlunun bu vefasızlığını, ancak onun kendisinden para filan istemediğini düşünerek mazur görüyordu.

Para bulmak lazımdı... Ömer eskiden beri bu lüzumu hissederdi, fakat hiçbir zaman kafası bu işle bu kadar çok uğraşmamıştı. Bütün sıkıntıları, şimdi hatırlamakta güçlük çektiği, birtakım tesadüflerle zail olur,>* yahut devam etse bile, senelerin verdiği bir alışkanlık sayesinde, ona kısmen tabii görünürdü. Bir veya iki gün sıcak yemek bulamamak, bir ay ev kirasını atlatarak madamla hırlaşmak bugüne kadar ona büyük birer facia gibi

görünmemişti. Halbuki şimdi daha küçük meseleler içini müthiş surette sıkıyor, onu çaresizliğe ve yeise düşürüyordu. Evvelce: “Bir gün sonra ne yapacağım!” düşüncesine tamamen yabancı olduğu halde şimdi: “Daha beş altı gün idare edebiliriz ama, ay başını nasıl bulacağız? Aman yarabbi deli olacağım!” diye çırpınıyordu. Bir zamanlar herhangi bir arkadaşından yirmi beş elli kuruş borç istemek gündelik işlerdendi. Bugün bunu da evli bir adamın haysiyetine uygun bulmuyor, hummalı kafasında bin bir türlü olmayacak tasavvurlar gezdirerek dolaşıyordu. Beyoğlu'ndaki dükkânların önünden geçerken gördüğü her şey içini sızlatıyor ve hırsını artırıyordu. Gece böyle bir dükkânın camekânını kırıp yağma etmeyi, bazı mizah gazetelerinde, yahut zabıta hikâyelerinde okuduğu ustalıklı dolandırıcılık ve hırsızlık vakalarını tatbik etmenin mümkün olup olmadığını düşünüyor ve bu tasavvurlarında pek de gayri ciddi bulunmuyordu.

Bir gün bir tütüncü ona bir liranın üstünü vereceği yerde, yanlışlıkla dört lira ve bir sürü ufaklık verdi. Evvela Ömer de işin farkına varmadı, fakat birkaç adım ayrılır ayrılmaz avcunda tutup henüz cebine koymadığı paralara bakmaya başladı. Kafası muhtemel bir tehlikeyi kovmak ister gibi derhal işlemeye ve onun kulağına:

“Deli misin? Herifin kaybı ile kendi kazancını mukayese et!.. O belki farkına bile varmayacak, fakat sen rahat bir nefes alacaksın.. Aptallık etme... O kim bilir günde kaç zavallıyı kafese koyuyor...” diye fısıldamaya başlamıştı. Ömer, “Canım, bu sebepler olmasa da geri verecek değilim!” demek isteyen bir baş sallamasıyla yoluna devam etti.

Bundan sonra uzun müddet her alışveriş ettiği yerden kendisine fazla para verilmesini bekledi. Fakat tesadüf bir lütufta daha bulunmakta nedense geç kalıyordu. Evvelce eski elbise veya ayakkabılarını satmak suretiyle de beş on kuruş bulabilirdi, şimdi ise, Macide'nin yanında böyle bir şeyi bahis mevzuu etmekten utanıyordu. Zaten bu birkaç gün içinde Macide'ye karşı birdenbire okapanmıştı. Kafasındaki münasebetsiz tasavvurları ona göstermekten, hatta bir parçasını olsun sezdirmekten adamakıllı korkuyordu.

Macide bir şey görecek halde değildi. Hem mektep, hem ev işleri ona göz açtırmıyordu. Dinlenmek için kendisine kalan kısa zamanlan bile odanın şurasını burasını düzeltmek, Ömer'in çamaşırlarıyla meşgul olmak, ufak

tefek şeyler yıkamak suretiyle dolduruyordu. Biraz da etrafına bakınmak imkânını sabahleyin mektebe giderken ve akşam dönüşte dükkânlara uğrarken bulabiliyordu. Çok kere cadde üstündeki kibarca bir pastaneye girerek akşam çayı için beş on kuruşluk bisküvi alırdı. Satıcı kızlar paket yapıncaya kadar bir iskemlede oturuyor ve etrafındaki kalabalığı seyrediyordu.

Bu pastane iki kısımdı. Bir tarafı masalar ve koltuklarla geniş bir pasta salonu, öteki tarafı satış yeriydi. Ortadaki uzun ve tezgâh kılıklı bir masanın kenarına bir sürü insan toplanıyor ve gülüşerek ayakta öteberi yiyor ve içiyordu.

Macide altı yedi aydan beri İstanbul'da olduğu ve hemen hemen her gün Beyoğlu'na çıktığı halde bu tip insanları bu kadar yakından ve bu kadar toplu bir halde görmüş değildi. Ağzı yarı açık bir halde kenarda bir iskemlenin üzerinde oturuyor ve satıcılar eline paketini verdikten sonra bile uzun zaman orada kalıyordu.

Buraya gelenlerin çoğu on dörtle yirmi beş yaş arasında genç insanlardı. Bir balodan yeni fırlamış gibi bin bir çeşit elbise içinde ve gizli bir el tarafından daima gıdıklanıyormuş gibi kıvrılıp fıkırdayarak dondurmalarını yalayan genç kızlar ve suratlarının kaba, küstah ve aptal ifadelerinden sporcu oldukları anlaşılan delikanlılar, vâkıf gözlerle birbirlerini ölçüyorlardı. Erkekler mühim miktarını terzilere borçlu oldukları geniş omuzlarından kâh birini, kâh ötekini ileri sürüp mutlak surette bir hiçlik ve zavallılık ifade eden, fakat süzgün olmaya da ayrıca çalışan bakışlarla bu çocuk denecek yaşta boyanmaya ve nefsini arz etmeye başlayan kızlara sokuluyor ve bağıra bağıra konuşuyorlardı. Söyledikleri şeylerin ne olduğunu Macide tamamıyla işitemiyor, fakat her kelimeden sonra ortalığı saygısızca dolduran kahkahaları fevkalade boş ve ürpertici buluyordu.

Bilhassa kızlara, o zamana kadar görmediği garip mahluklar gibi bakıyordu. Suni boyalı ve suni kıvırcık saçlarını bir taraftan bir tarafa fırlatmak için başlarını suni şekilde ve hızla çeviren, suni kırmızı dudaklarını büzerek enteresan olmak ve üçüncü sınıf film yıldızlarına benzemek isteyen, buna rağmen ne kadar biçare oldukları, tesadüfen rol yapmadıkları her anda derhal görünüveren bu kızcağızlara karşı içinde samimi bir tecessüs duyuyordu. Bir insanın nasıl olup da kendini bu kadar

inkâr edebileceğini anlamıyordu. Mesela hemen her gün orada görülen ve arkadaşları arasında mühimce mevkii olduğu anlaşılan Peri isminde bir kız vardı. İsmi sahiden Peri miydi, Perihan'dan mı çevrilmişti, yoksa büsbütün başka bir şey miydi? Macide bunları bilmiyordu. Yalnız, pek de aptal olmadığı görülen kızın periliğinden veya insanlığından ortada bir şey kalmamış gibiydi. Cebinden çantayı çıkarışı kendi hareketi değildi, pastayı ağzına götürüşü, bir erkeğe lakayt olmak isteyerek el uzatışı, gülmek isteyişi, ciddi olmak isteyişi hep kendine yabancı hareketler, uzun zamandır çalışıldığı halde bir türlü benimsenememiş iğreti tavırlardı.

Ekseriya çiklet çiğneyen ve bunu dilleriyle bir avurtlarından öbürüne naklederken ağızlarına korkunç şekiller vermeyi pek cazip bulan delikanlılar daha az merak vericiydiler... Vücutlarının iriliğine göre kendi aralarında itibarları azalıyor veya çoğalıyor ve ekseriya küçük olanlar irilere, yaşa filan bakmayarak “ağabey” diye hitap ediyordu. Bu iriler genç kızları hâkim ve bön bir bakışla hemen cezbetmeyi muvafık buldukları halde sıskalar avaz avaz bağırarak konuşmayı ve el şakaları yaparak kahkahalar savurmayı daha alaka verici bir hareket sayıyorlardı.

Macide orta mektepteyken de arkadaşlarını pek beğenmezdi. Konservatuvarda tesadüf ettiği ve pek az konuştuğu kızlar hakkında ise henüz fikri yoktu. Yalnız muhakkak olan bir şey, buradakilerin, şimdiye kadar gördüklerine asla benzemedikleri ve daha acayip olduklarıydı.

Konservatuvardaki kızlar, ne olursa olsun, bir işle uğraşıyorlardı, yalan yanlış, severek veya laf olsun diye kendilerini bir sanata bağlamışlardı. Orta mektepteki arkadaşları ise sadece hiçti... Fakat burada gördükleri... Bunlar hiçten daha ileri, daha müthiş, daha fazlaydılar. Bunların her tavrı Macide'nin sinirlerine bir kamçı darbesi gibi tesir ediyordu. Kendi kendine:

“Böyle mahlukların arasında yaşanır mı?” diyordu. “Acaba bütün insanlar böyle mi? Yoksa daha beter mi? Belki de beter... Çünkü yeni gördüğüm her muhit eskisinden bir derece daha fena oluyor... Mesela orta mektepte.. Her şeye, bütün dedikodulara, manasızlıklara rağmen bir parça arkadaşlık bulmak mümkündü. Müdür bey bile, bütün fesatlığına rağmen, tamamıyla fena bir insana benzemezdi... Kocaman ve boş evimizin, ne olursa olsun, bana hoş gelen tarafları vardı... Halbuki buraya geldim... Emine teyzeler benim Balıkesir'deki muhitimden daha mı iyiydiler? Ne

gezer! Belki beş on misli daha fena... Galip amcamdan Semiha'ya kadar hepsine bir özentilik çökmüş... Komşuları da kendileri gibi... Dedikoducu, düşüncesiz insanlar... Oradan bu tarafa geldim... Halbuki burada gördüklerim hepsinden beter... Ne Balıkesir'de, ne Şehzadebaşı'nda bu kadar saçma insanlar yoktur... Hiç olmazsa bu kadar toplu halde yoktur... Asla bunların arasında yaşanmaz... Ömer olmasa bir dakika durulmaz... Ona da söylemeli, vaziyetimiz müsait olunca hemen başka bir tarafa gitmeliyiz... Daha tenha bir yere...”

Bir müddet durup gözleri daldıktan sonra düşüncelerine şöyle devam ediyordu:

“Fakat nereye?.. Dünyada yalnız yaşanır mı?.. Ama insan ahbap bulur!.. Kimi?.. Ben nereden ahbap bulurum? İşte Ömer'in arkadaşlarından da hoşlanmadım... O... Hiç hoşlanmadım... Acaba ben kendim mi tuhaf bir insanım?.. Belki beni de etrafımdakiler manasız bulurlar... Hatta sıkıcı.. Ama Ömer böyle bulmuyor... Ya günün birinde o da benden sıkılmaya başlarsa?.. Eyvah...”

Sol elini çaresizlik ifade eden bir hareketle ağzına götürüyor ve kendi kendine: “Sus! Sus!” der gibi avcunun içiyle dudaklarını bastırıyordu.

Ömer ise, Macide'den sıkılmak şöyle dursun, diğer taraflarda bunaldıkça ona gidip derdini dökmeyi, ona yanaklarını okşatmayı düşünerek kuvvet bulmaya, birçok şeylere tahammüle çalışıyordu. Dairedeki vaziyetinde hâlâ bir değişiklik yoktu. Ay başına bir şey kalmamıştı. Nüfuzlu akrabasını bir kere daha görmüş, fakat evlendiğini cesaret edip söyleyememişti. Onun, “Çalış; âmirlerinin takdirini, muhabbetini celp et, seni daha iyi bir yere inha etsinler,*“* o zaman ben meşgul olurum!” yolundaki müspet vaadi Ömer'in bu cihetten ümidini kırmıştı. Senelerden beri bir türlü edinemediği ve artık tamamen vazgeçtiği darülfünun şahadetnamesi elinde olsa belki daha kolay bir yere kapılanabilir-di... Fakat bu düşünce de ona pek kuvvetli görünmedi. Bir felsefe mezununa herhangi bir Anadolu şehrinde altmış yetmiş liralık muallimlikten başka ne istikbal vaat ediliyordu ki? Ömer İstanbul'dan ayrılmayı aklına bile getirmek istemiyordu. Buraya bütün azasıyla, bütün hüceyreleriyle'>: bağlı bulunduğunu hissediyor ve bunu kendisine karşı şöyle izah etmeye çalışıyordu:

“Bir fikir adamı, kafası adamakıllı teşekkül etmeden, İstanbul'dan ayrılamaz... Kültür merkezimiz, maalesef, şimdilik bir tane... Ve o da İstanbul... Dışarda dimağların inkişafının nasıl yavaşlayıp durduğunu görüyoruz... Tatillerde gelen arkadaşlara bir bakmak kâfi...”

Lakin, nefsine karşı daha samimi olduğu anlarda bu kültür merkezinin ehemmiyetini lüzumundan fazla büyüttüğünü itiraf etmeye mecbur oluyordu:

“Haydi canım” diye bazan kendisinden daha çok İstanbul âşığı olan arkadaşlarıyla münakaşa ederdi:

“İstanbul'dan ayrılmak istemiyoruz, fakat senede kaç defa kütüphaneye gideriz? Üç beş cadde ile bir o kadar kahveden başka ne biliriz? Fikir hayatı, fikir hayatı diyoruz... En kabadayımız bile gevezelikten başka ne konuşuyor? Kahve münakaşalarıyla zihnimizi inkişaf ettirdiğimizi sanmakla pek akıllıca bir iş yaptığımıza kani değilim... Bizi buraya asıl bağlayan bir alışkanlıktır... Biz burada maksatsız yaşamayı ve boş beyinle dolaşmayı tatlı bir meşgale haline getirmek yolunu keşfetmişiz... Hepimizi İstanbul'a bağlayan sadece bu... Burada insan, kafasını zerre kadar işletmeden, mütefekkir! bir kimse olduğuna inanmak ve buna başkalarını da inandırmak imkânına malik... Bu şehrin ve buradaki muhitlerin

* * *

dayanılmaz cazibesi işte bundan ibaret!..

Bütün bu doğru düşüncelerine rağmen Ömer de kendini bir türlü bu muhitlerden ayıramıyordu. Evlenmeden evvel bile, birkaç arkadaşıyla basık tavanlı bir meyhanede içki içerken, düşünmeye başlar ve anason kokulu ağızlardan mühim bir eda ile çıkan nükteleri ve hikmetleri yersiz, gayesiz ve lüzumsuz bulurdu. Arkadaşlarını hiçbir zaman son haddine kadar sevmemiş, hele asla takdir etmemişti. Buna rağmen birçok günler bu meyhane âlemlerini, bu saçma sapan konuşmaları tahassürle'>: hatırlıyor, tekrar toplanıp oturmak için adeta uzvi bir ihtiyaç duyuyordu.

Macide'yle birleştiklerinin haftasından itibaren bu istek, içinde yeniden belirmeye başlamıştı. Dairede memurlara, müdüre, nüfuzlu akrabasına, saçma sapan kayıt muamelelerine veya veznedarın haline içerlediği zaman, karısının yanına gidip dert yanmak arzusunun yanında bir de bu “üç beş arkadaş toplanıp içimizi döksek” temennisi kendini gösteriyordu. Ciddi

meselelerden bahse kalkışanların derhal alakasızlık, hatta alayla karşılaşarak susmaya mecbur oldukları bu içki toplantılarında hiç kimsenin dert dökmesine imkân olmadığını biliyordu. Herkesin iyi ve samimi bir niyetle başladığı muhakkaktı. Fakat kafaların doğru dürüst işlemeye alışmamasından doğan bir şaşkınlık ve bir fikir itimatsızlığı her münakaşayı, her mükâlemeyi derhal soysuzlaştırıyordu. Bir şeyler düşünmek ve düşündüklerini birbirlerine söylemek arzusunu muhakkak ki samimi olarak ve şiddetle hisseden bu gençler, her şeye rağmen ümitlerini kaybetmiyorlar ve: “Bu akşam şöyle bir oturup konuşalım!” derken, bu konuşmanın mütekabil:82: bir hırlaşma ve küçük düşürmeden başka bir şey olmayacağını bilmez görünüyorlardı.

Ömer'in böyle toplantıları özlemesinin bir sebebi daha vardı: Dairede eskisi gibi lakayt duramadığını; kafasını, başkalarında görüp de gülünç bulduğu ekmek parası düşüncelerinin doldurduğunu, birçok hürriyetlerini tahdit etmeye mecbur kaldığını hissettikçe iptidai bir isyan duyuyor ve: “Hayır, ben keyfimin istediğini yapmakta daima serbestim!” diye kendini kandırabilmek için vesileler arıyordu.

Bir akşamüstü iki üç arkadaşının oturduğunu görüp tesadüfen uğradığı bir birahanede geç vakte kadar kalmasının sebebi, o kalkmak istedikçe çocuklardan birkaçının birden:

“Israr etmeyin!.. Gitsin, karıdan dayak yer sonra!” diye soğuk şakalar yapmaları olmuştu. Ömer bu nevi sözlerin salakça olduğunu bilse bile, tahlil edemediği birtakım hislerin tesiriyle, onlara ehemmiyet veriyor, hatta çok kere hareketlerini bunlara göre tayin etmeye mecbur kalıyordu.$kitap$, 802) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 15, $kitap$16. Bölüm$kitap$, $kitap$Parasızlık asıl en korkunç çehresiyle ay başında kendini gösterdi. Daireden aldığı maaş, ev kirasıyla Macide'nin muhakkak lazımdır dediği bir iki takım yatak ve yorgan çarşafının bedeli çıkınca, bir hafta bile dayanmayacak derecede azalmış, emsalsiz bir tasarrufla on gün kadar idare ettikten sonra uçup gitmişti...

Ömer yolda tesadüf ettiği insanlara, dairedeki masa komşularına, tanıdık, tanımadık her insana: “İçinizde benim halimi anlayıp yardım edebilecek yok mu?” demek isteyen gözlerle bakıyordu. İmkânsızlık ve sıkıntı arttıkça daha vahşi çalışmaya başlayan kafası en olmayacak planlar kurmak, en manasız arzularla tutuşmak hususunda emsalsiz bir kabiliyet gösteriyordu. Önünde giden şişman ve iyi giyinmiş birini yakasından tutarak:

“Yanınızda ne kadar paranız varsa bana verin!.. Ben hırsız ve haydut değilim... Fakat paraya muhtacım... Zorla değil, halime acıyarak verin!” demek istiyor, sonra bunun ilk defa gözüne göründüğü gibi yeni ve hoş bir şey olmayıp sadece dilencilik olduğunu, yegâne yeniliğin herifi yakasından yakalamaktan ibaret bulunduğunu ve bunun da asla muvaffakiyete yardım edecek bir hususiyet göstermediğini itiraf ediyordu.

Her camekânda gördüğü, yüzlerce defa gördüğü ve asla sahip olmak istemediği türlü türlü münasebetsiz eşya gözlerinin önünde bir hayat ihtiyacı kadar ehemmiyet alıyor ve genç adamın avuçlarını yeis ve ihtirasla sıkmasına sebep oluyordu.

Bazan bir vapur acentasının camekânındaki model gemiyi istiyor ve kendi kendine: “Param olsa derhal bunu alırım!” diyordu. Gözleri her şeye: Saray lokmasından hasır şapkalara, rakı şişelerinden gümüş tabaklara kadar her şeye dayanılmaz bir hasretle takılıyordu. Bir seyyar fıstıkçının yanından geçerken parmakları tablaya doğru gitmek istiyor ve o kendine, terler içine batarak hâkim olabiliyordu.

Bir akşamüzeri eve gelirken Beyoğlu'nun büyük mağazalarından birinde ucuz Satış yapıldığını ve büyük bir kalabalığın birbirini iterek içeri girip

çıktığını gördü. Yanında on kuruştan başka parası olmadığı için bir şey alacak değildi. Yalnız, parası olanların emrine arz edilen bu eşyayı yakından görmek, müşterileri hayretle seyretmek istiyordu. Elinde satın almak imkânı bulunduğu zamanlar asla duymadığı bu arzuya mukavemet edemedi. Dar kapıda şişman kadın vücutlarının arasına sıkışarak içeri girdi.

Adamakıllı yaz başlamış olduğu için, herkes terlemişti. İncecik ipekli elbiseler giymiş kadınların koltukaltlarından, pişmekte olan külbastı kokusunu andıran ağır ve ezgin bir hava yayılıyordu. Hepsinin yüzünde ciddi bir tecessüs ifadesi vardı. Birçoklarının yanında giden ve mendilleriyle yüzlerinin terini silen erkekler daha hafif, fakat daha keskin bir koku neşrediyorlar, fena halde sıkıldıklarını saklamaya lüzum görmeden, kanlarına ters cevaplar veriyorlardı.

Ömer ağır ağır, her tarafa bakarak, her şeyi yakından görmek isteyerek ilerledi. Korkunç derecede süslenmiş olan satıa kızlar insanın gözünün içine yalana bir alaka ile bakıyorlar ve önlerinden geçer geçmez tekrar lakayt tavırlarını alarak manasız şeylerle uğraşmaya başlıyorlardı. Bir sürü eşya rastgele ortaya serilmişti. Çorap bağlarının yanında çocuk tulumları, lastik topların bitişiğinde ipekli bluzlar vardı. Ömer, mağazanın ortalarına kadar ilerledi. Her şeye elini sürüp çekiyor, geniş kenarlı kadın şapkalarını uzun uzun muayene ediyor, hamam havlularının fiyatını soruyordu. Bir aralık büyük bir tezgâhın üzerinde kadın çorapları yığılmış olduğunu, bir sürü insanın oraya birikip habire karıştırdıklarını gördü. Yavaş yavaş sokuldu. Sıcaktan ve kalabalıktan terlemişti. Yüzünü silmek için mendil aradı, bulamadı. Gözlüğünü çıkarıp cebine koyarak iki eliyle yüzünü ovuşturdu. Avuçlarını kaplayan yağlı ve cıvık bir his başını döndürdü. Gözlüğünü tekrar taktıktan sonra ellerini cebine soktu ve ıslak parmaklarını kuruladı. Tezgâha doğru daha çok sokularak terden buğulanmış gözlüklerinin arkasından çoraplara bakmaya başladı. Bir müddet böyle bekledikten sonra rastgele bir çift çorabı yakaladı ve çekti.

Parmaklarının arasında yumuşak bir kadife parçası gibi kayan ince çoraplar aşağı doğru sallanıyordu. Saatlerden beri kafasında yer eden istek tekrar canlandı: “Param olsa bunu alır Macide'ye götürürdüm!” dedi ve birdenbire, evlendiklerinden beri karısına herhangi bir hediye, bir tek çiçek, bir avuç meyve veya bir mendil götürmemiş olduğunu hatırladı. Çorabı

derhal oraya atarak mağazadan çıkmak istedi. Fakat durakladı. Elinde tuttuğu çorabın koncu, terli parmaklarının arasında yağlanmış ve lekelenmişti. Büyük bir telaşa düştü: “Ya bu lekeleri görürler de çorabı bana aldırmak isterlerse!” diye korkuyordu. Etrafına bakındı. Satıcı kızlar müşterilerle ve müşteriler önlerindeki mallarla meşguldü. Bu alakasızlıktan istifade ederek yağlı tarafları, görünmeyecek şekilde içeri kıvırmaya çalıştı. Bu esnada, nasıl olduğunu düşünmeye vakit kalmadan, bu uzun, yumuşak ve ipekli cismin, avcu içinde büzülüp kaybolduğunu fark etti. Eli yorgun bir halde aşağı doğru sallandı. Bütün vücudunu ani bir ter kaplamış ve her tarafı titremeye başlamıştı. Olduğu yerde mıhlanmış gibi duruyordu. Avcunun içindeki şeyi süratle tezgâhın üstüne bırakıp dışarı fırlamak istiyor, bütün iradesine rağmen buna muvaffak olamıyordu. Sağ koluna felç gelmiş gibiydi. Tam elini kaldırırken birisinin bileğinden yakalayacağını: “Nedir bu avcunuzdaki?” diye soracağını zannediyordu. Gözlerini şaşkın şaşkın etrafında gezdirdi. Bu defa daha çok titremeye ve terlemeye başladı: Birkaç adım ilerisinde duran uzun boylu, kırmızı yüzlü, saçları sımsıkı arkaya taranmış bir adam gözlerini dikmiş, sert sert ona bakıyordu. Bunun mağazanın kontrole memur adamlarından biri olduğunu hemen tahmin etti. Lakayt görünmeye çalışarak sol eliyle çorap yığınını karıştırmaya başladı. Ara sıra gözünün ucuyla yanına bakıyor, uzun boylu adamın hâlâ orada beklediğini anlıyordu. Müşterilerden birkaçı da yanı başlarında manasız bir şekilde duran bu garip delikanlıyı süzmeye başlamışlardı. Ömer bütün iradesiyle bir hamle yaptı ve avcunda çorap bulunan sağ elini pantolonunun cebine sokarak ağır adımlarla diğer kısımlara doğru ilerledi. Uzun boylu adam hâlâ olduğu yerde duruyor ve başka taraflara bakar görünüyordu. Buna rağmen, Ömer onun gözlerinin gizlice kendini takip ettiğini zannetti. Kapıya doğru yaklaştıkça adımlarını hızlandırdı. Sokağa çıktığı zaman adeta koşuyordu. Akşam olmaya başlamıştı. Süratle sağa sola giden otomobillere ve tramvaylara ehemmiyet vermeden derhal karşı kaldırıma geçti. Kalbinin çarpıntısı dayanılmayacak kadar artmıştı, arkasında ayak sesleri duydukça hızlanıyordu, nihayet yan sokaklardan birine saptı ve adamakıllı koşmaya başladı. Burası dar ve dik bir yokuştu. On beş yirmi metrede bir dönemeç yapıyor ve yüksek bahçe duvarıyla karanlık evlerin arasında kayboluyordu. Daha fazla gidemeyeceğini anlayarak bu duvarlardan birine dayandı ve kesik kesik nefes almaya başladı. Göğsünün sol tarafı doğrudan doğruya uzvi bir acı ile burkuluyordu. Gözleri,

arkasından gelenleri görmekten korkarak, yerin bozuk kaldırımlarına dikilmişti. Pantolon cebindeki sağ elinin zonkladığını hissetti. Parmakları sıkılmaktan ağrımaya başlamıştı. Yavaşça kolunu kaldırdı ve bej rengi bir kadın çorabının konç kısmının bir karış uzunluğunda avcundan fırladığını ve sallandığını gördü. “Eyvah, beni muhakkak gördüler... Bu, cebimden dışarıya da sarkmıştır!..” diye mırıldandı. Bir iki adım kadar duvardan açılarak kolunu gerdi ve avcundaki yumuşak maddeyi yukarıya doğru fırlattı. Top halindeki çorap havada açılarak yüksek bahçe duvarının üstüne kadar çıkmış, fakat orayı aşamayarak tepede kalmış ve sokağa doğru sallanmaya başlamıştı. Ömer bu son irade cehdinden*“!* sonra daha fazla dizlerinin üstünde duramadı ve oraya, araları çamurlu taşların üstüne çökerek, biraz evvel çaldığı ve şimdi duvarda hafif hafif iki tarafa uçan çorabın altında, gözlerini kapadı.$kitap$, 414) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 16, $kitap$17. Bölüm$kitap$, $kitap$Tekrar kendine geldiği zaman, vaktin ne kadar geçtiğini bilmiyordu. Yalnız ortalık tamamen kararmış ve karşı sıradaki evlerin pencerelerinde sarı ışıklar belirmişti. Biraz kımıldadı. Taşlar oturduğu yerleri acıtmıştı. Teri soğuduğu için çamaşırları, bilhassa yakası vücuduna ıslak ıslak yapışıyordu. Süratle kalktı. Gözlerini duvarın üst kısmına çevirmeye cesaret edemeyerek caddeye doğru yürüdü.

Evde Macide'yi kendisini bekler buldu. Genç kadın, pencerede durarak arkasını kapıya dönmüş, dışarı bakıyordu. İki eliyle pencerenin mandalını yakalamış ve çenesini koluna dayamıştı. Pek az bir kısmı görülen yüzü soluk ve endişeliydi. Kapının açıldığını duyar duymaz geri döndü. Ömer gülümsemek ve sakin olmak isteyen bir tavırla:

“Geç mi kaldım?” diye sordu. Macide kısaca:

“Hayır!” dedi. Sonra karşısındakine dikkatle bakmaya başladı. Ömer masaya yaklaştığı için tepeden vuran ışık alnını ve yüzünü aydınlatıyor ve yeni geçtikleri bu odanın diğerine nazaran biraz daha büyükçe olan kırmızı abajuru terli saçlarına kızıl denilecek parıltılar veriyordu. Eliyle çektiği bir iskemleye dermansızca çöktü ve başı önüne düştü. Onu hiç ses çıkarmadan gözleriyle takip eden karısı, bir adım sokularak:

“Hasta mısın?” dedi. “Bilmem?”

Macide daha çok yaklaşarak onun saçlarıyla oynadı. Sonra, küçük fakat hazin bir gülümseme ile;

“Sen son günlerde biraz tuhaf oldun!” dedi. “Ne gibi?”

Macide bir müddet düşündü: Evet, ne gibi? Bunu kelimelerle ifade etmek oldukça güçtü. Yalnız Ömer'in halindeki değişiklik ihmal edilecek gibi değildi. Gözlüklerinin arkasında mütemadiyen kıpırdayan gözleri ara sıra dalıyor, elleri sofra örtüleri ve buna benzer şeylerle sinirli sinirli oynuyordu. Macide onun sorulan şeylere biraz geç cevap verdiğini, hatta bazan cevap vermeyi (obüsbütün unuttuğunu fark ediyordu. Karısıyla olan konuşmalarında, hatta onu kucaklamalarında bile, garip bir telaş, acele işi olanlara mahsus bir sabırsızlık vardı. Bunların hepsi Macide'nin gözünün önünden geçti, fakat hiçbirini söylemeye karar veremedi. Sadece:

“Çok üzüldüğünü görüyorum... Neden?.. Her şey yoluna girer... Parasızlık bu kadar korkunç bir şey mi? Bak, bugüne kadar aç kalmadık... Bir kolayını bulacağız elbette...”

Ömer başını kaldırarak karısına baktı. Macide bu bakışlarda haince, hatta düşmanca bir şeyler bulunduğunu zannetti ve titremeye başladı. Ömer yerinden hafifçe kalktı, iki kolunu masanın üstüne koyarak ileri doğru uzandı. Gözleri büzülerek ve dudakları incelerek sordu:

“Bu sözlerde samimi misin?”

Macide şaşırmıştı. Kocasında şimdiye kadar hiç görmediği bu hal, onu adamakıllı ürkütüyordu. Bağırır gibi:

“Ne diyorsun? Ne diyorsun? Ömer!.. Ciddi mi yapıyorsun?” dedi. Ömer hiç kımıldamadı, aynı şekilde ve teker teker sordu:

“Benim halimde gördüğün değişikliğin sadece parasızlıktan geldiğini samimi olarak mı zannediyorsun?”

Macide gözleri yerinden fırlayarak karşısındakine baktı. Bir adımda masaya geldi ve aynen Ömer gibi dirseklerini dayayarak başını ona yaklaştırdı. Kendine hâkim olmasını bilen bir insanın sesiyle, fakat merak ve heyecanını saklamadan:

“Nasıl?” dedi. “Başka sebepler mi var? Niçin söylemiyorsun? Yoksa artık her şeyi bana açmaya lüzum görmüyor musun?”

Ömer aynı ısrar eden bakışlarla gözlerini karısına dikmişti. Hafif buğulu ve kirli gözlüklerinin arkasında sanki bir şey yanıyordu. Ağzı sımsıkı kapalı, dişleri kilitli, dudakları yapışıktı. Bütün dikkatini Macide'nin heyecanlı fakat her şeyden habersiz yüzüne dikmişti: Bir şeyler okumak, bulmak, sezmek, yakalamak ve... ezmek istiyordu. Macide yavaşça elini uzatarak Ömer'in bileğini yakaladı.

Bu sırada genç adam zavallı kadının yüzünde ve gözlerinde şüphelerini kuvvetlendirecek hiçbir şey bulamadığı için mahcup, tekrar iskemlesine çöktü. Ellerini tamamen karşısındakinin iradesine terk ederek alnını masanın kenarına dayadı ve fevkalade süratle düşünmeye başladı:

“Herkesten korkuyorum... Bunun neticesi olarak herkesten şüphe ediyorum. Fakat bu dereceye kadar nasıl düştüm? Macide'nin samimi olmaması ihtimalini nasıl oldu da aklıma getirdim? Benimki aptallık! Kız ne bilsin? Benim ne çirkef olduğumu, ne haltlar karıştırdığımı, ne tehlikeler atlattığımı nereden bilsin? Her mücrim'“: ruhlu insan gibi ben de vehimlerimin oyuncağı olmaya başlıyorum. Mağazadaki herif benim yaptığımı görmüş, hatta şüphelenmiş olsa derhal yakama sarılırdı. — Herhalde kılık kıyafetim pek itimat verecek soydan değildi— Halbuki ben eve gelinceye kadar onu arkamda zannettim. Sonra beni beklemekten başka kabahati olmayan, benim kepazeliklerimin, ruhumun çirkefliğinin yüzüme ve tavırlarıma vuran akislerini insanı ağlatacak kadar masum bir şekilde tefsir eden, benim sırf parasızlık yüzünden bir tuhaf olduğumu söyleyen karıma ben nasıl muamele ediyorum. Zannediyorum ki, her şeyi bildiği halda benimle oyun oynuyor, zavallılığımla eğleniyor. Eyvah!.. O beni kurtarıp temizleyecek derken galiba ben onu kendi ruhumun korkunç dünyasına çekeceğim... Fakat... Fakat benim ne kabahatim var? Ben hangi fena maksadın kurbanıyım sanki? Hiç... Bir kere parasızlığın büsbütün tesirsiz olduğunu nasıl söylerim?.. Her şeyin başlangıcı o... Sonra içimdeki

bu melun şeytan... Her şeyi imkânsızlığı nispetinde bana cazip gösteren, beni olmayacak şeylerin hasretiyle kavuran bu korkunç his... Ben ki bütün ömrümde hiçbir maddi arzu duymamayı kendime gurur vesilesi yapmak isterdim... Bir kadın çorabı... Aman yarabbi... Bir çorap... Hayır... Böyle değil... Ben çorap falan istemedim... Orada garip, benim elimde olmayan bir şey oldu... Parmaklarımın teri... İnsanın avcunda kayboluverecek kadar ince bir şey... Peki, neden yerine bırakmadım? Muhakkak ki ruhumun benim gözümden kaçacak kadar uzak köşelerinde bir şeytan saklı... Beni oyuncak gibi okullanıyor.... Bunları Macide'ye nasıl anlatayım?.. Suratıma tükürüverir... Fakat bu olur mu? Herhangi bir şeyi ondan saklamak doğru mu? Ben niçin onu alıp buraya getirdim? Ruhlarımızın ayrı tarafları kalacak olduktan sonra niçin bu külfete girdim ve onu neden bu derdin içine soktum?..”

Düşünceleri (odağılmaya, manasızlaşmaya o başlamıştı... e bugünkü hadiselerden sonra kafasının doğru dürüst işleyecek hali yoktu. Başını kaldırdı ve hâlâ karısının avuçları içinde duran ellerini çekti. Gözleri karanlığa alıştığı için şimdi kamaşmıyordu. Biraz böyle durdu. Sonra yorgun yorgun karısına baktı ve hiç beklemediği, bu kadar vukuattan sonra bu ruh hali içinde imkânsız bulduğu halde yüzündeki adalelerin kımıldamak ve gülümsemek istediklerini fark etti. Kendini ılık bir suya bırakır gibi bu arzuya teslim oldu.

Macide'nin yüzü de derhal aydınlanmıştı. Buna rağmen henüz devam eden bir endişe ifadesi her halinden belli olmaktaydı. Ömer'e sokuldu:

“Her şeyi, bütün kafandan geçenleri, bütün dertlerini bana ne zaman söyleyeceksin?” dedi. “Büsbütün bana yabancı şeyler düşündüğünü ve bunların elinde kıvrandığını görüyorum. Bunları uzaktan seyretmek hoş bir şey değil!”

Çok yumuşak ve tatlı olmak isteyen sözlerinde biraz, hatta bir hayli sitem bulunduğu Ömer'in kulağından kaçmadı. Derhal kızacaktı. Kendini toplayarak:

“Hakkın var... Sana her şeyi söylemek, bütün münasebetsiz taraflarımı önüne dökmek lazım... Yalnız benden...” Burada bir müddet durdu ve kelime aradı. Nefret edersin, korkarsın, iğrenirsin... gibi tabirler ona belki

doğru, fakat çok şiddetli görünüyordu. Her şeye rağmen, nefsi hakkında kullanacağı sözlerin ölçüsüne dikkat ediyordu. Bir an için bunun lüzumsuz ve saçma bir gururdan geldiğini düşündü ve derhal keskin ve inatçı bir ifade ile bütün kelimeleri bir arada sıralayıverdi:

“Yalnız benden nefret edersin, tiksinirsin, korkarsın, diye cesaret

* * *

edemiyorum!.. Macide inanamayarak ona bakıyordu. Yavaşça: “Zannetmem!” dedi. Sonra izah etmek ister gibi ilave etti: “Böyle korkunç şeyler yapmış olacağını zannetmem!”

Ömer'in derhal yüzü değişti. Bir müddet evvelki haşin tavrını alacağa benziyordu. Mırıldandı:

“Demek böyle şeyler yaptığımı sana söyler ve inandırırsam...”

Devam edemedi. Gene münasip bir kelime bulamıyordu. Macide de önüne bakıyor ve ona yardım etmiyordu.

Uzun süren bu süküt devam edecek gibiydi. Kapı vuruldu. İkisi birden başlarını çevirdiler. Hiçbirisi, “Gir!” demeden kapı aralandı ve Nihat göründü. Ömer yerinden kalkarak ona doğru yürüdü:

“Ne istiyorsun?”

Nihat durakladı. Sonra gülerek:

“Pek kibar bir istikbal ediş doğrusu!..” dedi. Ömer özür diler gibi:

“Hayır canım, onun için değil; gece yarısı bir şey mi oldu diye merak ettim!”

“Ne gece yarısı? Saat daha dokuza bile gelmedi. Seninle biraz konuşmak, hatta hanımefendi müsaade ederse biraz beraber çıkmak istiyordum!”

Macide'ye döndü. Genç kadın gözlerini başka tarafa çevirdi ve omuzlarını silkti. Ömer karısına bakmadan:

“Peki, geliyorum!” dedi. Sonra Macide'ye sordu: “Müsaade eder misin?”

Macide başıyla evet işareti yaptı.

İki genç hemen çıktılar.

* * *

Nihat daha merdivenlerdeyken Ömer'in kolundan tutarak: “Bize para lazım azizim!..” dedi.

“Bana da lazım!”

“Sana keyfin için lazım... Bize gayelerimiz için, yapacağımız işler için lazım!”

Sokakta birkaç adım yürüdüler. Ömer dalgındı. Yavaş yavaş kendini toplamaya çalışarak:

“Nereye gidiyoruz?” dedi. “Para bulmaya mı? Adam mı soyacağız? Ev mi basacağız?” Sonra dişlerini sıkarak garip bir şekilde güldü ve daha ziyade kendi kendineymiş gibi mırıldandı:

“Bunları yapabilecek hale geldim çünkü...” Nihat ona merhametle baktı:

“Sen hiç fena bir çocuk değilsin!..” dedi. “Senden istifade edilebilirdi. Hayatını bu salakça gidişten ayırman ve ona daha manalı bir istikamet vermen, daha büyük hedeflerin peşinde koşman mümkündü... Fakat sen istemiyorsun... Sana acıyorum... Sen böyle postane köşelerinde üç buçuk kuruşa memurluk yaparak ev beslemeye uğraşacak adam mısın?” Eliyle Ömer'in başını dürttü:

“Bu kafa büsbütün başka işler becerebilir... Sen kendini ziyan ediyorsun, halbuki buna hakkın yok!.. Madem ki herkes gibi değilsin, onlardan daha akıllı, daha üstünsün, onlara hükmetmek hakkın, hatta vazifendir. Yalnız bunu istemen lazım. Her şeyi feda edebilecek kadar şiddetle istemen ve bütün arzularını bir tek gayeye: İnsanlara hükmetmek, onların başına geçmek gayesine hasretmen lazım. Sonra senin gibi hayallerle, çocukça, daha doğrusu kadınca hislerle uğraşmak da insanı berbat eder. Hayatını nasıl olup da bir kadına bağladığına şaşıyorum. Kadın bir oyuncaktan başka nedir? Erkek, tam manasıyla erkek ol... Erkek sert, haşin, âciz hislere

yabancı, sadece kuvvete tapan mahluktur. Dünyaya bizim gibi insanlar kendi kafalarında tasavvur ettikleri şekli vermeli ve koyun sürüsünden farkı olmayan halk ise sadece tabi olmalıdır. Bunu sabit fikir halinde kafana yerleştirir ve maddi, manevi bütün kuvvetlerinle bu yolda çalışırsan muhakkak gayene varırsın... Muvaffak olmamak ihtimali pek azdır; belki de hiç yoktur...”

Ömer ona yandan bir göz attı. Nihat'ın bu kadar kendinden geçerek zuvaladığını ilk defa görüyordu:

“Hasta mısın kardeşim?” diye sordu. Nihat onun gırtlağına sarılacak gibi ellerini kaldırdı ve homurdandı:

“Aptal. Ben de seni adam yerine koydum da konuşuyorum. Sen bizim aramıza giremezsin ki?”

Ömer bu istihfaf*“: dolu sözlerden alındı:

“Ne münasebet!” dedi. “Yalnız senin gibi soğukkanlı bir insanın bu derece hararetlenmesine şaştım! Ne malum, belki ben de senin fikirlerinden birçoğuna iştirak ediyorum?”

“Giddi mi söylüyorsun?”

“Ne bileyim? Herkesten daha üstün olmak fena bir şey değil... Fakat bu meseleler üzerinde hiç düşünmedim ki!.. Bence insanlara hükmetmek arzusu manasızdır... Etrafımız o kadar çirkefle dolu ki, temiz kalmak için bir tek çare kendi dünyamıza çekilmek ve muhitle, hiç olmazsa manen, alakamızı kesmektir!”

“Sus, gene o manasız hülyalarına başladın!.. Nasıl alakanı kesersin? Toprağa bağlı olduğunu unutma ve benimle konuşurken lütfen esrarkeşçe fikirlerini kendine sakla!”

Ömer uzun zaman cevap vermedi. Nihat kendi sözlerinin ona tesir ettiğini zannediyor, halbuki Ömer bu anda büsbütün başka şeyler düşünüyordu.

“Hakikaten çirkef mahluklarız! Ne yüzle, hangi cesaretle temiz kalmaktan, kendi dünyamıza çekilmekten bahsediyorum? Ben... Ben... Ne

suratla?.. Sonra bu Nihat neler yumurtluyor? Onun her saçmalığını bilirdim ama, büyüklük delisi olduğunu şimdi öğreniyorum. Dünyaya hükmetmeye hazırlanıyormuş! Dünya kim?.. Benden başka dünya var mı? Herkesin bir tek dünyası vardır, o da kendisi... Üst tarafıyla alakadar olmaya bile değmez... Zeki olmak, kuvvetli kafa ve bilgi sahibi olmak neye yarıyor? Bizi istediğimiz saadete götüremedikten sonra... Zekâmız olmasa daha iyiydi. Otlar, hayvanlar, bulutlar ve kayalar gibi yaşamak bana daha saadet verici, daha yorgunluksuz, daha manalı geliyor... Fakat bunları Nihat'a söylemenin faydası yok... Benden ne istediğini öğrenip eve döneyim... Macide merak ediyordur!”

Birdenbire yüreği çarpmaya başladı:

“Ben ne yaptım? Eyvah!.. Ne utanmaz ve düşüncesiz adamım'!.. Beni bekleyen karımı bin türlü sefil şüphelerle şaşırttım, kendi ruhumun pis taraflarından onu mesul etmeye kadar vardım, sonra, bir sözle gönlünü bile almadan bu serseriye uyup tekrar dışarı fırladım. Beni yemeğe bekliyordu. Kırmızı abajurun altında karşı karşıya çay içecektik... Parasızlığımızdan bahsedip biraz üzülecek, birbirimizi avutmaya çalışarak biraz gülüşecek ve nihayet birbirimize sarılarak yarı aç midelerimizle yatağa girecektik.. Bütün bunlar Nihat'ın saçmalarını dinlemekten... mağaza camekânlarına kurtlar gibi parlayan gözlerle bakmaktan ve çılgınca arzuların oyuncağı olmaktan iyidir... Ne işim var benim burada!..”

Nihat'a döndü: “Ben eve dönmeliyim. Macide yemeğe bekliyor!” dedi. Nihat onu kolundan yakaladı:

“Sen benim en iyi arkadaşımsın, Ömer!” dedi. “İster fikirlerimi kabul et, ister etme, bana yardım etmelisin... Bize para lazım!”

“Delirdin mi? Benim para bulabileceğimi nasıl tahmin edebilirsin? Sonra bu parayı nereye sarf edeceksiniz?”

“O kadar derin sorma... Yalnız sen biliyorsun ki, birtakım mecmualar ve ufak tefek de olsa kitaplar neşrediyoruz... Gençlik bizimle beraber, fakat fakir! Çok kere bu kitapları bedava vermeye mecbur oluyoruz... Mecmualar ayda bir hiç olmazsa birkaç yüz lira eritiyor... Halbuki susamayız...

Düşmanlarımız var, onları cevapsız bırakamayız... İnsaniyet, hak, adalet gibi sözlere dayanarak gençliği zehirlemek isteyen cereyanlarla mücadeleye mecburuz... Bunların hepsi para ile olur... Sen bize para bulabilirsin...”

Ömer onun sözünü kesti;

“Bir sürü mecmua çıkardığınızın farkındayım... Bereket versin ben aranızdan ayrıldım. Fakat etrafına topladığın o biçare delikanlılar, imzalarını matbu“ olarak görebilmek için, babalarından aydan aya gelen birkaç kuruşu sana memnuniyetle verirler! Ne diye başka yerlere başvuruyorsun?..”

“Bırak gevezeliği!.. Harçlıktan artırma parayla ciddi iş yürümez...” Biraz durdu, sonra karar vererek Ömer'i omzundan yakaladı:

“Şu senin veznedar bize para bulabilir!”

“Kaçık!”

“O bize para tedarik edebilir... Hem de istediğimiz kadar... Beş yüz lira... bin lira...”

“Hemen yarın arzunuzu kendisine söylerim... Bankadan alır, istediğiniz yere bırakır. Yalnız tehdit mektubunu yazıp bana verin...”

“Ne zannettin ya? Elbette tehdit edeceksin... Onun için büyük bir fedakârlık değil ki... Ha iki yüz lira, ha iki bin lira... Hepsi ihtilas,*“* hepsi aynı ceza... Vazifesinde kaldığı kârdır... Böyle şeyler bazan senelerce, bazan hiç meydana çıkmayabilir... Fakat biz onu ihbar edersek derhal gider. Anlıyor musun? Bu fena bir hareket değildir... Çünkü kendi şahsi menfaatimiz için yapmıyoruz... Bunu adi soygunculukla karıştıracak kadar sersem değilsin herhalde... Unutma ki, biz yüksek bir gaye için vasıta bulmaya çalışıyoruz, kendi adi ihtiyaçlarımız için mendil, çorap almıyoruz!”

Ömer birdenbire sapsarı kesilerek arkadaşını yakaladı. Caddenin ışıklan altında parlayan yüzünü ona yaklaştırıp gözlerinin içine bakarak sordu:

“Nereden biliyorsun? Rezil!.. Ne zamandan beri benim peşimdesin? Anlaşıldı... Sen veznedarı değil, beni tehdit etmek niyetindesin!.. Ama

yağma yok!..” Nihat şaşkın bir halde durakladı ve sapsarı yüzü ani şekilde terlere gömülen Ömer'e baktı:

“İtiraf ederim ki, şu anda seni anlamıyorum... Şimdi ben sorayım: Hasta mısın?”

Ömer gözlerini yere indirdi: “Bırak beni... Hastayım... Eve döneceğim!” diye homurdandı. Nihat ısrar etmedi. Arkadaşının hali onu korkutmuştu. Sadece:

“Sözlerimi unutma, üzerinde düşün!.. Hayatta kendine layık olan mevkii almak için her türlü çareye başvurmak meşrudur. Modası geçmiş ahlak kaidelerini unut!..” dedi ve elini uzatmadan ayrıldı.

Ömer bir müddet onu arkasından seyretti. Beş on adım ilerideki kahvelerden birine girdiğini gördü. Orada camekânın arkasında oturan kır saçlı bir adam derhal yerinden kalkarak Nihat”ı karşıladı ve kendi masasına çağırdı.

Ömer, bu adamın, bir müddetten beri Nihat'la sıkı fıkı ahbaplık eden mahut tatar suratlı herif olduğunu gördü. Geçenlerde bir yerde ismini de söylemişlerdi, fakat şu anda hatırlayamıyordu. Onu yakından tanıyan biri, umumi harpten sonra dünyanın muhtelif yerlerinde teşekkül eden ve birkaç ay veya birkaç sene sonra batan küçük ve uydurma devletlerden birinde reislik, yahut nazırlık yaptığını ve o zamandan beri sergüzeştler içinde şurada burada dolaştığını anlatmıştı. Ömer, Nihat'ın bu adamla ne alışverişi olabileceğini düşünerek evin yolunu tuttu.$kitap$, 924) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 17, $kitap$18. Bölüm$kitap$, $kitap$Macide'yle Ömer'in hayatı birkaç gün daha bir fevkaladelik göstermeden geçti. Ömer son günlerin buhranından kendini toplamak ister gibi bir süküt ve dalgınlık içindeydi. Onun hallerindeki anlaşılmaz tarafları, garip, hiddet ve hüzün nöbetlerini mazur görmek ve aslında fevkalade iyi bir insan olduğunda şüphe etmediği delikanlıya herhangi bir şekilde faydalı olmak isteyen Macide, bütün zekâsı ve dikkatiyle onu avutmaya, sıkıntılı hayatlarını kocasına biraz ümit dolu göstermek için çareler aramaya çalışıyordu.

Fakat, hiç beklemediği bir hadise kafasını ve ruhunu altüst etti ve gözlerini bir müddet için Ömer'den ayırmasına sebep oldu. Bir akşamüstü Ömer eve erken dönmüşü. Yüzü gülüyor ve gözleri, verilecek iyi haberi olan bir insan gibi parlıyordu. Macide onun bu halinden birtakım büyük müjdeler sezmek istedi, hatta Ömer:

“Bu akşam yemek yemeyelim... Arkadaşlarla hep beraber saza gideceğiz... Davet ettiler!” dediği zaman biraz da hayal sükütuna uğradı. Bunu saklamayarak:

“Ben daha başka, daha sevinçli bir haberin var sanmıştım!” dedi.

Ömer bu söze içerledi, fakat sonra karısının haklı olduğunu düşünerek güldü:

“Daha ne olacak!.. Sen galiba benim müdürlüğe terfiimi bekliyordun!” “Hayır... Bilmem... Kimlerle gidiyoruz?”

“Oldukça kalabalık... Beni şu geçenlerde gördüğün Profesör Hikmet davet etti. “Bu akşam saza gideceğiz, sen de gel!..” dedi. Ben param olmadığını söyledim, hemen azarladı: “Bak ettiği lafa!.. Hanımefendiyle beraber misafirimsiniz!..> dedi. Ben bu heriften hoşlanmam ama, iyi bir insan olduğu da inkâr edilemez. Hadi, hazırlan!..”

Macide bavulunda getirip şimdi aynalı dolaba sıra ile astığı üç kat elbisesinden birini, vişneçürüğü renginde ve yakası kadife parçalarıyla süslü bir yünlü elbiseyi giymeye karar verdi. Yaz ortasında yünlü giymek biraz garip olacaktı, fakat Balıkesir'den buraya geldiği zaman kış başlangıcıydı ve yalnız bu mevsim için elbise diktirmiş ve satın almış, yazlık elbise parası istemeye vakit kalmadan malum vakalar birbirini kovalamıştı.

İçini çekerek bu kadifeli entariyi giydikten sonra bir iskemleye oturdu; bacak bacak üstüne attı ve fevkalade bir itina ile çoraplarını dikti; bunları giyerken topuklarını aşağıya çekti ve böylece dikişli yerlerin iskarpinden dışarıda kalmamasını temine çalıştı.

Saçlarını ıslatmadan taradı. Mevcut bir tek şapkasını eline alıp garip garip seyrettikten sonra başı açık gitmeye karar verdi. Beraberce çıktılar. Ortalık yeni kararmıştı. Vaktin henüz erken olduğunu düşünerek biraz caddelerde dolaşmaya karar verdiler.

Kalabalık caddeden ayrılıp biraz daha geniş, biraz daha ağaçlı ve biraz daha tenha yerlere gelince yaz mevsiminin bunaltıcı sıcağında da güzellikler bulunabileceğini fark ettiler. Ömer mırıldandı:

“Niçin sık sık çıkıp gezmiyoruz? Ben postanede, sen madamın yemek kokulu pansiyonunda tıkılıp kalmaktan çürüyeceğiz... Her akşam biraz dolaşmalı!”

Macide cevap vermedi. Ömer'in yüzünü yandan seyretmeye dalmıştı. Onu iki ay kadar evvel gördüğü ilk günden bu ana kadar başından geçenleri süratle bir daha yaşamak istiyordu. Yanında yürüyen ve bir zamanlar kendisini sarhoş eden sesiyle konuşmaya başlayan bu delikanlıya ne kadar bağlı olduğunu hissetti.

Saçları gene alnına dökülmüştü. Gözlükleri gene kirli ve konuşan dudakları gene güzel, çok güzeldi. Her şeye, bu kısa beraber hayatın öğrettiği bütün güçlüklere rağmen onu adamakıllı seviyordu. Herhangi bir sebebin kendini ondan ayırabileceğini tasavvur etmek bile elinde değildi. Kendi kendine:

“Bu çocuğun tahammül edilemeyecek hiçbir fenalığı olamaz. Ben onun her yaptığını hoş görebilirim...” diyordu. Tekrar süküta dalmış olan

Ömer'in kolunu sıktı. Göz göze bakıştılar. Heyecan ve istekten genç kızın dudakları titriyordu. Ömer hiçbir şeyin farkına varmayarak.

“Ee!.. Epey dolaştık; artık gidelim!” dedi.

Taksim'le Harbiye arasında sıra sıra dizilen sazlı bahçelerden birine girdiler. Uzun ve kumlu bir yolu geçtikten sonra kulaklarına hafif bir vızıltı ve sonra ince bir kadın sesi geldi. Ortalığı papatya tarlası gibi kaplayan beyaz örtülü teneke masaların etrafı irili ufaklı, kadınlı erkekli bir insan kalabalığı ile dolmuştu. Geniş kenarlı şapkalarını beyaz eldivenli elleriyle düzeltmeye ve etrafı gözden geçirmeye çalışan şişman ve yaşlı kadınların yanında on üç on dört yaşlarında mahcup, fakat bazı hallerinden hayatı, hatta annelerinden ve babalarından iyi bildikleri anlaşılan genç kızlar oturuyorlar ve icabına göre çocukça, icabına göre hanımca cilveler yapacak kadar hünerli olduklarını ispata çalışıyorlardı. Daha ufak yaştaki oğlan çocuklar can sıkıntısından ve arsızlıktan ya annelerine, ya ablalarına musallat oluyorlardı. Erkekler ise, saz dinlemeye asla vakit bulamayarak veya buna lüzum görmeyerek, ha bire garsonu çağırıyorlar, boyunlarını uzatıp etrafı araştırıyorlar, elleriyle meçhul istikametlere işaret ediyorlar, ara sıra, herhalde yorgunluk fasılalarında, önlerindeki hesap pusulasını dikkatle ve bir daha gözden geçiriyorlar, ani bir şüphe ile sofra halkına:

“Baksanıza!.. Biz kaç porsiyon kaşar getirtmiştik?” diye soruyorlar ve cevap beklemeden tekrar hesap pusulasına veya garson taharrisine dönüyorlardı.

Bekârlardan ibaret bazı masalarda vaziyet daha başkaydı. Kafayı çeken herkes şahsına dair bir laf açmış, alabildiğine anlatıyor, falan hanendeyle geçirdiği maceraya, arkadaş canlısı olduğuna veya filan hergeleye neden kızdığına dair kitap dolusu tafsilat veriyordu. Vakit henüz pek geç olmadığı için ekseriyet gevezelik edenlerdeydi ve ağır ağır kafa sallayarak arkadaşını dinler gözüken ileri merhalede sarhoşlara pek tesadüf edilmiyordu.

Buraya saz dinlemek için gelmiş hissini verenler, çalgı çalanların hemen burnunun dibindeki birkaç masayı işgal eden yaşlıca zatlardı. Beyaz saçlarını ihtimamla taramış olan ve kibar kibar içen bu efendi kılıklı adamlar bazı şarkılar çalındığı ve söylendiği sırada gözlerini kapayarak

hatıraların denizine dalıyorlar ve her şarkıdan sonra, ihtiyarlıktan üst kısımlarını lekeler ve çiller saran elleriyle uzun uzun alkışlıyorlardı.

Macide ile Ömer bulundukları yerden etrafa bakınarak kendilerini davet edenlerin masasını aradılar. Hiçbir tanıdık çehre görünmüyordu. Birkaç adım ilerlediler. Sıkışık masaların ve iskemlelerin arasından geçerken garsonlar onları mevcut olmayan masalara iş olsun diye davet ediyorlar ve derhal ortadan sıvışıp gidiyorlardı. Ömer, Macide'ye:

“Galiba henüz gelmemişler!” dedi. Karısı: “Bu bahçe olduğunu iyi biliyor musun?” diye sordu. “Herhalde... Aklımda böyle kalmış!..”

Bu sırada uzakta, sazın hemen önünde oturan kalabalık bir gruptan birisi kalkarak onlara elini sallamaya başladı. Ömer derhal Macide'yi dürttü:

“Buradalar galiba... Bizim şair emin Kâmil işaret ediyor. Haydi, oraya doğru bir hamle edelim!”

Karı koca yaklaştıkları sırada onları çağıran grupta bir hareket oldu. Dört beş masanın yan yana getirilmesinden hâsıl olan uzun sofrada iki kişilik bir yer açıldı. Macide oradakilere teker teker takdim edildi. Garsonlara yeni kadeh, çatal vesaire ısmarlandı. Ömer kendisine gösterilen bu ikrama hayret ediyordu. Teşekkür eden gözlerle etrafına bakındı; hep uzaktan yakından tanıdığı kimselerdi. Yalnız Profesör Hikmet'in yanında oturan iriyarı, ablak yüzlü, lacivert elbiseli ve elmas kravat iğneli zatı hiç görmemişti. Hakimane konuşması ve saçları dökülmüş başını ara sıra sol eliyle sıvazlaması mühim adam olduğunu gösteriyordu. Ömer sağ, tarafında oturan muharrir İsmet Şerif'e:

“Kim bu zat?” diye sordu.

Bir şeye canı sıkılmış görünen ve mütemadiyen önüne bakıp rakı içen İsmet Şerif:

“Tanımıyor musun? Muharrir Hüseyin bey...” dedi ve başını çevirdi.

Ömer, muharrir Hüseyin bey diye birini hatırlayamadı. Solunda ve Macide'nin ötesinde oturan Profesör Hikmet'e döndü:

“Kim bu adam yahu?” Profesör Hikmet yanındaki mühim zata duyurmak istemeyerek:

“Demin tanıştırdık ya!” dedi. Sonra, daha yüksek sesle tafsilat verdi. Ömer biraz düşündü. Bu Hüseyin imzasını bazı gazetelerde ağırbaşlı edebiyat tenkitlerinin ve estetik makalelerinin altında gördüğü aklına geldi. Fakat asıl şöhreti, daha doğrusu kudreti, muharrirliğinde değil, işgal ettiği mühim mevkideydi. Bütün konuşmalarında ve hareketlerinde büyükçe bir memur olmanın verdiği salahiyet ve hürriyet kendini gösteriyordu. Her sözünü, karşısındakilere silahtan tecrit eden bir gülümseme ile bitiriyor ve kendisine yapılan itirazları dinlememek suretiyle ret ve cerh ediyordu!”

Etrafındakilerin haline bakılacak olursa, bu akşam sofranın ağası oydu. Garsonlara sert emirler veriyor, sazın ön tarafında oturan bir kemancı ile bir hanendenin selamını mühmel“&: bir baş işaretiyle iade ediyor ve yanındakilere ikide birde:

“Ne duruyorsunuz canım, içsenize!” diye ikramda bulunuyordu.

Sofrada konuşanlar grup grup olmuşlardı. Herkes yanındakine bir şey fısıldıyor ve kıkır kıkır gülüyordu. Profesör Hikmet, Macide'ye birtakım ciddi meselelerden bahsediyor: “Nerede okudunuz? Pederiniz necidir? İstanbul'u nasıl buluyorsunuz?” gibi ağırbaşlı sualler soruyordu. Ömer laf olsun diye İsmet Şerife döndü:

“Bu akşamki davet nereden çıktı?” Öteki aynı canı sıkılmış tavrıyla cevap verdi:

“Hüseyin bey üdebayı'©: davet etti. Malum ya, iki seneden beri şurada burada neşrettiği makalelerini bugünlerde kitap halinde topladı. Kalem sahiplerine hoş görünüp iyi tenkitler yazdıracak... Bunun illeti de bu... Aldığı yüzlerce lirayı adam gibi yemez de edebi şöhret uğrunda harcar...”

Macide, Profesör Hikmet'in sözlerine birer kelimelik nazik cevaplar verirken bir yandan da etrafını gözden geçiriyor ve ara sıra saza bakıyordu. Orada iki sıra halinde dizilmiş duran birkaç esmer çalgıcı ile birkaç boyalı hanım hiç durmadan bağrışıyorlardı. Görünüşe nazaran, bahçenin asıl yıldızı olan ve ismi elektrikli ilanlarla kapının üzerinde parlayan meşhur ses

kraliçesi Leyla'nın gelmesine henüz vakit vardı. Onun şarkılarından evvel ve sonra geçen zamanı doldurmak için yapılan fasıllar, çalanları ve söyleyenleri hatta dinleyenler kadar bile alakadar etmiyordu. Hanendeler birbirleriyle şakalaşıp gülüşüyorlar, kemana yayını çekerken seyircilerden birini selamlıyor, kanuni bir elini yeleğinin cebine sokup ufak paralarını karıştırıyordu.

Bir aralık saz durdu. Şarkı söyleyen kadınlar, kırmızı, yeşil, kanarya sarısı tuvaletlerini sürüyerek, kenardaki tahta merdivenden indiler ve büfede kayboldular. Diğer sazendeler de aletlerini kutularına, torbalarına yerleştirip çekildiler. Herhalde fasıl arası olacaktı.

Lakayt gözlerle onları seyreden Macide birdenbire sapsarı kesildi. Kendini tutamayarak Ömer'in eline yapıştı. Düşüncelerine dalmış olan Ömer, sıçrayarak sordu:

“Ne var? Ne oldun? Üşüyor musun? Macide kendini toplamaya çalışarak: “Galiba...” dedi. “Hava biraz serin!.. Daha ne kadar kalacağız?”

“Dur bakalım... Daha Leyla'yı dinleyeceğiz!” Sonra Macide'nin ellerini ovuşturarak:

“Sakın canın sıkılmasın... Sen herhalde alaturkadan hoşlanmazsın, ama bu kadın güzel halk havalan söyler... Bunların da kendine göre güzel tarafları var!..”

Macide gözlerini muayyen bir noktadan ayıramayarak mırıldandı:

“Yok... Yok... Ben halk havalarımdan, hatta alaturkadan çok

* * *

hoşlanırım!..

Saz heyetinin biraz evvel boşalttığı sahnede bir tek kişi kalmıştı. En geride ve arkası halka dönük olarak piyano çaldığı için kimsenin fark etmediği, uzun boylu, siyah elbiseli ve zayıf bir genç, notaları toplayıp bir kenara bıraktıktan sonra aşağıya inmiş, muharrirlerin sofrasına doğru gelmeye başlamıştı.

Ömer karısının ellerini bırakarak o tarafa seslemdi:

“Bedri!.. Bedri!... Buraya...”

Siyah elbiseli genç, Ömer'in bulunduğu yere baktı ve bir an durakladı. Macide de gözlerini o tarafa dikmişti. Yüreği adamakıllı çarpıyordu. Gözlerinde bir bulanıklık, başında bir uğultu vardı. Ömer'in koluna sımsıkı yapıştı. Fakat birdenbire kendini silkerek gözlerini açtı. Ne münasebet! Bunda heyecana düşecek ne vardı? Neden korkuyordu. Hiç! Ömer'den saklanması icap edecek bir şey var mıydı? Hayır!.. Karşı karşıya gelince yüzlerini kızartacak bir vaka geçmiş miydi? Asla!.. O halde bu telaşa hiç lüzum yoktu.

Bedri uzun boyu, bir hayli zayıflamış olmasına rağmen hâlâ gülümseyen ablak yüzü, biraz mahcup tavrıyla, sofradakilere teker teker selam vererek yaklaştı. Ömer'in elini hararetle sıktı. Sonra Macide'yi hayretle süzerek:

“Siz burada mısınız?” dedi ve ona da elini uzattı. Macide, Bedri'nin gözlerinin içine baktı ve:

“Evet!” dedi. Ömer sordu:

“Karımı tanıyor musun? Nereden? Konservatuvardan mı? Sen oraya da gidiyor musun?”

Bedri sükünetle:

“Hayır... Oradan değil... Balıkesir'de talebemdi... Şu kadarcıktı!” Ve eliyle on on iki yaşında bir çocuk boyu gösterdi.

Macide hafif bir gülümsemeyle itiraz etti:

“Yok, o kadar da değil... On altı yaşındaydım. Daha aradan iki sene bile geçmedi!”

Ömer, Bedri'yi ceketinin eteğinden çekerek: “Otursana!” dedi. “Nasılsın? Annen nasıl? Ablan iyice mi?”

“Hep bildiğin gibi.” Bir müddet tereddüt ettikten sonra yan gözle Macide'ye bakarak sordu:

“Ne zaman evlendiniz?” Ömer düşündü. Sonra: “İki ay kadar oldu galiba... Öyle değil mi Macide?” dedi.

Bedri'nin biraz durgunlaştığı, her zaman gülümseyen yüzüne çocukça bir hüzün çöktüğü Macide'nin gözünden kaçmadı. Uzun zamandan beri aklına getirmediği bu delikanlıya karşı derin bir merhamet ve alaka duydu ve onu zannettiği gibi tamamen unutmamış olduğunu biraz da hayretle anladı. Bu sırada Bedri, Ömer'in suallerinden kurtularak Macide'ye döndü:

“Geçenlerde Balıkesir'e uğramıştım... Mektebi de dolaştım. Bizim müzik odasına girince siz gözümün önüne geldiniz... Hocalık garip şey... İnsan ne kadar bu meslekten kaçmak isterse istesin, ayrıldıktan sonra talebelerine ait hatıraların tesirinden kendini kurtaramıyor... Adeta gözlerim yaşardı. Nasıl?.. Piyanoya çalışıyor musunuz?”

“Evet... biraz... Burada konservatuvara gidiyorum. Siz artık hoca değil misiniz ?”

Bedri, ablası hasta olduğu için İstanbul'dan ayrılamadığını, bu yüzden kendisini meslekten çıkardıklarını anlattı. Şimdi geceleri bu bahçede piyano çalmak ve gündüzleri de tek tük hususi ders vermek suretiyle geçiniyordu.

“Çalışacak vakit bulamıyorum. Hele burada çalışmak, intihar etmekten farklı bir şey değil!”

Muharrir İsmet Şerif bu nevi münakaşalarda süküt etmeyi şanına yediremediği için derhal düşünceli tavrını bir yana atıp söze karıştı:

“Sizde de mi bu manasız alaturka düşmanlığı? Doğduğumuz andan beri kulaklarımızı dolduran, ilk ses ahengi olarak kafamıza yer eden, bir hususiyeti ve bir klasiği olduğundan şüphe bulunmayan bu yerli müzik, bu öz malımız size de mi istihfafa'”* layık görünüyor?.. Bu müziği yakından, ruhundan kavramayan bir insanın, ne kadar büyük istidadı, ne kadar müthiş bilgisi olursa olsun, kuvvetli, yerli ve sizin istediğiniz gibi modem bir müzik yaratmasına ihtimal var mıdır? Her yazımda bunları...”

Bedri daha fazla tahammül edemeyerek tatlı bir gülümseme ile karşısındakinin sözünü kesti:

“Büyük üstadım!” dedi. “Hafızanız pek zayıf galiba!.. Daha geçen gün bu mesele hakkında konuşmuştuk ve bu söylediklerinizi size ben anlatmıştım. Şimdi aynı şeylerin bana karşı müdafaası lüzumsuz değil mi?.. Bu mevzuu tazelemeyelim. Ben hiçbir müziğin, içerisinde güzel, kuvvetli, heyecanlı taraflar bulunan hiçbir sanat şubesinin şekil mülahazaları'2? yüzünden düşmanı olamam. Sanat bir ifadedir; her devir, her medeniyet başka türlü duyar ve pek tabii olarak başka türlü ifade eder. Bence en iptidai zenci müziği bile sanat eseridir. Kaldı ki, bizim alaturka dediğimiz şeklin bir tekâmül seyri, fevkalade incelmiş ve mükemmelleşmiş tarafları vardır. O ruhu ve o medeniyeti bırakırken onun ifade şeklini muhafaza edecek değiliz, lakin topyekün inkâr da ancak barbarların kârıdır. Benim nefretim buralarda çalınan şeylere!... Bunlar alaturka değil, bunlar alafranga değil, her şeyden evvel müzik değil... Şark ve Garp müziğini birbirinden ayırmaya çalışmadan evvel her iki new'in iyisini kötüsünden ayırmaya çalışmalıyız... Otuz kırk seneden beri bu memlekette yarım sayfalık bile güzel beste yazılmamıştır. Buralarda çalınanlar bayağılığın, ademi iktidarın'2: ifadesidir!”

İsmet Şerif, karşısındakini bir kabahat esnasında yakalamış gibi hararetlendi:

“Ne demek?.. Mesela Leyla'nın okuduğu halk havalarını da beğenmiyor musunuz!”

“Beğenmiyorum... Bu havalar yerindeyken güzel. Fakat piyasa ağzı şarkı söylemeye alışanların gırtlağından bütün iptidai ve has güzelliklerini kaybederek fırlıyor... Size onları sevdiren, bu suikasta rağmen muhafaza edebildikleri özlü taraflarıdır... Sonra şunu da ilave edeyim: Bunlar hiçbir zaman mükemmel sanat eserleri değildir. Bunlar, ancak sanatkâr malzemesidir... İki telle çalman halk havalarını olduğu gibi alıp piyano ve klarnet refakatinde söylemek cinayettir!”

Saz heyeti tekrar yerine geçmişti. Bahçeyi dolduranlarda görülen bir kıpırdama, ses kraliçesinin geldiğini anlatıyordu. Bedri yerinden fırladı:

“Başka zaman konuşuruz!” dedi. Sonra Macide'ye döndü: “Kusura bakmayın. Hassas tarafıma dokundular. Allahaısmarladık!”

Ömer onun elini bırakmadan:

“Bize gelsene...” dedi, “aynı yerde, benim eski pansiyonda oturuyoruz!”

Bedri: “Peki, peki, muhakkak gelirim!” diye ayrıldı. Süratli adımlarla karşıdaki kerevete giderek piyanosunun başına geçti. Biraz sonra da uzun boyu, pembe renkte tuvaletiyle hanende Leyla göründü. Ağır ağır, etrafına tebessümler saçarak masaların arasından geçiyor ve en aşağı yarım kilo altın bilezik taşıyan sol eliyle boyalı ve kıvırtılmış saçlarını düzeltiyordu. Tahta basamakları çıkarken bütün bahçede müthiş bir alkış koptu. Leyla gayet kibar reveranslarla hayranlarını selamladı. Arkasından gelen garsondan inci işlemeli pembe çantasını aldı ve omuzlarındaki ince tül pelerini ona verdi. Başıyla saza kısa bir işaret yaptıktan sonra ellerini memelerinin biraz altında kavuşturarak yanık ve güzel bir halk şarkısına başladı.

Sesi gayet gürdü ve hiç de fena söylemiyordu. Bahçedeki ağaçların yapraklarını titreterek etrafa, ta uzaklardaki denize kadar yayılıyormuş zannedilen bu orta Anadolu havasının birçok sert ve haşin yerlerini piyasa şarkıları tarzında yumuşatmasına, ona aslında mevcut olmayan beylik nağmeler ilave etmesine rağmen, sesinin tatlılığı ve söyleyiş tarzında garip bir hüzün ve teslimiyet bulunması, dinleyenler üzerinde çok kuvvetli bir tesir yapmasına sebep oluyordu. Herkes, belki şarkının belki de umumi alakanın tesiriyle, susuyor ve dinliyordu. Oturdukları iskemlelerde uyuklayan küçük çocuklar gözlerini açarak şaşkın şaşkın bakınıyorlardı.

Leyla birkaç parça daha söyledi. Alkışın tesiriyle bazı havaları tekrara mecbur oldu, nihayet “Yaşa!... Bravo!” sesleri arasında sahneden çekildi. Orada hürmetle bekleyen garsondan pelerinini alıp çantasını gene ona teslim ederek büfeye doğru yürüdü.

Üdeba masasını bir sessizlik sarmıştı. Hüseyin bey ikramını kesmiş, bedava rakıyı fazlaca kaçıran davetliler tefekküre dalmıştı.

Ömer laf olsun diye yanındaki İsmet Şerif'e sordu: “Yahu, sende bu akşam bir durgunluk var! Ne oldu?” Muharrir omuzlarını silkmekle iktifa etti.

Karşılarında oturan şair emin Kâmil:

“Ne diye durup durup adamcağızın damarına basıyorsun! Bugünlerde dertli işte!” dedi.

İsmet Şerif sarhoş gözlerini müthiş bir kinle doldurarak arkadaşına baktı: “Kapar mısın çeneni?”

Emin Kâmil güldü. Bütün masa halkı canlanmıştı. Herkes heyecanlı bir hadise çıkmasını bekliyormuş gibiydi. Ömer solundaki Profesör Hikmet'e yavaşça sordu:

“Ben epey zamandır gazete okumuyorum... Aralarında bir münakaşa filan mı geçti?”

Profesör Hikmet, “Ehemmiyetli bir şey değil!” demek isteyen bir el hareketi yaptıktan sonra aynı sesle cevap verdi:

“Emin Kâmil'in bu işle bir alakası yok... Sadece oğlanı kızdırıyor!”

Sonra İsmet Şerif'in iş olsun diye meşhur romancılardan birine çattığını, aralarında müthiş bir sövüşme başladığını, nihayet bu romancının, birtakım vesaik! neşrederek, İsmet Şerifin babasının zannedildiği gibi pek kahramanca vefat etmiş olmayıp düşmana teslim olmaya giderken arkadan vurulduğunu iddia ettiğini anlattı. Bundan sonra aradaki edebi münakaşa daha ziyade inkişaf etmiş ve her iki taraf hasmının hususi hayatına dair bütün bildiklerini ve bildiklerinden öğrendiklerini ortaya dökmüş. Birisi, “Senin baban kahraman değil, haindi!” diye şahitli ispatlı iddialarda bulunurken diğeri de, “Senin annenin bir zamanlar filanca ile üç sene, sonra falanca ile beş sene gayri meşru surette yaşadığı poliste mukayettir!”iZ: demiş. Böylece her ikisi de birbirlerinin edebiyat ve fikir kıymetlerinin sıfır olduğunu ispata çalışmışlar...

Ömer bunları dinledikten sonra: “Peki ama, emin Kâmil'e ne oluyor?” dedi.

“O da kavga kızıştırıyor... Maksat vakit geçirmek. Fakat beriki fena içerlemiş. Şimdi karşısındakinin kafasına bir sürahi geçirirse enfes olur!”

Macide, Ömer'i dürterek:

“Haydi artık kalkalım!” dedi.

Ömer karısının yüzüne baktı: “Ne oldun? Miden mi bulanıyor?” diye sordu.

“Hayır... Şey... Galiba biraz...”$kitap$, 1100) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 18, $kitap$19. Bölüm$kitap$, $kitap$Macide, bir müddet sonra düşündüğü zaman, Ömer'le aralarındaki münasebetin nasıl süratle değiştiğini bir türlü vazıhi> olarak hatırlayamıyordu.

Ömer'i seviyordu. Bundan şüphesi yoktu. Hatta belki de bu sevgide vücudunun rolü kafasının rolünden daha büyüktü. Kocasının seyrek tıraş olan yanaklarını okşarken, yahut onun biraz kalınca ve bir çocuk dudağına benzeyen dudaklarını dikkatle seyrederken derisinde garip ürpermeler duyar ve kollarını utana utana, fakat kendisinden hiç ummadığı bir hararetle, onun boynuna sarardı.

Ona bağlılığı yalnız bu sevgiden doğmuyordu. Macide birkaç aylık beraber yaşayışları esnasında Ömer'in ne kadar çok zayıf tarafları bulunduğunu sezmişti. Kocası her şeyden evvel bir anlık arzuların zavallı bir oyuncağıydı. Beraber alışverişe gittikleri zaman bile bu huyu hemen kendini gösterir, çay fincanı almak için girdikleri bir dükkânda alacalı bulacalı Japon taklidi bir vazo görüp almaya kalkar, Macide ona paralarının yetişmeyeceğini, bunun lüzumsuz olduğunu anlatmakta müşkülat çekerdi. Bu gibi hallerden sonra üzerine bir mahzunluk çöküyor ve Macide böyle zamanlarda onu bir çocuk gibi kollarının arasına alıp avutmak istiyordu.

Kocasının bu bir anlık arzuları ve onlara mukavemet edemeyişi, daha doğrusu iradesini kullanmayı asla bilmemesi bazan daha can sıkıcı vaziyetler doğuruyordu. Birçok akşamlar eve geç geliyor, ağzının kokusundan sarhoş olduğu anlaşılıyor ve karısının: “Neden geç kaldın” sualine ya: “Arkadaşlar ısrar ettiler, dayanamadım!” yahut: “Canım istedi... Dayanamadım!” şeklinde cevaplar veriyordu. Macide onun bu sözlerinin samimi ve doğru olmadığını biliyordu. Ömer'in bütün hareketlerini bu bir tek “dayanamadım!” kelimesinde hulasa etmek mümkündü. Hatta: “Niçin benimle evlendin?” dese: “Gördüm ve dayanamadım!” cevabını alacağını kati olarak tahmin ediyordu.

Fakat bu birçok şeyler karşısında dayanamayan delikanlı, yıkılmadan, perişan olmadan yaşayabilmek için bir insanın yüzde yüz yardımına muhtaçtı ve bunu bilmek Macide'ye gurur veriyor, onu Ömer'e daha çok bağlıyordu. Adeta ağır bir mesuliyetin yükünü omuzlarında hissetmekteydi ve bir insanın mevcudiyetinin bu kadar kuvvetle başka bir insana ihtiyaç göstermesi okşayıcı bir şeydi.

Ne kadar farkında olmaz görünürse görünsün, Ömer de kendisinin Macide'ye muhtaç olduğunu hissediyordu. Dairede veya dışarıda birtakım vesilelerle eskisi kadar hür olmadığını, bir yere ve bir insana bağlı bulunduğunu nefsine itirafta mecbur kalınca, Macide'ye karşı müthiş bir hiddet duyuyor, fakat pek az zaman sonra sarhoşluktan ayılır gibi kendini toplayarak: “Ben onsuz ne olurum?.. Değil birkaç ufak hürriyet, birçok ve hem daha büyük şeyler bile bu yolda feda edilebilir...” diyordu. Macide'yi hayatında yok farz etmek mümkün değildi. Ondan ayrılmayı düşünmek şöyle dursun, onunla birleşmeden evvel nasıl yaşadığını, gezip dolaştığını bile tasavvur edemiyordu.

Bazı arkadaşları onu soğuk bekâr şakalarıyla kızdırdıkları ve ehemmiyetli göstermeye o çalıştıkları oObirtakım o hürriyetlerle | hırsını ayaklandırdıkları zaman o içinde karısına karşı adamakıllı bir hiddetle evin yolunu tutar, kapıdan içeriye asık bir suratla girer, Macide'nin selamına ve sözlerine ters cevaplar verir, fakat karşısındakinin sarsılmaz sükünetini ve bu sükünetin altında saklı olduğunu açıkça hissettiği hakiki teessür ve telaşı görünce derhal değişerek onun ellerine sarılır, yüzünü, kollarını ağlayacak kadar içi titreyerek öper ve:

“Bana kızma!.. Benim kusuruma bakma! Bana kocan gibi değil, çocuğun gibi bak!” diye yalvarırdı.

Ömer, insanı istemediği şeyleri yapmaya mecbur eden ve herkeste az çok bulunan bir şeytanın mevcut olduğuna Macide'yi de inandırmıştı. Genç kadın şimdilik kendinde tezahürlerini görmediği bu acayip mahlukun mahiyetini iyice kavrayamıyor, fakat bir gün meydana çıkıp onu da avcuna almasından korkuyordu.$kitap$, 203) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 19, $kitap$20. Bölüm$kitap$, $kitap$Bu sıralarda Bedri onları sık sık Ziyarete başlamıştı. İşi olmadığı zamanlar ve ekseriya akşamüzerleri geliyordu. Ömer'i evde bulursa hep beraber gezmeye çıkıyorlar, Ömer henüz işinden dönmemişse, Macide'yle karşı karşıya oturup bekliyorlar ve şundan bundan konuşuyorlardı. Ömer, karısına Bedri'yi senelerden beri tanıdığını anlatmıştı.

“Pek iyi arkadaştık” diyordu. “Fakat belki bir seneden beri görüşemiyorduk. Ben onu hâlâ bir yerlerde muallim sanıyordum. Halbuki başına neler gelmiş!”

Sonra Bedri'nin evde kalmış hastalıklı ablasından, ihtiyar fakat dinç ve gayretli annesinden bahsediyordu.

Macide fazla alaka göstermek istemeden bu tafsilatı dinlerdi. Ömer'in böyle büyük bir sevgi ve hayranlık ile Bedri'nin iyi huylarını, büyük sanatkâr olacağını, arkadaşlığında ne kadar sadık olduğunu anlatması nedense hoşuna gidiyordu.

Fakat bir gün Ömer söz arasında ağzından:

“Dün Bedri'den iki lira borç aldım!” diye bir laf kaçırdı. Bu haber Macide'yi şaşırttı ve üzdü. Ömer'in huyunu biliyordu. Sıkışık zamanlarında gidip zavallı Bedri'den para istemesinden korkuyordu. Bedri'nin kendisine acımasını, onu zavallı bulmasını asla istemiyordu. Bazı akşamlar Bedri ile beraber Ömer'i beklerken söz evlenmelerine intikal edince Macide ağzından memnuniyetsizlik ifade edecek bir kelime çıkmamasına dikkat ediyor ve Ömer'i ne kadar sevdiğini ihsas edecek!” sözler söylüyordu. Hatta, belki de Ömer'in ihmali yüzünden- bir türlü yürümeyen ve kâğıtları askıdan indiği halde muamelesi iki aydır tamamlanamayan nikâh işini bile ondan saklamıştı. Bedri onları doğru dürüst, anne ve babalarının muvafakatiyle evlenmiş biliyordu. Birkaç kere Macide? ye:

“Ömer'in vaziyeti nasıl? Sıkıntı çekiyor musunuz? Balıkesir?'den yardım ediyorlar mı?” diye sormuş ve Macide kaçamaklı cevaplar vermişti.

Onun bu merakını, Macide ve Ömer'e karşı duyduğu samimi alakadan başka bir şeye atfetmek doğru olmazdı. Macide, Bedri'nin kendisi için hissettiği endişeyi anlamakta zorluk çekmiyordu. Birkaç gün uğramayıp tekrar göründüğü zamanlar genç adamın ilk sözü:

“Sizi merak ettim... Nasılsınız?” suali olurdu.

Bu merak genç kızın içinde tatlı bir akis yapıyordu. Ömer hiçbir zaman karısını merak ettiğini söylememişti. Ömer çok kereler karısını fark bile etmiyordu. Onun sevgisi, bütün hisleri gibi ani ve şiddetliydi. Birdenbire coşuyor, belki dünyada hiçbir insanın muktedir olamayacağı kadar kuvvetle Macide'yi aşk fırtınalarına boğuyor, fakat bu tufandan sonra, bazan günlerce, sanki evdeki kadın uzak bir akraba, yahut ev sahibi madammış gibi lakayt bir hal alarak muhayyilesinin dünyasına çekiliyordu. Macide bu coşkunluk ve aşk anlarının tesiriyle ona ne kadar yakınlaşsa, içinde mevcut olduğunu inkâr edemediği birtakım ihtiyaçların el sürülmeden kaldığını düşünerek bir sızı duymaktan da kendini menedemiyordu. Hislerinde daima ölçülü, en çılgın anlarında bile kendine hâkim olmayı bilen, sık sık iradesini kullanmaktan zevk ve gurur duyan bir insandı. Kendinde bulunmayan coşkunluğun, şiddetin, ani ve kuvvetli heyecanların Ömer'de çok olarak mevcut oluşun, ona daha ziyade bağlanmasına sebep oluyor, fakat kendisinde olup da Ömer”de bulunmayan vasıfların noksanlığını da acı acı hissediyordu. Bir insandan bu kadar çok şey talep etmek belki doğru değildi. Fakat Macide kendisini her an düşünen, sadece aşk ve istek değil, bunlar derecesinde de hürmet telkin eden, sadece bir küçük kardeş, yaramaz bir çocuk değil, aynı zamanda bir ağabey, bir destek olan bir insanın yakınlığını daima arıyordu.

Bedri'nin onları sık sık görmeye geldiği günlerde Macide'nin bu arzuları büsbütün arttı. Bazı hatıralara henüz bağlı bulunduğunu hissettiği eski hocasında bol bol mevcut olan bu vasıfları Ömer'de görmek istiyor, garip bir korkuya ve kıskançlığa benzeyen hislerle kocasına sokuluyor ve onun alakasını çekmeye çalışıyordu. Bedri'ye hatta biraz kızgın gibiydi. Onun kendisine karşı olan hislerini gayet iyi seziyor, bunlardan dolayı onu kabahatli bulmayı aklına bile getirmiyor, yalnız şimdiye kadar Ömer'de görmemeye çalıştığı kusurların apaçık gözlerinin önüne serilmesinde onun tesiri olduğunu düşündükçe istemeyerek hiddetleniyor ve ruhunda zorla ayakta tuttuğu bir muvazenenini>* bozulmasından korkuyordu.

Bu sıralarda bir hadise her şeyi altüst etti; birçok şeyleri geri attı ve birçok şeyleri ileri getirdi. Ömer son zamanlarda gene. müthiş bir somurtkanlığa ve tersliğe başlamıştı. Her şeye canı sıkılıyor, mütemadiyen

üzüldüğü yüzünden okunuyordu. Adamakıllı para sıkıntısı içinde olduklarından Macide bu halin sebebini uzun uzun araştırmıyor, sualleriyle Ömer'i daha çok şaşırtmaktan çekiniyordu. Fakat ne kadar kendine hâkim olsa, her şeyi ne kadar hoş görse, sinirleri bu kadar gergin bulunan bir adamla uzun müddet beraberlik onun üzerinde de sarsıcı tesirler yapmaktan geri kalmıyordu.

Bir akşamüstü odasının pencerelerini açmıştı. Sokağın pek temiz olmayan havasını ciğerlerine çekip dışardaki muhtelif milletlere mensup çocukların bağrışlarını dinleyerek bir iskemlede oturuyordu. Bugün mektebe gitmediği halde yorgun, yerinden kımıldayamayacak kadar yorgundu. Başını arkasına dayamış, ayaklarıyla yeri ve sırtıyla iskemleyi itiyor, biraz böyle durduktan sonra tekrar ileri düşüyor ve bu basit oyun esnasında hayalleri daldan dala atlıyordu. Fakat düşüncelerinin dönüp dolaşıp bir noktaya: Bedri'nin şimdi gelivermesi arzusuna vardığını fark edince telaş etti. Bilhassa bu arzunun şu anda lüzumsuz olduğunu, çünkü Bedri”nin, birkaç gün evvel Ömer'e söz verdiği için, bu akşam nasıl olsa geleceğini hatırlayınca büsbütün kendinden utandı.

“Çok fena yapıyoruz” diye mırıldandı. “Ömer de, ben de!.. Ben eski talebesiyim... Beni seviyor ve mesut olmamı istiyor... Bunu muhakkak istediğini biliyorum. Ömer'i de çok seviyor... Belki dünyada bulunmaz bir arkadaş... Fakat bizim yaptığımız doğru mu? Bir aydan beri geçinmemize o yardım ediyor.. Halbuki üstüne başına bakılınca pek para içinde yüzmediği anlaşılır... Neden ona bu kadar fedakârlık yaptırmalı?.. Hiçbir şey mukabilinde olmadan onun dostluğunu geçim vasıtası yapmak bize yakışır mı? Acaba Ömer'in işleri ne zaman düzelecek? Bedri”den borç istemenin ona ne kadar güç geldiğini görüyorum. Bu kadar iyi bir arkadaşından ne zaman ödeneceği belli olmayan paralar almak herhalde hoş değil... Yalnız Bedri'nin öyle bir hali var ki, insana dokunmuyor... Bize yardım etmesi pek tabii bir vazifeymiş gibi yapıyor. Ne kadar iyi insan...”

Düşüncelerinde biraz daha cesur olmaya karar verdi:

“Onun bize gösterdiği bu alakada acaba benim tesirim ne kadardır? İkide birde Balıkesir'den bahsediyor ve herhalde yüzüme tabii şekilde

bakamayacağını bildiği için, gözlerini yere çeviriyor: Fakat ben anlıyorum. Ne kadar saklamak isterse istesin, bu hatıralar onun içerisini hâlâ

dolduruyor... Halbuki ben unuttum bile... Hayır, unuttum diyemem, fakat üzerimde bir tesiri kalmamış... Öyle ya! Zaten aramızda ne geçti ki? Ortada bir çift söz bile yok... Yalnız bakışlarını hatırlıyorum. Sınıfın kapısında durarak gözlerini üstümde dolaştırırdı. Ateş gibi bakışları vardı. Şimdi daha ziyade mahzun ve düşünceli bir hali var... Ablası hastaymış... Belki geçim derdi onu da eziyor... Halbuki biz boyuna...”

Kapıya yavaşça vuruldu ve Bedri'nin uzun boyu içeri sokuldu. Macide yerinden kalkarak o tarafa doğru bir adım yürüdü:

“Hoş geldiniz!” “Teşekkür ederim. Ömer daha gelmedi mi?”

Bu sualinde biraz hayret, fakat birazcık da memnuniyet vardı. Macide bir iskemle uzatarak:

“Daha gelmedi. Oturun!” dedi.

Karşı karşıya geçtiler. Her zaman bu şekilde oturuyorlardı. Ortalık henüz tamamıyla kararmadığı için lambayı yakmadılar. Bir süküt başladı. Macide herhangi bir sözün, içinde birikmiş olan şikâyetleri ifade edivereceğinden korkuyor ve alt dudağını kemirerek önüne bakıyordu.

Bedri ise söyleyecek şey bulamıyordu. Ömer ile Macide'nin hayatları ve kendisinin bu aileyle münasebeti hakkında henüz vazıh bir fikri yoktu. Ömer'i eskiden tanıdığı ve sevdiği halde onun evlenmiş olmasını, hele Macide'yle birleşmesini biraz garip, hatta biraz münasebetsiz buluyordu. Bütün iyi niyetine rağmen, bu iki insanı beraber düşünmek imkânsızdı. Ayrı, son haddine kadar ayrı mahluklardı. Bedri onların hayatında, zahirit ahenge rağmen, muhakkak bir sakat taraf bulunacağını seziyor ve bundan samimi olarak korkuyordu. Daha ziyade Macide'yi düşünerek üzülmekte ve: “Bizim deli oğlan kızın başına işler açmasa bari! Ne cesaretle evlendi acaba?” demekteydi. Macide'nin hiç şikâyet etmeyişi ve bir şeye canı sıkıldığı pek belli olduğu zamanlarda bile onun suallerine: “Çok iyiyim... Çok memnunum!” gibi cevaplar vermesi, şüphelerini ve endişelerini daha çok artırıyordu.

Hayatının son senelerde birtakım karışık ve üzücü hadiselerle dolu olarak geçmesi bir müddet için Macide'yi unutmasına sebep olmuştu. Yalnız,

geçenlerde bir münasebetle Balıkesir?'den geçerken eski mektebini dolaşmış ve saza geldikleri akşam Macide'ye söylediği gibi, müzik odasına girdiği zaman kalbinin şiddetle ezildiğini hissetmişti. Siyah göğüslükleriyle koridorlarda dolaşan genç kızların hepsi ona iki sene evvelki hayatını ve o hayatın bir müddet için manasını teşkil etmiş olan insanı hatırlatmıştı. En ufak hissi hadiseler karşısında şiddetli ve uzun teheyyüçler!2: duyan Bedri, Macide'yi o akşam sazda gördüğü zaman bu tazelenmiş hatıraların henüz tesiri altındaydı.

Senelerden beri arkadaşı olan Ömer'e karşı dürüst davranmak ve münasebetlerinde ondan gizli hiçbir şey bulundurmamak istiyordu. Fakat ne söyleyebilirdi? Ortada ne vardı, daha doğrusu ne olmuştu ki söylesin? Bugün Macide'ye karşı duyduğu hisler, Ömer için duyduğu alaka ve sevgiden pek farklı değildi; belki biraz daha kuvvetli, belki biraz daha mahrem, fakat herhalde aynı neviden şeylerdi. Böyle olması lazımdı. Sabahtan akşama kadar çalışıp kazandığı beş on kuruşun yarısını bu aileye verirken, Macide'nin sıkıntı çekmesini istemediği kadar Ömer'in müşkül vaziyete düşmesinden, Macide'nin karşısında ezilip büzülmesinden korktuğunu da kendine itiraf ediyordu. Hasta ablasına vazife olarak bakmaktan bıkmıştı. Onların arzularının, dertlerinin esiri olmak artık onu sıkıyordu. Halbuki Ömer'e ve Macide'ye yardım ederken içinde mecbur olmadan iyilik yapmanın hodbin zevkini duyuyor, onları bir sıkıntıdan kurtardığı zaman birlikte ve adamakıllı seviniyordu. Bunlara mukabil hiçbir şey istediği yoktu. Çalışmak ve üzülmekten ibaret sandığı hayatına küçük de olsa yeni bir mananın gelmesi ona kâfi bir mükâfattı. Sonra, dertlerini, düşüncelerini ondan sakladığı halde gene yakınlığını muhafaza eden Macide ile ara sıra böyle karşı karşıya oturmak... Hep beraber gezmeye çıkmak... Göz göze geldikleri zaman, eski ahbap olduklarını bildiren bir bakış ve bir gülümseme ile iktifa etmek: ve buna rağmen hayatının daha maksatlı, daha canlı bir yol tuttuğunu vehmetmek... Bunlar az şeyler miydi?

Hiç konuşmadan karşı karşıya otururlarken epey vakit geçmiş olmalıydı. Oda tamamen kararmıştı. Birbirlerinin yüzünü seçmekte güçlük çekiyorlardı. Yalnız, ikisi de, karşısındakinin düşüncelerini sezdiğini zannettiği için, kalkıp lambayı yakmak ve ötekinin yüzüne bakmak cesaretini gösteremiyordu.

Bu sırada sofanın halıları üzerinde ağır ağır yürüyen bir ayak sesi duyuldu ve kapı açılarak içeriye Ömer girdi. Karanlık merdivenden ve sofadan geldiği için, pencereden biraz ışık alan bu odayı gayet iyi görüyordu. Ortadaki masada karşı karşıya ayakta duran karısıyla Bedri”'yi manasız gözlerle bir müddet süzdü. Macide ona doğru yürüdü:

* * *

“Gene geç kaldın!.. Bedri bey bir saatten beri burada!” dedi ve kocasının

önünden geçerek elektriği yaktı.

Abajurun kırmızı ışığı vurunca Ömer'in gözleri birkaç kere kapanıp açıldı. Macide ona dikkatle baktı ve bir adım geri çekildi. Kocasını hiç bu kadar değişmiş görmemişti. Evvela sarhoş zannetti. Fakat onun en çok içtiği zamanlarda bile böyle bitkin ve kendinden uzak bir çehre almadığını hatırlayarak daha fazla korktu. Ömer'in yanakları çökmüş, dudaklarının iki tarafı, her şeyi yapabilecek bir insan gibi, aşağı doğru çekilmiş, gözleri bulanık ve yorgun bir hal almıştı. İki yanına uzanan elleri bile sapsarıydı ve titriyordu. Yanaklarındaki adalelerin oynayışından ve gözlerini boyuna açıp kapamasından kendini toplamaya çalıştığı anlaşılıyordu. Bir adım ileri attı, eliyle iskemleyi kendine doğru çekerek oraya yığıldı. Bedri ve Macide ona doğru koşarak: “Ömer, neyin var?” diye sordular. Delikanlı hiç cevap vermeden yüzünü sağ koluna kapattı ve birkaç dakika bekledi.

Sonra birdenbire başını kaldırarak fırıl fırıl dönen gözlerle etrafına bakındı. Odadakilerin mevcudiyetini şimdi fark ediyor gibiydi. Bir müddet Bedri'yi süzdükten sonra, fısıltı gibi bir sesle:

“Sen burada mısın?” dedi.

Sualin manasızlığı Bedri'yi şaşırtmadı. Elini arkadaşının omzuna koyarak:

“Ömer!” dedi. “Bizi korkutuyorsun... Bir şey mi oldu?”

Ömer gözlerini bir Macide'ye, bir de Bedri'ye çevirdi. Bu hareketi birkaç kere yaptıktan sonra ani bir fikirle canlanmış gibi, boğuk boğuk sordu:

“Siz kim?..” Karısını göstererek: “Bu ve sen mi? Ne zamandan beri siz oldunuz?”

Macide bağırmak ister gibi ağzını açarak ve aynı zamanda elini Ömer'in ağzına götürmek için uzatarak bir adım ilerledi. Ömer derhal yerinden kalktı. Sağ eliyle Bedri'yi yakasından tuttu, fakat deminkine hiç benzemeyen yumuşak, adeta yalvaran bir sesle;

“Sen benim arkadaşımsın, değil mi?” dedi. Bedri sükünetini muhafaza ediyordu. Gayet tabii olarak cevap verdi:

“Ömer!.. Ne oluyor? Son zamanlarda kendi içine kapandın... Nihayet bu hallere geldin... Çıldıracaksın... Aklını başına topla!”

Ömer hep o yumuşak ve yalvaran tavrıyla:

“Sen iyi bir insansın... Çok iyi bir arkadaşsın” dedi ve biraz acı bir eda ile devam etti: “Hatta son günlerde bizim hamimiz,'&? ne diye saklayayım, belki de velinimetimizsin... Dünyada bir insana itimat caizse o da sen olmalısın!” Karısına döndü: “Öyle değil mi Macide!”

Genç kadın cevap vermeden kocasının yüzüne baktı. Bu sahnenin onu muazzep ettiği? belliydi. Ömer bunun farkına varmadan, tekrar Bedri'ye dönerek:

“İnsan sana güvenebilir mi?” dedi. “En müşkül vaziyetimde bile senin yardımını beklersem hata eder miyim? Söyle!..”

Bedri arkadaşının elini yavaşça yakasından uzaklaştırdı ve tatlı bir sesle: “Bu lafları bırak... Ne istiyorsan söyle!.. Gene mi parasızlık?” dedi.

Bu son kelime Ömer'in üzerinde bir kamçı tesiri yaptı. İki elini arkasına bağlayıp ileri doğru uzanarak.

“Ya? Öyle mi? Hemen para lafı ha? Belki... Belki de parasızlık... Her şeyi yapan paradır çünkü... İnsanları en aşağılara indiren ve en yukarılara çıkaran... Para... Ne malum? Belki de bana para lazım... Öyle ya, şu anda

* * *

cebimde beş kuruşum bile yok. Haydi versene!..

Bedri hemen elini cebine soktu. Eski ve rengi siyahlaşmış bir meşin çantayı açarak içini karıştırdı. Ömer bu esnada onun hareketlerini hiç kaçırmadan takip ediyordu. Arkadaşının birtakım ufak paraları alıkoyduktan sonra geri kalan bütün servetini, üç kâğıt lirayı masanın

üzerine bıraktığını gördü. Onun ellerinin hareketine, yüzüne belki dakikalarca ve bir şey keşfetmek ister gibi baktı. Sonra iskemleyi kendine doğru çekerek dirseklerini arkalığına dayadı ve kelimeleri yarı yarıya dişlerinin arasında ezerek mırıldandı:

“Peki... Sen ne yapacaksın? Sana bir şey kalmadı ki... Azizim, bu ne fedakârlık!.. Ben bir insanda bu kadar iyilik bulunabileceğine inanayım mı? Belki başka zaman inanırdım... Fakat bugün... Bugün inanmak mümkün mü? Bir insan diğer bir insana kötülükten başka ne yapabilir? Kimi kandırıyoruz? Bana öyle riyakâr gözlerle bakmayın! Masum tavırlar beni deli ediyor. Ben de sizin gibi masum suratlar almasını bilirdim... Ama bu suratın arkasında ne saklı olduğunu da biliyorum. Anlıyor musunuz? İnsan dedikleri mahlukun bütün çirkef taraflarını artık gördüm. Burun buruna nefesini koklayarak gördüm. Hiçbir evliya benim karşımda maskesini muhafaza edemez... Sen Bedri, sana hiçbir fenalık yükleyecek değilim... Olduğumuz gibisin... Fazla bir tarafın yok... Ama karşımda böyle fazilet heykeli gibi durma... Masanın üzerine koyduğun üç yeşil kâğıt sana bu kadar cesaret vermesin... Anlıyor musun? Karanlık odalarda baş başa oturduktan sonra bu saf çocuk çehreleri gülünç oluyor. Siz ne dersiniz küçükhanım?.. Bunları pek mi ustaca buluyorsunuz?..”

Sesi gitgide yükselerek boğuk bir haykırma halini almıştı. Macide gözlerini yarı kapayarak bekliyor, zonklayan kafasında yalnız bir tek düşünce: “Ah, bu sahne bir bitse... Bir bitse!” arzusu geçiyordu. Bedri ise evvela sakin, hatta biraz mütebessimdi. Acıyan gözlerle Ömer'e bakıyor ve: “Bu oğlana ne oldu acaba?.. Nasıl teskin etmeli?” diye düşünüyordu. Fakat yavaş yavaş o da içerlemeye başladı. Ne gibi bir tesir altında olursa olsun, bir insanın bu kadar kendini kaybetmesi ve böyle tamiri güç, hatta imkânsız işler yapması mazur görülemezdi. Hele Macide'nin hiç yoktan delice ithamlara maruz kalması hakikaten üzücü bir şeydi. Bunun için Bedri”nin kaşları çatılmış ve teessürü adamakıllı artmıştı. Ömer biraz durduktan sonra tekrar bağırmaya başladı:

“Size doğrudan doğruya ve bir vakaya dayanarak hücum etmiyorum. Yalnız insanlara itimadım yok... Hele dostluğa, hele arkadaşlığa... Asla inanmıyorum... Bundan sonra inanamam da... Çabuk... Bedri, derhal defol git... Tahammül edemeyeceğim ve seni tokatlayacağım...”

Arkadaşının üzerine doğru yürüdü. Bedri tabii bir müdafaa vaziyeti almıştı. Ömer, zor zapt ettiği anlaşılan ellerle onu omzundan yakalamaya çalıştı, buna muvaffak olamayınca iki eliyle birden ve şiddetle Bedri'yi kapıya doğru itti. O zamana kadar taş kesilmiş gibi hiç ses çıkarmadan duran Macide bir çığlık kopardı.

Bedri geri geri sendeleyerek duvara tutundu. Eliyle kapının mandalını araladı. Bu sırada Ömer'in her tarafı sarsılarak, biraz evvel kalktığı iskemleye çöktüğünü gördü. Başı derhal göğsüne düşen genç adam omuzları sarsılarak ağlıyordu. Bedri ona sahiden acıyarak baktı. Kendi gözleri de yaşarmıştı. Ömer'e mi, kendine mi, Macide'ye mi daha çok acıdığını bilmiyordu. Gidip gitmemekte bir an tereddüt etti, sonra genç kadına bakarak:

“Görüyorsunuz ki size yardım etmem imkânsız... Bu çocukla tek başınıza meşgul olmanız lazım... Allahaısmarladık!” dedi.$kitap$, 989) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 20, $kitap$21. Bölüm$kitap$, $kitap$Macide bir müddet olduğu yerde kaldı. Bedri'nin ayak sesleri halı döşeli salondan geçip merdivenlerde kaybolduktan sonra ortalığı yalnız Ömer'in kesik ve hafif iç çekişleri dolduruyordu. Genç kadın, kocasının bu haline uzun uzun baktı. İlk defa olarak içinde merhamet ve alakadan ziyade, hiddet vardı. Birkaç kere gidip onun kafasını, yüzünü yumruklamak ihtiyacı duydu. Kafasında, o eski ve daima cevapsız kalan sual zonklayıp duruyordu: “Ne hakla? Ne hakla? Bana bunu ne hakla yapıyor? Ben ne yaptım? Ben herkesin oyuncağı mıyım? Ne hakla!...” Ve bunları düşündükçe kızgınlığı daha çok artıyordu. Nihayet kendini tutamayarak Ömer'i omzundan yakaladı ve sarstı; biraz evvel Bedri kapıya doğru sendelerken çıkardığı feryada benzeyen bir sesle:

“Kalk!” dedi. “Kalk ve arkasından koş!.. Senin gibi bir deliye iyilikten başka hiçbir şey yapmamış olan bir insanı bu kadar yaralamaya nasıl cesaret ettin? Git!.. Ancak ondan sonra seninle konuşabilirim... Bedri'yi bulup yaptıklarına pişman olduğunu söylemeden benim yüzüme bakma... Ben de ancak o zaman senin yüzüne bakabileceğim... Aman yarabbi!.. Sen ne kadar alçalabiliyormuşsun?.. Ömer!.. Bu kadarını tasavvur edemezdim. Herkesten, bütün insanlardan, anamdan, babamdan böyle şeyleri umar, senden beklemezdim... Neler yaptığının, neler söylediğinin farkında mısın?.. Bana daha büyük bir fenalık edemezdin. Söyleyecek şey bulamıyorum... Çok fena yaptın Ömer... Ağlamak bir şey ifade etmez...”

Ömer başını kaldırdı. Gözleri kızarmıştı. Macide'ye uzun uzun batıktan sonra yerinden kalktı. Ellerini karısının omuzlarına koydu:

“Galiba hakkın var!” dedi. “Ben senden, daha doğrusu sizden şüphe etikten sonra nasıl yaşarım? Şu sözlerin insanı daha çok kuşkulandırabilirdi... Fakat bana yalan söylemediğini ispat etti. Git, Bedri'yi bul ve af dile demekle korkacak ve utanacak hiçbir şeyiniz olmadığını bana gösterdin! Evet, gideyim... İnanmak, itimat etmek lazım...”

Birdenbire tekrar değişti. Gözleri odaya ilk girdiği zamanki dalgın ve bulanık hali aldı. Maddi bir acı ile kıvranır gibi:

“Fakat nasıl inanmalı?.. Kendime inanmadıktan sonra... Bir gün içinde, birkaç saat içinde kendimin ne çirkef olduğumu öğrendikten ve yirmi altı seneden beri saklamaya muvaffak olduğum aşağılık ruhumu bir karış önümde gördükten sonra, kim olursa olsun, bir insana inanmak mümkün müdür? Benden bunu nasıl istersiniz?... Fakat lazım... Mademki sen istiyorsun, şimdi gider Bedri'ye yalvarırım... Herkesin benim kadar kepaze olması şart mı? Belki siz başkasınız... Bir insandan haksız yere şüphe etmek en korkunç şeydir. Aldanmak pahasına da olsa bunu yapmamalı. Şimdi gidiyorum!”

Hemen kapıya koştu. Tekrar geriye döndü. Macide'nin ellerine sarıldı. Onları ağzına götürerek öpmeye başladı. Bu sırada genç kızın ellerini çekmek için yaptığı ufak, fakat kati bir gayreti fark ederek gözlerini ona çevirdi:

“Eyvah!..” dedi. “Bunu ilk defa yapıyorsun... Asıl korkunç tarafı, farkında olmadan, içinden gelerek yapıyorsun... Macide... Seni de kaybetmeye başladım... Öyle ya, belki... Neden kaybetmeyeyim?.. Sen benim neyime bağlısın? Güzel huylarıma mı? Bulunmaz meziyetlerime mi? İkimizin ayrı dünyaların malı olduğu muhakkak... Yalnız seni deli gibi seviyorum... Bu kadar... Fakat şimdi? Şimdi bunu iddiaya cesaret edebilir miyim? Hakkın var! Ancak hiçbir şüpheye meydan vermeyecek kadar seni sevdiğim takdirde senden bir şeyler bekleyebilirdim. Şimdi kendini benden uzak hissetmen pek tabii... Fakat ben buna tahammül edemem... Söyle... Ne yapmam lazım?.. Macide, karıcığım, bak, sana bir arkadaş gibi soruyorum... Seni tekrar kazanmam için ne lazım? Bana teker teker say ve ben teker teker yapayım!.. Evet, söyledin ya!.. Hemen gidiyorum. İcap ederse onun ayaklarına da kapanacağım... Bunu senin için yaptığımı da söyleyeceğim... Hakkın var... Bedri kendisinden şüphe edilmeyecek kadar iyi bir insandır... Hemen gidiyorum...”

Koşarak dışarı fırladı ve aynı hızla merdivenleri indiği duyuldu. Macide kendini arka üstü yatağa attı. Birkaç dakika kımıldamadan, bir şey düşünmeden, muayyen bir yere bakmadan öylece kaldı. Birdenbire boğazına hafif bir gıcık geldiğini ve gözlerinden farkında olmadan yaşlar

boşanmaya başladığını hissetti. Bu, öyle hummalı, hıçkırıklı, buhranlı bir ağlayış değildi. Bir yerde biriktiği anlaşılan gözyaşları, kendilerine dökülecek bir mecra bulmuşlar, gayet sakin, hatta biraz tatlı bir şekilde iki yanağından yastığa süzülüyorlardı.

Macide şakaklarında ve kulak memelerinde hafif bir gıdıklanmadan ve bilek damarlarını kesen bir adamın kan fışkırdıkça gömüldüğü garip gevşeklik ve rahatlığa benzeyen bir histen başka bir şey duymuyordu. Nefesleri derin ve seyrekti. Ciğerlerine çektiği her hava yığını göğsünde birazcık titriyor, fakat bu, hıçkırıktan ziyade tatlı bir iç çekişe benziyordu.

Kırmızı abajur gözlerinin önünde küçülüp büyüyor; ışık, yaşlarla karışıp yedi renge bölünüyor ve tavana doğru ufaklı büyüklü renk halkaları halinde yükseliyordu. Sessizlik kulağında zonklamakta ve yalnızlık alnına ağır bir taş gibi çökerek kafasını yastığa gömmekteydi.

Böylece ne kadar yattığını bilmiyordu. Bir gürültü ile kendine geldi. Derhal doğruldu ve ayaklarını karyoladan aşağı uzattı. Gözlerine ilk çarpan şey, bacakları oldu. Eteği sıyrıldığı için çıplak dizleri ve bunların biraz altında kıvrılıp bir lastikle tutturulmuş olan ten rengi çorapları ona bir yabancıya ait şeylermiş gibi geldi. Yere atladı ve aynaya sokulup yüzünü de görmek istedi, fakat bu sırada kapıya vuruldu. Macide kendini dalgın halinden uyandıran gürültünün ne olduğunu derhal anladı. Kimdi acaba? Yavaşça sokularak kapıyı araladı ve geriye çekildi.

Dışarıda otuz beş kırk yaşlarında, zayıf, sarı yüzlü, fakat oldukça temiz giyinmiş bir kadın, duruyor ve içeri girmekte tereddüt ediyordu. Macide ilk anda onu bir yerden tanıdığını zannetti. İçinde fena bir seziş vardı.

“Kimi aradınız?” diye sordu.

Yabancı kadın odaya çabuk bir göz attıktan sonra gayet keskin ve kati bir eda ile;

“Sizi!” dedi. “Buyrunl bir şey mi söyleyeceksiniz?”

Kadın içeri girdi. Macide onun elbiselerinin, alacakaranlıkta göründüğü kadar iyi vaziyette olmadığını tespit etti. Siyah ipekli entarisinin

koltukaltlarının rengi atmış ve bazı yerleri göze çarpacak kadar parlamaya başlamıştı. Atkılı iskarpinleri biraz çarpık, fakat yeni boyanmıştı. Sık sık nefes alışı ve içinde herhangi acılı bir yer varmış gibi ikide birde yüzünü buruşturması pek sıhhatli olmadığını gösteriyordu. Macide söyleyecek söz bulamayarak sorucu gözlerle ona bakıyordu. Nihayet karşısındakinin ısrarlı sükütuna dayanamayarak başını çevirdi. O zaman ziyaretçi kadın:

“Ben Bedri”nin ablasıyım!” dedi. Macide birdenbire döndü:

“Siz mi?” diye sordu ve sözüne devam edemeyerek önüne baktı. Kadın tekrar başladı:

“Ne vakitten beri buraya gelmek istiyordum. Sizi yalnız görmem lazımdı. Aklı başında bir insan olduğunuzu, ne yalan söyleyeyim, pek zannetmiyordum. Onun için kendime hâkim oldum. Rezalet çıkmasın, kardeşim de üzülmesin dedim. Fakat her şeyin bir haddi var... Siz ne biçim insanlarsınız... Şimdi bakıyorum, yüzünüz hiç de fena bir kıza benzemiyor. Fakat yaptıklarınızı kendiniz beğeniyor musunuz?”

Macide bir şey anlamadan şaşkın şaşkın dinliyordu. Kadın oturmak için bir iskemle çekti, sonra vazgeçerek gene ayakta devam etti:

“Kızım... Kimsenin işine karışacak değilim. Canınız istediği gibi yaşarsınız... Fakat âleme zarar vermemek şartıyla... Kardeşimin bir aile geçindirmeye mecbur olduğunu herhalde biliyordunuz, öyle olduğu halde hangi vicdanla onun varını yoğunu, bütün kazancını, anasının ve ablasının nafakasını elinden alıyorsunuz? Onu masum buldunuz diye işi bu kadar ileri götürmek doğru mu?”

Macide daha beter şaşırdı. Kendini toplamaya çalışarak ve ani bir hiddetle yüzü kıpkırmızı olarak:

“Bunları kardeşinizle konuşsanız daha iyi değil miydi?” dedi.

Kadın derhal bir buhran geçirecekmiş gibi sinirli hareketlerle yüzünü oynatarak cevap verdi:

“Bedri ile mi? Onunla konuşulur mu? O yedi kat göklerde uçuyor. Ne zaman laf açacak olsam: “Aç mısınız? Çıplak mısınız? Beni kendi halime

bırakın!” diye söyleniyor. İnsan karnı doyunca ihtiyacı biter mi? Hem ne hakkınız var? O bizim kardeşimiz, oğlumuz, sizin ona yük olmaya ne hakkınız var? Karı koca aptal oğlanı buldunuz da soyup soğana mı çevireceksiniz? Ben de sizi bir şey zannediyordum... İki seneden beri bahsedip dururdu: “Aman anne, aman abla, Balıkesir”de bir talebem vardı. Şöyle kibar, şöyle güzeldi! Hiçbir yerde bu kadar mükemmel bir kız bulunmaz... Fevkalade!? diyordu. Hatta o zamanlar, galiba bu kıza tutuldu, evlenmeye filan kalkacak diye korkmuştuk. Sonra araya zaman girdi, Balıkesir'e dönmedi. Yavaş yavaş da bu lafların arkası kesildi... Biz de gözden ırak, gönülden ırak dedik. Meğer başımıza gelecekler varmış. Birdenbire sizin lafınız yeniden başladı. Artık o kadar coşkun değildi tabii “Anne, o kız evlenmiş, hem şu bizim Ömer'le evlenmiş... İnşallah mesut olurlar!” diyor, fakat içten içe eridiği de belli oluyordu. Durup dururken lafınızı açar: “Galiba çok sıkıntı çekiyorlar, şu Ömer de bu kadar parayla ne diye evlenir acaba?.. Kıza yazık değil mi?.. Fakat iyi çocuktur, inşallah bahtiyar olurlar!” diye tuttururdu. Birkaç kere de ağzından kaçırdı: “Ben elimden gelen yardımı yapıyorum ama, vaziyetlerini düzeltmeye imkân yok ki!” diyerek size para verdiğini ortaya döküverdi. Pek saftır, böyle şeyleri de hiç saklayamaz... Aaa! Kan beynimize çıktı. Lakin kızmasın diye ses çıkarmadık. Gel zaman, git zaman, bizim Bedri değişiverdi. Eskiden çantasında ne varsa ortaya dökerken şimdi beş kuruşun hesabını sormaya, para isteyince: “Ne yapacaksınız?” diye istintak etmeye! başladı. Birkaç gün sabahları o uyurken çantasını yokladım, üç beş lirası vardı. Akşamları gelince gene bir aralık çantaya göz attım, ufaklıktan başka bir şey yok... Hamdolsun, kardeşimiz ayyaş değildir, çapkınlığı yoktur... Hemen aklıma siz geldiniz! Evlense bu kadar fena olmazdı... Gelin bile onu senin kadar elimizden alamazdı. Ne oluyor? Dağ başında mıyız?”

Adamakıllı heyecanlanmış ve bu yüzden nefesi daha çok daralmaya başlamıştı. Hiç istemediği halde bir iskemleye çöküp oturmaya mecbur oldu. Macide hâlâ karşısında ve ayakta duruyor ve söylenenlerden bir şey anlamıyordu. Her kelimeyi teker teker duyuyor, bunların kafasında muayyen levhalar yarattığını fark ediyor, fakat hepsini toparlayıp muayyen bir mana çıkarmak elinden gelmiyordu. Bunun için, verecek cevap da bulamıyor, ikide birde, düşmemek için, masanın kenarına yapışarak karşısındakine bakıyordu.

Bedri'nin ablası hafif ve hasta bir sesle, kesik kesik, tekrar başladı; bir ahbabına herhangi bir dedikodu naklediyormuş gibi tabii ve kaygısız bir eda ile;

“Kardeşimin istikbali meselesi, arkasını bırakmaya gelmez diye bu hasta halimle sokaklara düştüm. Haftalardan beri dolaşmadığım yer kalmadı. Burayı buluncaya kadar akla karayı seçtim. Ama o zaman gelip sizi görmedim. Neyin nesi imişler bakayım diye tahkikatımı derinleştirdim. Şehzadebaşı'nda sokak sokak dolaşıp teyzeniz midir, nedir, onları buldum. Kadıncağız meğer dertli imiş, açtı ağzını, yumdu gözünü, “Aile namusumuz bir paralık oldu, bizim öyle akrabamız yok!” diye bağırdı. Az daha bayılacaktı. Nur yüzlü bir enişteniz var, onu da gördüm. Zavallı adamı da çarpmadan edememişsiniz: “İki aylık yemek içmek parası seksen lira borcu vardı, bir kere gelip elimizi öpmeden, hakkınızı helal edin demeden defolup gitti... İki elim yakasındadır!” diye beddua ediyor...”

Macide daha fazla tahammül edemeyerek olduğu yere yuvarlanıverdi. Düşerken sol eliyle iskemleye tutunmak istemiş, fakat muvaffak olamayarak daha beter sendelemiş ve alnını masanın köşesine çarpmıştı. Bu darbenin tesiriyle derhal kendinden geçti, pis halının üzerinde boylu boyunca kaldı.

Bedri'nin ablası şaşırmış ve adamakıllı korkmaya başlamıştı. “Kıza bir şey olur da benden bilirler!” diye telaş ediyordu. Macide'ye doğru koştu. Genç kızın masanın altına kayan ve kıvırcık saçlarıyla tamamen örtülen kafasını kaldırdı- Sağ kaşının üst tarafı şişmiş ve kızarmıştı. Kaldırıp yatağa götürmek istedi, nefes ve takati yetmedi. Büsbütün korkarak dışarı salona fırladı. “Kimseler yok mu?” diye bağırdı. Odaların birinde tıpırtılar oldu ve madam, siyah elbiseleri ve daima asık suratıyla dışarı fırladı:

“Ne olmuş?” diye sordu.

Beraberce genç kızın odasına girdiler. Bedri'nin ablası: “Birdenbire üstüne bir fenalık geldi. Herhalde sinirli bir şey... Belki de kocasıyla kavga ettiler...” diye izahat veriyordu. Madam kuvvetli kollarıyla Macide'yi yatağına yatırdı, göğsünü açtı, bileklerini ovuşturdu. Başındaki şişi görünce:

“Vah yavrum. Çarpmış bir yere!” diye söylendi ve sirke getirmek için dışarı fırladı. Bu sırada genç kızın bileklerini ovmak işine devam eden

Bedri'nin ablası kendi kendine mırıldanıyordu: “Biraz evvel Bedri eve geldi; deli gibi bir hali vardı, odasına çıkıp yatağına seriliverdi. Kapıya kulağımı koydum. Galiba ağlıyordu da... Kazık kadar adam... Hâlâ çocuk... Bu kız da buralarda baygınlıklar geçiriyor... Acaba ikisi de sahiden sevdalı mı? Allah göstermesin... Kocası olacak serseri de ne boynuzlu herifmiş!..”

Madam tekrar içeri girince sesini kesti ve birkaç dakika durduktan sonra genç kızın kendisine gelmesini beklemeden sıvışıp gitti.$kitap$, 725) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 21, $kitap$22. Bölüm$kitap$, $kitap$Ömer eve döndüğü zaman, Macide gözlerini açmış, fakat henüz kafasını toparlayamamıştı. Madam asık suratıyla girip çıkıyor ve kendi bildiği birtakım ilaçlarla tedavisine devam ediyordu. Vakayı yarım yamalak Türkçesiyle anlatamayacağını aklı kesince susmuş ve tekrar işine koyulmuştu. Ömer karısını bayıltan bu sıska karının kim olduğunu pek merak ediyordu.

Macide yarı açık gözlerle bir müddet tavana baktıktan sonra başını yavaşça yana çevirdi. Orada ayakta duran Ömer hemen:

“Karıcığım, karıcığım!.. Ne oldu sana?” diyerek genç kadının ellerine sarıldı. Macide ilk anda hiçbir şey hatırlayamadığı için sadece gülümsedi ve gözlerini kapadı. Madam getirdiği birkaç şişeyi topladıktan sonra başıyla hafif bir selam verdi ve odayı terk etti. Karı koca ani bir sessizlik içinde dakikalarca birbirlerine baktılar. Vakit gece yarısına yaklaşmış, sokaklarda gürültü kesilmişti. Serince bir rüzgâr açık pencerenin kalın ve kirli perdelerini kımıldatıyordu. Ömer:

“Üşüyeceksin... Haydi seni soyayım da yorganın altına gir!” dedi. Fevkalade bir dikkatle karısının sırtından elbisesini, ayaklarından çoraplarını çıkardı. Kendisi de soyunarak elektriği söndürmeden yatağa girdi.

Kolunu Macide'nin başının altına sürdükten sonra gene uzun zaman hareketsiz kaldılar. Kadın duvardaki meçhul bir noktaya ve Ömer onun yüzüne bakıyordu. Macide, rengi biraz solmuş, çenesi biraz daha uzamış olmasına rağmen hep güzel, belki daha güzeldi. Abajurun ışığı kirpiklerinin ucunu kırmızıya boyuyor, dudakları zaman zaman ürperir gibi kımıldıyordu. Nihayet başını yavaşça kocasına doğru çevirdi. Ağzından ilk çıkan söz:

“Ne yaptın?” suali oldu.

Ömer fısıltı halinde söylenen bu kelimelerin ne kastettiğini anlayamadı. Acaba: “Neler yaptın? Neden yaptın?.. Bak beni ne hallere koydun?” manasına mıydı, yoksa: “Ne yaptın, gidip Bedri'yi gördün mü?” demek mi istiyordu? İkinci şekle cevap vermeyi daha kolay buldu:

“Bedri'nin evine gittim” dedi. “Zavallı çocuğun halini görünce hakikaten kendimden utandım. Bir insan ancak haksız bir hücuma uğrarsa bu kadar harap olabilir. Buna rağmen beni arkadaşça, evet, hiçbir şey olmamış gibi, dostça karşıladı. Yaptıklarımı mazur görmeyi ne kadar istediği yüzünden okunuyordu. Her şeyi kendisine anlatınca... Bana hak verdi diyemem... Fakat bana acıdı... Ah, Macide, sen de her şeyi bilsen bana acırdın...” Birdenbire sözünü keserek:

“Ben gittikten sonra gelen kadın kimdi?” diye sordu: “Ablası!” “Ablası mı? Bedri'nin ablası mı? Ne istiyormuş?”

Macide kadınla arasında geçen sahneyi hatırlamaktan fevkalade muazzep olduğunu:©! gösteren bir hareket yaptı. Gözlerini Ömer'den çekerek:

“Bilmiyorum!” dedi. “Bedri'nin bizimle ahbaplık etmesi... Bize yardım etmesi doğru değilmiş... Onlara zararı varmış...”

Ömer ne kadar samimi olduğunu kendisi de tayin edemediği bir hiddetle: “Hayvan!..” dedi. “Ne üstüne vazifeymiş?”

Macide farkında olmadan Ömer'den biraz uzaklaştı. Güç zapt ettiği bir isyan ile, sesi titreyerek:

“Bana, biraz evvel senden dinlediğime benzeyen şeyler söyledi. Belki de daha fazlasını... Aynı şeyleri senin de düşündüğünü bilmesem belki bu kadar fena olmazdım. Hasta ve edepsiz bir kadın derdim. Fakat görüşlerinizin bu kadar yakın oluşu beni deli etti. Onu dinlerken, aklımın almayacağı kadar bayağı iftiralarıyla ezilirken gözümün önünde hep sen canlanıyordun... Kadına kızmaya, onu kovmaya cesaret edemedim. Buna ne hakkım vardı?.. Aynı şeyleri sen de söylememiş miydin?.. Bedri'nin kardeşi beni senden daha çok düşünecek, senden daha iyi tanıyacak değildi ya... Ağzımı açıp bir kelime bile cevap veremedim. Sonra, birdenbire başım

döndü... Galiba teyzemlere gittiğini ve onların benden nasıl bahsettiklerini anlatıyordu... Dizlerim bükülüverdi!..”

Kendini zapt edemeyerek ağlamaya başladı. Bu akşam bu ikinci ağlayışı idi. Fakat bu sefer gözyaşları öyle sakin ve rahat akmıyor, bir tarafına bıçak saplanan bir adamdan çırpındıkça fışkıran kanlar gibi hiddet, yeis ve çaresizlik içinde yastıklara dökülüyordu. Ömer karısını teskin etmek için elini ıslak yanaklarında gezdirdi, fakat Macide yüzünü öteye çevirerek rahat bırakılmasını istedi. Bir müddet konuşmadılar. Ömer titreyen parmaklarıyla karısının saçlarını karıştırıyordu. Neredeyse o da ağlayacak yahut kendisini kaldırıp pencereden aşağı atacaktı:

“Ben belki dünyanın en aşağı insanıyım... Ne kendime, ne başkalarına lüzumum var... Bir an evvel hesap kesmek en iyisi!” diyor, fakat bir taraftan da, kafasından geçen bu tasavvurlarla Macide'yi tehdit ettiğini sanıyordu. Yavaş yavaş mırıldanmaya başladı:

“Hakkın var Macide... Ben Bedri'nin yanında biraz kalıp onun insanı bağlayan arkadaşlığını ve alakasını görünce kendimin ne olduğumu unutuvermiştim. O, birçok şeyler söyleyerek benim tamamıyla fena bir adam olmadığımı ispat etmeye çalıştı... Bir an için inandım. Şimdi görüyorum ki hepsi vehim! İnsan neyse o... Hakkın var... Belki de Bedri'nin o şirret ve mızmız ablası Mediha ile aynı hamurdanız... Seninle yollarımızın ayrılması lazım. Ben bu içimdeki melun şeytanı bir müddet daha gezdirir ve sonra her şeye bir son veririm... Niçin seni beraber sürükleyeyim? Ne kadar ayrı insanlar olduğumuz meydanda... Bütün bu farklara rağmen seni böyle çılgınlar gibi sevişim de herhalde bu şeytanın bir oyunu olacak... Sonra her şey günden güne daha fena oluyor... Şimdiye kadar asla yapmadığım, yapacağımı aklıma bile getirmediğim işler oldu. Ben senin yanında böyle uzanıp Sahici bir insan gibi sözler söyleyecek bir mahluk değilim... Ah Macide... Daha birçok şeyleri bilmediğin halde hükmünü verdin... Halbuki senin bu akşam gördüklerin hiçti... Hatta ben böyle yapmakta biraz da mazurdum. Kendimden iğreniyordum. Buna tahammül edemeyerek bütün insanları da kendim gibi iğrenilecek mahluklar halinde görmek istiyordum... Karıcığım... Benim neler yaptığımı bilsen... Belki bana daha çok kızardın... Belki yanımdan kaçardın... Belki de halime acırdın... Bak bana... Ben acınacak halde değil miyim?..”

Macide elinde olmayarak başını çevirdi. Kocası hakikaten son kuvvetini sarf ediyormuş gibi bitkin ve zavallıydı. Bu akşam ilk geldiğinden beri onda bir başkalık bulunduğu genç kadının aklına geldi. Ona “Neyin var?” diye bir kere bile sormadığını, bütün gece, sadece kendi ıstırapları üzerinde düşünüp, birçok sıkıntıların ve dertlerin elinde çırpındığı muhakkak olan kocasını asla merak etmediğini hatırladı. Fakat içinde acımaktan ziyade merak etmeye benzeyen bir his belirdi.

“Niçin anlatmadın? Niçin hâlâ söylemiyorsun? Aylardan beri benden sakladığın şeyler var... Beni kendinden uzaklaştırmak için elinden gelen her şeyi yapıyorsun... Söylesene, bugün ne oldu?”

Ömer bir müddet durdu. Yattığı yerde yüzünün kızardığı belli oluyordu. Macide hem merak, hem de, kocasının bu hazin hali karşısında yeni doğmaya başlayan bir merhamet ve alaka ile onun gözlerinin içine baktı. Ömer süratle doğruldu. Mümkün olduğu kadar karısından uzak durmak istediği anlaşılıyordu. Sırtını duvara dayadıktan sonra teker teker:

“Bugün bizim veznedar Hafız'ı tehdit ederek iki yüz elli lira aldım!” dedi.

Macide yattığı yerde hiç kımıldamadan Ömer'e baktı. Yüzünde bir yabancıyı tanımak istiyormuş gibi bir ifade vardı. Gözlerini büzüyor ve uzun kirpikleri daha sık ve koyu görünüyordu. Ömer karısının halinden korktu, ona doğru eğilerek:

“İstersen hiçbir şey anlatmayayım...” dedi. “İstersen hemen giyinip gideyim ye seni rahat bırakayım;.. Yahut arkamı dönüp uyuyayım!.. Nasıl istersen!”

Her şeyi bilmiş, her şeye karar vermiş bir insan gibi konuşuyordu. Macide kollarını uzatarak onu ellerinden tuttu ve tekrar yanına yatırdı. Gayet yavaş bir sesle;

“Haydi, artık anlat!” dedi. “Her şeyini herkesten evvel bana söylemen lazım değil mi? Seni benim kadar, hatta benden başka kim dinler? Kim seninle beraber üzülür?”

Ömer biraz durup o günün vukuatını kafasında derlemeye çalıştıktan sonra, aynı yavaş sesle ve ağır ağır anlatmaya başladı. Bu sırada yastığın

üzerinde yan yana duran başları neredeyse birbirine dokunacaktı. Macide yukarıya, tavana bakıyor. Ömer ise biraz yan durarak karısının sol yanağım, burnunu ve kirpiklerini görüyordu:

“Ne kadar sıkıntıda olduğumu biliyordun” diye başladı. “Belki sıkıntımın en büyük tarafı, sana hiçbir şey belli etmemek kaygısı idi. Sakın, sakın!.. Senin yüzünden bir şey yaptığımı iddia edecek değilim... Ne yaptımsa kendi hesabıma, kendi rezilliğimle yaptım. Zaten işin tefsir edilecek tarafı yok. Hiçbir şey beni mazur gösteremez... Evet, aylardan beri süren bu para sıkıntısı beni deli ediyordu. Sokaklarda, dairede gezip dolaşır veya otururken mütemadiyen düşünürdüm: Böyle sıkıntı çekmemize sebep ne? Bir türlü makul bir sebep bulamıyordum. Köprü'de, akşamüzerleri alışverişlerini yapıp paketlerini koltuklayan adamlara rastladıkça kendime sorardım: Senin neyin noksan? Neden? Neden sen evine bir şey götüremiyorsun? Neden borç alacak arkadaş veya olmayacak hülyalar peşinde koşmaktan başka elinden bir şey gelmiyor? Belki bunlar aslında o kadar feci şeyler değil... Belki yollarda gördüğüm insanların çoğu da benim gibi veya bana yakın vaziyette, fakat kafam her şeyi büyüten bir adese'?: gibi... Oraya giren her şey, yünlü bir kumaş üzerine damlayan yağ lekesi gibi belli olmadan genişliyor, büyüyor... Başka bir şey düşünmek isteyince muvaffak olamıyordum... Bu sıralarda bizim Nihat da beni sıkıştırmaya başladı. Kendilerine birtakım dalavereli işler için para lazım olduğunu söyledi ve bu sırada bizim veznedardan bahsetti... Nihat'a lazım olan para bana vız gelir... Aldırış bile etmedim... Fakat bu veznedar meselesi kafamda takıldı kaldı. İlk günlerde böyle bir şey yapılabileceğini ciddi olarak düşünmedim, fakat ben farkında olmadan bu fikrin, bir ihtiyat tedbiri gibi zihnime yerleştiğini gördüm. Aklım basımdayken böyle bir alçaklığı tasavvur etmeyi bile ayıp, hatta cinayet sayıyordum. Fakat dört tarafa koşup çare arayan ve mütemadiyen imkânsızlık duvarlarına çarpan kafam, son dakikada, tam yeis getireceği sırada, bu ihtimale sarılıp kendini kurtarıveriyordu. Belki eski bir alışkanlığın da bunda tesiri olacaktı. Çünkü ben bekârlığımdan beri sıkıntılı zamanlarımda veznedara başvuruyordum. Büsbütün başka bir şekilde tabii... Onun iyi ve eli açık oluşu, beni ümitsizliğin son haddine düşmekten daima menederdi. Veznedar şimdi de aynı şeyi, fakat ne kadar değişmiş olarak yapıyordu!.. Şunu da söyleyeyim ki, böyle bir cesareti göstereceğimi, yani gidip veznedardan zorla para

isteyeceğimi ciddi olarak asla tahmin etmiyordum... Kafamda sadece bir ihtimal bulunduğunu sanıyordum... Bu sabah... Bu sabah daireye gidince birdenbire karar verdim... “Ne olur yahu? Giderim, açıktan açığa para isterim!.. Ben onun serseri kaynı kadar da değil miyim?” dedim. Bu ani karar, bu yüzsüzlük birdenbire nereden çıktı, bilmiyorum; daireye gider gitmez bu niyeti içimde hazır bulmuştum... İşte o kadar... Bir şeytan irademi istediği tarafa sevk ediyordu... Birkaç kere odadan çıkıp veznedarın kapısına kadar gittim... Bir türlü içeri giremedim. Nihayet bir hademe: “Hafız bey odasında!” diye akıl öğretti. Ben de daha fazla tereddüt edemedim... Ah, Macide, zavallı adamın halini bir görmeliydin. Düşün ki, aylardan beri daimi bir telaş, işkence içinde yaşıyordu. Sana iki ay kadar evvel, galiba evlendiğimiz gün anlatmıştım!”

Macide yavaşça: “Bana bir şey anlatmadın!” dedi.

“Sahi mi? Ben öyle hatırlıyorum... Nihat'la Profesör Hikmet'e anlattım. O zaman sen yok muydun? Neyse, fakat kaynını hapisten kurtarmak için vezneden iki yüz lira aldığını, bunu yerine koyamadığı için defterlerde kalem oynatıp işi idareye çalıştığını herhalde söylemiştim. Aylardan beri hep tereddüt içindeydi. Kaynı mahküm olsa, yahut beraat etse kefalet olarak adliyeye yatırdığı bu parayı alıp kasaya koyacak ve defterleri tashih edecekti, fakat mahkeme bitmek bilmiyordu... Bugün odasına girdiğim zaman hemen yüzüme bakıp o mahzun haliyle gülümsedi: “Halâ bir şey yok!” demek istediğini anladım. Fakat ben kararımı vermiştim. Gayet kısa kesmek, bunun için de hiç oyalanmadan, lakırdıya dalmadan, makine gibi istediğimi söylemek tasavvurundaydım... Şimdi pek hatırlayamıyorum. Tamamıyla yabancı biri gibi konuştum. Çoğunu Nihat'tan öğrendiğim cümleler ve tehditlerle zavallı adamı evvela şaşırttım; fakat sözlerimin sonuna doğru dudaklarında garip bir tebessüm belirdiğini gördüm. Derhal ağzım kurudu, sözümü kestim. O zaman Hüsamettin efendi yerinden kalktı. Bana doğru geldi. Yakamdan tutup dışarı atacak sandım. Yapmadı. Şimdiye kadar kendisinde asla tesadüf etmediğim pişkin ve külhanbey bir tavırla: “Aferin evlat, iyi yetişmişsin!? dedi. Sonra kısık ve bana o anda müthiş ve yersiz gelen bir kahkaha attı: “Zamanını da iyi intihap ettin.:: Maalesef seni boş çeviremeyeceğim. Mademki iki esnaf karşı karşıyayız, açıkça konuşalım. Dün gelsen metelik alamazdın, seni tekme ile kovardım. Yarın gelsen beni bulamayacaktın. Şeytan sana fısıldamış herhalde... Mübarek

olsun... Ben bu işe daha fazla dayanamayacağım... Bir nihayet vermek lazım... Bu sabah kararımı verdim. Kasada epeyce para var, bir miktarını, daha doğrusu yüklenebildiğim kadarını alıp eve çoluk çocuğun nafakası olarak bırakacak, ondan sonra da başımı alıp gidecektim. Şeytan nereye çağırırsa oraya... Bu dünyada başka türlü olmak neye yarar? Dünyayı bizim kayınbirader gibi adamlar istila etmiş... Benim gibi bir acizin debelenmesi fayda verir mi? Beş çocukla bir karıyı süründürmeye ne hakkım var... Sen şimdi bu sözlerinle benim kararımı takviye ettin... Sana teşekkür borçluyum evlat... Bana dünyanın hakikaten suratına tükürülmeye bile değmez olduğunu ve bu dünyada suratına tükürülmeyecek bir tek, ama bir tek insan bile bulunmadığını sağlam bir şekilde ispat ettin. Böyle biri mevcut olsa o sen olurdun ve şimdi buraya gelinceye kadar içimde bir şüphe vardı. Şu kâinatta belki bir de iyi taraf vardır, fakat görmek bize nasip olmuyor diyor ve seni düşünüyordum. Bir daha teşekkür ederim. Beni boş hayallerle avunmaktan, yaptığıma pişman olmaktan kurtardın. Ben de kendimi, adam tanır bir şey zannederdim. Senin suratına bakınca melanet dolu ruhunu göreceğime yüreği çarpan bir insan görüyordum. Nah, bunak kafa... Al şu iki yüz elli lirayı, beni kimseye ihbar etme. Yarma kadar süküt hakkı olarak veriyorum. Ondan sonra istersen İsrafil'in**2* borusunu al da eflake ilan et... Vacibtaâlâ'> polis olup gelse beni bulamayacak. Yalnız senden bir ricam var... Namusuna güvenerek istemiyorum. Kendin için de bir faydası yoktur, belki zararı olur da ondan söylüyorum: Paraları alıp eve verdiğimi ağzından kaçırma... Nereden biliyorsun diye belki seni de işin içine karıştırırlar... Merhametten değil, ihtiyaten sus... Haydi bakalım... Benim gözlerimi açtın, sana bir daha eyvallah.... Şimdi arabanı çek... Namussuz insan suratı seyretmek istemiyorum. Kendim kendime yeterim... Durma... Defol!... Defol!..> Sarhoş gibi odasından çıktım. Bütün söylediği sözler birer birer beynimde zonkluyordu. Yerinden fırlayacakmış gibi büyüyen gözleri, yeis ve ümitsizlik içinde, insanlara ve hayata karşı artık teskin edilmeyecek bir kin ile titreyen sesi peşimi bırakmıyordu. Macide, yemin ederim ki dünya kurulalıdan beri hiç kimse kendini, benim o anda bulduğum kadar aşağılık ve iğrenç bulmamıştır. Kendimi tokatlamak istiyor ve bunu alabildiğine, kolumu gere gere yapamayacağımı düşünerek kuduruyordum. Pantolonumun sol cebinde ve avcumda tuttuğum banknotlar her adım atışımda hışırdıyor ve bir çirkefe dokunuyormuşum gibi içimi gıcıklıyordu. Derhal daireden çıktım. Paraları bir köşeye atmak istiyordum.

Fakat zavallının birinin eline geçer diye korktum... Dünyanın en biçare, en alçak adamı bile, bu paralara müstahak olacak kadar düşkün değildi. “Ne yapmalı, ne yapmalı?” diye düşünüyordum. Onları yanımda bulundurduğum her an beni daha çok şaşırtıyor, eritiyordu; fakat ben bu işkenceyi nefsime reva görmeyi bir nevi intikam sayıyordum... Birdenbire kendimi Beyazıt civarında buldum. Dolaşırken farkında olmadan buralara kadar gelmişim... Derhal aklıma Nihat'ın evinin bu taraflarda olduğu geldi... Evet, o herif bu paralara layıktı. Belki bunun ne demek olduğunu anlamayacak, hatta memnun olacaktı, fakat ben onun bu iki yüz elli liranın sahibi olduğunu bildikçe ondan nasıl iğreneceğimi düşünüyor ve adeta haz duymaya başlıyordum. Kumkapı tarafına giden yollardan birinde oturuyordu. Evde yoktu. Paraları boru gibi yuvarlayarak kapının altından içeri soktum. On parasızdım, fakat biraz hafiflemiştim. Oradan buraya kadar yayan olarak geldim...”

Ömer fısıltı halinde konuştuğu halde yorulmuş ve terlemişti. Gözlerini bir an için kapadı ve bu esnada Macide'nin, belki de farkında olmadan, uzaklaşmak, ona dokunmamak için bir hareket yaptığını hissetmedi. Gözlerini açmadan, sayıklar gibi bir sesle;

“Evde sizi karşı karşıya oturur buldum. Evvela hiçbir şey anlamadım. Sonra birdenbire ruhumun bütün çirkefleri boşandı. Fakat ne yapabilirdim? Kendi ruhunun pisliğini bu kadar yakından gören bir adam başkalarının temiz olacağına inanabilir mi?”

Birdenbire gözlerini açtı. Macide'nin kendinden uzaklaştığını, ürkek bakışlarla yatağın ta kenarına kadar gittiğini gördü:

“Eyvah... Macide... Niçin bana hepsini anlattırdın? Böyle yapacaktın da neden her şeyi söyle dedin? Şimdi beni anlamıyorsun. Anlasan böyle kaçmazdın! O zaman, bütün fenalıkları yapanın asıl ben olmayıp içimde saklı duran ve fırsat arayan başka bir ben olduğunu sezer ve bana acırdın, beni kurtarmaya çalışırdın. Bedri... Bedri beni anladı... O nasıl anladı? Yanaklarımı nasıl okşadı?.. Halbuki ben ona neler yapmıştım. Macide, beni nasıl bırakıyorsun...”

Yastığın üzerine kapandı. Kolları omuzlarından aşağı ölü gibi sarkıyordu. Hıçkırmıyor, ağlamıyor, şikâyet etmiyor, hatta belki nefes bile almıyordu.

Bu hal Macide'yi büsbütün korkuttu. Eliyle kocasının başını dürtüp yüzünü yastıktan ayırmaya ve kendine çevirmeye çalışarak:

“Ömer!.. Ömer!.. Bana bak... Kocacığım... Üzülme... Bana bak!” diye yalvardı. Ses çıkarmadığını görünce daha çok telaş ederek üstüne eğildi, hem kulaklarına tatlı sözler fısıldamaya, hem de yanaklarını, boynunu öpmeye başladı. Onu bu kadar harap görmeye dayanamıyordu. En ümit etmediği zamanlarda onu Ömer'e bağlayan bir his, bu adamın şu anda yüzde yüz kendisine muhtaç olduğu hissi ve bunun verdiği gurur, genç kadına her şeyi unutturuyordu. Kocasına sokuldukça çıplak ayakları onunkilere dokunuyor ve her temasta Macide'nin vücudundan şiddetli bir ttreme geçiriyordu. Nihayet Ömer'in başını çevirmeye muvaffak oldu. Delikanlının yüzü soluk ve gevşekti. Minnetle dolu bir gülümseme onun ağır bir hastayı andıran çehresine tatlı ve cazip bir hal veriyordu. Macide kocasının şimdi tamamen çocuklaşan dudaklarını buldu ve kollarını boynunun altından ve üstünden uzatarak ona daha çok sokuldu.$kitap$, 1020) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 22, $kitap$23. Bölüm$kitap$, $kitap$Bu hadiselerden sonra on gün kadar, hayatlarında hiçbir fevkaladelik olmadan, geçti. Araya ay başı girdiği için henüz şiddetli para sıkıntıları da yoktu. Yalnız Macide'nin bütün tahminlerinin aksine olarak bu müddet esnasında Nihat onları daha sık ziyaret etmeye başlamıştı.

Bu sefer birtakım garip delikanlıları da beraber getiriyordu. Darülfünunun muhtelif kısımlarında okudukları rivayet edilen ve bağıra bağıra konuşmayı, geniş hareketler yapmayı itiyat edindikleri ilk anda göze çarpan bu gençler, Ömer'in pansiyonundaki karanlık salonda toplanıyorlar, madamı, ikide birde odasının kapısından başını çıkararak, kızgın gözlerle ortalığı süzmeye mecbur edecek kadar gürültü ediyorlar, bazı meseleleri münakaşa ve Nihat'ın fikirlerini tamamen kabul ettikten sonra dağılıyorlardı.

Bazan ceplerinden çıkardıkları birtakım yazılan birbirlerine okurlar, yahut neşretmekte oldukları mecmua ve broşürlerin tashihlerini yaparlardı. Yazıları, ekseriya ismi zikredilmeyen, yahut nadiren ve korkunç sıfatlarla birlikte zikredilen muhasımlara*** küfürden ibaretti. Ömer, Nihat'ın hatırı için bazan bunların yanında oturur, hatta bu ateşli yazıları biraz da zevk alarak dinlerdi. Bu gençlerin iddialarına bakılacak olursa memleketteki bütün aklı başında fikir adamları birer türlü lekeliydi: Kimisine falan milletin yardakçısı, kimisine şu veya bu fikrin satılmış kölesi, kimisine korkak ve dalkavuk, kimisine bozuk kanlı diye hücum ediyorlardı. Sadece kulak misafiri olduğu halde Ömer bunların, mücadele ettikleri adamlar ve fikirler hakkında, hiçbir malumatları olmadığını hayretle tespit etmişti. Bunun için bir gün Nihat'a:

“Yahu, sana acıyorum. Ktrafına daha aklı başında insanları toplayabilirdin!” dedi.

Fakat o, kurnaz bir gülümseme ile mukabele etti:

“Lüzumu yok. Aklı başında adamlarla hiçbir iş görülmez. Bize, itirazsız inanacak ve düşünmeden harekete geçecek insanlar lazım! Bu gençleri

romantik birtakım emellerle bağlamak, onlara kabadayıca sergüzeştlerin hasretini duyurmak ve bugünkü hudutları dar gösterip büyük arzularla beslemek ve böylece hepsini avcumun içine almak daha kolay ve daha muvafık...” Sonra, artık yola getiremeyeceğini anladığı dostuna karşı samimi olmakta bir mahzur görmeyerek ilave etti:

“Hayat bir katakulliden ibarettir!”

Bir zamanlar Nihatla münakaşa ederken söylediği gibi, Ömer arkadaşının sözlerinin doğru olmaması icap ettiğini seziyor, hayatın bu kadar aşağı emeller üzerine kurulabileceğini kabul etmiyor, fakat fikirlerini müdafaa edecek kudreti de kendinde bulamıyordu. Hayat herhalde bir katakulli değildi. Ama neydi? Bu hayatın bir manası olmak icap ederdi. İnsan dünyaya sadece yemek, içmek, koynuna birini alıp yatmak için gelmiş olamazdı! Daha büyük ve insanca bir sebep lazımdı. Lakin tembelliğe alışmış olan kafası bunu bulamıyor, bulmak için uğraşmaya üşeniyor, yanlış ve bayağı olduğunu sezdiği şeyleri de kabul edemediği için selameti firarda buluyordu... Her şeyden, her derin düşünceden, her üzüntülü nefis muhasebesinden kaçmayı itiyat edinmişti. Düşünce adamı olmaktan çıkmış, muhayyile, daha doğrusu kuruntu adamı olmuştu. Etrafında kendisini doğruluğuna inandıracak bir fikir cereyanı bulamadıkça, arkadaşlarının ve hatta hocalarının, büyük ve gösterişli sözler arkasında adamakıllı esnafça işler kovaladıklarını gördükçe kendi muhayyeli âleminde yaşamayı tercih ediyor ve hakikatte sadece muhayyilede yaşamak mümkün olmadığından maddi hayatında tesadüflerin, ani heyecan ve ihtirasların oyuncağı olup kalıyordu.

Nihat'ın yanındaki çocukların kabadayıca feragat ve fikir kahramanlığı rolü oynadıklarını sezecek kadar zekiydi. Onlar, Ömer'e: “İdealsiz ve hodbin genç! İçinde asla inanmak ihtiyacı duymayan serseri ruhlu bir adam!” diye bakarlarken Ömer de:

“Ben sizi bilirim, civan delikanlılar. Bütün fedakârlık hamleleriniz post kapıncaya kadar sürer!” diye söyleniyordu.

Bunlardan biriyle konuşurken:

“Azizim!” diye sormuştu: “Sen tıbbiyeyi bitirince ne yapacaksın? Köye mi gideceksin?”

Öteki birdenbire boş bulunarak:

“Ne münasebet!” dedi. Sonra, pek ustaca olmayan bir ricat yaptı: “Mamafih, icap ederse giderim!”

“İcap etmesi nedir? Nasıl icap eder? Köyün doktora ihtiyacı var! Sen gitmek istersen kimse de mâni olmaz. Ne bekleyeceksin?”

Çocuğun cevap vermeye hazırlandığını görünce devam etti: “Hiçbir şey söyleme iki gözüm. İtirazlarını senden evvel ben sayıvereyim: Köylere gitmeden evvel birçok şehirlerimize bile doktor lazım!.. Köylerde, vesait noksanı yüzünden kâfi derecede faydalı olamayız!.. Bu kadar tahsili ve yurdun bizde tecelli edeni: emeğini mahdut bir mıntıkada ziyan edemeyiz!.. Değil mi? Pekâlâ, ben de size hak veriyorum, öyleyse ne diye feragat makaleleri, köylüye destanlar yazıp duruyorsunuz? Bak, ben sana, senin neler istediğini sayayım: Evvela, bütün muvaffakiyetinin başı olarak büyük bir iltimas arayacaksın... İtiraz etme, bal gibi arayacaksın. Hatta, eğer son sınıflara yaklaştıysan aramaya başlamışsındır bile... Ondan sonra memleketin göz önünde bir yerine tayin olunmak... İhtisas yapmak imkânlarını elde etmek... Sonra para kazanmak: Bol bol, avuç avuç, çılgınlar gibi kazanmak... Sonra güzel bir karı almak... Kafaca anlaşacağın ve ruhu ruhuna uygun bir kadın değil! Herkes gördüğü zaman “Aman! Bakın, falancanın ne enfes karısı var!? desin yeter!.. Yalnız bu noktada idealistsiniz; ve maddi menfaatler ve rahatlar haricinde yegâne manevi zevkiniz budur: Güzel karı alıp herkese parmak ısırtmak... Sonra otomobil, apartman... Daha sonra göbek, poker vesaire... Hayatınızı gözümün önüne serilmiş gibi görüyorum, bir şey dediğim de yok, pekâlâ! Demek ki böyle icap ediyormuş, böyle olsun... Fakat bu istikbale hazırlanırken şu yaptığınız işler tarzındaki bir mukaddemeye'>: ne lüzum var? Yarın yaşlanınca eşe dosta: “Gençliğimizde çok idealisttik ama, hayat insanı değiştiriyor... Şimdi realist olduk... Ah, o ateşli günler!” diyebilmek için mi? Bu kısa gevezelik devrine sırtınızı vererek bundan sonraki hayatınızın kepaze ve boş mahiyetini mazur göstereceğinizi mi ümit ediyorsunuz?”

Nihat, Ömer'in bu nevi ukalalıklarını doğru bulmadığı için onu başka taraflara çekmeye çalışıyor, ve son günlerde hep beraber geldikleri Profesör Hikmet'le dedikodu bahisleri açıyordu. Fakat Ömer, fırsat buldukça, o

zavallı delikanlılara musallat olmaktan geri kalmaz, herhangi birini yakalayıp çatmaya başlardı:

“E, genç arkadaş! Sen hangi işin peşindesin? Hukukçu mu? Enfes... Şimdilik böyle gönül eğlendiriyorsun... Yarın öbür gün müddei umumi muavini! olunca İran ile, Turan ile uğraşmaya vaktin kalmaz... Köyden köye cürmümeşhuda:>: gidersin... Yarım yamalak okuduğun evraka dayanak ceza talep eder ve hayatının manasını idrak etmek için eşi dostu toplayıp bekâr odanda akşamları iki kadeh atarsın... Göreceksin, birkaç sene içinde emellerin ne kadar daralıverecek... Bu ateşli halinden eser kalmayacak... (O Baremde bir derece yükselmene mâni olacak kahramanlıklardan şiddetle kaçınacaksın... Her âmirin karşısında bir tek düşüncen olacak: Ne pahasına olursa olsun, kendini beğendirmek! Onun için isyankâr ruhunu şimdiden boşalt... Tam fırsattır... Talebeyken istediğin profesörü cahil, istediğin hocayı aptal bulabilirsin... İstediğin gibi tenkitler yaparsın... Hiçbir zararı olmaz, bilakis arkadaşların arasında merteben yükselir... Sana açıkça cevap veremeyeceğini bildiğin kimselere küfürlerle hücum et, hain ve alçak diye yaz!.. Gençlik ateşlidir. Hareket ve heyecan ister. İstikbalini tehlikeye koymamak şartıyla coş bakalım!..”

Bir gün bu gençlerden biri ona sordu:

“Ömer bey” dedi. “Siz adeta yaşlı bir adam gibi konuşuyorsunuz... Halbuki aşağı yukarı bizle akransınız... Aramızda ancak üç dört yaş fark var!..”

Ömer evvela verecek cevap bulamadı... Bir müddet düşündükten sonra:

“Hakkın var!” dedi. “Sizin de, benim de işimiz gevezelik... Yalnız bir farkla: Siz bir şey yaptığınızı zannediyorsunuz, ben ne yaptığımı, daha doğrusu ne yapmadığımı gayet iyi biliyorum. Sonra... ben daha çok kendi içimde yaşayan bir insanım... Bunun için size nazaran birkaç misli fazla yaşamış sayılırım.”

Bu münakaşalar ve makale kıraatleri!”! esnasında Macide ekseriya odadan çıkmazdı. Yalnız ara sıra Profesör Hikmet Ömer'e:

“Hemşire hanım nerede? Buyurmazlar mı?” diye soruyor ve Ömer gidip karısını getiriyordu. Böyle zamanlarda Profesör lakırdıyı gayet cazip

mevzulara, mesela Arap müverrihlerine'2! veya Selçukilerin silah kullanmalarına intikal ettirir, saatlerce tafsilat verir ve genç kadını böylece ilmine hayran ettiğini zannederdi. Son günlerde Profesör'e bir de evlenme merakı gelmişti. Talebeleri ona ikide birde kız buluveriyorlar fakat nedense iş bir türlü ciddileşemiyordu. Bazan Nihat:

“Macide hanım, sizin konservatuvarda iyi ve güzel bir arkadaşınız yok mu?” diye sorar ve Macide hafifçe kızarıp sahi zannederek:

“Bilmem... Hiç bu gözle bakmadım!” derdi.

Profesör, hem güzel, hem tahsilli, hem de iyi aileden bir şey arıyor ve nihayetsiz ilminin kendisine bütün bu meziyetleri istemek hakkını verdiğini sanıyordu.

Macide, Ömer'le aralarında herhangi bir münakaşa olmasını istemediği için bir türlü sesini çıkarmıyor, fakat ziyareti her güne bindiren bu dostlardan hoşlanmadığını daha fazla saklayamayacağını da hissediyordu. Gündüzleri konservatuvardan döndükten sonra evi düzeltmek, yiyecek hazırlamak, biraz da dinlenmek lazımdı. O akşamki hadiselerden sonra Ömer'le aralarında yeniden taze ve kuvvetli bir dostluk başlamıştı. Fakat henüz herhangi bir mesele halledilmiş değildi. İkisinin içinde de uzun uzun konuşmaya ve anlaşmaya ihtiyaç gösteren düğümler vardı. Adeta yeniden tanışıyormuş gibi birbirlerinin önüne sermeleri, sevgilerini tekrar birtakım esaslara istinat ettirmeleri! lazımdı. Şimdiki münasebetleri daha ziyade karşılıklı itimada dayanan bir mütarekeye benziyordu.

Uzun zaman bu halde yaşamak, vaziyeti düzeltmeyecek, iki tarafın birbirinden gene birtakım şeyleri saklamasına, sakladıkça karşısındaki için elinde olmayarak birtakım memnuniyetsizlikler beslemesine sebep olacaktı. Mesela Macide Ömer'in ahbapları işini kökünden halletmek istiyordu. Kocasının bunlara pek candan bağlı olmadığını, sırf alışkanlık yüzünden ve münasebetini kesmek için bir sebep görmediğinden onlarla düşüp kalktığını fark ediyor, fakat bir türlü açıkça her şeyi söyleyemiyordu. Saza gittikleri akşam Ömer'e birdenbire: “Kalkalım!” demesinin sebebi, bu yüksek adamların konuşmalarının tahammül edilemeyecek kadar manasızlaşması, fakat bunun yanında da, Profesör Hikmet'in gitgide yüzsüzleşen sarhoş halleriydi. Yana yana oturdukları için ikide birde Macide'ye doğru eğilerek

herhangi akla hayale gelmeyecek bir şey söylüyor, bu sırada midesinin ufunetli'> havası genç kadının yüzünü kaplıyor ve nefesini kesiyordu. Pek de sarhoşluk eseri olmayarak yanına sallayıverdiği elleri Macide'nin dizlerine veya bacaklarına dokunmak hususunda göze batar bir temayül gösteriyorlar ve büsbütün kızaran gözkapaklarının arasında hastalıklı bir kedininkine benzeyen gözleri, manası pek açık olan ifadelerle, Macide'nin göğsünde dolaşıyorlardı.

Bunları Ömer'e açıkça söylemek mümkündü; Ömer derhal inanacak ve bütün arkadaşlarına arkasını dönüverecekti. Veznedar meselesinden sonra böyle bir şeyi istediği de anlaşılıyordu. Fakat daha evvel gidip Profesörle kavga etmesi ve hadise çıkarması da mümkündü. Sonra kendisine teheyyüç veren!1©? her vakadan sonra Ömer'e sinirli bir dalgınlık çöküyordu. Bu hal Macide'yi korkutmaya başlamıştı. Kendisi haklı olsa, bu hakkı Ömer kabul etse bile kocasının içinde gene: “Ne diye benim ruhumun ahengini bozdun?” diyen bir taraf bulunacağını biliyordu. Ömer'in kati hareketlerden ve kararlardan kaçmak ve hoş olmayan her meseleyi olduğu gibi bırakarak el sürmemek yolundaki temayülünü öğrenmişti. Herhangi bir işe kendini vererek uğraşmak, bir meseleyi, tatlı veya acı bir neticeye bağlamak genç adamı ürkütüyor ve o, birçok şeylerin farkına varmadan yaşamayı ve nihayet hadiseler, kendilerinden kaçılamayacak kadar sıkıştırınca, ani ve şiddetli kararlar, o anda aklına gelen hareketlerle işin içinden sıyrılmayı ve her şeyi koparıp atmayı tercih ediyordu.

Genç kadın mütemadiyen düşünüyor ve herhangi bir karar veremiyordu. Bedri o hadiseden sonra ancak bir kere ve Ömer'le beraber geldi. Birkaç dakika oturduktan sonra hemen gitti. Halinden anlaşıldığına göre, ablasının ziyaretinden haberi vardı ve Macide'ye karşı kendini mücrimi22£: hissediyordu. Bu ziyaretinde Balıkesirli bir ahbabını gördüğünü, ondan öğrendiğine nazaran annesinin Macide'yi pek merak ettiğini söyledi. Macide:

“Evet... çok fena ettim. Üç aydır mektup yazmadım!” dedi. Fakat ne yazabilirdi? Vaziyetinin Balıkesir'e karşı izah edilmesi hayli müşkül, hatta imkânsızdı. Şu nikâh işi bitse belki biraz daha kolaylaşacaktı. Bir taraftan da, eniştesinin ve ablasının birtakım manasız hareketlere kalkmalarından, hatta polise filan müracaat etmelerinden korkuyordu. Fakat Ömer'in soyu,

şimdi tamamen dağılmış ve fakirleşmiş bulunmasına rağmen, hâlâ Balıkesir'in muteber eşraf ailelerinden sayılırdı. Onların gelini olmak, birçok şeyleri tekrar düzeltecekti.

Bu sıralarda hadiseler gene süratle birbirini kovaladı ve Macide'nin hayatı yirmi dört saat içinde büsbütün başka istikametler alıverdi.$kitap$, 682) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 23, $kitap$24. Bölüm$kitap$, $kitap$Profesör Hikmet başta olmak üzere Nihat ve maiyetlerindeki gençler bir akşam Ömer'i ve karısını bir hayır cemiyetinin müsameresine götürdüler. Ömer o gün adamakıllı yorgundu. (Parası olmadığı için Taksim'den Sirkeci'ye kadar yayan gidip gelmiş ve öğle yemeği yememişti.) Bu yüzden pek gönlü yoktu. Macide'nin de gitmek istemeyeceğini tahmin ediyordu. Evvela teklifi kabul etmedi. Fakat Profesör Hikmet:

“Hanım kızımız görmek isterler... Gençlerin uğraşıp yaptıkları bir şey... Müzik var... Piyes var... Çocuklar çalıştılar, bir teşvik olur... Biz zaten elimizden gelen yardımı yapıyoruz, siz bir ziyaret edip gayret vermekten kaçmayın!” dedi. Ömer bir aralık ağzından o gün yayan yürüdüğünü ve parasız olduğunu kaçırdı. Hikmet hemen elini cebine atarak iki lira çıkardı, “Ne diye bana derdini açmazsın! Sana kaç defa söyledim!” diye azarlayarak Ömer'e verdi. Nihat da:

“Daha lazımsa ben de vereyim!” dedi.

Ömer bu söz üzerine tüylerinin ürperdiğini hissetti. Nihat'ın kendisine veznedarın parasını teklif ettiğini zannederek ona kin dolu bir bakış fırlattı. Fakat Nihat hiç aldırmadan:

“Haydi, uzun etme, gidelim!” dedi.

Hep beraber çıktılar ve tramvayla Şehzadebaşı'na kadar geldiler. Bu sokaklarda Macide'yi garip bir korku sardı. Emine teyzelere sapan yolun önünden geçerken bütün gayretine rağmen başını o tarafa çevirmekten kendini alamadı ve iki katlı ahşap evin hiçbir penceresinde ışık yanmadığını gördü.

“Herhalde sofadalar, yemek yiyorlardır!” dedi.

Eski bir konak bahçesinden geçtiler. Kocaman binanın sofası süslenmiş, arka arkaya dizilen iskemleler ve battaniye perdelerin ayırdığı bir sahne ile müsamere salonu haline getirilmişti.

Ortada kimseler görünmediği için Ömer: “Erken geldik galiba!” dedi. Profesör Hikmet:

“Öyle!” dedi. “Mamafih reisin odasına bir bakalım. Belki eşten dosttan

* * *

gelenler vardır... Çene çalarız!..

Oldukça büyük bir odaya girdiler. Burası hakikaten doluydu. Macide cıgara dumanları arasında hayalleşen on beş yirmi kadar insan gördü. Birçoğunun, saza gittikleri akşam tanıştığı kimseler olduğunu fark etti. Karşıdaki büyükçe bir yazı masasının arkasında beyaz ve kıvırcık saçları arkaya taranmış, orta yaşlı, biraz uzun ve at suratlı bir zat vardı. Bu cemiyetin reisi olduğu anlaşılıyordu. Yeni gelenler içeri girdikleri sırada hararetli bir konuşma başlamıştı. Reisin yanındaki eski usul vişneçürüğü maroken koltukta yaşlı ve yuvarlak yüzlü, minimini gözlü ve seyrek saçlı bir adam sağ elini muntazam fasılalarla kaldırarak nasihat veya emir verir gibi bir şeyler anlatıyordu. Ömer hemen karısına dönerek:

“Eski ve meşhur adamlardandır.. Çok büyük memuriyetlerde bulunmuştur. Şimdi mütekait:2: fakat fikirlerinden herkesi istifade ettirmek ihtirasını muhafaza ediyor. Dikkat et, çok yaman laflar eder!” dedi.

Gelenler birer iskemle bulup iliştikten sonra konuşan zat tekrar söze başladı. Uzun uzun birçok şeylere temas etti. Asıl neyi kastettiği pek anlaşılmıyor, İstanbul'un sokaklarını tamirden, Avrupa'ya giden talebenin barlarda gezmesine; köylüye traktör verilmesinden, Almanya'ya olan tütün satışına kadar her mevzua uğruyordu. Bir aralık, memleketi idare için mümtaz bir zümrenin vücuduna lüzum gördüğünden ve bu zümreyi alelade yoldan elde etmek güç bulunduğu için her mektepten sınıf başıları toplayıp ayrı bir rejim altında ve ayrı bir tahsil ile yetiştirmek mümkün olacağından bahsetti. Her fikrini takviye için kendi hayatından ve pek zengin olduğu anlaşılan mazideki icraatından misaller getiriyordu.

Bir köşede cıgara içip etrafı süzen muharrir İsmet Şerif, mütemadiyen konuşan mühim adamın nefes almak için yaptığı bir fasılayı yakalayarak söze başladı ve kendisi de aynı akıbete uğramamak için kelimeler ve cümleler arasında ufak bir boşluk bile bırakmadan anlatmaya koyuldu.

Aynen kendinden evvel konuşan zat gibi bin bir mevzua atlıyor, fakat daha karanlık bir lisan ve daha göz boyayıcı kelimeler kullanıyordu. Sonra misallerini de mazideki icraatından değil, yazdığı eserlerden almayı tercih ediyordu.

Macide bu sırada Bedri'nin de içeri girdiğini gördü. Ömer hemen eliyle işaret ederek arkadaşını yanma çığırdı:

“Gel, beraber oturalım!” dedi. “Bizim İsmet Şerif bütün başından geçenlere rağmen akıllanmamış, boyuna ukalalık edip duruyor. Şimdi bir laf atıp kızdıracağım!”

Bu sırada büyük muharrir:

“İçtimai bünyemizin teşekkülünde mühim amil olan bu donelerin kütle psikolojisi üzerinde de maşeri tefekkürün tekevvününde nasıl bir seyir ile müessir olduklarını romanlarımda uzun uzadıya teşrih etmiştim!”!1125. diyordu.

Ömer hayretle sordu:

“Üstat sizin romanlarınız da var mı?”

İsmet Şerif hiç beklemediği bu cehalet tezahürü karşısında: “Okuma yazma bilenlere sorun!” demekle iktifa etti.

“Ben sizin ara sıra makalelerinizi görüyorum, fakat romanınız olduğunun

* * *

farkında değilim... Herhalde okunmuyor!..

Şair emin Kâmil, arkadaşı İsmet Şerif'e yapılan bu hücumdan memnun olduğunu belli edecek kadar mütebessim bir yüzle onu müdafaaya kalktı:

“Aman, dostum, “Yara” romanı, pek rağbet görmemiş de olsa, edebiyat tarihimize girmiştir!”

“Yara”, İsmet Şerif'in hakikaten en çok ismi zikredilen eseriydi ve aşağı yukarı, kendisine çocukluğunu ve gençliğinin bir kısmını zehir eden ve onu daimi şekilde sakat bırakan boynundaki yaranın hikayesiydi. Ömer, insafsız bir kararla hücumunun arkasını bırakmadı.

“Yapma, canım!” dedi. “Yara” romanı hakikaten fena değildi... Bak, şimdi aklıma geliyor... Bir zamanlar ben de okumuştum... Lakin hep beraber düşünelim: Bu roman bir adamı edip ve romancı yapmaya kâfi midir? Bir insan ki, ömrünün sekiz, on senesini feci bir derdin pençesinde, bütün hisleri ve düşünceleri bu derde bağlı olarak geçirmiştir, eli de, ekmek parası için sürü sürü yazı yazmak sayesinde, iki lafı yan yana getirmeye müsaittir, artık ömrünün bu en büyük ve belki yegâne hadisesini biraz alaka ve birçok merhamet çekecek kadar kaleme alamaz mı? “Yara” romanı doğru dürüst hurufatla* basılsa, altmış yetmiş sayfa ancak tutar... Herkesin itiraf edeceği şekilde, tekniği de oldukça bozuktur. Büyük eser, sanat muvaffakiyeti dediğiniz bu mu? Şu halimde ben İsmet Şerif'in çektiğini çeksem, böyle bir fasillik bir roman kıvırırım... Bence sanatkâr, kendinden başkalarına vermeye başladığı zaman sanatkâr olur!..”

İsmet Şerif'in eğri boynu omuzlarının üzerinde kıpkırmızı kesildi. Titreyerek bağırdı:

“Ömründe üç satır yazı yazmamış bir herifin mütalaaları195* daha başka türlü olamaz... Sokakta ayakkabı boyayan bir çocuğun işine müdahaleyi salahiyetimiz dışında sayarız, halbuki biz sanatkârların işine burnumuzu sokmayı en tabii hakkımız addederiz... Çizmeden yukarı çıkmak bizim yarı münevverlerin en bariz vasfıdır!..”

Ömer güldü:

“Boyacının meslek ve usullerine karışmam, yalnız pabucumu fena boyarsa bunu anlamaya gözüm müsaittir, itiraza da hakkım vardır. Eğer sanatkârlar oeserleri ohakkında söz söylemek salahiyetini yalnız meslektaşlarına verecek olurlarsa gene kendileri ziyan ederler, çünkü onlar birbirlerine karşı bizim kadar da insaflı değillerdir!”

Birkaç kişi güldü. Emin Kâmil, İsmet Şerifi tekrar müdafaa etmek için söze başlamış gibi yaparak lafı değiştirdi, evvela hiç kimse onun ne söylediğini anlayamadı. Fakat yavaş yavaş, yeni daldığı İslam tasavvufundan bahsettiği meydana çıktı. Genç şair bir sene gibi az bir zamanda Buda'yı, Lao Tse'yi deneyip bırakmış, nihayet Muhiddini Arabi ve Hallacı Mansur'da karar kılmıştı. Yeni öğrendiği ve yanlış telaffuz ettiği Arapça ibareler söylüyor, münasebetli, münasebetsiz beyitler okuyor;

Mansur en'el hak söyledi Haktır sözü, hak söyledi

dedikten sonra bu hikmetin nasıl tefsir edildiğini'* görmek için gözlerini kırpıştırarak etrafına bakıyordu. Masanın başında oturan ak saçlı reis:

“Emin Kâmil, bir şiir okusana” diye tutturdu.

Genç şaire ve onun alaka verici istihalelerine'2: hayran olan birkaç kişi daha ısrar ettiler. Herkes sustu ve şair yerinden kalkmadan, derin ve oldukça tatlı bir sesle uzun bir şiir okumaya başladı.

Bu manzumede, Türkçede mevcut bütün korkunç kelime ve mevhumlar bir araya toplanmış gibiydi. Böylece tüyleri ürperten bir tesir elde edilmek istendiği anlaşılıyordu. Kızılca kıyametlerden, gaiplerden gelen seslerden, Arap bacılardan, kanlı şafaklardan, ateşlerden, zehirlerden, vehimlerden ve bir yerinde de, Vilhelm Tell gibi elmaya ok atan bir adamdan bahsediliyordu. Fakat bu ok ateşten ve bu elma ruhtandı.

Şiir bitince herkes bir müddet sustu. Şiirin anlaşılmaz mahiyeti ve dinleyenlerin kendilerine yaptıkları telkin aydınlık aklın üzerine bulut gibi çökmüştü ve dağılmak için zamana muhtaçtı. Nihayet cemiyet reisi, ilk söz ve hüküm hakkının kendinde olması icap ettiğini hatırlayarak:

“Fevkalade... İşte şiir budur!.. Tebrik ederim!” dedi.

Sonra, hiç olmazsa küçük bir tenkitte bulunmanın, bu işlerden anladığını ispat için yegâne vasıta olduğunu düşünerek ilave etti:

“Yalnız... Bir mısraı iyice anlayamadım. Hayal bana biraz... Nasıl söyleyeyim, biraz şiddetli göründü... Bilmem arkadaşlar nasıl buldular, şu mısra:

Tükürdüm gözlerimi ağzımdan boncuk gibi

derhal hararetli bir münakaşa başladı. Bu bir tek satır üzerinde herkes fikrini söylüyor; şair, eserinin tefsirine çalışan bu basit kalabalığa merhamet dolu gözlerle, fakat tenkitler karşısında sinirlendiğini de saklamayarak, bakıyordu. Bu sırada Bedri Ömer'e doğru sokuldu:

“Şiiri sen nasıl buldun?” dedi.

“Bilmem... Bir şey anlamadım... Fakat fena değil gibi... İnsanın üzerinde garip bir tesir yapıyor!..”

Bedri hazin bir gülümseme ile başını salladı:

“İşte emin Kâmil'in istediği de bu!.. Bir şey anlaşılmadan garip bir tesir yapmak... Ne kadar basit insanlarız... Doğru dürüst oturup düşünürsek bu manzumenin dünyada yazılabilecek en basit hokkabazlıklardan, yavelerdeni!: biri olduğunu eminim ki teslim ederiz. Hiçbir derin ve kuvvetli hisse, hiçbir büyük ve insanı sarsan fikre dayanmadan, sırf göz boyamak, esrarlı görünmek için yazılan bu beş on satırda, bir talebede bile mazur göremeyeceğimiz aleladelikler var... Yalnız şair, bizim ne mal olduğumuzu bildiği için, birkaç ucuz ve basit vasıtaya müracaat etmiş: Bunlardan birincisi, tesirli olduğunu şimdiye kadar daima ispat eden, mistik havadır. Cahil ve dalavereci bir yobazın kendini muhite yutturmak için müracaat ettiği esrarlı ve muammalı birkaç formül, birkaç dini teşbih, bir iki karanlık ifade bugün bile derhal aydınlık düşünceleri bulandırıyor. Kendilerinde bir şeyler bulunduğunu vehmeden bütün âcizlerin hiç şaşmadan bu basit çareye: Karanlık ve karışık olmak suretiyle derin ve manalı görünmek hilesine başvurduklarını unutuyoruz. Sonra emin Kâmil kendini bize enteresan göstermeye, ikide birde değiştirdiği birbirinden yaman kanaatler ve imanlar ile gözümüzde büyülü bir perde yaratmaya da muvaffak olmuş. Birçok halleri, başkalarında bizi derhal güldürmeye kâfi gelecek olan saçmalıkları, etrafına hürmetsizlikten ve saygısızlıktan doğan patavatsızlıkları ve küstahlıkları bize büyük bir şahsiyetin ifadeleriymiş gibi geliyor. Hakikaten şahsiyet sahibi olan bir adamda bulunması lazım olan sarsılmaz iç muvazenesinin, insanlığa ve bittabi insanlara, onları kör, aptal yerine koymayacak kadar kuvvetli bir hürmetin, onda mevcut olmadığını fark etmiyoruz. Bak, “Tükürdüm gözlerimi ağzımdan boncuk gibi” mısraı üzerinde, hepsi de ahmak olmayan şu bir sürü insan, ciddi ciddi münakaşa ediyor ve bu şair, kendi büyüklüğüne kendi de inanarak, minnettar gözlerle onlara bakıyor. Halbuki yüzüne dikkat etsen, ruhunun iç taraflarında nasıl külçe halinde bir yalanın saklı olduğunu görürsün. En korkunç yalan da budur: Kendimize karşı bile kullanacak kadar pençesine düştüğümüz bu derin ve gizli yalan... Onu içinde yaşadığı cemiyet üzerinde düşünmekten

alıkoyan, Budizm'e götüren, Çin felsefesine saptıran, tasavvufa daldıran hep bu ruhundaki büyük yalandır. Kâinatın alelade seyri ile, maddi şeylerle hiç alakası yokmuş gibi görünen zekâsı, zengin babasından para koparmak için öyle kurnazca, öyle esnafça hileler bulur ki, bir sene düşünsen akıl edemezsin... İhtiyar ve zengin babası da oğlunun dehasına inanmıştır. Buna rağmen para işlerinde titiz davranmak ister. Ve emin Kâmil yeni bir vurgun vurmak için ya “Avrupa'ya bir kongreye davet edildim!” yahut da yeni bir mecmua çıkaracağım... Dünya parmak ısıracak!? gibi şeyler uydurur. Sahte üdebayı'1©: evine götürüp kendini babasının yanında göklere çıkartır; mevhum Avrupa tabilerinden,'22: babasının anlamadığı bir dilde yazılmış, içi takdir ve hayranlık cümleleriyle dolu teklif mektupları alır. Sonra, bu kadar ustalıklı tiyatrolar tertip eden adam, çiftliğinde yalınayak dolaştı diye, dâhi olduğuna, büyük şair, uçsuz bucaksız mütefekkiril: olduğuna bizi inandırır... İnsanların en zayıf tarafları, sormadan, araştırmadan, düşünmeden, kafalarını patlatmadan inanmak hususundaki hayret verici temayülleridir. Dünyadaki yalancı peygamberleri yetiştirmek ve beslemek için en iyi gübre, işte bu bilmeden inanmak için çırpınan kalabalıktır.”

Bedri bu sözleri yavaş bir sesle, tane tane ve hiç heyecanlanmadan söylemişti. Kendisini Ömer'le Macide'den başka işiten yoktu. Fakat bu ikisi etraflarında hâlâ devam eden münakaşayı tamamen unutmuşlardı. Bedri?'nin bu kadar uzun, bu kadar kendini vererek konuşacağını hiç tahmin etmiyorlardı. Ömer arkadaşının, sessiz sedasız durmasına mukabil, birçok şeyler düşünüp kuran bir adam olduğunu yeni anlıyordu.

Bu sırada emin Kâmil münakaşası çoktan bitmiş, Nihat söze başlayarak, insanların kuvvetli ve zayıf, ahmak ve akıllı olarak tasnif edilmeleri ve buna göre bir cemiyet kurulması hakkındaki malum fikirlerini izaha koyulmuştu. Etrafta gene birçok tasdik ve iştirak alametleri vardı. Kuvvetliye ve akıllıya imtiyaz verileceğini düşünen herkes, mavi boncuğu kendisinde bilerek veya böyle görünmek isteyerek, bu fikirleri pek doğru buluyordu. Bu akşam söz söylemek ihtiyacında olduğu anlaşılan Bedri tekrar Ömer'e dönerek:

“Gayet acayip bir fikir daha!” dedi. “Nihat'ın sözlerine dikkat et! Neredeyse bir kuvvet dini icat edip ona tapacak... En hararetli taraftarları da etrafındaki aptal çocukları bir yana bırakırsak, İsmet Şerif?le Profesör Hikmet... Her üçünün müşterek bir vasfı var: Her biri, hilkatini!2. birer

tokadını yiyerek, hayatta birer cihetten zayıf ve âciz kalmış insanlar. Nihat'ın illetlerini bilirsin. Zaten bir yüzüne bakmak da kâfi... Sıska vücudu, incecik kolları ve sinirden başka bir şey bulunmayan suratı ile bir palyaço kadar biçare bir mahluk... İki günde bir ya böbreklerinden, ya ciğerlerinden hastalanır, evi eczane gibi... İsmet Şerif ise, görüyorsun, boynundaki arıza yüzünden ömrü ve maneviyatı harap olmuş, vücudu kavruk kalmış ve içinde boyuna inkisarlari": biriktirmiş biri. Ağzını açtığı veya kalemini eline aldığı zaman ancak senelerin topladığı zehri dökebiliyor. Profesör Hikmet de, tabiatın kendisine lüzumundan fazla miktarda verdiği ihtirasları köreltmek için en ufak bir meziyete bile sahip olmayan, hayatı kadın düşüncesiyle geçerken yüzü her kadında, hatta parayla gittiği yerlerde bile, istikrahil2* uyandıran bir zavallı. Görüyorsun ki hepsi hayata birer miktar kin borçlu. Hepsi çocukluklarından beri mahrum oldukları kuvvete hasret çekerek ve kendilerini yiyerek bu hale gelmişler. Hakikaten kuvvet sahibi olanlara haset ve imkânsızlıkla baka baka nihayet kuvveti en büyük, en tapılmaya layık bir mevcudiyet olarak kabul etmişler... Şimdi öyle bir nazariye yapıyorlar ki, anası aciz ve mahrumiyet... Bu gibi fikirleri doğuranlar, daima, ezilmeye, yok olmaya mahküm olduklarını hisseden zümrelerdir. Bağırırlar, çağırırlar, ellerine fırsat geçerse suni olarak sahip oldukları bu iktidarı en vahşi bir şekilde kullanmaya kalkarlar; fakat nihayet hayatın ebedi kanunlarının pençesi altında çiğnenir ve mahvolurlar...”

Bu sırada, herkesin yerinden kalkıp salona geçişinden müsamerenin başlamak üzere olduğunu anladılar. Bedri sözünü keserek:

“Hadi, gidelim ve seyredelim!” dedi.

Ömer ve Macide onun sözlerinin tesiri altında idiler. Bilhassa Ömer, belki hayatında ilk defa olarak, ciddi bir mesele üzerinde konuşulan lafları alaya almak ihtiyacını duymuyor, ezeli şüphelerini harekete geçirmeye sebep görmüyordu.$kitap$, 867) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 24, $kitap$25. Bölüm$kitap$, $kitap$Küçük salonun bütün iskemleleri dolmuştu. Kız ve erkek lise talebeleri, cemiyet mensuplarının akrabaları, darülfünunlu kızlar ve erkekler gürültülü konuşmalarla yerleşiyorlardı. Reisin odasından çıkanlar, kendilerine ön sıralarda teklif edilen yerleri, evvelce oturmuş bulunanları kaldırmamak için, kabul etmeyerek arka taraflara geçtiler. Birkaç gayretli genç muhtelif odalardan muhtelif koltuk ve iskemleler sürükleyip getirdi.

Cemiyetin amatörlerden mürekkep altı kişilik orkestrası İstiklal Marşı'nı çalmaya başladı. Herkes ayağa kalkarak dinledi. Bundan sonra ak saçlı reis, battaniye perdelerin sol tarafına konan muvakkat: bir kürsüye geçti. Hiçbir zaman unutulmayan sürahi ile kristal bardağı yana iterek cemiyetin bir senelik çalışması hakkında uzun bir konferansa başladı.

Bu konferans esnasında, bir yenilik olarak, projeksiyon da gösterilecekti. İki genç battaniyeleri kenara çektiler. Arkada buruşuk bir beyaz perde göründü. Seyircilerin gerisindeki makineyi işletmeye çalışan gençler bir türlü işlerini bitirip başlayamıyorlardı. Reis resim yeri geldi diye sözünü kesmiş, kenara çekilmişti. Bir işgüzar elektrikleri söndürdüğü için her tarafta hafif bir mırıltı belirdi. Makinenin başındakiler de, evvela alçak sesle münakaşa ederken, nihayet birbirlerini azarlamaya, “Surdan tut! Burayı gevşet!” gibi sert emirlere başladılar. Önde oturan birkaç kişi onlara yardıma gitti. Müdür bile dayanamayarak kürsüsünden ayrıldı ve bir türlü işletilemeyen alete doğru yürüdü. Bu sırada, şurasından burasından beyaz ve parlak ışıklar fırlayan siyah ve iri makine, sükünetini kaybetmeden ameliyatın neticesini bekliyordu. Ara sur karşıdaki beyaz perdede dağınık hayaller beliriyor, iri insan parmakları görünüp kayboluyor ve soluk bir ışık hoplaya hoplaya battaniyeleri ve kürsüyü dolaşıyordu.

Nihayet bu dağınık hayallerden biri yavaş yavaş sükünet buldu, açıldı. Fotoğraf aldırmak için dizilmiş olan bir grup çocuk ile bunların önünde iskemlelere oturmuş, ellerine ve ayaklarına ne şekil vereceklerini bir türlü tayin edemedikleri için acayip vaziyetler almış beş altı yetişkin adam hazır bulunanların yüzüne güldü. Ortada oturanın reis olduğu görülüyordu.

Kendisi, nereden çıkardığı anlaşılmayan uzun bir sırıkla perdeyi işaret ederek:

“Cemiyetimizin giydirdiği çocuklar!” dedi.

Ömer, Macide, Bedri yan yana oturmuşlardı. Arkalarından muharrir İsmet Şerif'in sesi, fısıltı halinde.

“Çocuk elbiseleri her sene aynıdır... Bayramlarda giydirip sonra saklarlar, ertesi bayram başkalarına giydirir ve bir resim daha çektirirler!” dedi.

Ömer hayretle sordu:

“Sahi mi?”

“Bilmem... Herhalde öyle olacak!”

Bedri arkadaşına eğilerek:

“Atıyor... Tenkit etmek, aklınca espri yapmak istiyor...” dedi. Ömer kendi kendine:

“Münasebetsizlik!” diye mırıldandı.

Yeni resimler ve yeni manzaralar gösteriliyor ve reis, uzun sopasıyla izah ediyordu:

“Cemiyetimizin bahar balosunu şereflendirenler!.. Cemiyetimize kırk lira teberru eden Ahmet bey... Şimdi grafikleri göreceksiniz... Yurdumuzu bir senede ziyaret edenler... Rakamlar geçen senelerle mukayeselidir... Karınlarını doyurduğumuz fakir çocuk adedi... Hepsine öğleleri sıcak yemek verilmiştir...”

Konferansın sonlarına doğru, bilhassa grafikler kısmında, herkes yanındakiyle muhabbete daldığı için, hafif bir uğultu başlamıştı. Müdür sözünü bitirir bitirmez elektrikler yandı ve seyirciler gözlemini ovuşturmaya başladı.

Daktilo ile yazılıp çoğaltılan programa nazaran şimdi bir monolog vardı. Kısa boylu, dişlek, çökük burunlu ve yüzünden zekâdan başka her şey akan bir delikanlı, gayet pişkin bir tavırla battaniyelerin önüne çıktı. Etrafını

daima güldürmeye alışmış bir aptalın emniyetiyle ve pek laubali bir tarzda seyircileri selamladı ve peltek bir şive ile monoloğuna başladı.

Bir mesire yerinde ve bittabi eski zamanlarda, muhtelif milletlere mensup insanların koz helvacı, şerbetçi veya arabacı gibi esnafla olan pazarlık ve münakaşalarını anlatıyordu. Evvela Arnavutla işe başladı, gayet acemice bir taklit ile, mizah gazetelerinden kapma birkaç cümle söyledi, ondan sonra gelen tipler: Arap, Laz, Çerkez, Yahudi, Ermeni, Rum, Kürt, hepsi Arnavut'un ilk söylediği cümleyi, birbirlerinden daha acemice taklitler ile tekrar ettiler. Salondakilerin en basitinde ve en iyi niyetlisinde bile tahammül edecek hal kalmadı ve komik delikanlı alkışlar arasında battaniyelerin önünden çekildi.

Muharrir İsmet Şerif, bütün monoloğun devamınca, sahnedekinin nüktelerine pek benzeyen sözlere Macide'nin kulağının dibinde mırıldanmış durmuştu. Macide bir aralık kendi kendine:

“Ben bu adamla bir kere mi ne görüştüm. Biraz evvel de Ömer'le çatıştılar! Bu ahbaplık nereden geliyor acaba?” diye sordu.

Zaten bu yüksek fikir muhiti onun üzerinde pek de iyi bir tesir bırakmış değildi. Ömer'le beraber yaşamaya başladıkları ilk günden beri bu meşhur ve kıymetli adamlarda büyük ve fevkalade taraflar, o zamana kadar kimsede görmediği meziyetler arıyor, buna mukabil onların herkesten ayrı olan yegâne hususiyetlerinin, herkesin riayet ettiği birtakım kaideleri keyiflerince çiğnemekten ibaret bulunduğunu görüyordu. Bu o kadar büyük bir şey miydi? Konuşan arkadaşını dinlememek, terslemek ve alaya almak, sazlı bir bahçede ayaklarını karşısındaki iskemleye dayamak, bağıra bağıra konuşmak, ara sıra etrafındakilere hakaret etmek ve onları küçük görmek pek mi fevkalade bir kabiliyet eseriydi? Aylardan beri hepsi birbirinden aptal ve istidatsız olduğuna dair deliller getirmekten ve hepsi kendi fikirlerinin doğruluğunu ispattan başka bir şey yapmamışlardı. Macide kendini ne kadar zorlasa, kafasında en ufak bir iz bırakmış bir fikir bile hatırlamaya muktedir olamıyor, sadece falancanın filancayla kavgası, şunun bununla münakaşası hakkında duydukları ve gördükleri aklına geliyordu. Şimdiye kadar tanıdığı kimselere nazaran bunların bir farkları da, insana daha cesaretle, hatta daha küstahlıkla ve ölçüp biçer gibi bakmaları ve gözlerinde oparlayan istek o kıvılcımlarını saklamaya asla lüzum

görmemeleriydi ve Macide bunun büyük adamlıkla alakasını bir türlü bulamıyordu. Mesela önlerindeki sırada oturan ve bir zamanlar sazlı bahçede ziyafet vermiş olan muharrir Hüseyin bey, yanında oturduğu zayıf ve gözlüklü kıza, böyle bir yerde hiç de münasip olmayan tavırlarla sokuluyor, onunla konuşurken, hemen üstüne atılacakmış gibi burun delikleri büyüyüp gözleri mahmurlaşarak bakıyor ve münevver genç hanımın gayet ehemmiyetle söylediği şeyleri dinleyeceği yerde gerdanını ve dudaklarını süzüyordu.

Bu sırada, yanlara çekilen battaniye perdelerin ortasında, gözleri yaşartan bir facia oynanıyordu, istidatsız bir heveskâr tarafından yazılan üç perdelik ve korkunç bir piyes, istidatsız ve bilgisiz heveskârlar tarafından temsil ediliyordu. İçlerinden birkaçına istidatsız demek belki biraz haksızlık olurdu. Çünkü kendilerini tam manasıyla vererek, oraya toplanan insanlara müessir olmak, bir şeyler göstermek istedikleri belliydi. Fakat ölçülemeyecek kadar büyük bir bilgisizlik, görgüsüzlük, kötü numuneleri taklit etmek zarureti, ortaya koydukları eseri acınacak bir hale sokuyordu. Kimisi burnundan konuşarak daha büyük bir sanatkâr olmaya çalışıyor, kimisi seyircilere dönüp avaz avaz bağırırsa daha tesirli olacağını sanıyordu. Beyaz bir karyolada açlıktan ve veremden harap bir halde yatan delikanlı ise, mütemadiyen midesi bulanıyormuş gibi yüzünü buruşturup yutkunuyor ve bu mimiklerin seyirciler üzerindeki intibaını görmek için de, kendi sözü olmadığı zamanlarda, gözlerini büzerek alacakaranlığa doğru bakıyordu. Bu hastanın annesi olarak sahneye çıkan kadın, bütün makyajına, uzun yeldirmesine ve beyaz başörtüsüne rağmen, yaşlı bir anne değil, ince, şımarık sesli bir kızcağızdı. Piyesin en sonunda, ölü oğlunun yatağına kapanırken çıkardığı ve yarı yerde yırtılıp çatallaşan feryat, seyirciler arasında az daha umumi bir kahkaha koparacaktı.

Buna rağmen alkışlar asla kuvvetsiz değildi. Macide tekrar sıkılmaya başlamıştı. Hem etrafındakilere, hem sahnedekilere sinirleniyordu. Ömer'e gitmeyi teklif edecekti. Fakat onun da sınıf arkadaşlarından bir kızla konuşmaya başladığını gördü ve sesini çıkarmadı. Bu sırada cemiyetin altı kişilik orkestrası ortaya çıktı. Macide neler çalacaklarını ve nasıl çalacaklarını merak ederken kulakları yırtan bir sesle mevsim modalarından bir dans havasının başladığını gördü ve bütün vücudunu bir titreme kapladı. Güftesi ile bestesi rezillikte birbirine taş çıkaran bu parçayı, orkestra

sanatkârları aslında olduğundan daha feci bir hale sokmak için bütün gayretlerini sarf ediyorlardı. Hepsinin yanlış ve birbirine uymadan çaldığı yetmiyormuş gibi, Beyoğlu barlarındaki hokkabazlıkları da tekrara kalkıyorlardı. Birisi davula vururken tokmağa taklak attırmak istiyor, öteki mukavva bir boruyla İngiliz şivesiyle “Gel yanıma, gel canıma, gel kanıma!” diye bağırıyor ve fevkalade yapmacık bir gülümseme ile kırıtarak seyircilere aşinalık ediyordu.

Müzik (!) bitince Macide geniş bir nefes aldı. Ayağını sıkan bir kundurayı çıkarmış gibi oldu. Ömer'in, arkadaşıyla olan mükâlemesini!115. keserek:

“Sonuna kadar kalacak mıyız?” dedi. Bu sualine Ömer'den evvel İsmet Şerif şu cevabı verdi:

“Aman hanımefendi, bu kadar erken kaçılır mı?.. Evde bekleyenleriniz yok... Pek nefis şeyler değil ama, çocukları mazur görmeli... Hepsi amatör... Bir şeyler yapmak istiyorlar...”

O bunları söylerken Macide kendi kendine: “Allah Allah!” diyordu. “Demin, arkamda dır dır söylenen ve insafsızca nükteler yapan kendisi değil miydi?”

Bu anda Profesör Hikmet Ömer?e döndü:

“Bak aklıma geldi. Hazır buradayken Macide hanım kızımız da bir şeyler çalsın! Böyle yüksek bir müzisyeni her zaman bulamayız!..” dedi.

Macide dehşet içinde kocasının koluna yapışarak mırıldandı: “Çıldırdın mı? Ben böyle yerlerde bir şey çalabilir miyim!..”

Ömer gülerek:

“Ben teklif etmedim yahu! Neden çıldırayım... Hikmete söyle” dedi.

Bu münakaşayı duyan cemiyet reisi de gelmişti. Israra iştirak etti; fakat Macide'nin nasıl kati olarak reddettiğini görünce vazgeçti. Bu sırada ön taraflarda oturanlardan birkaçı başka bir zavallı bulup yakasına sarılmışlardı. Uzun, beyaz sakallı, mevsimin yaz olmasına rağmen pardösülü bir zata hararetle bir şeyler teklif ediyorlardı. Profesör Hikmet:

“Eski şeyhlerden Ali Haydar bey!” diye Macide'ye izahat verdi: “Bakın, siz çalmadınız ama ona çaldıracaklar... Fevkalade güzel ney üfler!”

Herkesin tanıdığı ve bu civarda oturduğu anlaşılan ihtiyarı adeta zorla sahneye götürdüler. Altına bir iskemle sürdüler. Adamcağız, ince ve beyaz dudaklarında hazin bir gülümseme ile, deve tüyü rengindeki pardösüsünün iç tarafına asılı duran nısfiyeyi torbasından çıkardı. Birkaç kere parmaklarını gerip perdeler üzerinde oynattıktan sonra çalmaya başladı.

Macide bütün dikkatini ona vermişti. İlk çıkardığı sesten itibaren gözlerini kapayan eski şeyh, etrafının hiç farkında olmadan, büsbütün başka bir dünyaya çekilerek çalıyordu. Gözlerini açıp bir bakınsa, şimdi içinde bulunduğu muhitle nasıl her türlü alakasının kesilmiş olduğunu derhal görürdü. Biraz evvel kendisini zorla sahneye itenler de dahil olduğu halde, kimsenin ona kulak verdiği yoktu. Bir kısmı canı sıkılmış bir tavırla oturduğu yerde kıpırdanıyor ve iskemleyi gıcırdatıyordu, bir kısmı da eski usul üzere civarındakilerle konuşup şakalaşıyordu. Macide ihtiyarın çaldıklarını tam manasıyla anlayamadığı halde, onu dinlemekten garip bir zevk duyuyor, pek alışık olmadığı bu sesler kulağına hiç de fena gelmiyordu. Yalnız, biraz evvelki müzik maskaralığından sonra ve böyle bir dinleyici kütlesi karşısında onun ak sakallarını kımıldatarak ve buruşuk dudaklarını nısfiyenin siyah başpâresinde titreterek kendini unutması acınacak bir manzara idi. Bu adam, kim olursa olsun, ister bir kıymeti bulunsun ister bulunmasın, yaptığı işi, kendini vererek ve ciddi olarak yapıyordu. Hiçbir işi ciddiye almayan ve her şeyi sadece gösteriş olarak yapan bir kalabalığın ortasında bütün mevcudiyetiyle hazin bir tezattı. Macide Ömer'i dürterek:

“Bu adama yazık!” dedi. “Zavallıyı ortaya çıkarıp yormaya ve eğlence etmeye ne hakları var?”

Ömer: “Doğru, haklısın!” dedi ve hemen arkasını döndü.

Macide kocasının bu haline canı sıkılarak biraz eğildi ve Ömer'in yanındaki kızla pek hararetli bir fısıltıya dalmış bulunduğunu gördü. Bir müddetten beri devam ettiği halde ona garip görünmeyen bu ahbaplık bu sefer onu düşündürdü: “Haydi, kalkalım, daha fazla oturamayacağım!”

diyecekti. Buna vakit kalmadan nısfiye çalan adam taksimini bitirdi. Eliyle alnının terini silerek ve etrafındakilerin biraz da alayla karışık olan tebriklerini ciddiye alarak yerine geçti oturdu.

Cemiyet reisinin bir teşekküründen sonra müsamere bitti.$kitap$, 658) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 25, $kitap$26. Bölüm$kitap$, $kitap$Macide artık eve döneceğiz diye seviniyor, bir taraftan da, Ömer'in arkadaşları ve muhiti hakkında edindiği ve günden güne kuvvetlenen kanaatlerin tesiriyle, içinde hafif fakat devamlı bir üzüntü hissediyordu. Oturduğu yerden kalkmış bahçeye çıkmıştı. Ömer'in gelmesini bekliyor ve:

“O yanındaki kız herhalde eski arkadaşlarından olacak... Bana takdim bile etmedi. Münasebetsizlik... Belki de unutmuştur... Ne acayip çocuk!” diye söyleniyordu. Bu sırada Ömer diğer arkadaşlarıyla beraber konağın camekânlı kapısında göründü. Birkaç ayak merdiveni inerek Macide'nin yanına geldi:

“Bu vakitten sonra tramvay bulamayız... Yayan gideceğiz... Zaten arkadaşların birçoğu da o tarafa doğru geliyorlar. Biraz hava alırız...” dedi.

Macide içerde gördüğü kızın da beraber olduğunu fark edince sordu:

“Bunlar da bizim taraflarda mı oturuyorlar?”

* * *

“Hayır... Bilmem... Herhalde şöyle bir gezinti yapacaklar

Macide kocasına dikkatle baktı ve bir şey söylemedi. Ömer kabahatli olan bir insan haliyle:

“Kusura bakma, karıcığım... İçerde biraz seni ihmal ettim... Eski arkadaşlar... Aylardan beri görüşmedik... Ömrümün dört beş senesi hep bu muhitte geçti... Derslerden, hocalardan bahsettik. Ne bileyim... Şundan bundan konuştuk... İsmi ümit'tir... Sana hiç bahsettim mi? Bir zamanlar bizim Profesör Hikmet talip olmuştu.”

Macide:

“Bilmiyorum!” dedi. Ömer'in bu kadar izahat vermesine lüzum olmadığını hissediyordu. Belki de bu izahatın doğruluğundan şüphe ediyor veya doğru olmasını istemiyordu. Ömer'in içinde eski günlerin, eski hatıraların tekrar canlanması herhalde tehlikeli bir şeydi. O zaman şimdiki hayatlarını tekrar sıkıcı bulmaya başlayabilirdi. Kendi kendine:

“Şimdi de sıkıcı bulmadığı ne malum?” dedi.

Ömer'in yavaşça yanından uzaklaştığını, geriden bir grup halinde gelen arkadaşlarının arasına sokulduğunu fark etti. Beyazıt'a doğru yürüyorlardı. Vakit pek ilerlememişti. Ancak gece yarısı olabilirdi. Fakat rutubetli ve yapışkan bir hava sokakları doldurmaya başlamıştı.

Macide biraz geri kaldı ve ağır ağır yürüyen grubun arkasına geçti. Ömer, karısının bu hareketini fark etmedi; ümit dediği kızla yan yana gidiyor ve kendisine mahsus hararetli tavırlarıyla, saçları gene gözlüklerinin üzerine dökülerek, bir şeyler anlatıyordu. Macide arkada tek başına gelen bir kişi daha bulunduğunu gördü ve bunun Bedri olduğunu derhal anladı. Hiçbir şey söylemeden birbirlerine yaklaştılar ve yürümeye başladılar. Öndekilerle aralarında, altı yedi adım bir mesafe vardı. Macide müsamere başladıktan sonra Bedri'yi görmediğini hatırladı:

“Siz hep orada mıydınız?” diye sordu.

“Evet... Hep oradaydım. Yalnız biraz arkada duruyordum. Sonra o piyes başlayınca dayanamadım, odalardan birine girdim. Nısfiye sesini işitince tekrar başımı çıkarıp baktım. Zavallı şeyh efendinin halini görünce tekrar odaya çekildim. Ben böyle yerlere gelmekten pek hoşlanmam. Yalnız Profesör Hikmet sizin de geleceğinizi söylemişti...” Sonra, bildiği bir şey varmış da, artık saklamayacakmış gibi bir tavır aldı ve sordu:

“Niçin bunlarla beraber gidiyorsunuz? Niçin ayrılmadınız?” Macide omuzlarını silkerek:

“Ne bileyim! Ömer öyle istedi... Hep beraber karşıya geçecekmişiz!” dedi.

Bedri tereddüt içindeydi. “Profesör Hikmet'in bazı sözleri bende bu akşam iyi niyetleri olmadığı şüphesini uyandırdı. Acaba beraber gitsem mi?” diye düşündü, sonra, farkında olmadan mırıldandı:

“Benim karışmaya ne hakkım var? Kocası yanında!” Macide hemen sordu:

“Ne dediniz?”

Bedri kendini toparladı: “Hiç, düşünüyordum. Ben burada ayrılayım. Allahaısmarladık!” dedi.

Genç kızın elini sıkarken tekrar durakladı. Hâlâ karar veremiyordu. Gitmek ve Macide'yi bu adamlarla yalnız bırakmak, nedense ona bir vazifeden kaçmak gibi geliyor fakat bir taraftan da kimsenin kendisine böyle bir vazife vermemiş olduğunu düşünüyordu. Nihayet hiç değilse bir şey söylemiş olmak için:

“Ömer'e dikkat edin, o sizi değil, siz onu korumalısınız!..” dedi. Sonra, acele acele ve gayet yavaş bir sesle ilave etti: “Bana ne zaman ihtiyacınız olursa yardıma hazırım... Unutmayın!..” Ve öndekilere veda etmeden ayrıldı, yan sokaklardan birine saptı.

Macide bir müddet düşüncelerini derleyemeyerek dalgın dalgın yürüdü, evvela Bedri'nin sözleri aklına geldi. Onun kendi kendine söylenirken “Kocası yanında!” dediğini duymuştu. Ömer'i korumak ne demekti? Bedri'ye ne ihtiyacı olacaktı? Sonra Bedri'nin evinin buralarda olmadığı, onun da kendileri gibi Beyoğlu'nda, Cihangir taraflarında oturduğu aklına geldi... “Neden beraber gelmedi de hemen ayrıldı? Hep aynı yoldan gidecek değil miyiz?” dedi. Öndekilerle arası yirmi beş, otuz adım kadar açılmıştı. Sokağın alacakaranlığına gömülerek Mercan yokuşundan aşağı yuvarlanan kalabalıktan kahkahalar yükseliyordu. Macide düşündü: “Ömer benimle olduğunu unuttu bile... Artık onun böyle huylarına kızmıyorum... Alıştım. Hiçbir fena niyeti olmadan, sahiden unutuyor... Şu veznedar meselesini bile ne çabuk unuttu. Ben zavallı adamı merak edip: “Ne oldu?” diye sormak istedim derhal lafımı kesti... O günkü halinden sonra Nihatlarla yüz yüze bakmaz sanıyordum... İkinci gününden ahbaplığa başladılar. Pek hoşlandığı için filan değil... Yapamıyor işte... Hiçbir şey yapmaya karar veremiyor... İnsan bir karar vermekten bu kadar korkar mı?.. Belki! Neden böyle düşünüyorum? Ben de bazı kararlar vermekten korkmuyor muyum?”

Bu sırada yanında birinin belirdiğini hissetti. İrkilerek sol tarafına baktı. Profesör Hikmet, öndeki gruptan ayrılmış, duvarların karanlığına sinmiş ve görülmeden geride kalmıştı.

“Niçin yalnız yürüyorsunuz? Bedri bey neden böyle çabucak ayrıldı?” dedi.

Macide'nin kafasından:

“Demek benim arkada bir müddet Bedri ile yürüdüğümü görmüş!” düşüncesi geçti ve ancak ondan sonra Profesör'ün sualinde gizli ve manalı bir taraf, “Ben bazı şeyler biliyorum!” demek isteyen bir tehdit edası bulunduğunu fark etti. Dişlerinin arasından: “Köpek!” diye mırıldandı ve yanındakinin sualini cevapsız bıraktı.

Ömer'e hiç kızmak istemediği halde, yavaş yavaş içinde bir can sıkıntısı belirmeye başlamıştı. Profesör Hikmet Macide'nin soğuk halini görünce derhal ciddi meselelere, etrafındakilerde büyük bir hürmet ve hayranlık uyandırdığını zannettiği ilmi mevzulara dönmüştü. Ara sıra arkadaşlık duygusunun asaletinden, faziletinden, muhtaçlara yardımın verdiği ruhi rahatlıktan da bahsediyor ve kemik saplı bastonunu hızla kaldırımlara vurarak hükümlerini kuvvetlendiriyordu.

Bu sırada Köprü'ye gelmişlerdi. Öndeki grubun durakladığı, o civardaki otomobillerden birkaçının motorlarını harekete getirerek onlara yaklaştığı ve birtakım insanları alıp gittiği görüldü.

Macide adımlarını hızlandırdı. Yaklaştıkça orada bir otomobilin yanında iki kişiden başka kimse bulunmadığını fark etti. İçinde ani bir telaş başladı. Fakat yanındakine hiçbir şey belli etmek istemediği için sesini çıkarmıyordu. Daha on adım öteden muharrir Hüseyin beyin sesi geldi:

“Haydi, çabuk, Profesörcüğüm!” Ve sonra, gelenleri iyice seçince:

“O!.. Demek hanımefendi de bizim arabaya kaldı. Ömer bey öndekilerden birinde... Şimdi yetişiriz!” dedi.

Macide'nin başı ağrımaya başlamıştı. Yahut öyle zannediyordu. Söyleyecek bir kelime bulamadı. Unutulmuş, bırakılmış bir kadın muamelesi görmek ona ağır gelecekti. Bir hadde kadar her şeyi tabii telakki etmeye karar verdi ve sadece sordu:

“Nereye gidiliyor?”

Hüseyin bey, müsamereden beri yanından ayırmadığı gözlüklü genç kızı otomobile iterek:

“Öyle ya, siz arkadaydınız... Bendeniz arkadaşları şöyle biraz eğlenelim diye davet ettim. Beyoğlu'nda çalgı olan bir yere gideceğiz... Beş on dakika oturur, dans edenleri seyrederiz... Ömer bey muvafakat ettiler, artık siz oyunbozanlık etmezsiniz!..”

Macide'yi ve Profesör Hikmet'i arabaya koyduktan sonra, kendisi büyük bir tevazuyla şoförün yanma oturdu.

Macide sağ tarafındaki gözlüklü kızdan ortalığa yayılan esans kolcusu ile Profesör Hikmet'in kemikli dizi arasında sıkışmıştı. Başındaki ağrı, hakikatte mevcut olsun veya olmasın, herhangi bir şey düşünmesine imkân vermiyordu. Muharrir Hüseyin bey sol kolunu oturduğu yerin arkasına dayamış ve kendisine doğru uzanan gözlüklü ile muhabbete dalmıştı. Profesör Hikmet: “Siz hiç böyle yerlere gittiniz mi? Pek kibar yerdir. İnsan ara sıra Zihni meşguliyetlerden ayrılıp buralarda dinlenmelidir. Buraları bilmedikten sonra İstanbul'da yaşıyorum denilmez!” gibi sözlerle kulağının dibinde vırıldanıp duruyordu.

Otomobil durunca hepsi aşağı indiler. Macide ortalıkta kimseler görmedi. Karşılarında elektrikli ilanlarla süslü bir bar vardı. Aklından:

“Ben girmeyeceğim!” demek geçti.

Fakat düşündü: Ömer'i dışarı çağırtmak, onunla münakaşa etmek, eve gidinceye kadar bu münakaşayı devam ettirmek. Sonra günlerce... Hem ya Ömer dayatır ve gelmezse?.. Böyle yapması da pek muhtemeldi ve o zaman da bu adamların arasında ne kadar zavallı vaziyete düşebilirdi. Bu son ihtimal tereddüdünü kırdı. “Biraz oturduktan sonra Ömer'i alır çıkarım. Bir kere de görmüş olurum!” dedi. Asıl kızdığı şey, böyle bir yere girmek değil, Ömer tarafından sokakta, başkalarının eline bırakılıvermekti.

İçerde, daha evvel gelen arkadaşları tarafından birkaç masanın kapatıldığını gördüler. Ömer Macide'yi fark edince şaşalar gibi oldu. Pek yan yana oturduğu ümit'i bırakarak ayağa kalktı ve karısını karşıladı.

“Macide... Kusura bakma... Beni otomobillerden birine tıktılar ve senin için, diğer bir arabayla gelir, dediler... Gel... Otur yanıma!” dedi.

Macide onun gelir gelmez bir şeyler içmiş olduğunu anladı. Birdenbire içinde müthiş bir yorgunluk ve hareketsizlik hissetti. Bu akşam hiçbir şey

yapmaya, hiçbir şey söylemeye muktedir olamayacağını gördü. Her şeyi lüzumsuz ve manasız saymaya başlamıştı. Bu histen biraz korktu. Aynı şeyleri bir kere daha, başka bir yerde duyduğunu zannediyordu. Nerede? Bunu bir türlü hatırlayamıyor, fakat birtakım fena hadiselerle alakası bulunan bir duygu olduğunu seziyordu. Ruhu, sahili hızla ittikten sonra denize doğru hoplaya hoplaya açılan bir sandal gibi, bütün etrafındakilerden ve bilhassa Ömer'den uzaklaşıyordu. Yalnız bu uzaklaşma gitgide yavaşlayacağı yerde, hızlanıyor, akıntıya kapılmış gibi başını alıp gidiyordu. Geride bıraktığı her şey süratle sisleniyor ve derhal unutuluveriyordu. Ömer'in, yüzünde sarhoş ürpermeler dolaşarak, ümit'e eğilmesini ve ona bir şeyler söyleyip gülmesini bir yabancıya ait şeylermiş gibi sükünet ve dikkatle seyretmeye başladı.

Yüzünden zeki olduğu anlaşılan genç kız, Ömer'i merakla dinler görünüyor ve ara sıra göz ucuyla Macide'yi süzüyordu. Bu kaçamak bakışlarda biraz da gurur bulunduğu Macide'nin gözünden kaçmadı. Kocasının, kendi yanında bir başkasına bu kadar musallat olması, o başkası için herhalde hoş bir şeydi. Macide onların pek yavaş olmayan konuşmalarına kulak vermek istedi, fakat söylenen sözleri anlamadı. Ömer birtakım garip teşbihler, dolambaçlı cümlelerle genç kızı bir şeye inandırmaya çalışıyor, öteki ise, aynı neviden cevaplarla bir şeyi kabulden kaçıyordu.

Macide, Profesör Hikmet'in kendisine uzattığı bir bardağı, acılığına rağmen, gözlerini yumarak bir defada içti. Genzi ve yemek borusu tutuşur gibi oldu. Biraz sonra midesinden başına doğru hafif ve tatlı bir duman yükselmeye başladı. Dudaklarının kenarında kendisiyle alakası olmayan bir tebessüm bulunduğunu pekâlâ fark ediyor, fakat bunu oradan uzaklaştırmaya muktedir olamıyordu.

Gözlerini etrafında gezdirince hayret etti: Uzaktaki masalarda iyi giyinmiş yaşlı kimseler oturuyordu. Yanlarında yan çıplak kadınlar vardı. Kocasının yüzüne baktı ve Ömer karısına dönerek:

“Bunlar bar artistleri... Birazdan numara yapacaklar!” dedi. Bu sırada muharrir İsmet Şerif yerinden kalkarak o masalardan birine doğru gitti. Ömer sırıtarak:

“Bak yüzsüze!!” dedi. “Heriflere dalkavukluk edecek... Bir mecburiyeti de yok ya, huy işte!..”

Hakikaten büyük muharrir yerlere kadar eğildikten sonra mühim zatların yanındaki bir iskemleye, oturacak kısmının ancak dörtte biriyle, ilişmişti. Macide onun, karşısındaki bar kızlarına bile lüzumundan fazla itibar ettiğini ve bunun kızlardan ziyade diğerlerinin hesabına kaydedilmesi lazım geldiğini görüyordu. Bu muharririn Hüseyin beye karşı aldığı tavır da biraz acayipti. Arkasından daima aptal bulduğu, yazıları ile alay ettiği bu adama adeta yaltaklanıyordu. Ateşli yazılarında insanların bütün zaaflarına şiddetle hücum eden ve Nihat'ın yamakları tarafından en yüksek ve kahraman muharrir olarak göklere çıkarılan bu adamın iki kadeh rakı veya muhtemel bir lütuf için böyle yerlere kapanması aklın alacağı şey değildi. Herhalde ortada başka ve yalnız kendisine malum sebepler de vardı. Fakat ne de olsa insanın içinde hafif bir tiksinme ve herhangi kuvvetli bir sebebin dahi bu kadar köpekleşmeyi mazur gösteremeyeceği yolunda bir düşünce, daima mevcut kalıyordu.

Şair emin Kâmil de başka masalarda başka ahbaplar bulmuş ve onların yanına gitmişti. Macide içtiği üçüncü bardağın tesiriyle biraz daha gevşemiş ve dudaklarındaki tebessüm şakaklarına kadar yayılmıştı. Kendisi de dahil olduğu halde her şeye yabancı gözlerle bakıyor ve kendisi de dahil olduğu halde her şeyi bir parça gülünç buluyordu. O zamana kadar hiç görülmeyen neşeli ve kıpkırmızı bir yüz ve yüksek bir sesle Profesör Hikmet'e sordu:

“Bu genç şairin gittiği masada oturanlar kim?”

Adamakıllı sarhoş olmaya başlayan Profesör, kirpiksiz gözlerini büzerek baktı:

“Ha... Bizim ahbaplar... İlan şirketi umum müdürü Hayrullah beyin oğulları. Müthiş zengindirler. Ömürleri buralarda geçer.”

Biraz sonra o masadan doğru kahkahalar yükselmeye başladı. Şair emin Kâmil viski bardağını havaya kaldırırken bir şeyler söylüyor, bütün masa, kızlarla beraber, katıla katıla gülüyordu. Profesör Hikmet:

“İçtiği zaman çok hoşsohbet olur... Onun için böyle meclislerde pek sevilir ve aranır. O da bedavadan sarhoş olur ve eğlenir...”

Hüseyin bey buraya yanında getirdiği iki ahbabının kendi masalarını bırakıp başkalarına yardakçılığa gitmelerine içerlemişti. Bir eliyle gözlüklü kızı kucaklamış, öteki elini emin Kâmil'in yalnız bırakıp gittiği diğer bir kızın omzuna dayamıştı. Profesör Hikmet'e döndü:

“Serserileri burada bırakıp gideceğim... Paralarını da vermeyeceğim! İnsan arkadaş diye yanında getiriyor, iki laf etmeden gidip başkalarının pabuçlarını yalıyorlar!”

Profesör Hikmet oturduğu yerde hafif bir bel kırarak:

“Hakkınız var beyefendi!” dedi. “Hemen kalkalım mı? Numaraları seyretmeyelim mi?”

Hüseyin bey cevap vermedi ve eliyle garsonu çağırdı.

Ömer'le ümit adamakıllı sarhoş olmuşlar ve el ele vermişlerdi. Macide bu manzaranın kendisini kızdırmadığını görünce: “Acaba çok sarhoş muyum?” diye söylendi. Biraz başı dönüyor, gözleri dumanlanıyordu. Buna rağmen aklı başındaydı. Ömer'e ve yanındakine tekrar ve dikkatle baktı. Kızın sarı saçları yüzüne dökülmüştü. Açık kahverengi gözleri ufalmış, oldukça güzel ve sivri çenesi terlemişti. Yayvan bir gülüşle ağzı açılınca biraz kirli fakat muntazam dişleri görünüyordu.

Macide içinden: “O da Ömer'in dudaklarına bakıyor!” dedi. Bir an onların öpüştüklerini tasavvur etti ve hiç heyecanlanmadı. Kafasından: “Ne halt ederlerse etsinler!” diye bir düşünce geçerken kendini topladı ve: “Acaba sarhoşluk insanın bütün hislerini öldürüyor mu?” dedi. Fakat birdenbire içi ezildi: “Ben içmeden evvel de böyleydim. Şimdi hatırlıyorum!” diyordu. “O zaman da Ömer'in halleri beni kızdırmıyordu. Ne üstüme vazife demeye başlamıştım. Bu hal bende bir kere daha olmuştu. Ne zaman?.. Bilmiyorum. Fakat çok korkunç bir şey... Emine teyzelerde böyle olmamış mıydım? Belki biraz başka şekilde... Fakat aynı hislerdi... Kendimi bırakmak ve ne olursa olsun karışmamak... Gönlümün onlarla hiçbir ilişiği kalmadığını gösteren bir his... Eyvah!.. Ömer de benim için onlar gibi mi oldu? İmkânı yok... Her şeye rağmen imkânı yok... Hep sarhoşluk... Çılgınlık... Yok... Yok... Aman yarabbi!.. Ben ne yaparım?”

Hüseyin bey hesabı görüp ayağa kalkmıştı. Profesör Hikmet'e döndü:

“Haydi çıkalım, onlara inat, gidip başka bir yerde eğleniriz. Sen hanımefendiyi al!” Bu sözle şair emin Kâmil'in terk ettiği kızı gösterdi. “Haydi Ömer bey... Gidiyoruz!”

Ömer ve ümit yerlerinden fırladılar. Ömer alışkanlıkla karısının koluna girdi. Üçü beraber en önde çıktılar. Macide kendini kaybedecek kadar şaşkındı. Dumanlı kafasında muntazam bir fikir silsilesi kurmak için uğraşıyor ve muvaffak olamıyordu.

Macide, kocası ve ümit hep beraber bir otomobile bindiler. Hüseyin bey de bu sefer gözlüklüsünü almış, şoförün yanına oturmuştu. Profesör Hikmet ile diğer hanım başka bir arabaya kaldılar. Tam hareket ettikleri sırada Hüseyin beyin boğuk sesi işitildi. Başını arkaya çevirmiş:

“Gördünüz mü namussuzu?” diyordu. “İsmet Şerif arkadan yetişti ve Profesör'ün arabasına atladı. Herif muhakkak içtiklerini de benim hesabıma yazdırmıştır!”$kitap$, 885) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 26, $kitap$27. Bölüm$kitap$, $kitap$İki otomobil, arka arkaya, oldukça büyük bir süratle Mecidiyeköy taraflarına gelmişti. Muharrir Hüseyin beyin yanında oturan gözlüklü kız, pek ciddi olmayan bir telaşla:

“Aman, tenha yerlere geldik. Nereye gidiyoruz?” dedi. Hüseyin bey bu sualin cevabını şoföre vermeyi daha muvafık buldu:

“Evladım, bizi Büyükdere'ye doğru götür... Kaza çıkarmamak şartıyla biraz daha sürebilirsin!”

Şoför aklı başında bir adama benziyordu. Başını bile çevirmeden işine devam etti. Projektörler iki taraftaki ağaçları testere gibi biçiyor ve arkaya doğru deviriyordu. Macide, gecenin serinliği içinde biraz açılır gibi olmuştu, şimdi süratin tesiriyle tekrar kafası buğulanıyor ve düşüncelerinin her bir parçası, projektörlerin doğradığı bu ağaçlara takılıp kalıyordu. Kendini tamamen hadiselerin eline bırakmaya karar verdi. İçinde nefsine karşı büyük bir emniyet vardı. “Ne olabilir? Ömer yanımda ya!” diyordu. Fakat içindeki bu cesaretin Ömer'in yakınlığından değil, kendi kendine vermiş bulunduğu birtakım kararlardan geldiğini hemen itiraf etti. Yalnız şu anda ne kadar gayret etse bu kararların neler olduğunu bulamıyor, belki de bulmak istemiyordu.

Bir müddet sonra otomobil dönemeçli bir yokuştan inmeye başladı. Karşıda, muharrir Hüseyin beyle gözlüklü kızın başlarının üstünde, karanlık fakat canlı bir deniz görünüyordu. Macide yanındaki pencereden dışarı bakınca olgun başaklı bir tarla gibi hışırdayan denizin sesini duyduğunu zannediyordu. Tek tük geçen vapurlarla rıhtımdaki fenerler ateşböcekleri gibi yeşilimtırak bir ışıkla parlıyordu. Macide kendini yapayalnız hissetti. Bu his, ona şimdi yabancı bir şey gibi geliyordu. Evvelce de uzun yalnızlık seneleri yaşamıştı, fakat o zaman bundan kurtulmak için çabalıyor ve bir şeyler, bir şeyler yapıyordu. Halbuki şimdi ruhunda en ufak bir kımıldama bile yoktu. Yalnızlık hissi asabına tatlı bir rahatlık veriyor ve kafası, uzun

zaman koşup yorulduktan sonra güneşin altına ve sarı otlara yatan bir çocuk vücudu gibi ince sızılarla karışık bir uyuşukluğa gömülüyordu.

Otomobil durunca birdenbire şaşırdı ve nerede olduğunu bir müddet hatırlayamadı. Ömer onu kolundan tutmuş indirmeye çalışıyordu. Dışarı doğru bir adım atınca arkadan gelen arabanın ışıklarından gözleri kamaştı. Omzunu karosere dayayarak durdu.

Hüseyin bey şoförlere beklemelerini söylemiş, önünde bulundukları camekânlı bir kapıyı çalmaya başlamıştı. Burası müşterilerini savmış bir gazinoya benziyordu. Beyaz don ve gömlek içinde yalınayak ve uyku sersemi bir adam suratını asıp küfre hazırlanarak ve camdan dışarı bakmaya bile lüzum görmeden kapıyı açtı, fakat muharrir Hüseyin beyle karşılaşınca tavrını değiştirip “Buyurun beyim!” diye itibar etti.

Hep beraber içeri girdiler. Hüseyin bey de dahil olduğu halde herkeste bir yorgunluk ve isteksizlik vardı. Gecenin ve rutubetli havanın ağırlığı sinirleri yatıştırmışa benziyordu. Sanki eğlenmek için değil, bir kere başlamışken bitirilsin diye devam ediyorlardı. Kızlara da bir halsizlik ve perişanlık gelmişti. Yüzleri buruşmuş, muvakkat'l: tazelikleri geçmişti. Münevver hanımlara yakışır bir şekilde boyasız oldukları için daha ziyade hovarda delikanlılara benziyorlardı.

Garson don ve gömleğinin üstüne nedense beyaz bir önlük geçirdi ve karanlık gazinonun uzak bir köşesindeki elektrik lambasını yakarak misafirleri oraya davet etti. Sonra büfeye giderek birkaç şişe rakı ile biraz peynir, ekmek, iki kutu sardalya getirdi.

İsmet Şerif, büyük bir sessizlik içinde bekleşen arkadaşlarına biraz neşe vermek için nükteli sözler söylemeye kalktı. Emin Kâmil”den kalan kızdan başka gülen olmadı. Ömer, ümit hanımla vırıl vırıl konuşmakta, muharrir Hüseyin bey gözlüklü kıza bir şeyler anlatmakta devam ediyorlardı. Profesör Hikmet bile düşünceli bir hal almıştı. Zaten çok kere böyle oluyordu. Birçok büyük niyetlerle ve birçok tertibat alarak gezintiler, eğlenceler yapar, fakat birkaç kadeh içtikten sonra garip bir hüzün ve ümitsizlik içinde kıvranır dururdu. Sanki kendi mahiyetini anlamak için içkinin yardımına muhtaçtı ve ayıkken her şeye muktedir olduğunu zanneden kafası alkolün tesiriyle

büyüklük hülyalarından, olmayacak emellerden kurtuluyor, hakiki ve acı hayata dönüyordu.

Hissizleşmeye başlayan ağızlarına arka arkaya rakı döküyorlardı. Macide önüne uzatılan her kadehi içiyor, fakat bu sefer keyifle değil, birisini azarlarmış gibi acı bir mana ile gülümsüyordu.

Bir aralık yerinden kalkarak etrafına bakındı. Garson biraz ötede oturmakta olduğu iskemleden sıçrayarak tuvaleti gösterdi. Macide kapıyı açar açmaz keskin bir idrar kokusuyla karşılaştı. Her taraf, hatta duvarlar bile sapsarıydı. Soldaki iki musluk, üzerlerinde de birer kirli ayna ve sağda iki küçük kapı vardı. Bunlardan birini itti. Burası daha fena kokuyordu. Tekrar dışarı çıkıp musluğun başına geçince gözü aynaya ilişti. Evvela hayret etti; yüzünde hiçbir değişiklik yoktu. Kafasından: “Niçin bambaşka bir çehre göreceğimi sanıyordum?” suali geçti, cevap bulamadı. Musluklar fevkalade kirliydi. Küçük bir sabun parçasına dokunmaktan tiksinerek elini sadece su ile yıkadı. İki musluğun arasına asılmış duran bir havlu, ıslak ve yapışkan manzarasıyla Macide'nin büsbütün gönlünü bulandırıyordu. Fakat buranın keskin kokusu biraz açılmasına yardım etmişti. Tam bu sırada kapı itildi. Macide genç kızlardan birinin girmesini beklerken kısa boyu ve eğri kafasıyla muharrir İsmet Şerif göründü. Macide'yi orada bulmaktan hayrete düşüyormuş gibi:

“O!.. Hanımefendi, affedersiniz!..” dedi.

Macide cevap vermeden çıkmak istedi. İsmet Şerif onun yolunu keserek: “Çok müteessir oldum Macide hanım!” dedi.

Genç kadın düşünmeden soruverdi:

“Neden?”

“Ömer'in yaptığı edepsizlikten... Çok canım sıkıldı doğrusu... Sizin gibi bir insana karşı...”

Macide içinden:

“Aman yarabbi, ne kadar bayağı ve aptalca yollardan gidiyor!” dedi. “Galiba benim buraya girdiğimi gördü... Öyle ya... Profesör Hikmet, emin

Kâmil'in kızını kendine alarak bunu açıkta bıraktı. Ömer de beni ihmal ediyor. İkimiz de münhal*“8! sayılırız.”

Gözlerini hafifçe büzerek bunları düşünürken İsmet Şerif daha çok sokulmuştu:

“Ben bir muharrir, insan ruhlarını yakından görmeye alışmış bir adam sıfatıyla bu akşam burada bir izzetinefis faciası oynandığını gördüm ve hemen sizin kadar işkence çektim!” diyor ve her cümlede bir miktar daha yaklaşıyordu.

Macide tekrar düşündü:

“Bir izzetinefis faciası? Erkekler bazan ne kadar basit oluyorlar... Zannediyorlar ki, bir erkeğe karşı hiddet, hatta nefret duymaya başlayan bir kadın, hemen başka erkekler bulup boyunlarına sarılmak ister... Bu herif herhalde bu usulün para edeceğini sanıyor. Kendisiyle beş cümle bile konuşmadığı bir insana musallat olup, onunla alakadar olduğunu gösterecek lakırdılar söylüyor... Acaba bütün erkekler bizi bu kadar aptal mı zannederler? Ömer başkasıyla eğleniyor, ben de ona içerledim diye beni apteshane aralığına sıkıştınveriyor ve kim bilir kafasından neler geçiriyor...”

İçinde bulunduğu vaziyeti böyle inceden inceye düşünürken hareketsiz kalmak suretiyle karşısındakine cesaret verdiğini fark etmiyordu. Halbuki İsmet Şerif'in nüfuzlu gözleri genç kadının bekleyişini ve tereddüdünü, sonu müsaadeye varacak bir iç mücadelesi şeklinde kabul etmekteydi. Böyle bir kadının hiç nazlanmadan ve düşünmeden boynuna sarılmasını bekleyecek değildi ya...

Ellerini hareket ettirirken birkaç kere Macide'nin parmaklarına dokunmuş ve bu temastan içinde birtakım tellerin gerilip kopacak hale geldiğini hissetmişti. Kafasında basit fakat gayet sarih': arzular kaynaşıyordu.

İki eliyle Macide'yi omuzlarından yakaladı. Genç kadın bir adım geri çekildi ve sırtı duvara dokundu. Onun bu küçük hareketi üzerine, kim bilir nasıl bir alışkanlıkla, çabucak ellerini çeken ve bir tokattan korunuyormuş gibi bir vaziyet alan İsmet Şerif, karşısındakinin tekrar ve sükünetle kendisine baktığını görünce cesaretlendi ve sokuldu. Elleri Macide'nin

omuzlarında ve yüzü yüzünden bir karış uzaktaydı. Gözlerinde istek, tehdit, yalvarış, her şey vardı. Macide, en küçük bir harekete bile muktedir olamayarak sırtını duvara dayamış, burnunun dibindeki bu çehreye dikkat ve hayretle bakıyordu. Gördüğü şey hakikaten korkunçtu.

Dik durmaya çalışan eğri bir baş üzerinde, yandan ayrılmış, seyrek ve kır saçlar vardı. Yirmi beş mumluk lambanın altında parlayan bu saçların dibinde, bir yara izi pembeliğinde kirli bir deri görünüyordu. Aynı derinin devamı gibi duran alın kısmında boydan boya uzanan buruşuklukların arasını kabarık ve yağlı etler dolduruyordu. Bal rengindeki gözleri dayak yemiş bir kedininkiler gibi ağır ağır kımıldıyor ve gayet açık, gayet hayvanca bir ifade ile bir şeyler istiyordu. Burnunun uç tarafındaki mesameler büyümüş ve bunlardan ince yağlar sızmıştı. Bu uzun ve küt burun, gözlerindekine pek benzeyen hayvanca hareketlerle sanki uzanıp kısalıyordu. Bütün yüzü, çıkmaya başlayan sakallarının dibine kadar, haşlanmış gibi kırmızı ve pırıl pırıl yağlı idi. Bu yağlar dudaklarının kenarında meze bakiyeleriyle': karışarak, daha iğrenç bir hal alıyordu. Üst dudağı titreye titreye burnuna doğru çekildikçe sarı ve uzun bir sıra diş ve dişetlerine yapışık birkaç maydanoz yaprağı görünüyor ve genç kızın yüzüne, rakı ile kutu sardalyasının ve mide usaresinin'2" karışmasından hasıl olan feci bir koku vuruyordu.

Macide herhangi bir şey yapacağı yerde, duvara yaslanıp bu suratı seyretmekten kendini alamıyor ve birbirini kovalayan düşüncelere dalıyordu:

Bu adam ve ötekiler, hepsi birden, beş altı saat içinde nasıl kendilerini buluvermişlerdi! Müsamereden evvel birbirinden yüksek mevzularda konuşan, fikir âleminden yere inmek istemeyen, adi arzular ve ihtiraslara karşı numunelik bir istihfaf* besleyen büyük üstatlar, derece derece alçalarak aç bir hayvan haline gelmişler ve işte böyle karşısına, burnunun bir karış ilerisine kadar sokulmuşlardı. Macide bir insanı insan yapan şeylerden en küçük bir zerresinin bile, şu anda önünde dikilen bu herifte mevcut olmadığını görüyor ve asıl garibi, buna hayret etmiyordu. Halbuki şimdiye kadar, insan kafasına doldurulan ve orada eriyen şeylerin ruhumuza ve en küçük hüceyrelerimize kadar gireceğini, bizi böyle hayvan olmaktan

kurtarıp daha başka, daha temiz bir şeyler yapacağını sanmıştı. Hâlâ böyle olması icap edeceği kanaatindeydi ve kendi kendine;

“Bunlar zaten başka bir şey değillermiş... Bütün sözleri, bütün okudukları, bütün yazdıkları, bütün düşündükleri yalanmış!.. Fakat herkesin böyle olması icap etmez ya... Öyle insanlar olabilir ki, hayatta onları bir an bile bu vaziyette görmek mümkün değildir!..” dedi.

Bunu söylerken birisini kastettiğini seziyor, fakat kim olduğunu kendine bile itiraf etmek istemiyordu.

Macide'nin sükünetinden cesaret alan muharrir elleriyle genç kadının başını yakalamak istedi, fakat hiç beklemediği halde göğsünden şiddetle itildiğini hissetti. Sendeledi, sağdaki kapılardan birine tutundu ve hiç acele etmeden dışarı çıkan kadının arkasından bakakaldı.

Macide gelip yerine oturduğu zaman Hüseyin beyle Ömer'den maada herkesin kendilerini kaybedecek kadar sarhoş olduklarını gördü.

Yanına oturduğu Profesör Hikmet, emin Kâmil'den kalan kızın başını masaya dayamış, kendisi de iskemlesine yaslanmış, geğirip duruyordu. Macide'yi görünce gülümsedi. Elini genç kadının boynuna atmaya kalktı. Muvaffak olamayınca mırıldanmaya başladı:

“Ne olur sanki, hanım kızım... Sen bizim hemşiremiz sayılırsın!..” diye bir şeyler söylüyor ve korkunç tımaklı elleriyle Macide'nin oturduğu iskemleye tutunuyordu. Bu sırada genç kadının gözleri kocasınınkilerle karşılaştı. Bir müddet bakıştılar. Ömer karısının bakışlarından bir sual manası çıkardı. “Nedir bu hal Ömer? Bu herife neden ağzının payını vermek istemiyorsun?” demek istediğini zannetti ve ona doğru eğilerek, hayret verecek kadar ayık ve düzgün bir sesle yavaşça:

“Ne yapalım karıcığım!” dedi. “Halini görüyorsun... Kendinde değil... Aynı zamanda hocamdır... Değil ya... Öyle sayılır... Sonra... Nasıl söyleyeyim...” Sesini daha alçaltarak ilave etti: “Benim huyumu bilirsin... Kendisine on on iki lira borcum var... Nasıl tersleyim?”

Macide bu sözleri duyunca ürperir gibi oldu. Şu anda karşısında bütün hüviyetiyle Ömer vardı: Aylardan beri tanıdığı, sevdiği, beğenmediği ve artık kendinden uzak, çok uzak bulduğu Ömer... Onu gayet iyi anlıyordu.

Karısının yanında başka bir kızı kucağına yatıran, sonra birdenbire, beş on kuruş borcunu düşünerek, söz söylemekten utanan... Karısını yollarda unutan, fakat aynı kadını, canını verecek kadar çok seven... Şu anda ismini duyduğu zaman nefret ve tiksinmeden bayılacak hale geldiği bir adamla ertesi gün, sırf yüzü tutmadığı için kol kola gezen... Hislerini belli etmemek için, şakaya, ciddi olmayan hücumlara kaçarken hakiki hislerini unutuveren Ömer, çırılçıplak önündeydi. Onu hiç bu kadar yakından görmemişti. Kocasını anlıyor, hâlâ seviyor, fakat akşamdan beri hissettiği uzaklığı, içi sızlayarak, muhafaza ediyordu. Demek ki böyle bir anda: her şeyin bitmesi lazım geldiği, artık bu şekilde devam edemeyeceği hakkında kati kararını verdiği anda, Ömer'i böyle apaçık ve böyle yakından görmek mukadderdi...$kitap$, 699) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 27, $kitap$28. Bölüm$kitap$, $kitap$Ertesi günü gözlerini açtığı zaman kendini yatakta yalnız buldu. Ömer onu uyandırmadan kalkmış giyinip gitmişti. Vakit öğleye yaklaşıyordu. Açık pencereden içeri müthiş bir sıcak sokuluyor ve boynunu, gözlerinin altını terletiyordu. Aşağı atladı, ayağına terliklerini geçirdi ve musluğa giderek yüzüne soğuk su çarptı.

Vücudunda hiçbir ağırlık, yorgunluk, kafasında hiçbir uğultu yoktu. Dün akşamki hadiselerden sonra bu kadar canlı ve taze uyanacağını tahmin etmiyordu. Şimdi her şeyi gayet güzel hatırlıyor ve sinirlenmeden, gülmeden düşünüyordu. Ömer'le ikisi, diğerlerini meyhanede bırakarak, dışarı sıvışmışlar, bir müddet deniz kenarında yürümüşlerdi. Ortalık aydınlanmak üzereydi. Dümdüz uzanan ve toprak bir kaptaki cıva kadar ağır, koyu ve parlak görünen denizden tuzlu ve keskin bir yosun kokusu yayılıyordu. Bozuk rıhtımda sürçe sürçe ve bir şey konuşmadan bir hayli ilerlemişlerdi. Macide, Ömer'in böyle anlarda söze başlayıp uzun uzun anlatmasına alıştığı için her an bekliyor, fakat bu sefer bu bekleyişte biraz da isteksizlik karışık olduğunu kendinden saklamıyordu. Kocası konuşmaya başlarsa belki birçok şeyleri izah etmeye ve Macide'nin kafasındaki kanaatleri değiştirmeye çalışacak ve belki de bunda muvaffak olacaktı. Fakat Macide, artık ne olursa olsun, ta içindeki bir yerde değişmez bir karar verildiğini ve her hal çaresinin bu kararı bir müddet daha geri bırakmaktan başka bir şey yapamayacağını seziyordu.

Ömer hiç ağzını açmadı. Yalnız Macide'nin ayağı bir taşa çarpıp sendeleyince onu kolundan yakaladı ve genç kadın, yaralı bir yerine dokunulmuş gibi irkildi: Ömer onu hep bu kolundan, hep aynı yerden ve hep bu şekilde yakalardı. Sonra bu hadiseyi, eski zamanlara ait tatlı bir hatırayı anar gibi düşünmek ona garip geldi... İşte kocası, aynı adam yanındaydı ve kolunu eskisi kadar sıkı tutuyordu. Bu adamın kendisini eskisinden daha az, yahut daha farklı sevmediği de muhakkaktı... Öyleyse ortada değişen neydi? Macide değişenin kendisi olmasından ve Ömer'e karşı bir haksızlık yapmaktan korktu: “Evet, evet!” diye düşündü... “Bu

çocuk hep aynı şeydi. İlk günden beri buydu. Ben de bunu biliyordum. O zaman tahammül ettiğim halde şimdi hoş görmemek doğru değil... Fakat nasıl yapayım?”

Bir hayli yürüdükten sonra yanlarından bir otomobil geçti. İşaret ederek onu durdurdular ve eve döndüler. Ömer dün akşam müsamereye giderken Profesör Hikmet'ten aldığı iki lirayla arabanın parasını verdi. Tenha yollarda ve serin sabahın içinde adamakıllı hızlı olarak gelirken bile Ömer ağzını açmamıştı; fakat odaya girer girmez Macide'nin ellerine sarılarak:

“Karıcığım!” dedi.

Macide, kocasının yüzüne baktı. Gözleriyle birçok şeyler ifade ettiğini sandığı halde, biraz sitemle gülümsemekten başka bir şey yaptığı yoktu. Ömer bundan cesaret alarak:

“Macide... Bundan sonra hiçbir yere gitmeyeceğiz... Ne saza, ne müsamereye!.. Ne de evimize ahbap çağıracağız... Bütün tanıdıklarımla alakayı keseceğim... Yepyeni ve daha manalı bir hayata başlamak istiyorum... İçimdeki bu melun şeytanı boğacağım!” dedi.

Macide bu nevi sözleri belki onuncu defa dinlediğini unutmuyor, fakat Ömer'in şu anda, her zaman olduğu gibi, tamamıyla samimi bulunduğundan da asla şüphe etmiyordu. Bütün kararlarına rağmen, kocasının sözleri ve bilhassa ateşli tavırları karşısında her zamanki zaaf anlarından birine düşeceğinden korktu. Böyle bir şeyi asla istemiyordu. Bu sefer bütün hiddetini, içine biriken bütün acıları hummalı öpüşmelerle silip süpürmek niyetinde değildi. Nitekim Ömer de bunu sezer gibi oldu, haline bir sessizlik çöktü... Yatağa girer girmez ikisi de uyudular.

Macide şimdi uyanınca, kocasının bir iki saat uykudan sonra gürültüsüzce kalkıp gittiğini görüyordu. İçinde müthiş bir ezinti peyda oldu. Madamla beraber kullandıkları mutfağa giderken kendine bir çay pişirdi, biraz kahvaltı hazırladı. Karnını doyurduktan sonra saate bakınca dörde yaklaşmış olduğunu gördü. Ortada, dün gece düşündüğü gibi bir fevkaladelik yoktu, buna rağmen içi sıkılıyordu. Yataktan kalktığı sırada hissettiği hafiflik pek çabuk geçmişti. Kendi kendine:

“Herhalde alkolün tesiri!” dedi.

Düşüncelerini mümkün olduğu kadar Ömer'den uzak tutmak istiyordu. Mutfakta akşama yiyecek bir şey bulunmadığı aklına geldi. Çantasını karıştırdı. Yirmi kuruş kadar parası vardı. Bakkaldan veresiye öteberi aldıkları için bugünü bununla geçirebilirlerdi. Yavaş yavaş giyindi. Sokağa çıktığı zaman saat altıya gelmiş, caddeleri ter kokulu ve aceleci bir kalabalık doldurmaya başlamıştı.

Macide bakkala uğramadan evvel bir dolaşmak istedi. Birçok akşamlar bu saatlerde Galatasaray tarafına yürür ve ekseriye Ömer'le karşılaşırdı. Bu sefer de Tepebaşı'na kadar yürüdü, sonra karşı kaldırıma geçerek geri döndü. Yanındaki bahçeden Rumca şarkılar geliyordu. Tekrar Galatasaray'a gelince birdenbire irkildi. On beş yirmi adım kadar önünde Ömer'e benzeyen birisi gidiyordu. Yalınayak ayaklarına uzun ökçeli, beyaz iskarpinler giymiş bir kadınla, kol kola yürüyorlardı. Macide biraz hızlandı, fakat kalabalıkta onları kaybeder gibi oldu. Kadını arkadan ümit'e benzetti; sonra bu düşünceyi gülünç buldu. Onun bu kıyafette Beyoğlu'nda dolaşacağına imkân verilemezdi. Bu sırada, onları tekrar ve otuz adım kadar ileride gördü. Adamakıllı birbirlerine sokulmuşlardı. Macide bütün dikkatini kadında topladı; fakat mesafe uzakça olduğu için bir şey seçemiyordu. Tekrar hızlandı ve gelip geçenlere çarparak on adıma kadar yaklaştı. Gözleri kadının pembe ve çıplak topuklarına takıldı: Bunlar oldukça yaşlı bir insana aitti, iskarpinin ökçesine her bastıkça alt kenarları irin renginde bir sarılık alıyordu. Kısa kollu bluzundan aşağıya doğru sallanan kolu kıpkırmızı ve uzaktan belli olacak kadar iki mesameli idi. Başlarını birbirlerine yaklaştırıyorlar ve konuşuyorlardı. Macide olduğu yerde bir adım durarak derin bir nefes aldı. Bu kadının Beyoğlu'nda adım başında rastlanan nazlılardan biri olduğu muhakkaktı. Nasıl olup da aklından evvela ümit'i geçirdiğine şaştı. Ani bir kararla tekrar hızlandı. Önündekileri kaybetmişti, bulamamaktan korktu. Adeta koşuyor ve geleni geçeni kendine baktırıyordu. Nihayet tekrar gördü ve bu sefer dört beş adıma kadar yaklaştı. Bu anda, ikisi birden sol taraftaki sinemalardan birine girdiler, resimlere, hatta filmin adına bile bakmadan gişeye yanaştılar. Macide bütün kafasındaki niyetlerin bir anda uçup gittiğini, hemen kaçmaktan, mümkün olduğu kadar çabuk uzaklaşmaktan başka bir şey düşünmediğini fark etti. Eve doğru koşar gibi ilerledikçe içindeki bulantı hissi daha çok arttı ve maddileşti. Birtakım pis

hayaller gözünden gitmek istemiyordu. Onların locadaki hayallerini düşünüyor ve adımlarını tepinir gibi yere vuruyordu.

“Herhalde bundan evvel de böyle şeyler yapmıştır... Sonra yan yana yattık... Bana süründü. Beni kollarının, aynı kollarının arasına aldı... Ne pis şey!.. Ne pis şey!..” diye söylendi. Sesinin boğazında takılıp kaldığını ve uzun zaman bağıra çağıra konuşmuş da ağzı kurumuş gibi gırtlağının acıdığını hissetti. Yanından geçenlere kızgın gözlerle bakıyordu. Birdenbire, bu caddedeki bütün insanların öteden beri hep sırıtarak dolaştıklarını keşfetti ve kızdı. Dükkânların önünden geçtikçe burnuna vuran kokular da canını sıkıyordu. Bir manavdan yayılan şeftali kokusu yanı başındaki tuhafiyecinin naftalinine ve her ikisi birden, nereden geldiği anlaşılamayan kızarmış çiroz kokusuna karışıyordu. Gelip geçen otomobillerin arkada bıraktıkları yanmış benzin dumanları da bunlarla birleşerek, Macide'nin yüzüne yapışıyor ve genç kadın, ağaçlar arasında dolaşırken yüzüne takılan örümcek ağlarını kovar gibi elini yanaklarında ve burnunda gezdiriyordu.

Eve geldiği zaman tamamıyla sakinleşmişti. Hemen çantasını aldı, eşyasını içine doldurmaya başladı. Emine teyzelerinden ayrıldığından beri bunlara bir iki çift çoraptan başka bir şey ilave edilmemişti. Kahverengi kazağı olduğu gibi duruyordu. Fakat aynı renkteki iskarpinleri bir kenara atılmış ve tuzlanmıştı. Birdenbire doğruldu. Kendi kendine:

“Nereye gideceğim? Bunları ne yapacağım?” diye sordu. “Balıkesir'e mi? Emine teyzelere mi? Ne münasebet!..” Gidilecek hiçbir yer yoktu. Fakat kim bilir belki de vardı... Bunu düşünürken asla heyecanlanmadı. Başka ne yapabilirdi? Emine teyzelerden çıkıp kapının önünde nereye gideceğini bilmeden dururken olduğu gibi gözlerinin önünde mehtaplı bir deniz canlandı... Ömer'le beraber kayıkta oturup seyrettiği, önce dokunmaktan korktuğu ve sonra elini bileğine kadar daldırdığı parlak ve

esrarlı deniz... Çantasına bir tekme yapıştırdı. Çamaşırları kirli halının üzerine dağıldı. “Bunlara ne lüzum var?.. Aptallık!” dedi.

Yatağın başucundaki dolaptan bir deste kâğıt aldı. Ortalık henüz tamamen kararmamış olduğu halde perdeleri kapadı ve lambayı yaktı, masanın başına geçerek, kurşunkalemiyle ve acele acele yazmaya başladı:

“Ömer! Seni bırakıp gidiyorum. Bunun bana ne kadar acı geleceğini, hayatta senden başka hiç kimsem olmadığını bilirsin... Senin de benden başka kimsen olmadığını biliyorum. Buna rağmen seni bırakıp gideceğim... Emine teyzelerin evinden çıkıp senin arkana takılarak geldiğim günden beri bunun böyle olacağı hakkında içimde garip bir korku vardı... Bunu kendimden ne kadar saklamaya çalışsam, bir fırsatını bulup tekrar kafamda beliriyor ve beni çok üzüyordu. Bu korkunun sebeplerini düşündüm, üç ayı geçen beraber hayatımız esnasında, bu anın gelmemesi için neler yapmak lazım olduğunu araştırdım, nihayet kendimi tesadüflerin ve hayatın eline bırakmaktan başka çare kalmadığını gördüm... Bilmem sana söylemeye hacet var mı? Ömer, benim sevgili kocacığım, biz, hiçbir tarafları birbirine benzemeyen, hiçbir müşterek düşünceleri ve görüşleri olmayan iki insanız... Kim bilir ne gibi sebeplerle tesadüf bizi birleştirdi. Sen beni sevdiğini söyledin, ben buna inandım. Ben de seni seviyordum... Hem nasıl seviyordum... Hislerimde bugün de bir değişiklik yok. Fakat niçin seviyordum, işte bunu bulamadım ve beni düşündüren, seninle olan hayatımızın devamından şüphe ettiren bu oldu. Seni niçin sevdiğimi bir türlü bilmiyordum. Huylarını, yaptığın işleri, beğenmiyordum demeyeyim, fakat anlamıyordum. Sen de benim birçok şeylerimi anlamadığını inkâr edemezsin. Böyle olduğu halde nasıl garip bir kuvvet bizi birbirimize bu kadar sağlam bağlamıştı? İlk andan itibaren tamamıyla başka dünyaların insanları olduğumuzu anladığım halde beni burada tutan ve seni gördüğüm zaman içimi sevinçle dolduran neydi? Acaba şu senin her zaman bahsettiğin ve her hareketinin kabahatini kendisine yüklediğin şeytan mı? Son günlerde ben de bundan korkmaya başladım. Şimdiye kadar daima, düşünüp doğru bulduğum şeyleri yapmaya alışmıştım... Bu sefer hiçbir doğru ve akıllıca tarafını bulamadığım bu hayata beni bağlayan kuvvetin, içimde saklı bir şeytan olması sahiden mümkündü. Bu ihtimal beni adamakıllı telaşa düşürdü. Hayatta kendi düşüncelerim ve kararlarımdan başka birtakım kuvvetlerin emri altına girmek asla tahammül edemeyeceğim bir şeydi. Aynı zamanda, seninle beraber bulunduğum müddetçe, nedense irademi kullanamadığımı gördüm. Sana, senin iradene tabi olmak bana ağır gelmezdi, fakat aramızda hiç olmasa en küçük bir müşterek nokta bulunması, yaptıklarından hiç olmazsa bir kısmını benim de doğru ve iyi bulmam lazımdı. Kendi kendime hiçbir zaman yapamayacağım şeyleri, sırf

bilmediğim bir kuvvete tabi olmak yüzünden, boyuna tekrar etmek beni düşündürdü ve nihayet, aylardan beri kaçtığım bu kararı verdirdi.

*Ömer, benim kalmamın senin üzerinde en küçük bir tesiri, bir faydası olacağını bilsem muhakkak kalırdım. Hiç inkâr etme ve benim yanlış düşündüğümü zannetme; bana olan bütün sevgin, senin üzerindeki bütün nüfuzum, bir parçacık bile seni değiştiremedi. Yanımdayken dünyanın en iyi, en tatlı ve makul insanıydın; ayrılır ayrılmaz eski haline dönüyor ve belki de bana boyun eğdiğin için kendine kızarak daha ileri gidiyordun. Zaman bu hallerini düzelteceği yerde daha fenaya götürdü. Yanı başında oturduğum, gözlerinin içine baktığım halde sana müessir olamadığımı gördüm. Kim bilir, belki sen ve etrafındakiler haklısınız... Belki insan yükseldikçe böyle olmak mecburiyetindedir. Fakat ben bütün gayretime rağmen, içinde bulunduğum hayata ısınamadım. Bu hayatı anlayamadım. Benim eski ve manasız yaşayışımdan, bomboş çocukluk ve mektep hayatımdan büyük bir farkı olduğunu göremedim. Biliyorum: Pek akıllı olmayan bilgisiz bir kızım... Fakat bu, sende ve etrafındakilerde bir parça kuvvetli ve güzel taraflar olsa görmeme mâni miydi?.. Birçok şeyler öğrenmek, daha iyi düşünebilmek, göremediklerimi görmek, istemez miydim? Aranıza gelince bunların hiçbirini bulamadım. Bizim mahalle kadınları arasında yahut Emine teyzemlerde tesadüf ettiğim, içinde büyüdüğüm muhitten bir tek farkınız, biraz daha çok ve daha anlaşılmaz konuşmanızdı. Şimdi düşünüyorum da, üç aydan beri o çeşit çeşit arkadaşlarının münakaşalarını, konferanslarını dinlediğim halde, ne öğrendiğimi bir türlü bulamıyorum.

“Buna rağmen beni sana bağlayan bir şey vardı: Dış tarafın etrafındakilerin aynı olduğu halde bana büsbütün başka görünüyordu. Bu arkadaşlardan, bu muhitten, bu kokuşmuş mahluklardan hoşlanmadığını, sıkıldığını görüyordum. Günün birinde büsbütün başka bir insan olacağını ümit ediyordum. İlk günlerde biraz kuvvetlenen bu ümidim, yavaş yavaş tamamen yok oldu. Senin, bu yaşa kadar içinde bulunduğun insanlar ve muhitle birdenbire hesap kesecek cesareti kendinde bulamadığını anladım. Bende sana bu cesareti verecek kuvvet yoktu. “Onları bırak!” dediğim zaman, “Kimlere sarılayım?” diyecektin; ben, zavallı Macide, sana kimi, neyi gösterebilirdim? Bu hayattan daha doğru ve akıllı bir şey olması lazım, fakat bunun ne olduğunu ben de bilmiyorum. Onun için, sana yardım

edemedim. Belki sen beni alıp evine getirirken büsbütün başka şeyler düşünmüştün. Sana yeni bir dünya açacağımı sanmıştın... Seni sukutu hayale uğrattım. Ben sana rehber değil, ancak yoldaş olabilirdim, fakat yolu ikimiz de bilmiyorduk ve birbirimize yük olmaktan, birbirimizi şaşırtmaktan başka bir şey elimizden gelmiyordu.

“Arak ayrılmamız lazım. Dediğim gibi, sana en küçük bir faydam olacağını bilsem her şeye tahammül eder ve kalırdım. Halbuki selametinin yalnızlıkta olduğunu görüyorum. Hâlâ, bugün bile şuna kaniyim ki, bir müddet daha bocaladıktan sonra, yolunu bulacaksın, fakat yalnız olman lazım. Herhangi bir insanın, ayaklarına dolaşmaması lazım... Ne olurdu? Birbirimize birkaç sene sonra tesadüf etmiş olsaydık! O zaman hayatımız belki bambaşka bir şekil alırdı. O zaman sana tabi olur ve bundan zevk duyardım. Fakat şimdi, hiçbir faydası olmadığını bile bile, yanlış ve manasız bulduğum şeylere oyuncak olmak, bütün sevgime rağmen imkânsız...

“Ömer, hep senden bahsediyorum. Bunun sebebi, seni sahiden kendimden çok düşünmemdir... Ben ne yapacağımı bilmiyorum, daha doğrusu yapılacak bir tek şey var, onu da bilmek istemiyorum. Ben hayatımda kimseye haksızlık ve fenalık etmemeye çalışmış ve başkalarına yapılan haksızlığa bile kendi-meymiş gibi üzülmüş bir insanım... Nefsime hiç müstahak olmadığı bir şey yapmak, bu ağır ve tamiri imkânsız haksızlığı reva görmek bana ağır gelecek. Fakat ne yapabilirim? Ben senin arkandan gelirken her şeyi bıraktım. Her şeyle alakamı kestim. Zaten feda ettiklerim de öyle büyük bir şey değildi. Sen beni Emine teyzelerin kapısından alırken eski hayatımla olan alakamı zaten kesmiş bulunuyordum. O zaman da ne yapacağımı bilmeden sokağa fırlamıştım. Balıkesir'e, ablamla eniştemin yanına dönmek bana korkunç ve imkânsız görünüyordu... Perişan bir haldeydim. Fakat içimde kendimden bile sakladığım bir ümit vardı. Seni kapının önünde bekler bulduğum zaman sanki bunun böyle olacağını biliyormuş gibiydim. Bir söz söylemeden, hakkımda neler düşüneceğini hesaba katmadan seninle geldim. Bir genç kızın çok güç atacağı bir adımı seve seve, inana inana attım. Bunlardan pişman değilim... Kimse beni zorlamamıştı. Doğru buldum ve yaptım. Fakat şimdi... Beni hangi Ömer kapının önünde bekleyecek? Kim gece yarıları karanlık sokaklarda bana sevgisinden bahsedecek?.. Ömrümün en

acı gününü en mesut bir güne çevirmiştin... Pek az tanıdığım bir adamla hiç bilmediğim bir yere giderken içimde beni coşturan arzular köpürüyordu... Şimdi gene çıkıp gideceğim... Nereye?.. Yanıma bavulumu ve eşyalarımı almıyorum... Gideceğim yere çamaşırsız da gidilir. Fakat ben son dakikaya kadar ümidimi kaybetmeyeceğim. Bana hiçbir fenalığı dokunmayan nefsime bu en büyük haksızlığı yapacağım dakikaya kadar her şeyin değişebileceğini umarak kuvvet bulmaya çalışacağım...

“Ömer, senden bir tek ricam var... Ne kadar sükünetle ve aklı başında yazdığımı görüyorsun... Benim akıbetimden dolayı kendini asla mesul sayma! Sen bana karşı değil, asıl kendine karşı kabahatlisin. Bunu düzeltmeye ve yeni bir hayata kavuşmaya çalış... Yalnız başına kalırsan bu işi başaracağına eminim... Hem bu yalnızlığa da lüzum kalmaz, belki kuvvetli ve bilgili bir insan, bir arkadaş, bir sevgili senin elinden tutar ve sana yol gösterir... Ben biraz kazaya kurban gidiyorum sayılır. Bir otomobil çarpsa, bindiğim sandal devrilse yahut dibinde oturduğum ağaca yıldırım çarpsa bunlardan kimseyi mesul etmek aklıma gelir miydi? İşte, sana da bu kadar az kabahat buluyorum. Birçok şeyleri benim yüzümden yaptığını bildiğim için hatta biraz da kendimi mesul tutuyorum. Mesela ben olmasam kafan para meseleleri üzerinde bu kadar çırpınmayacaktı ve sen veznedara belki öyle yapmayacaktın, yahut, burada hiç söylemek istemediğim halde kalemimin ucuna geldi, yahut da bir kadına bağlanmış olmak yüzünden başka kadınlara karşı arzular duymayacak ve herhangi bir sokak kadınını yanına alıp...”

Macide kalemi yavaşça masanın üzerine bıraktı. Dişlerini sıktı. Nihayet kendini daha fazla zapt edemeyerek kâğıtların üzerine kapandı ve ağlamaya başladı. Uzun uzun, belki on beş yirmi dakika böyle kaldı. Fazla heyecanlı değildi. Üç ay evvel babasının ölümüne ağladığı gibi sessiz, isyansız gözyaşları döküyordu. Tekrar başını kaldırdı. Yanaklarındaki yaşları sol elinin tersiyle sildi ve kalemi alarak son yazdığı satırları karaladı. Ondan sonra titrek bir yazı ile ve gayet acele devam etti:

“...daha yazacak birçok şeyler aklıma geliyor... Ne faydası var?.. Oturup saatlerce konuşsak gene bitecek gibi değil. Halbuki biz beraber yaşamaya başladıktan sonra ne kadar az konuştuk... Birbirimize söyleyecek bir

şeyimiz yok muydu? Neden?... Neden uzun uzun dertleşmedik? Belki o zaman birçok şeyler başka türlü olurdu...

“Artık yeter Ömer.. Sana kızgın değilim... Sana kızmayacak kadar seni iyi tanıyorum... Sonra seni seviyorum... Neden sevdiğimi bilmeden seviyorum... Bu sevgiyi her gittiğim yere beraber götüreceğim... Allahaısmarladık... Güzel dudaklarını öperim... Sen de bana kızma... Başka türlü yapamazdım... Allahaısmarladık...”

Yaşlar yanaklarından süzülmekte devam ediyordu. Yazdığı kâğıtları alt alta sıraladı. Kırmızı abajurun aydınlattığı odaya şöyle bir göz gezdirdi. Hiçbir zaman pek sevmemiş olduğu bu eşyaya teker teker bir bağlılığı bulunduğunu hissetti. Elle tutulan yerleri yağlanmış kaim perdeler bile bu akşam daha sıcak yüzlü idi. Sanki her şey onu bir tarafından çekip alıkoymaya çalışıyordu. Masanın bir kenarında öğleden kalma bir çay fincanı vardı. Dibindeki kurumuş şekere bir sinek musallat olmuş, kalkıp iniyor ve bazan uzunca bir müddet kalıyordu. Macide gözlerini o hayvana dikti ve daldı.

Bir aralık dudaklarından her zamanki “Niçin” suali döküldü. Niçin? Bütün bunlara ne lüzum vardı? Ne yapmıştı? Hangi hatasının cezasını çekiyordu. Ve bu sırada, yazıp bıraktığı mektupta istediği kadar samimi olmadığını zannetti... Ömer'e hiç kızmıyor değildi... Nasıl kızmazdı? Kendinden yaşça büyük, fazla okumuş, erkek olduğu için daha çok şeyler görmüş bir insan nasıl olur da bir çocuk kadar düşüncesiz şeyler yapar ve bu yüzden nihayet başka bir insanın feda edilmesine meydan verir? Macide kendini yabancı biri gibi düşünüyor ve adeta haksızlığa uğrayan bir zavallıyı müdafaa ediyordu...

Sonra, yazdığı mektubun bir yerinde daha samimi olmadığını hissediyordu. Fakat bunun üzerinde düşünmeye vakit kalmadan merdivenlerden koşarak çıkan ayak sesleri duydu ve hemen bütün kâğıtları toplayarak yorganın altına sokuşturdu.$kitap$, 1093) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 28, $kitap$29. Bölüm$kitap$, $kitap$Kapıyı hızla açıp içeri giren Bedri'ydi. Yüzü sapsarı ve heyecanlıydı. Macide şaşırdı. Eski hocasının bu kadar telaşlı halini hiç görmemişti. Bedri dikkatle Macide'nin yüzüne baktıktan sonra:

“Ağlamışsınız! Demek haberiniz var!” dedi.

Macide bir şey anlamadı. Bedri herhalde Ömer'in bir kadınla beraber sinemaya gittiğini söylemek istemiyordu. Genç adam itidalini!23 tekrar elde etmeye uğraşarak devam etti.

“Şimdi telaş etmekten ve şaşırmaktan bir fayda yok... Sükünetle düşünmek ve bir çare bulmak lazım! Ben Ömer'in bu işte bir alakası olmadığına eminim... Onun böyle şeylere burnunu sokmak âdeti değildir... Bu Nihat köpeğinin nârına yandı...”

Macide, Nihat lafını duyunca uykudan uyanır gibi oldu... Korkunç bir şeyler sezdi ve Bedri'ye doğru bir adım atarak:

“Bir şey anlamadım... Ne Nihat'1?.. Ne oldu? Benim haberim yok!” dedi. Bedri şaşırdı:

“Nasıl olur? Peki niçin ağladınız? Demek duymadınız. Öyle ya, nereden duyacaksınız!.. Bir iki saatlik bir iş...”

Macide daha çok telaşa düştü: “Söylesenize ne oldu? Ömer'e bir şey mi oldu?”

“Evet... Dairesinden çıkacağı sırada tevkif ettiler. Nihat'la yanındaki çocuklardan birçoğu da yakalanmış... Profesör Hikmet'i de çağırmışlar, fakat herif bir kolayını bulup yakasını sıyırmış... Hiç değilse tevkif edilmedi. Nüfuzlu ahbapları var, herhalde onlar müdahale eltiler!”

Macide bir iskemleye tutunarak:

“Neden? Sebep neymiş?.. Veznedar meselesi mi?” diye sordu.

Bedri:

“Ne veznedarı?” dedi... Ömer'in bir zamanlar kendisine anlattığı bu vakayı hemen hatırlayamamıştı. Macide ısrar ile sormakta devam etti:

“Siz nereden haber aldınız? Sebebini öğrenemediniz mi? Ömer şimdi nerede?.. Hemen gidip görebilir miyiz?”

Bedri Macide'ye bir iskemle göstererek:

“Oturun... Telaş etmeyin... Karakoldalar... Galiba bu gece orada kalacaklar... Görüşmek belki mümkün olmaz, şimdilik doğru da değil... İşin ne olduğunu öğrenelim... Ben meşgul olurum... Duyar duymaz hemen buraya geldim. Nihat'ın arkadaşlarından biri söyledi. Profesör Hikmet'in serbest bırakıldığını da ondan öğrendim!” dedi. Bir müddet genç kadının yüzüne baktıktan sonra ağır ağır devam etti:

“Bunun böyle olması korkunç bir şey... Hiç beklenmeyen bir şey... Kim bilir dün akşam nerelere gittiniz? Nihat beraber miydi? Değildi... Öyle ya, onlar Beyazıt'ta habersizce ayrılıverdiler... Yanındaki çocuklarla beraber... Ben başka herhangi bir şeyden şüphe etmiyorum. Zaten bana haber veren çocuk da bir parça çıtlattı. Bu meselelerle alakadar bir iş olacak... Fakat tevkife kadar götürecek ne yaptılar acaba? Siz Ömer'in hiçbir şeye karışmadığına eminsiniz değil mi?”

“Nihat'la yanındaki delikanlılar buraya sık sık gelirlerdi. Fakat manasız münakaşalardan başka bir şey yaptıkları yoktu.”

“Neyse, bunları anlarız... Hepsini öğreniriz... Sükünetinizi muhafaza edeceğinize emin olsam hemen şimdi gider öğrenirim. Fakat sizi yalnız bırakmaktan korkuyorum...”

Macide, korkmaya lüzum yok, demek isteyen bir gülümseme ile başını salladı. Bedri:

“Peki, gidiyorum. Beni bekleyin... Geç kalırsam yarın sabah gelirim. İstanbul'a geçeceğim... Karakola sokmazlarsa arkadaşları filan arayıp bir şeyler öğrenmeye çalışacağım... Allahaısmarladık!”

Elini uzattı. Birbirlerinin gözlerine baktılar... Macide, size itimat ediyorum, demek istiyor ve karşısındakinin gözlerinin daha çok, daha başka

şeyler söylediğini zannediyordu. Bedri merdivenleri koşa koşa inerek çıkıp gitti.

Macide hiçbir şey düşünmüyordu. Uyku sersemi gibi olmuştu. Dün akşamdan beri birbirini kovalayan hadiselerin ağırlığını ancak şimdi ve tamamen duyuyordu. Biraz evvel kendisini eteğinden çekerek dışarı bırakmak istemeyen oda, insanı boğacak kadar daralmıştı. Pencere genişliğe ve sonsuzluğa değil, bir kuyu ağzı gibi daha karanlık ve boğucu yerlere açılıyordu. Çay fincanının şekerlerini emen sinek masa örtüsünün bir kenarında bayılmış gibi hareketsiz duruyordu. Biraz evvel, “Bu hayvanın bile yaşamak hakkı var da benim niçin yok? Niçin?” diye düşünen Macide şimdi odayı ve sineği bırakıp açık bir yere gitmek, hava almak, göğsünü şişire şişire hava almak istiyordu.

Elektriği söndürdü ve dışarı çıktı. Az insan bulunan sokaklarda gezmek istiyordu. Halbuki caddeler kalabalık ve aydınlıktı. Şişli taraflarına doğru yürüdü. Acele adımlar atıyordu. Yolda bu vakitte yalnız bir kadın gören birkaç beyaz pantolonlu ve kıvırcık saçlı kibarzade arkasına takılmak istedi. Macide yürüyüşünü daha hızlandırarak onlardan kurtuldu. Kahramanlar, bir kadın elde etmek için koşup terlemeyi fazla bir zahmet saymışlardı. Hürriyet abidesine giden şoseye gelince ağırlaştı. Yol ve hava, içindeki darlığı biraz geçirmişti. Evlerin bittiği ve uzaktan kır gazinolarının göründüğü bir yerde yolun kenarına, otların üzerine oturdu. Burada düşüncelerin birdenbire kafasına hücum etmesiyle karşılaştı ve ilk gelen fikir onu telaşa düşürdü.

“Ben Ömer'e yazıp bıraktığım mektupla büyük bir haksızlık etmek üzereydim!” diyordu. “Bereket versin eline varmayacak. Döner dönmez yırtacağım... Nasıl oldu da elin herifini Ömer'e benzettim? Fakat elbisesi, şapkası, sonra yürüyüşü ve başını biraz yana eğerek konuşması arkadan ne kadar benziyordu. Bir adamı beş on adım gibi yakın bir mesafeden kocasına benzetmek için bu kâfi midir? Zannetmem... Demek ben Ömer'in böyle bir vaziyette ve böyle bir kadınla gezip dolaşacağını tabii, hatta muhtemel buluyormuşum!.. Bir an bile tereddüt etmedim... Neden? Onun hakkındaki hükümlerim bana böyle yanlışlıklar yaptıracak hali buldu mu?.. Belki... Mektubu hemen yırtmalıyım. Herhangi bir şekilde Ömer'in eline geçerse rezil olurum!.. Rezil mi olurum? Ne münasebet... Mektupta benzetmekten

bahis yok ki... Galiba bir yerde kapalı bir şekilde yazmış, sonra karalamıştım. Karalamasam bile bir şey anlamazdı... Şu halde beni Ömer'e karşı mahcup edecek neresi var? Hiç... Mektubu hemen yırtacağım... Muhakkak... Fakat yazdıklarım yanlış mı? Bu vakalar olmasa da mektubu aynen bırakıp gitmek mümkün değil miydi? Orada bir vakayı değil, bütün bir hayat parçasını söylemek istedim... Üç aylık beraberliğimizin hesabını yaptım... Evet... Hem de eksik veya fazla denecek en ufak bir yeri olmamak şartıyla... Ömeri bir kadınla gördüğüm yanlışmış diye... Hatta... hatta Ömer tevkif edildi diye yazdıklarımın bir tekini değiştirmek mümkün mü? Hadiseler ve insanlar hep aynı olarak kalmış değiller mi? Hatta bu tevkif vakası düşüncelerimin ne kadar doğru olduğunu, Ömer'in kendini nasıl körce felakete sürüklediğini, daha doğrusu sürüklettiğini ispat ermiyor mu? Ömer'in başına gelen bu iş beni adamakıllı sarstı... Onun zavallı hali gözümün önüne geliyor... Fakat bütün bunlar beni tekrar ona yaklaştırıyor mu? Onunla tekrar müşterek bir hayat sürülebileceğine inanıyor muyum? Tamamen samimi olmak lazım... Her şey buna bağlı... Hayır... İnanmıyorum... Eyvah... Her şey sahiden bitmiş...”

Düşüncelerinin burasına gelince ümitsiz bir çocuk gibi gürültü ile içini çekti ve kendi kendine söylenmeye devam etti:

“Bedri gelmeden biraz evvel, yazdığım mektubun bir yerinde samimi olmadığımı düşünüyordum... Neresiydi? Evet... Bu sefer Ömer'in evini bırakıp çıkarken hiçbir ümidim olmadığını, Emine teyzelerden çıktığım zamanki gibi gizli bir hissin bana cesaret vermediğini söylediğim kısımlardı... Hiçbir ümidim yok muydu? “Son dakikaya kadar her şeyin değişebileceğini umacağım!? derken hiçbir şey kastetmiyor muydum? Mesela... Of... Of... Çok samimi olmak lazım... Bu sefer kendime karşı... Mesela Bedri... O satırları yazarken acaba Bedri'yi hiç aklıma getirmedim mi? Farkında olmadan filan... Yoksa Bedri gelip Ömer'in tevkif edildiğini söyleyince ve benimle yakından alakadar olunca mı bu fikir kafamda belirdi? Belki de... Mektubu yazarken onu hatırladığımı zannetmiyorum... Peki, şimdi ne diye bu mesele üzerinde bu kadar çok duruyorum?.. Bedri dün akşam yanımdan ayrılırken: “Size her zaman yardıma hazırım!” gibi bir şeyler söylemişti... Nereden biliyordu? Nasıl tahmin etmişti?.. Ne kadar insan bir hali var! Ömer'in felaketine benim kadar, belki de benden çok üzülüyor... Başkası olsa, bu kadar vakalardan sonra, memnun bile olurdu...

Hiç memnun olmuyor mu? Tavrından böyle bir şey sezilmiyor... Halbuki hislerini saklamakta pek mahir değildir... Fakat ne kadar güzel konuşabiliyormuş!.. O müsamere akşamında... Hangi müsamere akşamı, daha dün gece değil miydi? Tam bu saatlerde... Bana aylar geçmiş gibi geliyor... Dün akşam ne güzel ve ne doğru şeyler söyledi... Bu meşhur ve malumatlı adamlar onun gözlerini boyayamamışlar... Demek herkesin öyle olması ve onları beğenmesi şart değil... Belki de Bedri bizim bilmediğimiz şeyi biliyor: Bu manasız ve boş hayattan daha başka bir şey olması lazım geldiğini ve bu başkanın ne olduğunu... Eğer biliyorsa... Eğer Emine teyzelerimden, Balıkesir'deki komşularımızdan daha yüksek olanların muhakkak İsmet Şerif veya Profesör Hikmet soyundan olması icap etmediğini, daha akla yakın, daha insanca yaşamak da mümkün olduğunu o da görüyorsa ve böyle bir hayata varmak çareleri onca malum ise... ne fevkalade bir adam... Öyle ya, başında bu kadar felaket varken kendini kaybetmemesi, Ömer gibi bir arkadaşın her haline, en dayanılmaz muamelelerine tahammülü, bana karşı aldığı vaziyet ve mukabilinde bir şey beklemeden gösterdiği alaka... Daha birçok şeyler, onun nasıl düşünen, duyan ve bunları ölçüp biçtikten sonra verdiği kararlara göre hareket eden bir insan olduğunu gösteriyor... Bana hiçbir zaman Ömer'in arkadaşına yakışmayacak bir şey söylemedi, bir tavır almadı... Fakat, daha mühim ve düşündükçe daha hoşuma giden bir tarafı var: Rol de yapmadı, hislerini saklamaya çalışarak küçülmedi... Eski hatıraları ara sıra ortaya koymaktan ve hâlâ bunların tesiri altında bulunduğunu sezdirmekten kaçmadı, fakat buna rağmen herhangi bir arzusunu veya gizli bir maksadını belli ederek kendisine gösterilen arkadaşlık ve itimattan istifadeye de kalkışmadı...”

Macide yerinden kalktı. Tekrar acele adımlarla evin yolunu tuttu. Bedri'nin havadis getirmesi ve onu evde bulamaması ihtimali vardı. Fakat adımlarına bu kadar çabukluk veren şey Bedri'nin vereceği haberler miydi, yoksa kendisi mi? Dimağında belirmek isteyen bu suali zorla sürüp çıkardı...$kitap$, 549) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 29, $kitap$30. Bölüm$kitap$, $kitap$Bedri ertesi gün öğleye doğru geldi. Macide geceyi oldukça heyecanlı

geçirmiş ve hemen hemen hiç uyumamıştı. Ömer'le beraber yaşamaya başladıklarından beri ilk defa yalnız yatıyordu. Yorganın altına girmeye

cesaret edemedi. Elbiseleriyle uzandı. Ara sıra dalar gibi olsa bile küçük bir çatırtı veya sokaktaki bir sesle uyanıyor, başını kaldırarak Bedri”nin haber getirmesini bekliyordu. Sabaha karşı bir saat kadar uyumuş ve karşı evlerden birinin penceresinden zerzevatçı çağıran bir kadının feryadıyla uyanmıştı. O andan itibaren Bedri gelinceye kadar müthiş bir bekleme işkencesi başladı.

Vakit geçirmek için yatağını düzeltmekten tutturarak adeta umumi bir temizlik yaptı. Masa örtülerini silkti, mutfağa gidip birikmiş bulaşıkları yıkadı. Aynalı dolaptaki çamaşırları yeniden tasnif etti ve Ömer'in gömleklerini ve çoraplarını uzun zaman ellerinde tutarak düşündü... Pencereyle kapı arasında aşağı yukarı gezindi. Masanın üstüne çıkıp bir bezle abajurun tozunu aldı. Tekrar pencereye gidip yarı beline kadar sarkarak sokağı gözden geçirdi. Beklemek ve telaş, nefes darlığı gibi göğsüne yerleşmişti. Ne kitap okuyabildi, ne karıştırdığı notalardan bir şey anladı, ne de, bütün gayretine rağmen, ağzına bir lokma aldı... Nihayet daha fazla tahammül edemeyerek sokağa fırladı. Bedri'yi yolda karşılamak istiyordu. Hızlı adımlarla yürüyor ve her köşeden onun çıkıvermesini bekliyordu. Köşeye yaklaşınca yüreği daha çabuk hopluyor, sokağın görebildiği yerlerinde Bedri”ye benzer kimse bulunmadığını anlayınca tokat yemiş gibi oluyor ve öteki köşeye kadar içinde yeniden ümitler beliriyordu.

Daha fazla yürüyemeyeceğini hissetti. Belki Bedri başka yollardan gelmiştir ve evde beni bekliyordur, diye koşarak geri döndü. Kimseler yoktu. Masanın başına geçip oturdu. Yüzünü elleriyle kapayarak uzun zaman kaldı ve Bedri'nin yavaşça içeri girdiğini fark etmedi. Genç adam onu rahatsız etmekten çekiniyormuş gibi hafif, biraz da şefkatli bir sesle:

“Nasılsınız? Beni çok beklediniz değil mi?” dedi.

Macide ellerini süratle yüzünden çekti. Ayağa kalkmadan başını sallayarak selamladı. Ağlamış gözlerle karşılaşacağını zanneden Bedri, Macide'nin yüzündeki sakin fakat biraz ihtiyarlamış ifadeden hayrete düştü. Karşısında, kumaş kısımları yıpranmış gıcırtılı bir iskemlede oturan ve uzun senelerin tecrübe ve azabını yüklenmiş gibi yorgun bir yüzle zoraki gülümsemeye çalışan kadın, iki sene evvelki ağır fakat taze, sessiz fakat ateşli talebesi miydi? Kıvırcık saçlı başını dimdik tutan ince beyaz boynu şimdi gevşemişti, kâh bir omzuna, kâh ötekine doğru bükülüveriyordu.

İnsana korkmadan ve uzun uzun bakan gözleri bezgin bir halde eşyalar üzerinde dolaşıyor ve hiçbir noktada kalmıyordu.

Bedri söyleyeceğini unutarak:

“Ne kadar çok üzülüyorsun kızım!” dedi. Macide ona karşısındaki iskemleyi gösterdi: “Buyurun! Ne oldu? Nerede? Anlatın!”

Bedri kendini topladı. Gösterilen yere geçerek:

“Tahmin ettiğim gibi” dedi. “Nihat meselesi. Anlatması uzun sürecek... Ben polisten, Nihat'ın arkadaşlarından, Ömer'den öğrendiklerimi toparlayarak bir şeyler çıkardım.”

Macide hemen sordu:

“Ömer'i gördünüz mü?”

“Evet, şimdi yanından geliyorum, tevkifhaneye teslim etmişler!..” “Nasıl?”

“Sakin!.. “Herhalde bir yanlışlık oldu; hakikat anlaşılacak ve beni bırakacaklar!” diyor. Zaten ötekileri kimseyle görüştürmedikleri halde benim Ömer'le konuşmama müsaade ettiklerine göre vaziyeti pek tehlikeliye benzemez...”

“Neler söyledi? Benden bahsetti mi?”

Bedri bu suali hem bekliyor hem istemiyormuş gibi telaşlı bir hal aldı: “Evet, mesele benim tahmin ettiğim gibiymiş!” dedi.

Fakat Macide karşısındakinin sözünü keserek:

“Niçin cevap vermediniz? Benim için bir şey söyledi mi?” diye sordu. Bedri biraz düşündü. Sonra:

“Müsaade edin, evvela işin esasını anlatayım, sonra oraya da geliriz!” dedi ve Macide'nin cevabını beklemeden devam etti:

“Nihat ve etrafına topladığı delikanlılar, gençlik, bilgisizlik, gayesizlik yüzünden ve biraz da külah kapmak arzusuyla, birtakım mecmualar, broşürler neşretmeye, memleket ve millet sevgisini inhisar atlına alıp etrafa küfür ve iftira yağdırmaya başlamışlardı... Bunu biliyorsunuz... İlk zamanlarda muayyen bir hedefi olmayan, sırf yolunu bulamamış birtakım heyecanların gayri tabii şekilde feveranı intibaını bırakan bu neşriyat, son günlerde sistemli bir hal aldı. Bu, herkes gibi benim de gözüme çarptı. Münakaşalarını eskiden kahvelerde, vapurlarda, yollarda bağıra bağıra yapan, fikirlerini alenen söylemeyi ve icabında yumrukla müdafaayı bir kabadayılık addeden bu kahramanlar, birdenbire nedense esrarengiz bir hüviyet aldılar... Kahvede ikisi üçü bir araya gelince baş başa verip fısıltı halinde konuşuyorlar, bir münakaşada fikirlerine kuvvetli bir hücum yapılsa, hasımlarına cevap vermeyerek: “Zamanı gelsin, biz sana dünyanın kaç bucak olduğunu gösteririz!” demek isteyen emin bir gülümseme ile iktifa ediyorlar ve nihayet, şimdiye kadar mahiyetleri tamamen anlaşılamayan birtakım maceraperest ve esrarlı heriflerle düşüp kalkıyorlardı. Bunlardan biri, ara sıra Nihat'ın yanında gördüğümüz o tatar suratlı herif de mevkuflar arasında... Neyse, fazla tafsilat vermeye hacet yok, bu coşkun gençler, bir kısmı bilerek, bir kısmı bilmeyerek, mükemmel bir ağın içine düşmüşler... Kendi fikirlerimizi söylüyoruz ve yazıyoruz sararken yabana ve barbarca kanaatlerin tercümanı, zavallı birer oyuncağı olmuşlar. Kendilerine telkin edilen yalana ve sinsi dünya görüşünü müdafaa edeceğiz derken kendilerinin, milletlerinin ve insanlığın kuyusunu kazdıklarını bilmemişler... Ve nihayet başka bir devlet hesabına hizmet denilebilecek kadar ileri giden işlere girmişler... Ele geçen vesikalara nazaran, memlekette kendilerine muhalif bildikleri insanların listeleri yapılıp perde arkasında kalan esrarlı ellere verilmiş... Birçok insanlar düşünüşlerinin istikametince, kanlarına, yedinci çerlerinin nesebine veya doğduğu yere göre tasnif ve defterlere kaydedilmiş... Bu arada bir hayli de para dalaveresi dönmüş... Yalnız bundan ancak kodamanlar istifade edip öteki zavallı çömezler pir aşkına bağırmışlar... Zaten mesele de buradan meydana çıkmış... Ortada para oyunu olduğu halde kendilerine bir şey koklatılmadığını sezen birkaç idealist genç, işi meydana vuruvermişler... Görüyorsunuz ya, iğrenç şeyler... Ömer'in zannetmiyorum ki bir alakası olsun... Yalnız Nihat'ın evine bıraktığı iki yüz elli lira yüzünden veznedar meselesi meydana çıkarsa diye korkuyor... Korkuyor da denmez ya...

Acayip bir halde... Bir gece içinde değişmiş ve kendinden ziyade veznedarı merak eder olmuş... Her şeyin üstünden haftalarca, hatta aylarca zaman geçtikten sonra bu hali bana garip göründü... Zaten bütün tavırlarında şimdiye kadar alışmadığım bir durgunluk vardı. Fazla düşünceli görünüyordu... Sonra... Sizden bahsedince...”

Bir türlü sözünü bitiremiyordu. Macide sordu: “Beni merak ediyor mu? Ne diyor?” Bedri yüzünü buruşturarak:

“Doğrusunu isterseniz ben pek bir şey anlamadım!” dedi. “Sizin isminiz geçince uzun düşüncelere daldı. “Macide meselesi halledilmeli artık!” dedi. Ben: “Ne gibi?” diye sordum. Cevap vermedi ve lafı değiştirdi. Daha heyecanlı olacağını zannetmiştim. Değil... Acaba korkuyor mu diye düşündüm. Baktım ki tevkifinden dolayı telaş ettiği yok. Kurtulacağından emin... Belki bu hal, biraz daha makul bir hayatın başlangıcıdır...”

Macide gözlerini Bedri'nin yakasındaki bir toza dikerek daldı... Karışık bir hesabın içinden çıkmak ister gibi alnını buruşturuyordu. Bir müddet sonra sabit bakışlarıyla karşısındakini bağlamak ister gibi sordu:

“Siz Ömer'in değişeceğini zanneder misiniz?” Bedri kaçamaklı bir cevap verdi:

“Ne gibi? Neden sordunuz?”

“Hiç. Fikrinizi öğrenmek istedim. Ne dersiniz?” “Bilmem... Değişebilir... Fakat...”

“Evet!”

“Çok zaman ister...”

“Öyle!”

Birdenbire yerinden kalktı. Şu anda bu mesele üzerinde fazla konuşmak istemediğini belli ederek:

“Haydi gidelim ve Ömer'i görelim! Herhalde bana gösterirler!” dedi.

Bedri bu teklifi bekliyordu. Beraberce çıktılar.

Tevkifhanede Ömer'i görmek güç olmadı. Macide kocasının adamakıllı değişmiş olduğunu fark etti ve derhal bunun sebebini aradı. Biraz sakalları uzamıştı. Fakat bu her zamanki hali sayılırdı. Hayır, başka bir tahavvül,i: gözlerinde, yüzünün çizgilerinde başka bir mana vardı. Evvela Macide'ye, sonra Bedri'ye elini uzattı.

Beyaz badanalı görüşme odasında iki tahta sandalye bulunuyordu. Ömer misafirlerini oturtarak kendi ayakta durmak istedi, fakat Bedri yerini ona verdi. Macide hafifçe tebessüm ederek kocasına baktı. Ömer'in cevap olarak başladığı gülümseme ise yarıda kaldı. Onun, yüzünün adalelerini, böyle rahatsızlık verecek kadar garip bir gerginlikte tutması, Macide'yi üzüyor ve açındırıyordu.

Hiçbiri söze başlayamıyordu. Bedri karı kocayı yalnız bırakıp biraz ötede duran gardiyanın yanma gitmeyi daha muvafık buldu. Buna rağmen ne Ömer, ne de Macide birbirlerine yaklaşamıyorlar ve bu sıkıntılı süküt devam ettikçe aralarında kopmuş bir şey bulunduğunu daha çok hissediyorlardı. Macide dün yazdığı mektupta “Birbirimize söyleyecek hiçbir şeyimiz yok muydu?” şeklinde bir cümle bulunduğunu hatırladı ve büyük bir teessür içinde: “Belki de yoktu. Baksana... Yabancı gibi... Ben de öyleyim! Neden?” diye düşündü. “İlk görüştüğümüz gün beni tanımadan, dinleyip dinlemeyeceğimi bilmeden ne kadar çok konuşmuştu. Hep böyle... Harikulade başlıyor ve hemen arkasını bırakıyor... Belki tembellikten, belki nereye vardıracağını bilmemekten...”

Nihayet bir şey söylemiş olmak için: “Çok sıkıldın mı, Ömer? Ne zaman buraya geldin?” dedi.

“Sıkılmaya vakit olmadı. Dün gece yarısına kadar tahkikat devam etti, bu sabah erkenden buraya gönderildik!”

“Çok üzülüyor musun?”

“Yok canım!.. Benim bir şeyle alakam olmadığını şimdiden anlamaya başladılar. Yalnız Nihat'ın ve avenesinin haline acıyorum. Kahramanlar uyuz kedilere döndüler. Her biri kabahati ötekinde buluyor. Daha bugünden kavgaya tutuştular... Arkadaşlık ve gaye uğruna canlarını fedaya kalkan

yiğitler şimdi yakayı sıyırmak için birbirlerini satmaya uğraşıyorlar. Onları bütün acizleri ve çirkeflikleri içinde görmek hazin bir şey...”

Macide dikkatle dinliyor ve bu sırada:

“Kendimize dair konuşacak hiçbir şey yok mu?” diye düşünüyordu. Fakat bu yabancılığın bütün kabahati kendinde olamazdı. İşte, Ömer de deminden beri uzak durmakta devam ediyor ve kendilerine ait olmayan mevzular üzerinde dolaşıyordu. Bunu tespit etmek, zannının aksine olarak, Macide'ye hiç de acı gelmedi... Ömerin kendinden uzaklaşmaya başladığını görmek bu kadar kolay mıydı? Fakat ona kızmaya, hatta hayret etmeye ne hakkı varca? Karşısında her zamanki gibi hareketli ve küçük gözlerle, saçları alnına dökülmüş duran ve sustuğu zaman bile güzel dudaklarını kımıldatan Ömer, ona eski heyecanların, eski arzuların hiçbirini vermiyordu. Kocasını uzak bir akraba, yeni tanışılan şöyle bir dost gibi nazik bir alaka ile dinliyor, fakat onda hâlâ âşık olduğu, kafasında hayalini yaşattığı ve belki her zaman yaşatacağı Ömer'den pek ufak birkaç iz buluyordu.

Gardiyanın işareti üzerine ayağa kalktılar. Sükünetle, hatta biraz da dostça ayrıldılar. Fakat Macide, kendilerini kapıya kadar getiren Ömer'in yüzünde aynen geldikleri zamanki gibi yarıda kalmış bir gülümseme takallüslerini!: fark etti ve eve gelinceye kadar, hatta daha uzun zaman, bu hayali kafasından uzaklaştıramadı.$kitap$, 591) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('icimizdeki-seytan', 'tr', 30, $kitap$31. Bölüm$kitap$, $kitap$Macide, hep Bedri ile beraber olmak üzere, haftada iki defa Ömer'i ziyaret ediyordu. İçinde gene o tahlil edemediği birbirine zıt hisler vardı. Kocasını görmediği zaman, onu adamakıllı sevdiğini, fakat artık beraber yaşamalarına imkân olmadığını düşünüyor; fakat karşı karşıya gelince, sevdiği adamla bu Ömer arasında pek az münasebet bulunduğunu, buna rağmen, onu böyle bir vaziyette bırakıp ayrılmanın imkânsızlığını, hatta Ömer buradan kurtulduktan sonra da hayatlarını bir müddet beraber sürüklemeye çalışmanın icap edeceğini kabul ediyordu.

İlk tahkikat on beş günden beri devam etmekteydi. Bedri'nin anlattığına göre, her gün ortaya yeni bir mesele çıkıyordu. Hadise, umumiyet itibariyle, zannedildiği kadar korkunç bir şey değildi. Beş on budala delikanlının, müthiş laflar etmek, yazılar yazmak ve kendilerine bu sayede büyük mevkiler hazırlamak hülyasıyla, birtakım dalavereci, maceraperest ve satılmış adamlara alet olmalarından ibaretti. Her biri kendini istikbalin, hatta bugünün en kuvvetli münekkidi, felsefecisi, tarihçisi, şairi, siyasetçisi, gençlik rehberi sayan ve hepsi birden iyi olmaz bir büyüklük deliliğine yakalanmış bulunan bu cahil ve korkak gençler, müstantik'* karşısında ağlıyorlar, jandarmalara dert yanıyorlar, gardiyanlardan medet umuyorlar ve mahkemeye gizli mektuplar yazıp yeni cürüm ortaklarını veya mevcut cürüm ortaklarının yeni cürümlerini haber veriyorlardı.

Macide bunları hep Bedri'den öğreniyordu. Son zamanlarda Ömer ne kendinden ne de başkalarından bahsediyor, sadece gözlerini Macide'nin yüzüne dikip susuyor, yahut Bedri ile havadan sudan konuşuyordu.

Macide bu kararsız vaziyetin daha fazla uzamasına lüzum olmadığına, her şeyi kesip atarak, ne yapacağını ondan sonra düşünmeye karar verdi. Bedri ile Beyazıt'taki kahvelerden birinde buluşup Ömer'e gitmeyi tasarladıkları bir gün, hâlâ muhatabına verilmemiş olan uzun mektubu da yanına aldı. Ömer'i görüp konuştuktan sonra ayrılırken, gardiyanlara gösteremeden, bırakmak niyetindeydi.

Öğleye doğru evden çıktı. Bedri ile beraber bir aşçıda yemek yiyecekler, saat ikide tevkifhaneye uğrayacaklardı. Tramvayda gittiği müddetçe elini cebine sokmaktan ve dört kata kıvrılmış olan mektuba dokunmaktan kaçtı.

“Ne olursa olsun, bunu yapmamalıyım!” diyordu. “Onun böyle âciz, belki de bana muhtaç olduğu bir zamanda bu darbeyi vurmak... Fakat ne darbesi? Ne muhtacı? Yanına gittiğim zaman yüzü buruşan o... Beni bir tek söze layık bulmayan... Benden uzaklaştığını ilk ortaya vuran da o... Hayır... Bunlara kızmıyorum... Fakat ne diye bu haksızlığı yapıyor? Mektubu muhakkak vereceğim... Ne zaman yazdığımı da söyleyeceğim. Anlasın ki ben kararımı ondan evvel verdim. Hem de bu tevkifle alakası filan olmadan verdim... Hiç kızmıyorum diyebilir miyim? Fakat kime olsa dokunur. Hem haklı olmak, hem kabahatli görülmek... Acaba kafasında benim hakkımda neler var? Her gidişimizde, ayrılacağımıza yakın, Bedri'nin kulağına bir şeyler söylüyor ve Bedri tasdik ediyor... Bana ait bir şey olduğunu seziyorum, fakat sormaya utanıyorum. Bedri bu işlerde çok yoruldu ve hiç mecburiyeti olmadan çok fedakârlık yaptı. On beş günden beri Ömer'e de, bana da, o para yetiştiriyor... Her ziyaretimde Ömer'in bana verdiği birkaç liranın Bedri'den çıktığını bilmek keramete muhtaç değil... Hapishanede para kazanmaya başlamadı ya!.. Fakat Bedri doğrudan doğruya bana para teklif etmeye utanıyor... Ona karşı ne kadar borçluyum... Daha doğrusu borçluyuz...”

Tramvaydan indi. Beyazıt kahveleri doluydu. Masaların ve iskemlelerin arasından geçerek Bedri'yi aradı. Hiçbir tarafta göremedi. “Burada olsa beni görürdü herhalde!” diye düşündü. Masalarda oturanların kendisine dikilen gözleri, vücudunda dolaşan yabana eller gibi onu rahatsız ediyordu. Şaşkın şaşkın bakınırken köşelerden birinde bir grup halinde toplanmış bulunan Profesör Hikmet ve arkadaşlarını gördü. Şair emin Kâmil, muharrir İsmet Şerif, hep beraberdiler. Muharrir Hüseyin bey hayır cemiyetinin ak saçlı reisi ile tavla oynuyordu. Macide ile Profesör'ün gözleri karşılaştı. Genç kadın eski bir alışkanlık ve yiyecek gibi bakan saygısız bir kalabalığın verdiği şaşkınlıkla gülümseyerek o tarafa doğru bir adım attı. Profesör Hikmet derhal başını çevirerek fevkalade büyük bir dikkatle tavla oyununu seyre başladı. Dudaklarının kıpırdamasından etrafındakilere bir şeyler söylediği anlaşılıyordu. Nitekim Macide'yi fark etmiş bulunan diğer birkaç kişi de gözlerini başka istikametlere çevirerek

masum tavırlar almaya çalıştılar. Genç kadın büsbütün şaşırdı. Beş on gün evvel kendisine lüzumundan biraz fazla teveccüh göstermiş olan kabadayı, arkadaş canlısı, fedakâr ve olgun âlimin bu kabalığına ilk anda mana veremedi, fakat bir mevkufun karısı olduğunu hatırlayınca gülmeye başladı.

“Aman yarabbi... Benden korkuyorlar!..” dedi.

Müsamere gecesi olduğu gibi, bu sefer de ne kızdı, ne hayret etti. Başka bir şey beklemediğini, bu adamların, şu anda cebinde duran mektupta yazdığı gibi, hakiki insanlığa yabancı olduklarını düşündü. İçinde müthiş bir arzu belirdi. İsmini bilmediği, tariften âciz olduğu bir muhit arıyordu. Hemen kahveden çıkıp gitmek, sonra da bu adamlarla hiç karşılaşmayacağı bir yer bulup sokulmak istedi. Geri döndüğü zaman henüz yolda bulunan ve kendisine doğru yaklaşan Bedri'nin gülümseyerek işaret ettiğini gördü.

İkisi de karınlarının acıkmamış olduğunu söyleyerek bir şey yemekten vazgeçtiler. Beraberce Sultanahmet'e doğru yürümeye başladılar. Macide kendini tutamayarak heyecanlı bir lisanla:

“Şu profesörlerin ve muharrirlerin halini görseydiniz!” dedi. “Beni fark eder etmez derhal başlarını önlerine eğip mırıldanmaya koyuldular... Profesör Hikmet herhalde: “Aman bakmayın, bize doğru geliyor!” dedi ki hepsinin boyunları gerildi, sırtları kedi gibi kabardı. Aklıma ne geldi biliyor musunuz? Ben dört beş yaşındayken bazan büyükannemin odasına girer ve onu namaz kılar görünce etrafında dolaşarak konuşturmak isterdim. Kadıncağız gözlerini muayyen bir yere dikmeye çalışır, ben o tarafa geçip yüzüne baktıkça büyük bir gayret sarf ederek beni görmemek ister ve nihayet namaz surelerini yüksek bir sesle ve tehdit eder gibi okumaya başlardı. Onun bu hali bana fevkalade gülünç gelirdi. İşte bizim bu beylerin tavırları bana onu hatırlattı. Büyükannem kadar acemice ve gülünç bir gayretle gözlerini başka istikametlere çevirmeye uğraşıyorlardı. Fakat kabahat biraz da bende oldu. Sizi görüp görmediklerini sormak için yanlarına gitmek üzereydim...”

Bedri gülümseyerek dinliyordu. Macide sözünü bitirince yavaş bir sesle, tıpkı müsamere akşamı cemiyet reisinin odasında olduğu gibi, konuşmaya başladı:

“Bu adamlara kızmak bile fazladır, Macide!” dedi. Genç kadın onun kendisine sadece ismiyle hitap ettiğini fark etti. Fakat bunda samimiyetten ziyade bir hoca, bir ağabey edası vardı. Macide bunun daha iyi olduğunu, çünkü Ömer'den başka bir insanın kendisiyle içlidışlı konuşmasına dayanamayacağını hissediyordu. Hatta artık Ömer'i bile istemiyor ve ruhunda böyle tatlı ve okşayıcı hitaplara karşı hassas olan bir taraf bulunmadığını sanıyordu. Bedri devam etti:

“Bu adamların hepsi büyük bir tezat ve ikilik içinde çırpınıyorlar. Hiçbiri sırtında taşıdığı ve muhafazaya mecbur olduğu mevki veya paye ile ahenk halinde yaşamıyor. Kafaları, zekâ itibariyle olsun, yarım yamalak bilgileri itibariyle olsun, merhamete muhtaç bir halde. Şahsiyetleri kırpıntı bohçası gibi. Her şeyleri iğreti, her vasıfları, her kanaatleri iğreti... Basit bir insan, mesela hiç okuması yazması olmayan bir köylü, bir amele, lalettayin bir adam bunlardan çok daha mükemmel bir bütündür. Çünkü o adam, mesela Hasan ağa, Hasan ağa olarak düşünür, böyle yaşar. Hükümleri hayatın verdiği birtakım tecrübelerin neticesidir ve kendine göredir. Konuşurken karşısında Hasan ağadan başka kimse yoktur. Fakat bu efendilerin hiçbiri kendisi değildir. Fikir diye ortaya attıkları her şey, kafalarına rastgele doldurdukları hazmedilmemiş, acayip, birbirine zıt bilgilerin tahrip edilmiş şekillerinden ibarettir. Mesela Mehmet beyle asla Mehmet bey olarak konuşmaya imkân bulamazsın. Siyasetten bahsedecek olsan karşında şu Fransız gazetesinin veya bu diktatörün nutkunu bulursun... Müzik lafı açsan bilmem hangi gâvurun kitabı veya hangi Müslümanın makalesiyle karşılaşırsın... Beğendiği yemeği söylerken bile Mehmet bey değildir. Mühim adamların nasıl yemekleri beğenmesi lazım geldiğini düşünmeden bir şey diyemez. Çok kere iki lafı birbirini tutmamak mecburiyetindedir. Çünkü edebiyat hakkında duyup veya okuyup benimsedikleri şu müellifin fikirleri ise, tesadüfen, müzik hakkındaki bilgileri de, dünya görüşü ve sanat anlayışı itibariyle ona taban tabana zıt bir başka muharrirden edinmedir. Bu belkemiksiz malumat ve kanaatler mütemadiyen kopar, birbirinden ayrılır, sahibiyle münasebetlerini mütemadiyen değiştirir. Çünkü hiçbirinde fikirler ve bilgiler şahsiyet haline gelmemiştir. .Hiçbiri ukalalık etmek için malzeme toplamaktan başka bir şey düşünmemiştir. Hiçbiri insanı insan yapan şeyin şahsiyet olduğunu, bütün ilimlerin, bütün tecrübelerin yalnız bunu temine yaradığını anlamamıştır. Onun için bu nevi insanlardan

bahsedilirken boyuna birbirine uymaz sözler duyarız. Biri aptaldır derken öteki akıllı, biri ahlaksız derken diğeri haluk': der. Şu tarafı iyi ama bu tarafı çürük diye hükümler verilir. Bir insanın, bilgisi, düşünceleri, mantığı, ahlakı, hulasa her şeyiyle bir kül: olduğunu henüz anlayan yok. Bu muhtelif taraflar bir insanda ne kadar ayrı çehre gösterirse göstersin, bir noktada birleşir ve bir ahenk vücuda getirirler. O nokta da şahsiyet dediğimiz şeydir. İşte bunun için ben bu yarım, bu iğreti, bu zavallı ve gülünç adamlarla ahbaplık etmekten sıkılıyorum. Buna mukabil, piyano dersi verdiğim sekiz yaşındaki bir çocuk, eğer ailesi tarafından gayret edilip daha bu yaşta kuşa benzetilmemiş ve tabii halinde inkişafa bırakılmamışsa, benim gözümde birçok büyük muharrir ve mütefekkirlerden daha alaka verici bir mahluktur. Bir garson, bir kayıkçı, şahsi fikirleri olmak, gördüğü ve öğrendiği şeyleri kendine mal etmek bakımından, bizim bu münevverlerin hepsinden üstün ve kıymetlidir. Konuşurken birçok şeyler öğrenirim ve karşımda bir insan görürüm, hazin ve geveze bir kukla değil... Siz onları uzaktan bir şey zannettiniz, fakat yavaş yavaş ne mal olduklarını gördünüz... Hiç hayret etmeyin... Hatta onların küstah ve mütecaviz hallerini bile mazur görün... Çünkü alelade bir insan bile olmadıkları halde kendilerine bir de münevver insan payesi verilince ve hayattaki mevki ve itibarlarını kaybetmemek için bu sıfatı akla hayale gelmeyecek hokkabazlıklarla muhafazaya mecbur kalınca, pek tabii olarak dalavereci olacaklar, ahlaksızlaşacaklar ve mütemadiyen birbirlerinin kıymetsizliklerini ortaya vurarak kıymetsizliğin esas olduğu kanaatini uyandıracaklar... Bereket versin herkes böyle değil... Daha sarp yollardan yürüyen fakat buna mukabil insan denecek bir insan olmak isteyenler de var... Belki pek az... Ama var... Unutmayın ki, dünyada en korkunç şey, ümidini kaybetmektir. Bu söylediğim gibilerin az ve henüz kendilerini tam göstermemiş olması, günün birinde iyinin, doğrunun ve kıymetlinin hâkim olacağından ümidi kesmeyi icap ettiremez... Bugün şurada burada teker teker yaşayan ve çalışanlar yarın birleşince bir kuvvet olacaklar ve en kuvvetli silahı; haklı olmak silahını ellerinde tutacaklardır.”

Macide yanındaki adama hayretle bakıyordu. Birdenbire, Bedri'yi kolundan yakalamış ve bu şekilde kim bilir ne kadar yürümüş olduğunu fark etti. Her zaman Ömer'i tuttuğu yerden, dirseğinin biraz üstünden yakalamıştı. Süratle elini çekti. Bedri'nin sitem dolu gözlerle kendisine

baktığını hissederek başını yere çevirdi. Bir erkek yanı başında uzun uzun konuşmuştu. Fakat bu sefer Ömer'i dinlerken olduğu gibi elinde olmayarak bir sarhoşluğa düşmüyor, kafasında birtakım düğümlerin çözüldüğünü, iradesinin, kaybolacağı yerde, daha kuvvetlendiğini görüyordu.

Bu sırada tevkifhanenin önüne gelmiş bulunuyorlardı. Macide birdenbire cebindeki mektubu hatırladı. Nefesi tıkanır gibi oldu ve tekrar Bedri'nin koluna sarıldı. İçeri girince hiç beklemedikleri bir haberle karşılaştılar. Kendilerini tanıyan bir gardiyan Bedri'nin yanına sokuldu:

“Ömer beyi göreceksiniz değil mi?” dedi. “Kendisi rica etti. Siz kalacakmışsınız, hanımefendi gidecekmiş. Yalnız sizinle görüşmek istiyor... Hanım gitmezse çıkmam diyor!”

İkisi de şaşırdılar. Macide kendini daha çabuk toparladı:

“Peki... Siz kalın... Ben sizi beklerim!.. Nerede isterseniz... Bana anlatırsınız... Bütün bunlara sebep neymiş?” dedi. Sultanahmet meydanının karşısındaki (o kahvelerden birinde oBedri'nin kendisini obulmasını kararlaştırdıktan sonra çabuk adımlarla ve başını lüzumundan biraz fazla dik tutarak odadan çıktı.

Gardiyan Ömer'i getirdi. Gene tıraşı uzamıştı. Hastaymış da sesi çıkmıyormuş gibi eliyle işaret ederek Bedri'yi çağırdı. Karşılıklı iki iskemleye oturdular. Ömer hemen söze başladı:

“Bedri... Kısa kesmek lazım. Vaktim yok. Beni hiç itiraz etmeden dinle. Beni seviyorsan —ki bunu bilmem— ve Macide'yi seviyorsan —ki bunu tahmin ederim— dediklerimi yaparsın. Her zamanki gibi, bir anda düşünülüp verilmiş kararlardan bahsetmeyeceğim. On günden beri bu mesele üzerindeyim. On günden beri kendi kendimle hesap görüyorum. Müthiş açığım çıktı... Alay etme... Gayet ciddi ve doğru söylüyorum. Otuza yaklaşmaktayım... Bugüne kadar ne yaptığımı düşündüm. Bir sıfırdan başka netice alamadım. Hayatta hiçbir şey yapmış olmamak gibi korkunç ve utandırıcı bir şey var mı? Son zamanlara kadar “Fena bir şey yapmıyorum ya!” der ve kendimi temize çıkarmaya çalışırdım. Fakat hadiseler gösterdi ki, fena olmayışım tesadüf eseriymiş, fırsat düşmemiş, zaruret olmamış. Nitekim hayatın ilk çelmesinde yuvarlanıverdim. İyilik demek kimseye kötülüğü dokunmamak değil, kötülük yapacak cevheri içinde taşımamak

demektir. Bende bu fena cevher fazla miktarda mevcutmuş. Belki herkeste var... Fakat insan olan onu söküp atmasını, yahut boğmasını biliyor... Dokunmadan bırakmak, bir gün başını kaldırmasına meydan vermek olur... Sana ahlak vaazı edecek değilim. Yalnız, benim gibi eş dost arasında akıllı geçinen bir insanın nasıl olup da bu kadar manasız ve bomboş bir gençlik geçirdiğine herkesten evvel kendimin hayret ettiğimi söyleyeceğim... Evvela bunun farkında değildim. Kendilerini derecesiz bir zekâ ve kabiliyete sahip sayan arkadaşların arasında, mukaddes ve mağrur bir aptallığa sırtımı vererek yaşıyor ve sırf bununla mühim bir şey yaptığımı sanıyordum. Ne gayem, ne düşüncem vardı. Zekâm bütün kuvvetini, içinde bulunduğu ana sarf ediyordu. Yerinde bir cevap, keskin bir nükte bütün hakikatlere bedeldi. Böyle günübirlik bir fikir hayatının tabii bir neticesi olarak tezatlara, manasızlıklara, hatta edepsizliklere düşüyordum. İsteyip istemediğimi doğru dürüst bilmediğim, fakat neticesi aleyhime çıkarsa istemediğimi iddia ettiğim bu nevi söz ve fiillerimin daimi bir mesulünü bulmuştum: Buna içimdeki şeytan diyordum; müdafaasını üzerime almaktan korktuğum bütün hareketlerimi ona yüklüyor ve kendi suratıma tüküreceğim yerde, haksızlığa, tesadüfün cilvesine uğramış bir mazlum gibi nefsimi şefkat ve ihtimama layık görüyordum. Halbuki ne şeytanı azizim, ne şeytanı? Bu bizim gururumuzun, salaklığımızın uydurması... İçimizdeki şeytan pek de kurnazca olmayan bir kaçamak yolu... içimizde şeytan yok... içimizde aciz var... Tembellik var... İradesizlik, bilgisizlik ve bunların hepsinden daha korkunç bir şey: hakikatleri görmekten kaçmak itiyadı var... Hiçbir şey üzerinde düşünmeye, hatta bir parçacık durmaya alışmayan gevşek beyinlerimizle kullanmaya lüzum görmeyerek nihayet zamanla kaybettiğimiz biçare irademizle hayatta dümensiz bir sandal gibi dört tarafa savruluyor ve devrildiğimiz zaman kabahati meçhul kuvvetlerde, insan iradesinin üstündeki tesirlerde arıyoruz. Bu böyle devam edip gidecekti, fakat tesadüf karşıma Macide'yi çıkardı. Onu nasıl sevdiğimi, ne kadar sevdiğimi anlatacak değilim... Dünyada hiç kimsenin aynı şeyleri aynı kuvvette duyamayacağını zannediyorum. Onda öyle birtakım haller gördüm ki, benim saatlerce birçok insanlarda arayıp bulamadığım ve yok farz ettiğim şeylerdi. Onda bizim gibi olmayan, olduğu gibi görünen ve bir şeyler olan bir insan buldum. Derhal kendimi düzeltmek, ona layık bir hale gelmek icap etmez miydi? Yapamadım ve bu aczimi içimdeki şeytana hamlettim. Halbuki tembel ve iradesizdim. Başka bir şey değil... Hayvan

taraflarımı avuçlarıma almaya, kafamla hareket etmeye alışmamıştım. Basit, çocukça birtakım hürriyetleri insan olmaktan daha ehemmiyetli buluyordum. Ne kadar seversem seveyim, bir kişiye bağlı kalmak bana garip geliyordu... Sokakta gördüğüm kadınlara dikkatli bakmaktan kendimi alamıyordum. Buna rağmen korktuğum derecede düşmedim. Bu benim adamlığımdan değil, Macide'nin şahsiyetinin benim üzerimde, istemesem bile gene mevcut olan, tesirindendi. Fakat o müsamere akşamı iş çığırından çıktı. Orada bizim eski arkadaşları; beraber okuduğumuz, koridorlarda gevezelik ettiğimiz, gezintilerde oynadığımız kızları, hatıralarımda yer tutan bir hayat devresinin canlı mümessilleri olarak görünce derhal her şeyi unuttum... Belki sana Macide anlatmıştır... İçtim ve beni seven bir insanın yanında yapılmayacak kadar sululaştım. Karım buna da tahammül edecekti... İş sadece sululuktan ibaret olsaydı!.. Fakat ben daha ileri giderek bayağılaştım... Saygısızlaştım ve etrafın çirkefliğinden bunalacak halen gelen Macide'yi yapayalnız bıraktım... Dahası var... Onu iğrendiren bu muhitin bana hiç de yabancı olmadığını, beni hiç de sıkmadığını ve tiksindirmediğini göstermiş oldum... Bunların tamiri kabil değildi... Ben aptal değilim... Her şeyin bittiğini ve Macide'nin bana inanarak sokulmasına imkân kalmadığını derhal anladım... Artık kendime ve ona vereceğim bütün sözlerin gülünç olacağını biliyordum. Çünkü daha birkaç saat evvel, hayır cemiyeti odasında seni dinlerken kafamda yeni birtakım hakikatlerin belirdiğini sezmiş ve kendimi yeniden bir tartıp toparlamaya karar vermiştim. Bu kararın verilmesiyle unutulması bir oldu... Şimdi kendime herkesten evvel ben inanmıyorum. Tamamıyla değişeceğim... Muhakkak... Fakat ne zaman? Senelerce süren bir mücadeleden sonra mı? Yoksa hiç muvaffak olamayarak bu manasız varlığı taşımakta devam mı edeceğim? Ne olursa olsun, Macide'yi böyle bir hayata iştirak ettirmek cinayettir. Sonu nereye varacağını bilmediğim bu yolda onun beraber yürümesini isteyemem, hatta o istese ben kabul etmem. Bu son günlerde kendimi hesaba çektiğim zaman namuslu bir insanın yüzüne bakamayacak kadar günahlarla yüklü olduğumu da gördüm... Bak... Veznedar nerede? Size hiçbir şey söylemediğim halde onu araştırdım, evlerini bulup önünde dolaştım. Harap yüzlü bir kadınla mağmum: çocuklardan başka bir şey görmedim! Nereye saklı? İnsanlara lanet savurup dolaşıyor mu, yoksa bir denizde ak saçlarını yeşil yosunlarla birlikte dalgalandırarak uykulara mı daldı?.. İnsan bütün bu pislikleri ancak yalnız başına ve dövüne dövüne, didine didine üstünden atabilir... Ama yalnız başına... Kimseye bir şey sıçratmadan... oİşte (Macide'yle olan nikâh evrakımız.. Henüz neticelenmedi... Artık lüzumu da kalmadı. Hepsini yırtıp atıyorum... Yalnız şu küçük vesika resmi bende kalsın... Bu kadar bir zaaf da çok görülmez... Denilebilir ki: Genç kadın sensiz ne yapsın? Nereye gitsin? Bunu senin demeyeceğine eminim... Sen hepsini halledeceksin... Nasıl isterseniz öyle yapın... İstersen onu al, bir kardeş gibi yanında tut, istersen onunla evlen... Beni dünyada mevcut farz etmeyin... Tamamıyla ayrı yollara ve ayrı dünyalara gideceğiz... Ben bir molozdan bir adam yapmaya çalışacağım... Bir gün, belki on sene oluyor, bir hocam bana: “Zekânı mirasyedi gibi harcıyorsun!? demişti. Doğru... Zekâmı har vurup harman savurdum ve nihayet iflas ettim... Hiçbir şeyim kalmadı... Ben zekâyı radyum gibi bitip tükenmez bir cevher sanıyordum... Onun insan eliyle yetişip gelişen bir şey olduğunu düşünmüyordum... Adam olmak değil, enteresan olmak; bir şey yapmak değil, bir şey yapanlara istihfafla*2: bakacak bir yere çıkmak istiyordum... Halbuki bugün sonsuz zaman ve mesafenin içinde ben neyim? Bir solucandan, bir ayrık kökünden daha ehemmiyetsiz, daha değersiz, daha lüzumsuz bir mahlukum...”

Ömer bitkin bir halde sustu. Ağzı, gözleri, hatta derisi kuruyup gerilmiş ve neredeyse çatlayacakmış gibi bir hal almıştı. Bedri arkadaşının ellerini tutarak okşamak istedi. Ömer hemen geriye çekilerek:

“Ben bugün tahliye edileceğim!..” dedi. “Müddeiumumilikten emir geldi, tevkifhane müdürü muamelesini yapıyor... Şimdi çıkacağım... Onun için Macide'yi geri çevirdim... Beraber çıkıverirsek belki ayrılamam diye düşündüm. Yoksa onu son bir defa görmek isterdim. Hem ne kadar isterdim...”

Sesi titriyordu. Gözleri odanın beyaz badanalı duvarına dikilmişti. Büyük bir gayretle kendini topladı:

“Anlıyorsun, değil mi Bedri?” dedi. “Ne sen, ne Macide, beni asla aramayın... Benden bu lütfu esirgemeyin. Belki Balıkesir'e giderim. Belki başka bir köşeye çekilip kendimle uğraşır, yahut bizim muhitimizdekilere benzemeyen insanların arasına dalarak yeni bir hayata başlamaya çalışırım. Yalnız, geçmiş günlerimle bütün alakamın kesilmesi lazım... Kim bilir... Belki uzak bir günde, büsbütün başka insanlar olarak tekrar karşılaşırız ve

belki gülüşerek birbirimize ellerimizi uzatırız... Macide hakkında bir şey söylemeye lüzum yok... Onu bütün bir emniyetle sana bırakıyorum. Onu benim kadar ve sahiden sevdiğini, onu benden daha çok koruyabileceğini biliyorum... Göreceksin, yavaş yavaş sana alışacaktır... Fakat bir müddet bırakmak lazım... Bir erkek ona çok acı tecrübeler verdi, bunları unutmadan, kim olursa olsun, başka bir erkeğin fazla sokulmasını belki istemeyecektir... Sen bütün bunları daha iyi anlar ve düşünürsün... Onu bir doktor gibi tedavi et... Dünyada ondan daha harikulade bir mahluk yoktur... Bedri... Yemin ederim ki Macide'den daha kıymetli hiçbir şey mevcut değildir... Bunun kadrini bil...”

Hemen ayağa kalkarak arkasını döndü, gardiyanın uzattığı tahliye kâğıdını aldı ve kapıya doğru yürüdü. Bedri arkasından geliyordu. Sokağa çıkınca durdular. Ömer sağ kolunu dimdik uzattı. Bedri bu eli yakalayacağı yerde karşısındakinin boynuna sarıldı. Ömer'in kendi vücuduna sarıldığını ve bu esnada delikanlının her tarafının titrediğini hissetti.

Ayrıldıktan sonra Ömer hiçbir şey söylemeden deniz tarafına inen dar ve dik sokaklardan birine daldı. Bedri Macide'nin bekleyeceği kahvelere doğru ağır ağır yürüdü.

Ne yapacağını, Macide'ye bunları nasıl anlatacağını değil, sadece Ömer'i, arkadaşı Ömer'i, Macide'nin hâlâ sevdiği ve ihtimal hep seveceği Ömer'i düşünüyor ve onu, her şeye rağmen kendinden daha mesut buluyordu.

Genç kadın Bedri'yi görünce yerinden kalktı: “Ne yaptınız?” diye sordu.

“Ömer tahliye edildi... Fakat...” Bir müddet düşünerek kelime aradı. Sonra yüzünü başka tarafa çevirdi ve mırıldandı: “Fakat başını alıp gitti. Beni hiç aramayın!.. Ne sen, ne Macide.. dedi. Yalnız kalmak, yeni bir hayatı denemek istiyor... Kendini iki kişinin mesuliyetini yüklenecek kadar

* * *

kuvvetli hissetmiyor!..

Tekrar sustu, Macide de susuyor ve ötekine bakıyordu. Bir şey söylemeden yan yana yürümeye başladılar. Nihayet Bedri:

“Bunun böyle biteceği belliydi!” dedi.

Macide, daha ziyade kendi kendineymiş gibi mırıldandı: “Evet belliydi!”

Bedri başka bir şey söylemek istiyor fakat cesaret edemiyordu. Onun dudaklarının kımıldadığını gören Macide sordu:

“Ne dediniz?”

“Hiç... Şimdi size gideriz... ben Ömer'in eşyalarını alır, onun uğrayacağı bir yere bırakırım... Sonra...”

Tekrar tutuldu. Macide önüne bakıyor ve dinliyordu. Bedri bundan cesaret aldı:

“Ablam ölüm halinde!..” dedi... “Doktorlar bir iki günlük ömrü var diyorlar... Ondan sonra benim evime taşınır mısınız?.. Annem sizinle teselli bulur...”

Sonra manasız ve yersiz bir şey söylemiş gibi ürktü ve Macide'nin cevabını korku ile bekledi. Fakat genç kadın gayet tabii bir sesle: “Niçin ümidinizi kesiyorsunuz?” dedi. “Ablanız gençtir... Ben ona bakarım...”

Bedri deminki sözleriyle, ablasının mahut ziyaretini hâlâ unutmadığını anlatmıştı; Macide bunun için ilave etti:

“Ben her şeyi unuttum!”

Genç adamın ne kadar üzüldüğünü, ne kadar sıkıldığını görüyor ve ona acıyordu. Cesaret vermek için kolundan tuttu...

Sultanahmet'ten Alemdar yokuşuna doğru yürüdüler. Bir aralık Macide ensesinden çekilir gibi olduğunu sandı. Garip bir ses bu hisse mukavemet etmesini söylüyordu... Fakat dayanamayarak başını geriye çevirdi. Arkalarından, on beş yirmi adım uzaktan Ömer geliyordu. Macide'nin başını çevirmesiyle onun geriye dönmesi bir oldu... Şimdi, başı biraz öne doğru eğilmiş, ağır adımlarla tekrar yokuş yukarı çıkıyordu. Macide durakladı. Bedri'nin kolunu bırakmıştı. Kalbi deli gibi çırpmıyor, gözünün önünden bin bir türlü hayaller, manzaralar, insanlar, dumanlar, renkler geçiyordu... Fakat bu hal ancak bir an sürdü. Derhal kendini topladı. Tekrar Bedri'ye tutunarak:

“Hayır... Hayır... Gidelim!” dedi. Genç adam gözlerinde nihayetsiz bir hüzün ile başını salladı: “Evet... Gidelim...”

Birkaç adım yürüdükten sonra dönüp baktı ve Ömer'in ortadan kaybolmuş olduğunu gördü.

“Onu unutamayacaksınız!..” dedi. “Ondan ayrılamayacaksınız!”

Macide düşünceli gözlerle yanındakini süzdü. Sonra elini cebine sokarak Ömer'e yazmış olduğu mektubu çıkardı:

“Öyle değil Bedri...” dedi. “Ben ondan ayrılmaya daha evvel karar vermiş bulunuyordum... Her şeye rağmen!”

Dörde bükülü kâğıdı yanındakine uzatarak mırıldandı:

“Fakat beklemek lazım... Uzun zaman!”$kitap$, 1351) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- antigone (4 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('antigone', $kitap$Sophokles · Türkçesi: Sabahattin Ali$kitap$, array['tiyatro', 'klasik']::text[], '#4A3A2A', '#F6EEDC', null, $kitap${"tr": "Kral Kreon'un yasağına rağmen kardeşini gömmeye karar veren Antigone: vicdan ile devlet arasındaki çatışmanın ölümsüz tragedyası. Sabahattin Ali çevirisi ve önsözüyle.", "en": "Antigone defies King Creon to bury her brother: the timeless tragedy of conscience against the state, in Sabahattin Ali's Turkish translation.", "uz": "Qirol Kreonning taqiqiga qaramay akasini dafn etishga qaror qilgan Antigona: vijdon va davlat oʻrtasidagi abadiy fojia. Sabahattin Ali tarjimasida."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('antigone', 'tr', $kitap$Antigone$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'antigone' and lang = 'tr' and idx >= 4;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('antigone', 'tr', 0, $kitap$Önsöz (Sabahattin Ali)$kitap$, $kitap$SOPHOKLES
ANTİGONE
Türkçesi:
Sabahattin ALİ
ÖNSÖZ

Antigone tragedyası, Sophokles'in elde mevcut yedi dramının en eskisi olarak kabul edilmektedir. İlk defa, İsa'dan evvel 442 senesinde oynanmıştır. 123 tane tiyatro eseri yazmış ve bunların 24 tanesi ile birincilik almış olan Sophokles bu eserinde tamamiyle olgun bir sanatkâr olarak görünmektedir.

Antigone, Oidipus faciasının bir devamıdır:

Oidipus, babası Laios'u bilmeden öldürmüştür, Thebai'yı ejderhadan kurtarmış ve şehre hükümdar olmuştu. Yine bilmeden anası İokaste ile evlenmiş ve bu izdivaçtan iki erkek (Polyneikes, Eteokles) iki kız (Antigone, Ismene) çocuk doğmuştu. Uzun seneler tam bir saadet içinde yaşadıktan sonra birdenbire Thebai şehrine bir taun musallat oldu. Halk bu korkunç âfetten yılmış bir halde, felâketin sebebini arıyor, fakat Tanrıların neye kızdıklarını bir türlü anlıyamıyordu. Nihayet kâhin Teiresias, Oidipus'un ve halkın ısrarları karşısında, Tanrıların bu hiddetinin ancak Laios'un kaatili bulunduktan sonra yatışacağını söyledi. Oidipus bütün gayretiyle kaatili aramağa başladı. Fakat yine Teiresias'ın ağzından müthis hakikat öğrenildi. Bunun üzerine İokaste kendini astıâ Oidipus da gözlerini kendi eliyle kör etti.

Felâketlerin verdiği bir şaşkınlık içinde ve kör bir halde birkaç sene daha hükümdar olarak Thebai'da kalan Oidipus, mütemadiyen etrafındakilerin oyuncağı oluyordu. Günün birinde oğulları babalarının hükümdarlık haklarını da kısmağa kalktılar ve Oidipus'un ağzından müthiş bir beddua çıktı: kendisine yapılan hakaretlere karşılık olarak iki kardeş birbirinin kanına girecekti. Kızı Antigone ile beraber Thebai'yi terkeden Oidipus birtakım maceralardan sonra Kolonos'ta sakin ölüme kavuşunca Antigone Thebai'a döndü. Orada Oidipus'un oğulları Polyneikes ile Eteokles, babalarının bedduasına uğramamak için, her türlü çekişmeden kaçınıyorlar ve sırası ile birer sene hükümdarlık ediyorlardı. Fakat günün birinde Eteokles kendisini kâfi derecede kuvvetli hissederek, sırası geldiği halde hükümeti kardeşine devretmek istemedi, Polyneikes, Argos şehrine kaçtı, oranın hükümdarı Adrastos'un kızı ile evlendi ve diğer altı kumandanla birlikte Thebai'a karşı harbe girişti. Kâhinlerin bütün ihtarlarına rağmen bu yedi kumandan yedi kapılı Thebai'a karşı yürüdüler, şehri kuşattılar ve zaferden emin olarak hücuma kalktılar. Bu tehlikeli anda kâhin Teiresias, bir vatandaş kendini isteğiyle kurban ederse şehrin kurtulacağını, Oidipus'un öldürdüğü ejderhadan dolayı hâlâ Thebai'a kızgın olan Savaş Tanrısı Ares'in yumuşayacağını bildirdi. Bunun üzerine Kreon'un oğlu Megareus ejderhanın mağarasının üst tarafındaki surda kendini öldürdü ve şehrin talihini değiştirdi. Bu sırada surlara tırmanmış bulunan Argoslu muharip Kapaneus Tanrıların sarih emirlerine rağmen, şehri ateşe vermek istediği için, Zeus'un bir yıldırımı ile yere serildi. Oidipus'un oğulları Polyneikes ile Eteokles şehrin kapılarından birinin önünde karşılaşarak birbirlerini öldürdüler. Argos'lular da hep birden dağılıp kaçtılar.

Thebai şehrinin hükümdarlığı, en yakın akraba sıfatiyle, İokaste'nin erkek kardeşi ve ölen delikanlıların dayısı Kreon'a kaldı. Kreon derhal Eteokles için muhteşem bir cenaze merasimi yaptırdı, fakat tellâllar vasitasiyle ayrıca şu emri de halka bildirdi; düşmanların, bu meyanda Polyneikes'in cesedi çıplak olarak harp meydanında bırakılacak ve vahşi hayvanlara terk edilecekti. Ölüyü gömmeğe ve ona, ölülere mahsus merasim yaparak, saygı göstermeğe kalkışacak olanın cezası ölümdü. Böyle keyfî bir emre itaat edileceğinden kendisi de şüphe ettiği için Polyneikes'in cesedinin başına nöbetçiler koydu.

Böyle bir emir hem Yunanlıların umumiyetle kabul ettikleri âdet ve kanunlara aykırı idi, hem de kızkardeşinin oğlu gibi yakın bir akrabasına ve şehrin eski hükümdarına, sarih haklarını silâ kuvvetiyle elde etmek istedi diye, ölümünde hakarete kalkışmak kabalık ve hissizlikti. Böyle bir hareket aynı zamanda Tanrılara karşı da bir cürüm teşkil ediyordu: Çünkü Tanrılar ölülerin gömülmesini herkes için, bilhassa ölünün akrabaları için mukaddes bir vazife sayıyorlardı. Kreon'un mânasız bir gurur ve ihtirasa kapılarak ilân ettirdiği yasak bu yüzden şehirde umumi bir memnuniyetsizliğe ve halk arasında homurdanmalara sebeb oldu. Antigone bu haberi duyar duymaz, her tehlikeyi göze alarak, sevgili kardeşini gömmeğe ve ona karşı mukaddes kardeşlik vazifesini yapmağa karar verdi.

Antigone tragedyası işte buradan başlamaktadır.
Eski Yunan has isimlerinin yazılışı hakkında not

Yunan eserlerinin tercümesinde Tanrı, insan ve memleket isimlerini, asıllarındaki imlâya uygun bir surette yazmağı muvafık bulduk: bunun için de bugün Avrupa milletlerinin hemen hepsinde kullanılan transcription usulünü aldık. Yunancanın her harfi, aşağıdaki cetvelde gösterildiği gibi, tek veya çift harflerle karşılanmıştır Th ve kh gibi harfleri kullanmağa lüzum vardı; çünkü Yunancanın Θ sını da Τ sunu t ile gösteremezdik, ikisini ayırmak zaruri idi. X için de sadece h harfini alsaydık Yunancada sesli harflerin önüne bazen gelen ' işareti ile karışması kabildi.

Ph çift harfine gelince, Yunancanın F harfini Avrupalılar öteden beri böyle gösterirler; vaktiyle Romalılar da öyle göstermişlerdir; demek ki o harfin telâffuzu Romalıların f harfinin telâffuzuna tamamiyle uymuyormuş.

Romalılar ve bugünkü Avrupa milletleri yunancanın Ξ harfini de x ile gösterirler; fakat x harfi bizim alfabemizde yoktur; onun için bunun yerine ks çift harfini kullanmağı daha münasip bulduk.

Yunanca isimlerde y harfi sessiz değil, sesli harftir ve yunancanın Y harfini gösterir; ü okunması lâzımdır. Maamafih bu telâffuz mutlak değildir; bugünkü Yunanlılar onu i okumaktadırlar.

Çift sesli harfleri de gene çift olarak gösterdik. Ancak (ou) yerine yalnız bir u koyduk; bu, şimdiki milletlerarası transcription'da da böyledir.$kitap$, 306) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('antigone', 'tr', 1, $kitap$Antigone — 1. kısım$kitap$, $kitap$KİŞİLER
ANTİGONE
İSMENE Oidipus ile İokaste'nin kızları
KREON Thebai hükümdarı
EURYDİKE Karısı
HAİMON Çocukları, Antigone'nin nişanlısı
TEİRESİAS Kâhin
KORO Thebaili ihtiyarlar
MUHAFIZ
HABERCİ
HİZMETKÂRLAR
ANTİGONE

(Thebai'de hükümdar sarayının önü)

ANTİGONE - İsmene, kardeşim, bana en yakın insan! Acaba Oidipus'tan miras kalıp da Zeus tarafından bizim hayatımızda acısı çıkarılmıyan başka bir felaket daha var mı? Çünkü hiçbir ıstırap, hiçbir dehşet, hiçbir acı, hiçbir zillet yok ki, bunu şimdiye kadar biz iki talihsiz görmüş olmayalım. İşte bugün yine Kumandanın bütün halka ilân ettiği bu emirler nedir? Biliyor musun? Sen de duydun mu? Yoksa düşmanlarımızın sevdiklerimize kötülük etmek üzere olduğundan hâlâ haberin yok mu?

İSMENE - İki kardeşimiz de aynı günde biribirlerini öldürerek elimizden gittiğinden beri sevdiklerimize dair ne iyi, ne de kötü hiçbir haber duymadım. Argos'luların ordusu çekildiği geceden beri, beni ne mesut, ne de bedbaht edecek bir şey işitmedim.

ANTİGONE - Ben de bunu sezmiştim, bunun için seni dışarıya, saray kapısının önüne çağırttım ki, kimse duymadan sana haber vereyim.

İSMENE - Ne var? Alnında karanlık düşüncelerin izi dolaşıyor.

ANTİGONE- Kreon, kardeşlerimizden yalnız birine gömülme şerefini bahşedip ötekini mezardan mahrum etmedi mi? Diyorlar ki, Eteokles'i mukaddes kanunlara ve âdetlere uyarak, ölüm diyarına şerefiyle gitmesi için toprağın kucağına bıraktırmış; fakat diyorlar ki, Polyneikes'in yerlere serilen zavallı cesedini hiçbir vatandaşın mezara koymamasını, hiç kimsenin onun için matem tutmamasını, mezarsız ve matemsiz bırakılarak, daha şimdiden bu zengin ziyafete gözlerini diken kuşlara terk edilmesini ilân etmiş. İşte, diyorlar ki, iyi kalpli Kreon'un sana ve bana -bilhassa bana- açıkça bildirdiği bu imiş. Meseleyi icabettiği şekilde kavramıyanlara iyice anlatmak için bizzat kendisi de geliyormuş; ve bu emre aykırı hareket edilmesini küçümsemiyecekmiş; bunu yapana alenen taşlanarak öldürmek cezası konmuş. İşte başımıza gelenler. Şimdi asil bir soyun asil çocuğu musun, yoksa soysuz musun, bunu göstereceksin.

İSMENE - Fakat, zavallı kardeşim, iş böyleyse ben bunun önüne geçmek veya bir çare bulmak için ne yapabilirim?

ANTİGONE - Benimle el birliği yapar mısın? Bunu soruyorum.

İSMENE - Nasıl bir tehlikeye atılmak istiyorsun? Neler yapmayı tasarlıyorsun?

ANTİGONE - Ölüyü benimle beraber oradan kaldırmaya yardım eder misin?

İSMENE - Yasağa rağmen onu gömmek mi istiyorsun?

ANTİGONE - Evet, sen istemesen bile ben, benim ve senin öz kardeşimizi gömmek istiyorum. Çünkü kimsenin bana vefasız demesini istemiyorum.

İSMENE - Çılgın, Kreon'un sözüne karşı mı duracaksın?

ANTİGONE - O, benim olan şeyi benden alamaz.

İSMENE - Ah kardeşim, düşün bir kere, zalim talih babamızı nasıl zillet içinde elimizden aldı, nasıl kendi ayıplarını kendi ortaya dökerek kendi elleriyle kendi gözlerini çıkardı, anası ve karısı - ikisi de de aynı şahıstı - kendini asarak günahkâr hayatına nasıl bir son verdi ve kardeşlerimizin ikisi de, aynı günde, biribirlerine kıyarak, beraberce ve biribirlerinin eliyle nasıl yürekler acısı bir ölüme kavuştular. Şimdi biz ikimiz kaldık. Bak, eğer kanuna aykırı hareket edip hükümdarın hükmüne ve kudretine karşı gelirsek ne korkunç bir ölümle öleceğiz. Hayır, bize yakışan, kadın olduğumuzu ve erkeklere karşı mücadele için yaratılmadığımızı düşünmektir. Hem sonra böyle sert bir hükümdarın tebası olduğumuz için bunlara, hatta daha beterine tahammül etmemiz lâzımdır. Bunun için, toprak altında yatanlara yalvaracağım. Ve zor karşısında böyle yaptığım için beni affetmelerini dileyerek. Başımızdakilere boyun eğeceğim. Çünkü yapamıyacağım işlere kalkışmak akıl kârı değildir.

ANTİGONE - Artık ısrar etmiyorum, hatta kendiliğinden bana yardım etmek istesen bile kabul etmiyeceğim. Sen bildiğini yap, ben onu mezarına koyacağım. Bunu yaptıktan sonra ölürsem ne mutlu bana. O zaman, sevdiğim insanın yanında dinlenirim ve onun yüzünden yaptığım bu aziz suç için o da beni sever. Dirilerden çok ölülerin hoşuna gitmek isterim. Çünkü onların yanında ebediyen kalacağım. Sen işine gelirse, tanrıların katında şerefli olanı hor görebilirsin.

İSMENE - Benim onu hor gördüğüm yok. Yalnız devlete karşı koymak elimden gelmez.

ANTİGONE - Sen bahane arıya dur. Ben aziz kardeşime bir mezar kazmaya gidiyorum.

İSMENE - Eyvah, zavallı, senin için ne kadar korkuyorum.

ANTİGONE - Benim için hiç üzülme. Sen kendi başına gelecekten sakınmaya bak

İSMENE - Pekâlâ, fakat hiç olmazsa bu niyetini başka kimseye açma, gizli tut, ben de öyle yapacağım.

ANTİGONE - Ah, istersen bağıra bağıra ilân et. Susarsan ve bunu herkese bildirmezsen senden daha çok nefret edeceğim.

İSMENE - Tüyler ürperten şeyler yapmak için ne kadar ateşli bir kalbin var?

ANTİGONE - Fakat ben hoşlarına gitmek istediğim kimselerin hoşuna gittiğimi biliyorum.

İSMENE - Eğer başarabilirsen! Fakat sen imkânsız bir şey yapmak istiyorsun.

ANTİGONE - Pekâlâ, elimden gelmezse vazgeçerim.

İSMENE - İmkânsız şeyleri yapmağa yeltenmek doğru değildir. ANTIGONE - Böyle konuştukça senden daha çok nefret ediyorum; aynı zamanda o ölünün de haklı olarak ebedî nefretini kazanacaksın! Bırak da ben bu düşüncesizliğimle o korkunç âkıbete uğrıyayım. Başıma gelecek her felâkete rağmen bir şey bana kalacaktır: güzel bir ölüm.

İSMENE - Öyleyse dilediğini yap. Sen bir çılgınsın, fakat sevdiğin kimselerin hakiki bir dostusun 2 Dirke, Thebai civarında bir pınarın ve bir derenin ismidir.

'(Her ikisi de ayrı taraflardan çıkarlar. Koro girer.)

KORO - Parla ey güneş, ey güzel ışık, yedi kapılı Thebai şehri sene evvelce hiç böyle görmemişti. Nihayet bugün keyifle meydana çıktın, altın günün içinde göründün. Dirke ırmağının coşkun sularında dolaştın. Ve Argos'tan silâhlanıp gelen beyaz kalkanlı düşmanını, dizginleri koyuverip alabildiğine kaçmaya sevk ettin.

Bu düşmanı Polyneikes bize karşı ve haksız bir dava için ayaklandırmıştı ve Kartal gibi acı sesler çıkararak yurdumuza saldırıyorlardı. Kalkanlarının kar gibi beyaz kanadlarına sığınmışlar ve bol bol silâhlanmışlardı. At yeleli miğferleri vardı.

Çatılarımızın üstünde, yükseklerde süzülüyorlardı. Öldürücü mızraklariyle, açılmış kocaman bir ağız gibi, yedi kapımızın dileklerini tehdid ediyorlardı.

Fakat korkunç ağzının hırsını kanımızla söndüremeden ve kulelerimizin etrafını Hephaistos'un çıralı alevleri sarmadan kaçtı.

Şimdi kartalın arkasından Ares'in yıldırımları gürlüyor ve yaman dövüşen Thebai ejderhasını yenemiyeceğini ona anlatıyordu. Yüksekten atan mağrurlardan nefret eden Zeus, onların coşkun bir nehir gibi saldırdıklarını ve mânasız bir gururla altın silâhlarını şakırdattıklarını görünce, mazgallara ilk tırmanan ve orada zafer naraları atan adama ateşini fırlattı.

Ve o, elindeki meşale, kudurmuş gibi çılgın bir cüretle bize kin ve nefretini haykırmak üzereyken gürültü içinde yuvarlanıp yere düştü. Haklıların kudretli yardımcısı, Harb Tanrısı Tres başkalarına da başka türlü haddini bildirdi. Yedi kapıya yedi kumandan dikilmişti. Mert merde karşıydı. Bunlar silahlarını muzaffer Zeus'a bıraktılar. Yalnız, aynı anadan doğan ve aynı kanı taşıyan iki kişi kin içinde, birbirlerine aynı kuvvette iki mızrak fırlatarak müşterek bir ölümde birleştiler.

Fakat bu sırada şanlı Tanrıça Nike zafer arabalariyle dolu Thebai şehrine neşe içinde tekrar geldi.

Bunun için artık bugün harbi hiç düşünmiyelim. Bütün mâbetlere her gece şarkılar söyliyerek gidelim ve danslarıyle Thebai'yi yerinden oynatan Bakkhos bize rehberlik etsin.

İşte bakın, Kreon, Menoikeus'un oğlu, yurdun bugünkü hükümdarı. Tanrıların sebebolduğu yeni hadiseler üzerine buraya geliyor. Acaba nasıl bir karar onu, tellal çağırtarak burada ihtiyar meclisini toplamaya sevk etti?

KREON - Yurttaşlarım. Tanrılar, çetin fırtınaların kucağına düşmüş olan şehrimizi tekrar selâmete çıkardı. Ben de şimdi herkesten evvel sizleri buraya topladım. Çünkü Laios'un tahtını ve devletini nasıl her zaman mukaddes tuttuğumuzu ve ondan sonra şehrimizi idare eden Oidipus'a ve o aramızdan ayrılınca da oğullarına nasıl değişmez bir sadakat gösterdiğinizi biliyorum. Şimdi onların ikisi de biribirlerini vurup uğursuz cinayetin eliyle aynı günde ve beraberce öldükten sonra, ölenlerin en yakın akrabası sıfatiyle devletin idaresi ve krallık tahtı bana kaldı. İdareye ve kanunlara tanış olduğumuzu henüz göstermemiş bulunan herhangi bir adamın fikrini, huyunu ve mizacını bilmek hakikaten güçtür. Benim gözümde, şehrin idaresini eline aldığı halde, her zaman en iyi tedbirlere başvurmaktan çekinen; hatta, korkaklığı yüzünden susmayı tercih eden bir adam dün de, bugün de en fena bir rehberdir; ve yurdunun menfaatlerini ihmal ederek dostlarını düşünen kimse de, benim gözümde pek aşağıdır. Fakat ben -her yerde hazır ve nazır olan zeus şahit olsun ki- vatandaşlarının saadetini bozacak bir şeyin yaklaştığını görünce asla susmıyacağım ve vatanımın düşmanlarından kendime dost seçmiyeceğim. Şunu iyi bilirim ki, bizim selâmetimizi gözeten bu vatandır, ve ancak onun emniyetli kucağında sahiden dostlar elde edilebilir. Ben de bu şekilde hareket ederek Thebai'yi yükselteceğim. Oidipus'un oğulları hakkında tellâl vasitasiyle halka ilân ettirdiğim şey de bununla alâkalıdır. Atalarımın yurdu için ölen Eteokles, kahramanlığının mükafatına müstahak olarak, mezara gömülecek ve ölüler diyarına giden en iyi insanlara yapılan bütün âyinler ona da yapılacaktır. Fakat bütün şehre ilân edildi ki, sürgünden dönerek bu vatanı ve atalarının Tanrıların ateşe verip yok etmek isteyen, intikamını akrabalarının kaniyle söndürmek ve sizi kölelik zincirlerine vurmak isteyen Polyneikes için hiç kimse matem tutmıyacak ve mezarında âyin yapmıyacaktır. Hayır, cesedi mezara konmıyacak ve köpeklerle kuşlar tarafından iğrenç bir şekilde yenecektir. Bunu böyle istiyorum. Mücrimler hiçbir zaman benden iyilerin gördüğü mükâfatı görmiyecektir. Fakat vatanın iyiliğini isteyen herkes, ölümünde de, hayatında da, benden her zaman en yüksek itibarı görecektir.

KORO BAŞI - Ey Kreon, Menoikeus'un oğlu, demek şehrimizin dostu ile düşmanını biribirinden ayrı tutmak istiyorsun! Ölüler hakkında da, biz yaşıyanlar hakkında da her emri vermek senin elindedir.

KREON - Siz de benim emirlerimin gözcüsü olun.

KORO BAŞI - Bu işi bizden daha gençlerin sırtına yükle.

KREON - Ölüyü kimin bekliyeceği tâyin edildi.

KORO BAŞI - Öyleyse neden bunu başkalarına da emrediyorsun?

KREON - Emrime aykırı hareket edilmesine mani olmak için.

KORO BAŞI - Hiç kimse bile bile ölüme atılacak kadar çılgın değildir.

KREON - Doğru; böyle bir şey yapanın cezası ölümdür. Fakat kazanç hırsı çok defa insanları felâkete sürüklemiştir.

(Bir muhafız gelir)

MUHAFIZ - Efendimiz, buraya nefesim kesilmiş bir halde geliyorsam, bunun hızlı koşmaktan olduğunu söyliyecek değilim. Büyük bir endişenin doğurduğu tereddütler beni sık sık, yolumdan alıkoydu ve tekrar geri dönmek için, sık sık durakladım. Çünkü ruhum mütemadiyen bana şöyle diyordu: Bedbaht, cezanı bulmaya mı gidiyorsun? Sefil daha duruyor musun? Kreon bunu başka birinden duyarsa onun hiddetinden nasıl kurtulursun? Kendi kendime böyle mücadelelerde bulunarak güçlükle ilerlerdim ve bu kısa yolu bu kadar uzattım. Fakat nihayet buraya, sana gelmek kararı galebe çaldı. Fena bir haber de getirsem, söylemek lâzım. Çünkü sımsıkı sarıldığım bir tek ümidim var. Alnımda yazılı olandan başkası başıma gelmez.

KREON - Ne var? Seni bu kadar telâşa düşüren nedir?

MUHAFIZ - Evvelâ bırak da başıma gelenleri anlatayım! Bu işi ben yapmadım, yapanın kim olduğunu da görmedim. Beni bu yüzden cezalandırmak haksızlık olur. KREON - Pek ihtiyatlı konuşuyorsun, ve anlatacaklarına pek dolambaçlı yollardan gidiyorsun. Herhalde iyi bir haber getirmedin.

MUHAFIZ - Evet. İnsan fena haberleri kolay kolay söyliyemiyor.

KREON - Ne söyliyeceksen söyle, sonra buradan çekil git.

MUHAFIZ - Söylüyorum işte; biraz evvel meçhul biri ölüyü, cesedine kuru toprak serperek ve âdetlerin emrettiği şekilde takdis ederek gömdü. Sonra ortadan kayboldu.

KREON - Ne dedin? Dünyada kim bunu yapmaya cesaret edebilir?

MUHAFIZ - Bilmiyorum, ortada ne kazılmış bir yer, ne de küreklenmiş bir toprak vardı. Yer kaskatı idi. Ne tekerlek izleri, ne de bir çatlak görünüyordu. Bu işi yapan hiçbir iz bırakmamıştı. Sabahın ilk nöbetçisi bize bunu gösterdiği zaman şaşırdık, hayret içinde kaldık. Çünkü ölü orada tanınmaz bir halde yatıyordu. Gömülü değildi, yalnız cezayı hafifletmek ister gibi, ince bir toz tabakasiyle örtülmüştü. Cesedi bürüklemeğe gelmiş hiçbir vahşi hayvanın, hiçbir köpeğin izi görülmüyordu. O zaman herkes hiddetle birbirine bağırmıya başladı. Her nöbetçi öteki nöbetçiyi kabahatli buluyordu, ve nerede ise dövüşmeğe kadar varacaklardı. Buna mani olacak kimse de yoktu, Çünkü orada bulunan herkes kabahatli idi; fakat kimsenin bu karanlık işteki alâkasını ispat etmeğe imkân yoktu. Hiçbirimizin bunu yapmadığını, böyle bir şey yapmayı tasarlıyan ve yapan bir kimse ile bildik olmadığımızı ispat için kızgın demiri taşımağa, ateşin içinden geçmeğe, tanrılara yemin etmeğe hazırdık. Nihayet, araştırmadığımız hiçbir taraf kalmadıktan sonra, aramızdan biri bir teklifte bulundu ve herkesin yüzü korkudan toprağa çevrildi. Çünkü kendisine itiraz edecek halde değildik. Fakat dediğini yaparsak ne faydası olacağını da bilmiyorduk. Hiçbir şey saklamadan gelip sana bütün felâketi anlatmamızı söylüyordu. Bu fikir kabul edildi. Fakat kura çekildiği zaman kader bu işi ben zavallıya yükledi. İşte, istemiye istemiye geldim ve istenmediğimi de biliyorum. Çünkü fena haber getirenleri hiç kimse sevmez.

KORO BAŞI - Efendimiz, deminden beri bir şey düşünüyorum; bu işi bir Tanrı yapmış olamaz mı?

KREON - Sus, hiddetimi taşırmadan sus! Sonra ihtiyar olduğun kadar da budala olduğun meydana çıkacak. Söylediklerin tahammül edilmez bir şey: gûya Tanrılar böyle bir ölüyle alâkadar olurlarmış! Etrafı sütunlarla çevrili mâbetleri bütün adaklariyle birlikte alevler içinde yakmaya, memleketi ve kanunları yıkmaya gelen böyle bir adamı, hizmetine mükâfat olarak, tanrılar toprağın altına kabul ederler mi sanıyorsun? Tanrıların kötülere itibar ettiğini ne zaman gördün? Hayır, böyle bir şey olamaz. Biraz evvel şehirde bazılarının memnuniyetsizliklerini saklıyarak arkandan homurdandıklarını, gizlice kafalarını salladıklarını ve sadık tebaalar gibi başlarını boyunduruğa uzatmadıklarını gördüm. Anlıyorum ki onlar muhafızlara para vererek bu fena işe sürüklenmişler. Çünkü insan oğlunun hiçbir icadı para kadar fesat verici değildir. Ülkeleri harap ve yerle bir eden odur; dessaslığı öğreterek mertliği bozar ve böylece asil ruhları fenalığın menfur yoluna saptırır. İnsanları her türlü hileye başvurdurur ve onlara her günahı işletir. Fakat para hırsiyle bu işi yapanlar, ergeç,

müstahak oldukları cezaya çarpılacaklardır. İşte, saygı beslediğim Zeus'un ismi üzerine yemin ederek sana derim ki; eğer o ölüyü kimin toprakla örttüğünü meydana çıkarmaz ve kendisini önüme getirmezseniz, sizi sadece öldürmekle kalmıyacağım; evvelâ, bu cinayeti itiraf edinceye kadar, ayaklarınızdan diri diri astıracağım; böylece bundan sonra mükâfatın nede aranılacağını bilerek ona göre peşinden koşarsınız ve şunu öğrenirsiniz: Nerden geldiğine bakmaksızın kazanç peşinde koşmak doğru değildir. Çünkü meşru olmıyan kazançlar insana saadet getirmek şöyle dursun, onu büsbütün felâkete sürükler.

MUHAFIZ - Bir kelime söylememe müsaade eder misin, yoksa gideyim mi?

KREON - Görmüyor musun, sözlerin beni ne kadar taciz ediyor!

MUHAFIZ - Kulaklarını mı, yoksa ruhunu mu?

KREON - Istırabımın yerini öğrenip ne yapacaksın?

MUHAFIZ - Çünkü bu işi yapan senin kalbini yaraladı, ben sadece kulaklarını.

KREON - Sen yaratılıştan geveze bir adammışsın.

MUHAFIZ - Fakat bu işi yapan adam ben değilim.

KREON - Sensin, para için kendi canını bile feda ettin.

MUHAFIZ - Eyvah! yanlış yere şüphe altında kalmak, ne kadar feci!

KREON - Boş yere çeneni yorma... Fakat bu işi yapanları itiraf etmeseniz bile, bu menfur kazanç düşkünlüğünün insana yalnız zarar verdiğin itirafa mecbur kalacaksınız.

(Gider)

MUHAFIZ - Ah, onu bir bulabilsek, Fakat yakalanır mu, yakalanmaz, mı? Bu talihin bileceği şey. Her ne olursa olsun, beni bir daha burada göremiyeceksin! Çünkü hiç ummadığım ve inanmadığım halde kurtulduğum için tanrılara minnet ve şükran borçluyum.

(Çıkar)

KORO - Birçok kudretli şeyler vardır, fakat hiçbiri insan kadar kudretli değildir. İnsan, karanlık denizlerin üzerinde, fırtınalı lodos rüzgâriyle kabaran dalgaları aşarak, gürültüler arasında yoluna gider.

Toprağı, bu ebedi ve yorgunluk bilmiyen tanrıyı bile yorar, kuvvetli atların çektiği sapanı dolaştıracak her sene onun bağrını altüst eder.

Şunu çok bilmiş insan, gamsız kuş sürülerini, ormandaki yırtıcı hayvanları, denizdeki türlü mahukları ipten örülmüş ağlarla tuzağa düşürür. Dağın yabani hayvanını zekâsiyle yola getirir, atın yeleli başına koşum, kimseye râm olmıyan dağ boğasının boynuna boyunduruk geçirir.

Bunlardan başka, konuşmayı, yüksek düşüncelerine kanad vermeği, ülkeler idare etmeği, soğuk gecenin kırağısından, rüzgârın savurduğu yağmurun oklarından korumayı öğrenmiştir. Her tedbiri bilir, önüne çıkan hiçbir şeyden şaşırmaz. Yalnız ölümden nereye kaçacağını bilemiyecektir; fakat en devasız dertlerin bile devasını bulmuştur.

Akıllara hayret veren hünerleriyle bazan iyiye, bazan kötüye sapar. memleketin kanunlarına, tanrıların mukaddes adaletine kim uyarsa devletin büyüğü o olur. Fakat küstahlılığa sapan ve yersiz hiddete kapılan, hiçbir ülkenin malı değildir.

Böyleleri benimle bir çatı altında bulunmasın ve benimle aynı duyguyu taşımasın. (Antigone ile Muhafız görünürler.)

KORO BAŞI - Ne inanılmaz şey! Bir mucize mi görüyorum? Tanıdım, artık inkâr edebilir miyim? Antigone, Oidipus'un, bedbaht bir babanın, bedbaht çocuğu. Ne oluyor? Yoksa hükümdarın emrine aykırı hareket etiğin için mi seni böyle tutup getiriyorlar? Böyle bir çılgınlık yaparken mi yakalandın?

MUHAFIZLAR - İşte o işi yapan budur. Ölüyle meşgul olurken yakaladık. Kreon nerede?

KORO BAŞI - İşte, sarayından çıkıp tam zamanında geliyor.

KREON - Ne oluyor? Neden tam zamanında geliyor muşum?

MUHAFIZ - Efendimiz, insan asla yeminle kendini bağlamamalı. Çünkü düşünüp kararından vazgeçiyor ve yalancı çıkıyor. İşte ben de, senin gazabının korkusuyla buradan gittiğim zaman, çabuk çabuk yanına dönmemek için sıkı yeminler etmiştim; fakat hiç beklemediğim, aklımdan bile geçirmediğim ve bütün başka sevinçlerden daha üstün bir sevinç içinde, biraz evvel ettiğim yemine rağmen, bak yine geldim. Mezar başında uğraşırken yakalanan bu kızı da beraber getirdim. Bu sefer kura filân çekmedik, doğrudan doğruya bana teslim edildi. Efendimiz, artık onu al, kendin sorguya çek, ne istersen yap, Ben, kabahatsiz olduğum için, cezadan da pek haklı olarak kurtuluyorum.

KREON - Getirdiğin bu kızı nerede ve nasıl yakaladın?

MUHAFIZ - Ölüyü gömmek istiyordu. Hepsi bu kadar.

KREON - Bundan emin misin? Ne dediğini biliyor musun?

MUHAFIZ - Mezardan mahrum ettiğin adamı gömerken gördüm. Açık ve sarih olarak anlatabildim mi?

KREON - Nasıl gördünüz ve nasıl yakaladınız?

MUHAFIZ - Nasıl olduğunu dinle öyleyse: Hiddetinin korkusiyle dehşet içinde kalarak oraya döndüğüm zaman, ölünün vücudunu örten tozları süpürdük ve cesedi tamamen meydana çıkardık. Sonra ölüden yayılan kokuyu duymamak için rüzgâra arkamızı vererek bayırın kenarına oturduk. Hepimiz tetikte idik ve her hangi birisi vazifesinde kusur edecek olursa hemen küfürü basıp kendisine ihtar ediyorduk. Güneş öğle vakti mavi gök ortasında ışık saçıp etrafı kavuruncaya kadar böyle devam etti, Tam bu sırada âni olarak bir kasırga koptu, yerden tozları kaldırdı, gökyüzüne savurdu; yakındaki ormanın yapraklarını koparıp dağıttı. Tanrıların bu âfetine gözlerimizi kapayıp boyun eğdik. Fakat uzun bir zaman sonra rüzgâr sakinleşince bu genç kız göründü. Döndüğü zaman yuvasını boş ve yavrularını kaçmış bulan bir dişi kuş gibi keskin feryatlar çıkarıyordu. Ölüyü böyle çıplak görünce yüksek sesle ağlıyor ve bunu yapanlara müthiş lânetler savuruyordu. Hemen elleriyle kuru toprak getirdi ve güzel tunç testisinden üç defa su dökerek ölünün vücudunu takdis etti. Bunu görünce derhal fırladık, hiç ürkmiyen, gözünü bile kırpmıyan kadını yakaladık; hem bundan evvelki işten, hem de bu işten dolayı suçlu tuttuk. Fakat o inkâra falan sapmadı. Buna hem sevindim, hem de içim acıdı. Çünkü felâkete sürüklemek acı bir şey. Ama bütün bunların o kadar ehemmiyeti yok. kendi canımı kurtardım ya, bana bu yeter.

KREON - Sen, başını eğip duran! Bu işi yaptığın itiraf mi yoksa inkâr mı ediyorsun?

ANTİGONE - ben yaptım, itiraf ediyorum, hiçbir şeyi inkâr etmiyorum.

KREON - (Muhafıza) - Çekil buradan, istediğin yere gidebilirsin, ağır bir ithamdan kurtuldun; hürsün! (Muhafız çıkar, Antigone'ye) Şimdi sen söyle, fakat kısa kes; bu işi yasak eden emrimi biliyor muydun?

ANTİGONE - Biliyordum. Nasıl bilmem? Herkese ilân edildi.

KREON - Demek buna rağmen benim emrime karşı gelmeğe cüret ettin?

ANTİGONE - Fakat bana bu emri veren Zeusdeğildi, Hades'te hüküm süren Dike'de biz fânilere böyle bir nizam yüklememişti. Ve senin emirlerinde, insan sözlerini tanrıların yazılmamış, değişmez kanunlarından daha üstün yapacak bir kudret bulunduğunu zannetmiyorum. Çünkü bu kanunlar yalnız dün ve bugün yaşamıyorlar, bunlar ebediyen merîdirler ve ne zamandan beri mevcut olduklarını bilen yoktur. Bunun için, insanların mânasız arzularından yılarak, yarın tanrıların cezasına çarpılmak istemiyordum. Günün birinde öleceğimi senin tellâlın bağırmazdan evvel de biliyordum. Şimdi ölüm beni vaktinden evvel alırsa benim için bir kazançtır. Çünkü, benim gibi binlerce üzüntü içinde yaşayıp giden biri için ölüm bir kazanç değil de nedir? Bahtımın bu şekilde tecellisini görmek benim için acı bir şey olmaz; fakat beni doğuran ananın oğlunu mezarsız kalmış görmek herhalde acı olurdu. Ölüm acı değildir. Eğer, yaptığım iş sana çılgınlık gibi geliyorsa, varsın bir çılgın beni çılgınlıkla itham etsin!

KORO BAŞI - Babasının âsi ruhu kızında kendini gösteriyor; felâket karşısında boyun eğmeyi öğrenmemiş.

KREON « Fakat şunu bil ki, bu mağrur dik başlılık çabuk kırılır. Ateşte fazla su verilerek sertleştirilen en sağlam çeliğin daima daha çabuk kırılıp parçalandığını herhalde görmüşsündür. Bilirim ki dizginler kısa tutulduğu zaman atın azgınlığı çabuk yatışır. Başkalarının emri altında yaşıyanların kendilerini büyük bir şey zannetmeleri doğru değildir. Fakat bu kadın, şehrin umumi kanunlarını ayaklar altına alırken, nasıl bir taşkınlık yaptığını biliyordu. Hele bu işi yaptıktan sonra yaptığı işten öğünmesi ve bana küstahça cevaplar vermesi iki kat taşkınlıktır. Eğer bu cüreti cezasız kalırsa o zaman hakikaten ben kadın olmuş olurum, o da erkek. Hayır, varsın kızkardeşimin çocuğu, varsın çatımın altında Zeus'a ibadet edenlerin bana en yakını olsun, ne kendisi, ne de kızkardeşi korkunç âkibettelerinden kurtulamıyacaklardır. Kızkardeşini de bu gömme işini beraber hazırlamakla ittiham ediyorum. Onu da buraya çağırın. Biraz evvel evde, aklı başından gitmiş gibi, şuraya buraya koştuğunu gördüm. İşte insan ruhu, karanlıkta kurnazca hazırladığı hileleri, böyle vaktinden evvel meydana vuruverir. Fakat, fena bir iş yaparken yakalanıp da bu iş asîl bir çehre ile süslemek isteyenlerden daha çok nefret ediyorum,$kitap$, 1296) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('antigone', 'tr', 2, $kitap$Antigone — 2. kısım$kitap$, $kitap$ANTİGONE - Bana ölümden daha kötü bir şey mi yapmak istiyorsun?

KREON - Hayır, hiçbir şey! Bu olduktan sonra benim için her şey oldu demektir.

ANTİGONE - Öyleyse ne bekliyorsun? Sözlerinde beni memnun edecek bir taraf yok, olmayacak da; benim sözlerim de her halde senin hoşuna gitmiyor. Fakat buna rağmen ben, kendi öz kardeşimi mezara koymuş olmak gibi asîl bir şerefi başka nerde kazanabilirdim? Buradakilerin hepsi, ağızlarını korku bağlamış olmasa, bunu doğru bulduklarını söylerdi. Fakat hükümdarın da birçok imtiyazları vardır ve bu arada keyfinin istediğini söylemek ve yapmak da elindedir.

KREON - Thebai'liler arasında bunu böyle gören yalnız sensin.

ANTİGONE - Hepsi böyle görüyorlar, fakat korkudan dillerini tutuyorlar.

KREON - Bunlardan ayrı düşündüğün için utanmıyor musun?

ANTİGONE - Öz kardeşimize saygı göstermekte utanacak ne var?

KREON - Onunla döğüşüp ölen de bir kardeşin değil miydi?

ANTİGONE - Aynı ananın ve aynı babanın oğluydu.

KREON - Ötekine karşı alâka göstermekle buna karşı günaha girmiyor musun?

ANTİGONE - Mezarında istirahat eden böyle hüküm vermiyecektir.

KREON - Fakat sen ona da, bir günahkâra karşı gösterdiğin hürmeti gösterirsen?

ANTİGONE - Onunla beraber ölen bir kardeşti, bir köle değil.

KREON - Birinin koruduğu bu memleketi öteki harabediyordu.

ANTİGONE - Olsun, Hades ikisi için de aynı mezar hakkını tanır.

KREON - Ama orada da iyi adam kötü adamla müsavi muameleyi görmeyi istemez.

ANTİGONE - Ölüm diyarında da böyle bir kaide olduğunu bana kim söyliyebilir?

KREON - Düşmanımız bizim için hiçbir zaman, hattâ ölümünden sonra bile, dost değildir.

ANTİGONE - Ben dünyaya, kin değil, sevgi paylaşmaya geldim.

KREON - İkisini de sevmek istiyorsan, onların yanına gidersin; ben sağ kaldıkça bir kadının hükmü altına girmem.

(İki hizmetkâr İsmene'yi getirirler.)

KORO BAŞI - Bakın, İsmene kapıdan çıkıyor, kızkardeşi için sevgi yaşları döküyor. Alnını saran siyah bir bulut al yüzünü değiştirmiş; sevimli yanakları ıslanmış.

KREON - Ah yılan ah! Kendi evimde sessizce dolaşıp kanımı emdiniz. Bilmiyerek tacımın tahtımın iki melûn düşmanını beslemişim. Gel buraya! Bu işteki alâkanı itiraf ediyor musun? Yoksa hiç kabahatin olmadığına yemin eder misin?

İSMENE - Eğer kardeşim kabul ederse, ben bu işi yaptım! “Onunla beraberdim, suçunu beraber yükleneceğim.

ANTİGONE - Hayır, Dike seni bundan meneder. Ne sen bu işi yapmak istedin, ne de ben seni bu işe karıştırdı.

İSMENE - Fakat şimdi felâkete sürüklendin, artık hiç çekinmeden bu acı yolculukta senin yanında bulunabilirim.

ANTİGONE - Bu işi kimin yaptığını Hades ve ölüler biliyorlar. Ben, yalnız lâfta dost olan dostları sevmem,

İSMENE - Ah kardeşim, beni seninle beraber ölmek ve o ölüye karşı borcumu ödemek şerefinden mahrum etme,

ANTİGONE - Benimle beraber ölemezsin ve yapmadığın bir işi de kabullenemezsin. Benim ölümüm yeter.

İSMENE - Sensiz bir hayatı istiyebilir miyim?

ANTİGONE - Bunu Kreon'a sor. Bütün derdin oydu.

İSMENE - Sana bir faydası olmadıktan sonra ne diye beni böyle kırıyorsun?

ANTİGONE - Seninle alay ediyorsam bunu üzülerek yapıyorum,

İSMENE - Peki ama, şimdi sana nasıl yardım edebilirim?

ANTİGONE - Kendini kurtar. Kurtulursun seni kıskanmam,

İSMENE - Yazık bana... Senin bahtnı paylaşamıyacak mıyım?

ANTİGONE - Sen hayatı seçmiştin, ben ölümü.

İSMENE - Fakat neden böyle yaptığımı da senden saklamamıştım.

ANTİGONE - Sana o türlü hareket etmek doğru göründü, bana da başka türlü.

İSMENE - Ama Şimdi bu cürmün kabahati ikimizde de aynı derecede,

ANTİGONE - Üzülme, sen daha yaşıyorsun. Fakat ben, ölülerimin hizmetine hasredebilmek için, ruhumu çoktan ölüme teslim etim.

KREON - Zannedersem bu kızlardan bir tanesi şimdi çıldırdı, öteki zaten eskiden beri deliydi.

İSMENE - Efendimiz, tabiatın bize verdiği akıl, felâket karşısında dayanamıyor, kaçıp gidiyor.

KREON - Kötülere birlik olup kötülük hazırlayan senin aklık gibi.

İSMENE - Kardeşim olmadıktan sonra yalnız başıma ben bu hayatı ne yapayım?

KREON - Onun ismini ağzına alma. O artık yaşamıyor ki!

İSMENE - Kendi öz oğlunun nişanlısını mı öldüreceksin?

KREON - Sabanı olan sürecek başka tarla bulur.

İSMEN - Fakat bunlar gibi sevgi bağiyle bağlanmış olmaz.

KREON - Oğluma kötü bir kadın almak ha?.. Böyle şeyler benden uzaktır.

İSMENE - Haimon, sevgilim, baban seni nasıl tahkir ediyor!

KREON - Artık yeter, sen bu evlenme hikâyesiyle canımı sıkıyorsun.

KORO BAŞI - Demek onu kendi oğlunun elinden çekip alacaksın?

KREON - Onların birleşmesine Hades mâni olacak.

KORO BAŞI - Ölümünün kararlaştığı görülüyor.

KREON - Sence ve bence kararlaştı. Artık vakit geçirmeğe gelmez. Köleler! Bunları içeri götürün; bundan sonra evde kapansınlar ve serbest dolaşamasınlar. Çünkü en pervasız insanlar bile, Hades'in hayatlarını tehditettiğini görünce kaçmıya kalkarlar.

(Antigone ile İsmene'yi götürürler)

KORO - Hayatında ıstırabı tatmıyan ne mesuttur, Kimin yuvası bir kere tanrıların lânetiyle sarsılırsa artık felâketin sonu gelmez, nesilden nesile yürür gider. Trakya boralarının nefesiylesular karanlık derinliklerine kadar sarsıldığı zaman, azgın deniz böyle çalkalanır. Fırtına, denizin kara kıvrımlarını karıştırıp yüze çıkarır ve coşkun suların dövdüğü sahiller inler ve gürülder.

Eski zamanlardan beri Labdakoslarınsoyunda ölülerin ıstırabına daima yeni ıstıraplar katıldığını gördüm. Hiçbir nesil kendinden sonraki nesle kurtuluş getirmiyor. Biz tanrı onları boyuna yere çalıyor, onlara aman vermiyor. Bu soyun son evlâdı, Oidipus'un sarayında ümit ışığı ile sarılı olarak yaşıyordu; şimdi yeraltı tanrılarının kanlı tozları, delice sözler ve çılgın bir ruh bi ışığı söndürüyor.

Ey Zeus, senin kudretine insan gururu nasıl karşı koyabilir? Bu kudreti, ne her zaman taze olan uyku ne de Tanrıların gönderdiği ve süratle geçip giden aylar zaptedebilir. Ey dünyalar hâkimi, ebedî gençliğe ermiş Tanrı! Sen göz kamaştırıcı ışıklara dalmış Olympos'ta oturuyorsun; ve gelecekte de, geçmişte de, daima şu kanun yürüyecektir: Hayatta hiçbir büyük saadet felâketsiz gelmez.

Bir yerde karar etmiyen ümit, bazıları için ömürlerinin bir tesellisi, bazıları için de bir serap, cazip arzuların bir rüyasıdır. Bu ümidin kucağına düşen kimse, kızgın ateşe ayağını basıncaya kadar, hiçbir şeyin farkında olmaz ve şu meşhur sözde bir hikmet vardır:

Tanrı bir kimsenin ruhunu felâkete atacağı zaman o kimseye kötü şeyler iyi gibi görünür; o zaman felâketin gelmesine pek az zaman kaldı demektir. (Haimon gelir.)

KORO BAŞI - Bak, oğlun, neslinin son konçası Haimon şurada göründü. Nasıl? yoksa nişanlısı Antigone'nin başına geleceklerden korkarak ve bozulan izdivacına üzülerek mi buraya geliyor?

KREON - (Koro Başına) - Şimdi bunu kâhinlerden daha açık olarak görürüz. (Haimon'a) Oğlum, nişanlın hakkında verilen hükmü duyduğun için bana kızarak mı buraya geliyorsun? Yoksa, ne yaparsa yapsın, babanı sevmekte devam ediyor musun?

HAİMON - Baba, ben seninim! Ve sen çok akıllı olduğun için daima senin gösterdiğin yolda gitmek isterim. Çünkü hiçbir izdivaç, beni iyiliğe götürmek için göstereceğin yollarından daha kıymetli değildir.

KREON - Evet oğlum, işte, kalbindeki hisler hakikaten böyle olmalı. Her şey babaların düşünce ve kararlarına uymalı. İnsanlar işte bunun için, evlerinde kendilerine itaat eden oğullardan bir nesil türesin de, babaları gibi, düşmanlara karşı koysunlar ve dostlara hürmet etsinler diye dua eder. Fakat işe yaramaz bir sürü çocuk yetiştiren adam, söyle oğlum, başına dert almaktan ve düşmanlara maskara olmaktan başka ne elde etmiştir? Bunun için evlâdı, boş bir zevk uğruna ve kadın yüzünden aklını kaybetme, bu karıyı eve ve koynuna aldıktan sonra ortada soğuk bir kucaklaşmadan başka bir şey kalmıyacağını iyi düşün. Dünyada bizi kötü bir dosttan daha çok yaralıyan ne vardır? Hayır, bu kadını bir düşman gibi nefretle kov; bırak kendine Hades'te koca arasın. Çünkü bütün şehirde yalnız onu, emirlerime açıkça karşı gelirken yakaladım. Şehrin karşısında yalancı çıkmak istemem; onu öldüreceğim. Bırak intikam için Zeus'a yalvarsın, akrabalıktan bahsetsin. Ben kendi soyumda itaatsizliğe meydan verirsem, yabancıları nasıl yola getiririm? Çünkü ancak kendi evinde hâkim olduğunu gösteren bir adam devlet idaresinde doğru dürüst iş görebilir. Fakat kanunlara karşı duranlar ve itaat etmeleri icabeden kimselere emretmeğe kalkanlar benden yüz bulamıyacaklardır. Hayır, memleket kimi başa getirdiyse, ona küçük; büyük, doğru, yanlış, her şeyde itaat edilmelidir. İşte böyle bir adama tam manâsiyle itimadedebilirim, çünkü o hem iyi idare eder, hem de güzel idare edilir ve mızraklara sâf olup hücuma kalkıldığı zaman da, insanın yanında iyi ve vazifesini bilir bir arkadaş olarak dayanır. Fenalıkların en-büyüğü başıboşluktur; devletleri inkıraza götürür, ocakları söndürür. Muharebede mızraklarla döğüşürken yerini bırakıp kaçar. Halbuki safların sıkı olduğu yerde, itaat sayesinde, binlerce insan tehlikeden kurtulur. Bunun için nizamı muhafazaya çalışalım ve bir kadının karşısında boyun eğmiyelim. Çünkü, öleceksek, bir erkek elinde ölmek daha iyidir. Hiçbirzaman bir kadının bizi yendiği söylenmemelidir.

KORO BAŞI - Efendimiz, ihtiyarlık aklımızı başımızdan almadıysa, söylediğin şeyler bize doğru görünüyor.

HAİMON - Baba, Tanrılar bize yeryüzündeki nimetlerin en büyüğü olan aklı vermiştir. senin bu sözlerinde hakikat bulunmadığını söyliyemem ve bu hakikatı anlamamazlık edemem. Fakat herhalde başka yollarda da hakikat bulunabilir. Etrafındaki her şeyi görmek, herkesin ne dediğini, ne yaptığını, neden şikâyet ettiğini işitmek senin için her zaman mümkün olmaz. Çünkü halktan bir adam, hoşuna gitmiyecek bir şeyi senin yüzüne karşı söylemekten korkar, Fakat ben, şehir halkının bu genç kız için nasıl yanıp yakıldığını gizliden gizliye duyabiliyorum: Bütün kadınların en mâsumu olan bu genç kızın böyle âsil bir hareketten dolayı feci bir şekilde öldürüleceğini söylüyorlar. "Kanlı bir döğüşte ölen bir tanecik sevgili kardeşini mezarsız ve aç köpeklerle yırtıcı kuşların elinde bırakmıyan bu kadın altın bir şeref mükâfatına lâyık değil midir?" diye halk karanlıkta birbirine fısıldıyor. Baba, seni lekesiz bir saadet içinde görmek bence bütün dünyanın hazinelerinden daha kıymetli ve daha zevklidir. Bir oğul için babasının selâmetinden ve bir baba için de evlâdının coşkun saadetinden daha gurur verici bir ziynet var mıdır? Ne olur, ısrarla bir noktaya saplanıp yalnız senin istediğin şeyin doğru ve bunun dışında her şeyin yanlış olduğunu kabul etme. Çünkü yalnız kendisinin akıllı olduğunu, kendisindeki talâkat ve zekânın başka kimsede bulunmadığını zannedenlerin içlerinin bomboş olduğu pek çabuk meydana çıkmıştır. Hayır, başkalarından bir şey öğrenmekle ve dikkafalı olmamakla hiçbir akıllı adamın şerefi azalmaz. Suları kabaran sellere bak; cereyana uyup eğilen ağaçlar dallarını kurtarırlar; fakat karşı duranlar kökleriyle beraber sökülüp atılırlar. Gemisinin yelkenlerini gerip asla gevşetmek istemiyenler alabora olurlar ve yolculuklarına tersine dönmüş teknelerinin üzerinde devam ederler. Bunun için kararını değiştir, hiddetinden vazgeç. Eğer benim gibi genç bir adamın öğretici bir şey söylemesine müsaade edilse, derdim ki; gerçi bir insan için en büyük şeref, her şeyin doğrusunu görecek şekilde akıllı yaratılmaktır, fakat bu pek azlarına nasibolduğu için, doğru sözü dinlemek de iftihar edilecek bir şeydir.

KORO BAŞI - Efendimiz, iyi bir şey söylediyse onu dinlemelisin, sen de babanı dinlemelisin, çünkü ikiniz de güzel konuştunuz.

KREON - Demek artık ihtiyarladığım için bu delikanlıdan akıl öğreneceğim?

HAİMON - Bu ayıp değil ki. Benim henüz genç de olsam, sen yaşa değil işe bak.

KREON - İşe mi? Serkeşlere saygı göstermek de bir iş mi?

HAİMON - Fena bir iş yapana saygı gösterilmesini asla istemem.

KREON - Antigone'nin yaptığı çılgınlık değil de neydi?

HAİMON - Bütün Thebai halkı bu işte senin aksine düşünüyor.

KREON - Nasıl devlet idare edileceğini bana halk mı öğretecek?

HAİMON - Bak, şimdi kendin pek delikanlıca konuşuyorsun!

KREON- Bu memlekette ben kendime mi hükmedeceğim, yoksa başkalarına mı?

HAİMON - Bir kişinin malı olan devlet, devlet değildir.

KREON - Devlet, onu idare edenin değil midir.

HAİMON - Ancak bir çölde tek başına hâkim olabilirsin.

KREON - Görüyorum ki, bu da o kadınla birlik olmuş.

HAİMON - Eğer sen kadınsan doğru! Çünkü yalnız senin için üzülüyorum.

KREON - Edepsiz! Bunun için babanla çekişiyorsun değil mi?

HAİMON - Haksız bir iş yapmak üzere olduğunu görüyorum.

KREON - Hükümdarlık haklarını mukaddes tutuyorsam yanılıyor muyum?

HAİMON - Tanrıların haklarını çiğnedikten sonra ötekinin mukaddesliği kalır mı?

KREON - Bir kadının kölesi olmak... Ne iğrenç bir düşünce!

BAİMON - Benim böyle bir ayıp işlediğimi asla görmiyeceksin.

KREON - Fakat bütün sözlerin hep o kadını kurtarmak için!

HAİMON - Aynı zamanda seni, beni ve Yeraltı tanrılarını düşünüyorum!

KREON - O yaşadıkça hiçbir zaman senin karın olmıyacak.

HAİMON - Şu halde ölür ve ölürken başkalarını da ölüme sürükler!

KREON - Küstah, bir de tehdide kalkışıyorsun ha?

HAİMON - Mânasız bir hükme itiraz etmek tehdit midir?

KREON - Başkalarına akıl öğrettiğine pişman olacaksın, akılsız mahlûk!

HAİMON - Babam olmasaydın, "senin aklın yok" derdim.

KREON - Bir kadının kölesi! Karşımda zevzeklik edip durma!

HAİMON - Hep söylemek istiyorsun ve hiç dinlemek istemiyorsun!

KREON - Sahi mi? Şu Olympos şahit olsun ki, benimle böyle edepsizce alay etiğini herhalde yanına bırakmıyacağım. O kaltağı buraya getirin; burada, nişanlısının gözü önünde, onun yanıbaşında gebersin.

HAİMON - Hayır, hiçbir zaman benim yanımda ölmiyecek, bunu aklından çıkar! Beni de bundan sonra hayatında asla görmiyeceksin! O zaman dalkavuk dostlarınla beraber istediğin azgınlığı yap! (Çıkar)

KORO BAŞI - Efendimiz, delikanlı hiddetle çıkıp gitti; böyle ıstırapla coşan hisler insanı büyük fenalıklara sürükliyebilir.

KREON - Bırak gitsin ve insan kuvvetinin dışında işler yapsın! Bu kızları başlarına gelecekten kurtaramıyacaktır.

KORO BAŞI - Demek ikisini de öldürmeğe karar verdin?

KREON - Hayır, bu işte âlakası olmıyanı değil... İyi aklıma getirdin!

KORO BAŞI - Peki, ötekini?... Onu ne şekilde öldürmeyi düşünüyorsun?

KREON - Onu, insan ayağı basmamış bir sahrada, kayalar içindeki bir mezara diri diri gömeceğim. Şehrimizi hiçbir günahın lekelememesi için, tövbe ve istiğfara yetecek kadar yiyecek vereceğim: Orada yegâne hürmet ettiği Tanrı olan Hades'e, kendisini bu ölümden kurtarması için dua etsin! Kurtulamadığı takdirde nihayet anlasın ki, ölülere saygı göstermesi boş bir emekmiş!

(Sarayına girer.)

KORO - (yalnız.) - Ey Eros, sen her döğüşten muzaffer çıkarsın!

Ey Eros, avının üstüne atılırsın! Uykuya dalan genç kızların gül yanaklarını bezersin! Uzak denizleri gezersin, ıssız kulübelere uğrarsın! Ölmez Tanrıların hiçbiri, hele bir günlük ömrü olan insanoğlu, senin elinden kurtulamaz; yakalanır ve çılgına döner.

Çok kere, mâsum ruhları günaha sürükler ve mahvedersin! Şimdi de, aynı kandan olan bu iki adamın arasına düşmanlık soktun. İşte bak, sevgilinin tatlı bakışlarının cazibesi, Hükümdarın kanunlarına karşı muzaffer oluyor. Ve Tanrıça Aphrodyte bu zaferi gülümsiyerek karşılıyor.

(Muhafızlar Antigone'yi getiriler)

KORO BAŞI - Gördüklerim artık beni de kanuna karşı isyan ettiriyor. Antigone'nin ebedî istirahatgâhına nasıl indiğini gördükçe göz yaşlarımın selini tutamıyorum.

ANTİGONE - Bana bakın, yurttaşlarım! Bakın, bugün son yolculuğumu yapıyorum! Güneşin parlak ışıklarını son defa görüyorum! Artık bundan sonra hiç görmiyeceğim. Evinde ebedî uykulara daldığımız Hades beni diri diri Akheron kıyılarına sürüklüyor. Dünya evine girmedim, benim için gelin türküleri söylenmedi: Akheron'la evleniyorum.

KORO BAŞI - Ama, şan ve şerefinle ve herkesin hürmetini kazanmış olarak ölüler diyarına gidiyorsun! Ne hastalığın kemirici ellerine düştün, ne de bir kılıcın kurbanı oldun. Hades'e, hiçbir fâniye nasibolmıyan bir serbestlikle ve dipdiri iniyorsun!

ANTİGONE - Bir zamanlar, Frikya'lı Tantalos'unkızı Niobe'nin Sipylos dağında nasıl feci bir şekilde öldüğünü duymuştum; taşlar ağır ağır büyüyerek, bir sarmaşığın birbirine giren dalları gibi onu sarmışlar. Anlattıklarına göre, şimdi yağmur altında eriyor ve hiç kardan kurtulmuyormuş. Kirpiklerinde biriken göz yaşları durmadan göğsüne damlıyormuş, Bahtım beni de böyle bir ölüme götürüyor.

KORO - O bir Tanrıydı ve Tanrıların soyundandı. Biz fâniyiz ve insan soyundanız. Fakat ölmek üzere olan bir kadının bahtı, yaşarken de, öldükten sonra da tanrıların bahtına benzerse, bu ne büyük bir şereftir.

ANTİGONE - Ah... Benimle alay ediyorsun! Atalarımızın tanrıları aşkına, henüz ölmemiş bulunan bir insanla yüzüne karşı nasıl eğleniyorsun? Ey benim babamın memleketi, ey bu şehrin itibarlı insanları, ve sen, ey Dirke ırmağının pınarları, ey Zafer arabalariyle meşhur Thebai'nin koruları! Size sesleniyorum! Dostlarım göz yaşından mahrum ve günahsız olarak korkunç kayalar arasındaki dar mezara nasıl gittiğime siz şahidolun! Ah, zavallı ben, ne insanların yanında kalıyorum, ne de ruhların. Ne dirilere yoldaşım, ne de ölülerle...

KORO - Evlâdım, cüretin son haddine vararak başın Dirke'nin yüksek tahtına çarptın. Herhalde babanın işlediği günahın cezasını çekiyorsun!

ANTİGONE - Babamın uğursuz talihini hatırlatmakla bağrımda dertlerin en acısını uyandırdın. Bu uğursuz talih şanlı Labdakos hanedanının bütün evlâtlarının üzerine çöktü. Eyvah, eyvah! Ananın öz oğlu ile, babamız ile, yattığı ve zavallı beni hâsıl ettiği melûn, günahkâr yatak. Şimdi ben lânetle yüklü ve kız olarak onların yanına gidiyorum. Eyvah kardeşim, senin izdivacın da aynı şekilde felâketliymişSen öldün, fakat beni canlı olarak beraber sürüklüyorsun!

KORO - Şüphesiz, ölülere hürmet bizi yükseltir, fakat iktidara sahipolanların kudretini hor görmek de doğru değildir. Seni felâkete sürükliyen kendi dik başlılığındır.

ANTİGONE - Dostlardan, teselli edici göz yaşlarından ve kocadan mahrum olarak, sonu mezara varan feci yolculuğa çıkıyorum, Ey göklerin ışığı, senin gözüne bakmak bundan sonra bana hiç nasibolmıyacak. Hiçbir dost benim bahtıma ağlamıyacak, benim için maten tutmıyacak.

(Kreon saraydan çıkar.)

KREON - Bilmez misiniz ki ölümden önceki feryat ve figânların sonu gelmez! Bunların bir faydası var mı bari? Çabuk alın bunu götürün? Size emrettiğim gibi mezarın etrafı iyice kapatıldıktan sonra onu orada yapayalnız bırakırsınız. Orada gebersin, orada canlı canlı gömülsün. Ellerimiz bu kızın kanına bulaşıp kirlenmemiştir; biz onu burada ışık altında, bizimle birlikte yaşamaktan menediyoruz.

ANTİGONE - Ey mezar, ey kayalar içinde oyulmuş gelin odası, ey içinde ebediyen oturacağım karanlık zindan! Ben şimdi oraya, soyumdan olan insanların yanına gidiyorum. Onların hemen hepsini Persephone ölüler diyarına aldı. Ve ben, onların en sona kalan en zavallısı, ömrüm sonuna varmadan oraya gidiyorum. Fakat içimi bir ümit kaplıyor; babam beni sevinçle karşılayacak. Anneciğim, sen de sevineceksin! Ey sevgili kardeşlerim, siz de memnun olacaksınız! Öldükten sonra ben sizi bu ellerimle yıkadım, giydirip süsledim ve mezarınıza sular döktüm. İşte, ey Polyneikes, senin vücudunu toprakla örttüğün için gördüğüm mükafat bu oldu. Ama iyi insanların nazarında, sana karşı gösterdiğim saygıda haklıydım. Çünkü, eğer ben çocuk anası olsaydım, yahut ölüm kocamı alıp götürseydi, hiçbir zaman, bütün şehre karşı gelerek, bu işi üzerime almazdım. Niçin mi böyle söylüyorum? Çünkü ölenin yerine başka biri kocam olurdu ve kaybolan çocuğumun yerine başka birinden bir çocuk sahibi olurdum. Fakat şimdi anam ve babam Hades'te bulundukları için, benim yeiden bir erkek kardeşim olmasına asla imkân yoktur. İşte kardeşim, her şeyden evvel bunu düşünerek sana ölümünde saygı gösterdim, ve işte bunun için yaptıklarım Kreon'a bir cürüm gibi, küstahça bir isyan gibi geliyor. Ah sevgili kardeşim! Şimdi beni zorla yakalıyor, gelin olmadan, düğün şenliği görmeden, evliliğin nimetlerini ve çocuk bakmanın saadetini tatmadan sürükleyip götürüyor. Ben, zavallı, dostlardan mahrum, terk edilmiş olarak, canlı canlı, ölülerin karanlık çukuruna ineceğim. Tanrıların hangi kanununu çiğnedim ki? Bu bedbaht halimle tanrıların yüzüne nasıl bakacağım? Tanrılara karşı vazifemi yaptığım için bana tanrısız dediler, artık ben kimi imdadıma çağıracağım? Fakat ne olursa olsun, eğer tanrılar bunu uygun buluyorlarsa, ben tahammül edip suçlu olduğumu itiraf ederim; fakat bunlar suçlu iseler, dilerim ki, bana haksız yere yaptıklarından daha beterine uğramasınlar KORO BAŞI- Genç kızın ruhunda hâlâ aynı fırtına, aynı şiddet hüküm sürüyor.

KREON - İşte bunun için de, burada hâlâ boş yere bekliyen şu muhafızlar geç kaldıklarına pişman olacaklar

ANTİGONE - Eyvahlar olsun, bu sözler ölümü bana daha çok yaklaştırıyor.

KREON - Emrimin yerine getirilmesinde ısrar etmiyeceğimi ümidederek kendini avutmıya kalkma!

ANTİGONE - Ey Thebai yurdunun bana vatan olan şehri! Ey atalarımın tanrıları! Bakın, beni nasıl sürükleyip götürüyorlar! Siz, ey şehrimizin büyükleri, hükümdarlarınızın son evlâdına, bana bakın!.. Mukaddes olan şeyi mukaddes tuttuğum için neler çektiğimi ve kimden çektiğimi görün!

(Antigone'yi götürürler)

KORO - Bir zamanlar Danae'nin taze vücudu da gökyüzünün ışığını demir bir hücre ile değişmeye ve zindan gibi bir odanın sessizliğine inmeğe mecbur olmuştu. Halbuki o da asîl, senin gibi asildi, evlâdım, ve karnında Zeus'un altın bir yağmur haline gelen tohumunu saklıyordu. Fakat bahtın cilvelerinde korkunç bir kudret vardır; ne zenginlik, ne Ares, ne surlar, ne de dalgaların dövdüğü siyah gemiler insanı ondan koruyamaz.

Dryas'ın azgın oğlu ve Hedon hükümdarı Lykurgos da azgın hakaretlerine mukabele olarak, Dionysos tarafından zincire vuruldu ve sert kayalıkların arasına sıkıştırıldı. Deliliğinin köpürüp taşan kudreti orada çabucak sönüverdi. Çılgın alaylarla tanrılara dokunmanın ne demek olduğunu hemen anladı. Cezbeli Menadları, yatıştırmak ve Bakkhos meşalelerini söndürmek istemiş ve kaval çalan Musa'ları kızdırmıştı.

İki kardeş denizin birleştiği Kyani kayalıklarının yanında Bosporos kıyıları ve Trakya'nın Salmydessos'u vardır. Ve orada Tanrı Ares bir zamanlar Phincus'un iki oğlunun gözlerindeki müthiş ve kör edici yarayı gördü. Bu yaraları, Phincus'un kudurmuş karısı açmıştı. Göz çukurlarını hançerle değil, kanlı elleriyle ve mekiğinin sivri uçlariyle oymuştu.

Zavallı çocuklar acılarla kıvranıyorlar ve bahtlarına yanıyorlardı. Bedbaht bir şekilde evlenmiş olan analarından ıstırap için doğmuşlardı. Anaları çok eski Eektheus sülâlesindeki ve babası Borceas'ın uzak mağaralarında ve onun vücuda getirdiği fırtınaların içinde büyümüştü. Atları bile geride bırakıp dik yamaçlara tırmanırdı. Bir Tanrı çocuğu idi fakat o da evlâdını, ihtiyar Moira'ların elinden kurtulamadı.

(Teireslas, bir çocukla beraber gelir.)

TEİRESİAS - Thebai büyükleri, ikimiz aynı yoldan geliyoruz, fakat yalnız birimiz yolunu görüyor. Çünkü körler yollarını ancak bir rehberin elini tutarak bulabilirler.$kitap$, 1290) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('antigone', 'tr', 3, $kitap$Antigone — 3. kısım$kitap$, $kitap$KREON - İhtiyar Teiresias, bize ne haber getiriyorsun?

TEİRESİAS - Buna sana söyliyeceğim. Sen yalnız benim dediklerimi yap!

KREON - Şimdiye kadar da senin nasihatlarından hiç ayrılmadım.

TEİRESİAS - İşte bunun için de devlet gemisini iyi idare ediyorsun!

KREON - Gördüğüm iyilikleri daima kabul ve tasdik ederim.

TEİRESİAS - Düşün ki, saadetin şimdi de bir bıçağın keskin yüzünde duruyor.

KREON - Ne var? Sözlerin beni dehşete düşürüyor

TEİRESİAS - Ne olduğunu sanatımın bana gösterdiği alâmetlerden öğreneceksin! Eskiden beri kuşlara baktığım yere oturmuştum. Burada etrafıma her cinsten birçok kuşlar toplandı. Bu sırada yabancı sesler duydum; birtakım kuşlar kızgın ve karmakarışık feryatlar koparıyorlardı. Aynı zamanda ölüme susamış pencereleriyle birbirlerini parçaladıklarını anladım; kanad sesleri bunu gösteriyordu. Telâşa düşerek mâbetteki kurban ateşini yokladım. Fakat Hephaistos'un alevleri kurbanlardan yukarı yükselip parlamıyordu; bunları sıcak usaresi küllerin üzerine akıyor, orada cızırdıyor ve etrafa sıçrıyordu. Bu sırada safta kesesi de kaynayıp patladı. Butları saran yağlar eriyip aktı ve but kemikleri çıplak kaldı. Çocuğun ağzından tamamiyle âciz kalıyordum; çünkü ben nasıl başkalarının rehberi isem o da benim rehberimdir. İşte, şehrimizin başına gelen bu iş senin yüzündendir. Bütün mukaddes ocaklar ve mâbetler, köpekler ve yırtıcı kuşlar tarafından Oidipus'un bedbaht oğlunun leşinden getirilen parçalarla dolmuştur. İşte bunun için, ne ibadetlerimiz, ne dualarımız, ne de kesip pişirdiğimiz kurbanlar artık tanrıların hoşuna gitmiyor; başımızın üzerinde uçan hiçbir kuş uğurlu haberler vermiyor, çünkü öldürülmüş bir insanın kanlı eşiyle doymuşlardır. İşte oğlum, bunu düşün! Çünkü hata etmek fânilerin müşterek talihidir. Fakat bir kere hata eden artık bütün çarelerden ve ümitlerden mahrum değildir; yalnız, fenalığı düzeltmeğe çalışması ve inadından vazgeçmesi lâzımdır. Mânasız bir inat muhakkak ki insanı yanlış yollara saptırır. Bunun için ölülerin hakkını ver ve cesetleri hançerlemekten vazgeç. Ölüleri bir kere daha öldürmek... ne kahramanlık! Senin iyiliğini istiyorum ve sana iyi bir nasihat veriyorum; insanlar iyi nasihat dinlemeği, kendilerine faydası olduğu zaman daha çok severler.

KREON - İhtiyar! Ve siz hepiniz! Okçuların hedefe nişan aldıkları gibi bütün oklarınızı bana çevirmişsiniz! Desenize, keramete bu işte kusur kalmıyor! Kendi akrabalarım beni çoktan sattılar, bana ihanet ettiler. Elinizden gelirse siz de servetler toplayın, Sardes'ten Elektros'lar yahut Hindistan'dan altınlar getirin, yine bü ölüyü gömemezsiniz. Kronion'un kartalları o ölüyü yem olarak alıp da Zeus'un tahtının önüne bile götürseler, o zaman bile, orayı kirletmelerinden korkmıyacağım ve bu herifi mezara koydurmıyacağım; çünkü pek iyi bilirim ki, tanrıları kirletmek hiçbir insanın elinde değildir. Fakat ey ihtiyar Teiresias, bazan en kudretli insanları bile, eğer kazanç düşünerek sefil hareketleri asîl sözlerle süslemeğe kalkarsa, çok aşağılara düşerler.

TEİRESİAS - Ah, eğer bir kişi olsun bilseydi... Bir kişi olsun bunu düşünseydi...

KREON - Neyi düşünseydi? Böyle umumi olarak neyi söylemek istiyorsun?

TEİRESİAS - Bütün nimetlerin en büyüğünün temkin olduğu.

KREON - Nasıl ki, en büyük ziyan da, fikrimce, düşüncesizliktir.

TEİRESİAS - Ama senin yakaladığın hastalık da işte budur.

KREON - Bir kâhinin bu hakaret dolu sözlerine hakaretle mukabele etmek istemiyorum.

TBİRESİAS - Benim kehanetime yalan demekle kâfi derecede hakaret ettin!

KREON - Zaten bütün kâhinler paraya düşkündür.

TEİRESİAS - Ve hükümdarlar da en âdi bir menfaatperestliğe müptelâdır.

KREON - Bu sözleri bir hükümdara karşı söylediğini biliyor musun?

TEİRESİAS - Elbette biliyorum... Bu şehri benim sayemde kurtarmadın mı?

KREON - Usta bir kâhinsin, fakat fenalığa meylin var.

TEİRESİAS - İçimde gizli tuttuğum şeyi bana söyleteceksin!

KREON - Söyle, yalnız diline kazanç düşünce hâkim olmasın!

TEİRESİAS - Bana öyle geliyor ki, uzun zamandan beri yalnız senin kazancını düşünüyorum.

KREON - Yalnız Şunu aklına koy; fikrimi çelmeğe çalışmak beyhudedir.

TEİRESİAS - Öyle ise sen de şunu bil; güneş devrini birkaç kere tamamlamadan evvel sen kendi kanından birini, ölülere kefaret olarak, ölümünün kucağına atacaksın. Çünkü ışıklı dünyanın malı olan bir insanı aşağılara attın, canlı bir mahlûku mezara kapattın; ötede ise, Yeraltı Tanrılarına ait olan bir vücudu âyinsiz, duasız, mezarsız bıraktın! Halbuki o ne sana, hattâ ne de yukardaki Tanrılara aitti. Sen böylece Tanrılara da karşı geliyorsun. Bunun için, Hades'in ve öteki Tanrıların eninde sonunda, mücrimi vurmak için gönderecekleri intikamcı Eriny'ler seni kolluyorlar ve yakında bu fenalıklarından dolayı yakana yapışıp cezanı verecekler. Bak bakalım, bunları paraya tamah ettiğimden mi söylüyorum. En kısa bir zamanda evindeki erkekler ve kadınlar feryat ve figana başlıyacaklar. Ölülerinin burada, köpekler, yırtıcı hayvanlar ve kuşlar tarafından parçalanarak hakarete uğradığını, murdat leş kokusunun bu mahlûklar tarafından kendi yurtlarına kadar getirildiğini gören her şehir halkı bize düşman, olup harekete geçecekler. İşte, beni kızdırdığın ve senden nefret ettiğim için, bir avcı gibi, kalbine şaşmaz oklarımı gönderiyorum: bunların ateşinden kurtulamıyacaksın. (Çocuğu) Haydi yavrum, beni evime götür ki, bu adam hiddetini daha gençlere boşaltsın ve dilini daha iyi idare etmeyi ve şimdiye kadar olduğundan daha akıllıca düşünmeyi öğrensin.

(Çocukla beraber çıkar.)

KORO - Efendimiz, bu adam müthiş kehanetlerde bulunarak gitti. Fakat başımdaki siyah perçemlerin yerini beyaz saçlar aldığından beri şunu biliyorum ki, o bu şehri şimdiye kadar hiçbir zaman yalan sözlerle aldatmamıştır.

KREON - Bunu ben de biliyorum ve aklım perişan oluyor: boyun eğmek güç; fakat sarsılmaz cesaretimin yakın bir darbe ile korkunç bir şekilde kırılması tehlikesi de var.

KORO BAŞI - Ey Menoikeus'un oğlu şimdi, akıllıca bir karar vermenin sırasıdır.

KREON - Ne yapayım öyleyse? Söyle; ne dersen yapacağım!

KORO BAŞI - Genç kızı yerin altındaki zindandan çıkar, ve mezarsız yatana bir mezar ver.

KREON - Demek bunu tavsiye ediyorsun? Demek boyun eğeyim?

KORO BAŞI - Aman acele edin Efendimiz! Ölmezlerin gönderdiği cezalar fenalık yapan insanlardan daha çabuk yol alırlar.

KREON - Ah, ne güç şey! Fakat gururumu kıracağım! Zaruretlere uyarak bu beyhude mücadeleden vazgeçiyorum.

KORO BAŞI - Öyleyse hemen başla, bu işi başkalarına bırakma!

KREON - Derhal gidiyorum. Haydi, uşaklar, çabuk! Yakındakiler ve uzaktakiler, baltalarınızı elinize alın ve şu ilerde gördüğünüz yere arkamdan gelin! Mademki fikrimi değiştirdim, şimdi onu kendim bağladığım gibi kendim çözeceğim. Çünkü içimde bir sıkıntı var: acaba en iyisi, mevcut âdet ve kanunlara bütün ömrümüzce riayet etmek değil miydi?

(Uşaklarla beraber çıkar.)

KORO - Ey çok isimli Dionysos, Kadmos kızının neşe ve gururu, yıldırımlar saçan Zeus'un oğlu. Ünlü İtalia'yı korusun, ve Eleusis'in herkese açık olan vâdilerinde hüküm sürersin! Ey Bakkhos, Bakkhai'lerin vatanı olan Thebai'nin efendisi! O Thebai ki, kenarından geçen İsmenos ırmağının kıyılarında vahşi ejderhanın tohumları büyüdü.

Çifte kayaların üzerinde seni meşalelerin parıltısı karşılar. Oradaki Kastalia pınarlarının yanında etrafını coşkun Koryykos perileri sararlar. Nysa tepelerinin sarmaşıklarla kaplı sırtlarından, asmalarla süslü yeşil sahile gelip Thebai sokaklarında dolaşırken neşeli Hey! Hey! lerin ölmez akisleriyle karşılanırsın!

Sen bu şehri bütün başka şehirlerden daha üstün tutuyorsun çünkü Zeus'un yıldırımına çarpan anan burayı severdi. Ne olur, bugün de gel! Bütün şehir halkını tehlike ve korku sarmıştır, şifa veren ayaklarınla, Parnassos tepelerinden inerek veya boğazın coşkun suları üzerinden yürüyerek gel!

Ey ışık saçan yıldızların rehberi! Ey neşeli seslerle dolu gecenin hükümdarı! Zeus'un neslinden gelen delikanlı! Avazları çıktığı kadar bağırıp bütün gece etrafından dans eden Bakkhaileri alarak burada görün, ey İakhos

(Haberci girer.)

HABERCİ - Ey Kadmos'un ve Amphion'un sarayının etrafında oturanlar! Hiçbir insanın hayatını, ne şekilde olursa olsun, övecek veya hor görecek değilim. Mukadderat daima değişerek insanı bazan yükseltir, bazan düşürür. Mesut olanlar için de, bedbaht olanlar için de bu böyledir; istikbalimizi hiçbir kâhin tâyin edemez. İşte, bir zamanlar Kreon da bence gıpta edilecek bir insandı. Kadmos'un ülkesini düşmanlardan kurtarmış, bütün memlekete tek başına hâkim olmuştu; etrafını asîl soyundan gelen çocuklar süslüyordu. Fakat şimdi hepsi uçtu gitti. Hayatın neşeleri bir insandan yüz çevirdiler mi ben artık o insana yaşıyormuş demem. O yaşada da bence ölülerle birdir. İstersen evini bütün hazinelerle doldur, şahane bir hayat sür, fakat gönül rahatı olmadıktan sonra ben bütün bunlara dumanın gölgesini bile vermem. Her şeyden önce gönül rahatı...

KORO BAŞI - Hükümdara yine nasıl bir felâket haberi getiriyorsun?

HABERCİ - Öldüler... Ve yaşıyanların yüzünden öldüler.

KORO BAŞI - Öldüren kim? Ölen kim? Söylesene?

HABERCİ - Haimon kanlar içinde yatıyor ve onu öldüren yabancı eller değil!

KORO BAŞI - Babasının elleri mi? Yoksa kendi elleri mi?

HABERCİ - Kendi elleri. Kaatil babasına kızarak bunu yaptı.

KORO BAŞI - Ey kâhin, ne kadar doğru şeyler haber vermişsin!

HABERCİ - İşte vaziyet bu. Bundan sonra ne yapılacağını siz düşünün.

KORO BAŞI - Bakın, şuradan bedbaht Eudridyke, Kreon'un karısı, göründü. Saraydan çıkıyor; acaba oğlunun başına gelenleri duydu mu, yoksa tesadüfen mi buraya geliyor?

EURİDYKE - Yurttaşlarım, bütün söylediklerinizi duydum. Adaklar adıyarak Tanrı Pallas'tan yardım dilemek için kapıya yaklaşmıştım. Sürgüyü çekip kapıyı tamamen açmak üzereyken, ailemin başına gelen felâkete dair bir söz kulağıma çarptı. Korku ve dehşet içinde kendimi kaybedip arkamdaki hizmetçilerin kollarına düşmüşüm. Fakat bu haberi bana bir kere daha söyleyin! Çünkü sizi felâketin ne olduğunu bilmeyen biri gibi dinlemiyorum.

HABERCİ - Aziz hanımım, buraya geldim ve sana hepsini söyliyeceğim; hakikatın hiçbir tarafını senden saklamıyacağım. Ne diye seni boş sözlerle oyalayıp biraz sonra yalancı çıkayım? Daima doğruya söylemek bir borçtur. Kocanın arkasından ovanın kenarına gittim: Polyneikes'in köpekler tarafından insafsızca parçalanmış olan cesedi hâlâ orada yatıyordu. Evvelâ Pluton ile Yollar Tanrısına, bize inayet etmeleri için yalvardık, sonra cesedi mukaddes su ile yıkadık ve taze koparılmış dallar üzerinde, vücudundan geri kalan kısımları yaktık; üzerine, vatan toprağından, yüksek bir mezar yaptık. Sonra, Hades'in derin ve kayalar arasında oyulmuş gelin odasında bekliyen genç kıza koştuk. İçimizden biri, o cenaze merasimi görmiyen mezardan doğru avaz avaz feryadedip ağlıyan bir ses duydu ve haber vermek için Kreon'a, efendimize koştu. Fakat yaklaştıkça bu hazin ses, pek vasıh olmıyarak, Kreon'un kulağına da gelmişti. İnler gibi boğuk bir sesle Kreon şöyle diyordu: "Eyvahlar olsun, korktuğum başıma mı geliyor? Şimdiye kadar gittiğim yolların en felâketlisi acaba bu yol mu? Oğlumun sesini duyuyorum; haydi uşaklar, haydi, çabuk oraya koşun, mezara yaklaşın, taşların arasındaki yarıktan geçip menfeze sokulun ve bakın; sesini duyduğum Haimon muydu, yoksa tanrılardan biri beni aldattı mı?" Biz, kendini kaybeden efendimizin emrine uyarak, gidip oraya baktık ve ta derinlerde, ince yaşmağını boğazına sımsıkı düğümliyerek, genç kızın kendini asmış olduğunu, delikanlının da orada diz çöküp kızın vücudunu kucakladığını ve vakitsiz ölen nişanlısını, mateme dönen aşklarını ve babasının zulmünü anarak ağlayıp sızlandığını gördük. Kreon da bunu gördü ve acı bir feryatla oraya atıldı. Yüksek sesle ağlıyarak şöyle seslendi: “Bedbaht, ne yaptın? Zihninden geçen nedir? Aklını başından alan nedir? Çık buradan oğlum! Senden yalvara yalvara rica ediyorum.” Fakat oğlu ona vanşi gözlerini dikmiş bakıyordu. Babasının suratına tükürdü; hiç cevap vermeden, iki yüzü keskin kılıcını çekti. Babası korku ile dışarı fırlayıp kaçmak istedi, vuruş boşa gitti. O zaman zavallı delikanlının hiddeti kendine döndü. Kolunu gererek kılıcı bağrına dayadı ve derinlere kadar daldırdı. Sonra, gevşiyen koluyla sevgilisine sarıldı; henüz kendini kaybetmemişti; hızlı hızlı nefes alarak sevgilisinin beyaz yanaklarını ağzından boşanan alkanlara boyadı ve can verdi. Şimdi, ölü olarak öteki ölünün yanında yatıyor. Nihayet evlendi, fakat Hades'in evinde... Şimdi insanlara, fâniler için en büyük fenalığın hiddete kapılmak olduğunu gösteriyor.

(Euridyke saraya girer.)

KORO BAŞI - Buna ne mâna vereceksin? Hanımımız iyi veya kötü hiçbir şey söylemeden çekip gitti

HABERCİ - Ben de şaşırdım kaldım. Fakat henüz bir ümidim var; belki de oğlunun başına gelen felâketi duyunca bizim önümüzde ağlayıp bağırmak istemedi, evlerine çöken bu felâket için içerde, kendi sakin evinde, öteki kadınlarla birlikte ağlamak istedi. Çünkü taşkınlıklar yapacak kadar düşüncesiz değildir

KORO BAŞI - Bilmem ki, bana çok derin bir sükût, ağlayıp sızlamalardan daha tehlikeli görünüyor.

HABERCİ - Öyleyse bakalım, yanan kalbinde sahiden derin ve gizli bir niyet yok mu? Ben de arkasından saraya gireyim. Senin sözün doğru: herhalde çok derin bir sükût da tehlikelidir.

(Haberci çıkar. Bu sırada; yanına adamlariyle, Kreon girer. Kollarında Haimon'un cesedi vardır)

KORO - İşte, hükümdar kendisi de geliyor ve kollarında -eğer söylememe müsaade edilirse- başkalarının yaptığı bir kabahatin değil, hayır, kendi cinayetinin delilini taşıyor.

KREON - Bakınız inatçı bir kalb bizi nasıl öldürücü ve korkunç bir cinayete götürüyor! Ah, öldürene bakınız ve onun öldürdüğüne bakınız! İkisi de aynı soydandırlar. Eyvahlar olsun, eyvahlar olsun bana! İşte verdiğim kararların uğursuz neticeleri! evlâdım, vakitsiz ölüm seni böyle erkenden aldı. Eyvah, eyvah! Seni kollarımın arasından çekip götürdü. Bunlar benim çılgınlığım yüzünden oldu... Senin kabahatin yoktu!

KORO BAŞI - Eyvah, hakikatı bu kadar geç mi görecektin!

KREON - Eyvah, eyvah! Ne acı bir ders! Fakat bir tanrı başıma hiddetle ağır bir darbe indirdi, beni vahşiliğe sevk etti. Eyvah, saadetimi yıktı, ayaklar alıma aldı. Eyvah, eyvah! Fânilerin bütün gayretleri boş bir vehimden ibaretmiş!

(Saraydan bir hizmetkâr gelir)

HİZMETKÂR - Ah efendimiz! Derdin çok, halbuki yeni dertler de seni buluyor. Felâketi kollarında taşıyorsun, ve şurada, sarayında yeni felâketler göreceksin!

KREON - Yine ne var? Beterin beteri mi?

HİZMETKÂR - Karın, bu vefalı ana, vücuduna açtığı taze yaralarla şimdi oğlunun peşinden öldü.

KREON - Eyvah! Hades'in insafsız daveti geliyor. Niçin, niçin beni öldürmek istiyorsun? Ve sen, acılar getiren felâket habercisi, ne biçim sözler söylüyorsun? Mahvolmuş bir adamı büsbütün mü öldüreceksin? Yeni bir haber getirmiştin, oğlum, neydi o? Eyvah, eyvah! Karım da mı ölümün pençelerinde boğulup öteki ölülerin arasına karışıyor?

(Sarayın kapısı açılıp Euridyke'nin cesedi dışarı çıkarılır.)

KORO BAŞI - İşte, onu görebilirsin, artık sarayda saklı değil.

KREON - Eyvah, zavallı ben! Burada yeni bir aciyle karşılaşıyorum. Beni artık hangi felâket, hangi felâket korkutabilir? Şu kollarımla çocuğuma sarılmış duruyorum. Ah! Başka bir ölüyü de orada görüyorum. Ah, zavallı ana, ah evlâdım!

HİZMETKÂR - Vücudunu hançerledikten sonra saraydaki mâbedin önüne yığıldı ve kararan gözleri kapanmadan evvel, öteki oğluna, genç yaşta kahramanca ölen Megareus'a, sonra tekrar bunun ölümüne ağladı. Son nefesini vermeden evvel de sana, evlât katiline lânet etti.

KREON - Ne acı, ne acı! Dehşetten kendimi kaybediyorum. Niçin iki yüzü keskin kılıcı ile göğsümü parçalamadı? Lânet olsun bana! Ah, baştan başa felâketlere gömüldüm.

HİZMETKÂR - Oğlunun yürekler acısı ölümünü duyduğu zaman hançeri sonuna kadar kalbine daldırdı.

KREON - Eyvahlar olsun bana, eyvahlar olsun! Hiç kimse bu günahı yüklenmiyecek. Bu benim günahım. Evet, seni ben öldürdüm, ben, zavallı deli... İşte bağıra bağıra söylüyorum... Ah, alın beni uşaklar, çabucak götürün beni, buralardan uzağa götürün! Çünkü ben artık yaşamıyorum, ben artık bir hiçten başka bir şey değilim.

KORO BAŞI - Eğer felâkette şifa varsa, sen en şifalı yolu seçtin. Çünkü başa gelen dertlerin üzerinde fazla durmiyan bahtiyardır.

KREON - Ah, gel, gel, tatlı ölüm! bir kere de bana görün ve dertlerimin sona ereceği günü getir! Bitsin artık... Gel; ah, gel! Yarını bana canlı olarak gösterme!

KORO BAŞI - Bunlar istikbale ait şeyler. Burada bugün yapılacak işler var. İstikbale gelince, onunla meşgul olmaları gerekenler meşgul olurlar.

KREON - Bu dilekte benim bütün arzularım toplanmıştı.

KORO BAŞI - Artık hiçbir şey isteme. Faniler, alınlarına yazılmış olan felâketlerden asla kaçıp kurtulamazlar

KREON - Öyleyse beni, bu sefil adamı buradan götürün... Ah evlâdım, ben seni istiyerek öldürmedim... Seni de karıcığım... Eyvahlar olsun! Ne yapacağımı bilmiyorum. Elimi uzattığım her şey dağılıp gidiyor. Mukadderatın korkunç darbesi başıma indi.

(Kreon'u saraya götürürler)

KORO - Ey insanlar! Temkinli bir akıl, mesut olmanın birinci şartıdır; tanrılara saygı göstermeyi, asla unutma! Gurura kapılanlar, büyük sözlerin cezasını ağır darbeler yiyerek çekerler; böylece ihtiyarlıkta akıllı olmayı öğrenirler.

SON

Bu eser G, Thudichum'un ve R. Woerner'in Almanca tercümelerinden dilimize çevrilmiş ve muhtelif Fransızca tercümeleriyle de karşılaştırılmıştır.$kitap$, 963) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- orhan-veli (4 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('orhan-veli', $kitap$Orhan Veli$kitap$, array['siir', 'klasik']::text[], '#2E5A6E', '#EAF4F8', null, $kitap${"tr": "İstanbul'u Dinliyorum'dan Anlatamıyorum'a, Garip akımının kurucusu Orhan Veli'nin sade, esprili ve hüzünlü 140 şiiri.", "en": "From \"I Am Listening to Istanbul\" onwards: 140 simple, witty and wistful poems by Orhan Veli, founder of the Garip movement.", "uz": "«Istanbulni tinglayapman»dan boshlab: Garip oqimining asoschisi Oʻrhon Valining sodda, hazilomuz va mungli 140 sheʼri."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('orhan-veli', 'tr', $kitap$Şiirler$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'orhan-veli' and lang = 'tr' and idx >= 4;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('orhan-veli', 'tr', 0, $kitap$Ağacım — Dalgacı Mahmut$kitap$, $kitap$AĞACIM

Mahallemizde
Senden başka ağaç olsaydı
Seni bu kadar sevmezdim.
Fakat eğer sen bizimle beraber
Kaydırak oynamasını bilseydin
Seni daha çok severdim.

Güzel ağacım!
Sen kuruduğun zaman
Biz de inşallah
Başka mahalleye taşınmış oluruz.

* * *

AĞAÇ

Ağaca bir taş attım;
Düşmedi taşım,
Düşmedi taşım.
Taşımı ağaç yedi;
Taşımı isterim,
Taşımı isterim!

* * *

AH! NEYDİ BENİM GENÇLİĞİM!

Nerde böyle hüzünlenmek o zaman;
İçip içip ağlamak,
Uzaklara dalıp şarkı söylemek;
Hafta sekiz ben eğlentide;
Bugün saz, yarın sinema,
Beğenmedin Aile Bahçesi;
Onu da beğenmedin, parka;
Sevdiğim dillere destan;
Sevdiğim,
Meyil verdiğim;
Ben dizinin dibinde elpençe divan,
Samanlık seyran.
Nerde,
Nerde,
Nerde böyle hüzünlenmek o zaman!

* * *

AHMETLER

Kimimiz Ahmet Bey,
Kimimiz Ahmet Efendi:
Ya Ahmet Ağayla Ahmet Beyfendi ?

* * *

ALİ RIZA İLE AHMEDİN HİKÂYESİ

Ne tuhaftır Ali Rıza ile
Ahmedin hikâyesi!
Biri köyde oturur,
Biri şehirde
Ve her sabah
Şehirdeki köye gider,
Köydeki şehire.

* * *

ALTIN DİŞLİM

Gel benim canımın içi, gel yanıma;
İpek çoraplar alayım sana;
Taksilere bindireyim,
Çalgılara götüreyim seni.
Gel,
Gel benim altın dişlim;
Sürmelim, ondüle saçlım, yosmam:
Mantar topuklum, bopsitilim, gel.

* * *

ALTINDAĞ

Altındağ, Ankara’nın arka tarafında kurulmuş büyük bir fakir fukara mahallesidir. Aşağıda okuyacağınız parçalar bu mahalleden bahseden uzun bir şiirden alınmıştır. Sabaha karşı bütün Altındağ rüya görür. Burada, sadece, bir genç kızla bir lâğımcının rüyasını okuyacaksınız.

Biri bir koca görür rüyasında:
Yüz lira maaşlı kibar bir adam.
Evlenir, şehire taşınırlar.
Mektuplar gelir adreslerine:
Şen Yuva Apartımanı, bodrum katı.
Kutu gibi bir dairede otururlar.
Ne çamaşıra gidilir artık, ne cam silmeye;
Bulaşıksa kendi bulaşıkları.
Çocukları olur, nur topu gibi;
Elden düşme bir araba satın alınır.
Kızılay Bahçesi'ne gidilir sabahları;
Kumda oynasın diye küçük Yılmaz,
Kibar çocukları gibi.

Lağamcının hamam rüyasıdır,
Rüyaların en güzeli.
Uzanır yatar göbek taşına;
Tellaklar gelip dizilir yanıbaşına.
Biri su döker,
Biri sabunlar;
Elinde kese sıra bekler biri.
Yeni müşteriler girerken içeri,
Lağamcı,
Pamuklar gibi çıkar dışarı.

* * *

ANLATAMIYORUM

Ağlasam sesimi duyar mısınız,
Mısralarımda;
Dokunabilir misiniz,
Gözyaşlarıma, ellerinizle?

Bilmezdim şarkıların bu kadar güzel,
Kelimelerinse kifayetsiz olduğunu
Bu derde düşmeden önce.

Bir yer var, biliyorum;
Her şeyi söylemek mümkün;
Epice yaklaşmışım, duyuyorum;

Anlatamıyorum.

* * *

ASFALT ÜZERİNE ŞİİRLER

I

Ne kadar güzel şey
Yolun üstündeki bina
Yıkıldığı zaman
Bilinmeyen bir ufuk görmek.

II

Kaldırımın kenarına dizilip
Bacası olan silindirin
Yürüyüşünü seyreden çocuklara
İmreniyorum.

III

Onun gürültüsü
Bir arkadaşıma
Denizden geçen
Motorları hatırlatıyor.

IV

Kırık taşlara bakıp
Işıklı bir asfalt düşünmek
Acaba yalnız
Şairlere mi mahsus?

* * *

AŞK RESMİGEÇİTİ

Birincisi o incecik, o dal gibi kız,
Şimdi galiba bir tüccar karısı.
Ne kadar şişmanlamıştır kim bilir.
Ama yine de görmeyi çok isterim,
Kolay mı? ilk göz ağrısı.

İkincisi Münevver Abla, benden büyük
Yazıp yazıp bahçesine attığım mektupları
Gülmekten katılırdı, okudukca.
Bense bugünmüş gibi utanırım
O mektupları hatırladıkca

....................... çıkar
....................... dururduk mahallede
...............................halde
......................yan yana yazılırdı duvarlara
...........................yangın yerlerinde.

Dördüncüsü azgın bir kadın,
Açık saçık şeyler anlatırdı bana.
Bir gün de önümde soyunuverdi
Yıllar geçti aradan, unutamadım,
Kaç defa rüyama girdi.

Beşinciyi geçip altıncıya geldim.
Onun adı da Nurinnisa.
Ah güzelim
Ah esmerim
Ah
Canımın içi Nurinnisa.

Yedincisi Aliye, kibar bir kadın.
Ama ben pek varamadım tadına.
Bütün kibar kadınlar gibi
Küpe fiyatına, kürk fiyatına.

Sekizinci de o bokun soyu.
Elin karısında namus ara,
Kendinde arandı mı küplere bin.
Üstelik ......
Yalanın düzenin bini bir para.

Ayten'di dokuzuncunun adı.
İş başında şunun bunun esiri,
Ama bardan çıktı mı,
Kiminle isterse onunla yatar.

Onuncusu akıllı çıktı
.............gitti ............
Ama haksız da değildi hani.
Sevişmek zenginlerin harcıymış
İşsizlerin harcıymış.
İki gönül bir olunca
Samanlık seyranmış ama,
İki çıplak da, olsa olsa,
Bir hamama yakışırmış.

İşine bağlı bir kadındı on birinci.
Hoş, olmasın da ne yapsın,
Bir zalimin yanında gündelikçi.
.............. leksandra
Geceleri odama gelir,
Sabahlara kadar kalır.
Konyak içer, sarhoş olur,
Sabahı da işbaşı yapardı şafakla.

Gelelim sonuncuya.
Hiçbirine bağlanmadım
Ona bağlandığım kadar.
Sade kadın değil, insan.
Ne kibarlık budalası,
Ne malda mülkte gözü var.
Hür olsak der,
Eşit olsak der.
İnsanları sevmesini bilir
Yaşamayı sevdiği kadar.

* * *

AYRILIŞ

Bakakalırım giden geminin ardından;
Atamam kendimi denize, dünya güzel;
Serde erkeklik var, ağlıyamam.

* * *

BAHARIN İLK SABAHLARI

Baharın İlk Sabahları

Tüyden hafif olurum böyle sabahlar;
Karşı damda bir güneş parçası,
İçimde kuş cıvıltıları, şarkılar,
Bağıra çağıra düşerim yollara;
Döner döner durur başım havalarda.

Arada bir gerinirim göklere karşı,
Dalına su yürüyen ağaç misâli;
Ağaç da memnun;
içinde yükselen suyu duyduğu belli.
.........................................
Ne iş güç gelir aklıma, ne yoksulluğum.

* * *

BAŞ AĞRISI

I

Yollar ne kadar güzel olsa,
Gece ne kadar serin olsa,
Beden yorulur,
Baş ağrısı yorulmaz.

II

Şimdi evime girsem bile
Biraz sonra çıkabilirim
Mademki bu esvaplarla ayakkaplar benim
Ve mademki sokaklar kimsenin değil.

* * *

BAYRAK

BAYRAK

Ey bir muharebe meydanında
Avuçları kanımla dolu,
Kafası gövdemin altında,
Bacağı kolumun üstünde,
Cansız uyuyan insan kardeşim!
Ne adını biliyorum,
Ne günahını.
İhtimal aynı ordunun neferleriyiz,
İhtimal düşman.
Belki de tanırsın beni.
Ben İstanbulda şarkı söyleyen
Tayyareyle Hamburga düşen,
Majinoda yaralanan,
Atinada açlıktan ölen,
Singapurda esir edilenim.
Alınyazımı kendim yazmadım.
Bununla beraber biliyorum,
O yazıyı yazanlar kadar olsun,
Çilekli dondurmanın tadını,
Cazbant sesindeki sevinci,
Meşhur olmanın azametini.
Sen de nimetler tanırsın biliyorum;
Çaydan, simitten,
Kalınca bir paltodan gayri.

Zeytinyağlı enginar, kremalı keklik
Bir kadeh
Black and white viski,
Kıl pıranga kızıl çengi bir esvap.

Yirmi yıllık çalışmanın
Bir kurşunluk hükmü varmış,
Hayata
Harkof bölgesinde atılmakmış nasip;
Aldırma.
Biz bir bayrak getirdik buraya kadar;
Onu daha ileriye götürürler;
Şu dünyada topu topu
İki milyar kişiyiz,
Birbirimizi biliriz.

* * *

BAYRAM

Kargalar, sakın anneme söylemeyin!
Bugün toplar atılırken evden kaçıp
Harbiye Nezaretine gideceğim.
Söylemezseniz size macun alırım,
Simit alırım, horoz şekeri alırım;
Sizi kayık salıncağına bindiririm kargalar,
Bütün zıpzıplarımı size veririm.
Kargalar, ne olur anneme söylemeyin!

* * *

BEBEK SUİTE'İ

Yol

Yol düzdür.
Üzerinden tramvay geçer,
Adamlar geçer,
Kadınlar geçer.

Kadınlar

Kadınlar..
Akşam, sabah
Tramvayı beklerler
Rejinin önünde.

Yeşil

Sevdikleri renk
Yeşildir.
Ellerinde
Yemek çıkınları.

Vatman

Hep karşıya bakar
Cıgara içmez
Vatman
Ömür adamdır.

Peyzaj

Evler, dükkânlar, duvarlar;
Kömür depoları,
Deniz;
Çatanalar, mavnalar, kayıklar.

Deniz

Denizi kim sevmez
Üstünde ve kenarlarında
Balık
Tutulduktan sonra.

Balıkçılar

Bizim balıkçılar
Kitaplardaki balıkçılar gibi
Şarkıyı
Bir ağızdan söylemezler.

Senin Evin

Bütün bu yollardan
Tramvayla geçilir.
Halbuki senin evin
Daha ötededir.

* * *

BEDAVA

Bedava yaşıyoruz, bedava;
Hava bedava, bulut bedava;
Dere tepe bedava;
Yağmur çamur bedava;
Otomobillerin dışı,
Sinamaların kapısı,
Camekânlar bedava;
Peynir ekmek değil ama
Acı su bedava;
Kelle fiyatına hürriyet,
Esirlik bedava;
Bedava yaşıyoruz, bedava.

* * *

BEYAZ MAŞLAHLI HANIM

Kalender'den sandala bindi
Beyaz maşlahlı hanım.
Bir elinde şemsiye,
Bir eliyle açtı yelpazesini;
Cuma günü Göksu'ya gitti
Beyaz maşlahlı hanım.

* * *

BİR DUYMA DA GÖR

BİR DUYMA DA GÖR

Bir duyma da gürültüsünü
Dallarda çıtırdayarak açılan fıstıkların
Gör bak ne oluyorsun.
Bir duyma da gör şu yağan yağmuru;
Çalan çanı, konuşan insanı.
Bir duyma da kokusunu yosunların,
İstakozun, karidesin,
Denizden esen rüzgârın...

* * *

BİR İŞ VAR

Her gün bu kadar güzel mi bu deniz?
Böyle mi görünür gökyüzü her zaman?
Her zaman güzel mi bu kadar,
Bu eşya, bu pencere?
Değil,
Vallahi değil;
Bir iş var bu işin içinde.

* * *

BİR ROMAN KAHRAMANI

Çadırımın üstüne yağmur yağıyor,
Saros körfezinden rüzgâr esiyordu,
Ve ben, bir roman kahramanı,
Ot yatağın içinde,
İkinci dünya harbinde,
Başucumda zeytinyağı yakarak
Mevzuumu yaşamaya çalışıyordum;
Bir şehirde başlayıp
Kimbilir nerde,
Kimbilir ne gün bitecek mevzuumu.

* * *

BİR ŞEHRİ BIRAKMAK

Bu şehirde yağmur altında dolaşılır
Limandaki mavnalara bakıp
Şarkılar mırıldanılır geceleri.
Bu şehrin sokakları çoktur,
Binlerce insan gelir, gider sokaklarında..

Her akşam çayımı getiren
Ve bir Beyaz Rus olmasına rağmen
Hoşuma giden garson kadın bu şehirdedir.

Bu şehirdedir
Valsler, fokstrotlar arasında
Şuman'dan, Brams'dan
Parçalar çaldığı zaman dönüp
Bana bakan ihtiyar piyanist.

Doğduğum köye müşteri taşıyan
Şirket vapurları bu şehirdedir.
Hâtıralarım bu şehirdedir.
Sevdiklerim,
Ölmüşlerimin mezarları.

Bu şehirdedir işim, gücüm,
Ekmek param.

Fakat bütün bunlara mukabil
Yine budur başka bir şehirdeki
Bir kadın yüzünden
Bıraktığım şehir.

* * *

BİRDENBİRE

Her şey birdenbire oldu.
Birdenbire vurdu gün ışığı yere;
Gökyüzü birdenbire oldu;
Mavi birdenbire.
Her şey birdenbire oldu;
Birdenbire tütmeye başladı duman topraktan;
Filiz birdenbire oldu, tomurcuk birdenbire.
Yemiş birdenbire oldu.

Birdenbire,
Birdenbire;
Her şey birdenbire oldu.
Kız birdenbire, oğlan birdenbire;
Yollar, kırlar, kediler, insanlar...
Aşk birdenbire oldu,
Sevinç birdenbire.

* * *

BİZİM GİBİ

Arzulu mudur acaba
Bir tank, rüyasında
Ve ne düşünür tayyare
Yalnız kaldığı zaman?

Hep bir ağızdan şarkı söylemesini
Sevmez mi acaba gaz maskeleri
Ay ışığında?

Ve tüfeklerin merhameti yok mudur
Biz insanlar kadar olsun?

* * *

BUĞDAY

Düzüldü uçsuz bucaksız alay,
Çıngıraklar çalar kapılarda.
Düzül uçsuz bucaksız alay,
Bak, son hasad başladı rüzgârda.

Okundan ayrılmak üzere yay,
Kuyuların ağzı genişledi.
Okundan ayrılmak üzere yay,
Korku tâ kemiğime işledi.

Savruluyor gökyüzünde buğday,
Gölgeler uzaklaşıyor yerde.
Savruluyor gökyüzünde buğday,
Tanrım! Tanrım! Bir deva bu derde.

Düzüldü uçsuz bucaksız alay,
Çıngıraklar çalar kapılarda.
Düzüldü uçsuz bucaksız alay,
Bak, son hasad başladı rüzgârda.

Undan bize de pay, bize de pay,
Koşun, buğday dağıtıyor Yusuf.
Undan bize de pay, bize de pay,
Çökmeden sonu gelmiyen küsuf

Eriyecek tencerede kalay,
Çocuklar ağlaşmasınlar dağda.
Eriyecek tencerede kalay,
Yetişmiyecek Ömer imdada.

Altında aynı eyer, aynı tay;
Arayıcısı herkes bir sesin.
Altında aynı eyer, aynı tay;
Seferi aynı köye herkesin.

Artık kuruldu bu kervansaray,
Boşuna düşünür ihtiyarlık.
Artık kuruldu bu kervansaray,
Şimdi seslerle dolu mezarlık.

* * *

CÂNÂN

Cânân ki Degüstasyon'a gelmez
Balıkpazarı'na hiç gelmez.

* * *

CEVAP

— Ciğercinin kedisinden sokak kedisine —

Açlıktan bahsediyorsun;
Demek ki sen komünistsin.
Demek bütün binaları yakan sensin.
İstanbul’dakileri sen,
Ankara’dakileri sen…
Sen ne domuzsun, sen!

* * *

CIMBIZLI ŞİİR

Ne atom bombası,
Ne Londra Konferansı;
Bir elinde cımbız,
Bir elinde ayna;
Umurunda mı dünya!

* * *

ÇOK ŞÜKÜR

Bir insan daha var, çok şükür, evde;
Nefes var,
Ayak sesi var;
Çok şükür, çok şükür.

* * *

DAĞ BAŞI

Dağ başındasın;
Derdin günün hasretlik;
Akşam olmuş,
Güneş batmış,
İçmeyip de ne haltedeceksin?

* * *

DALGA

Mesut sanmak için kendimi
Ne kâğıt isterim, ne kalem;
Parmaklarımda cıgaram,
Dalar giderim mavisinden içeri
Karşımda duran resmin.

Giderim, deniz çeker;
Deniz çeker, dünya tutar.
İçkiye benzer bir şey mi var,
Bir şey mi var ki havada
Deli eder insanı, sarhoş eder?

Bilirim, yalan, hepsi yalan;
Taka olduğum, tekne olduğum yalan;
Suların kaburgalarımdaki serinliği,
İskotada uğuldayan rüzgâr,
Haftalarca dinmeyen motor sesi,
Yalan.

Ama gene de,
Gene de güzel günler geçirebilirim;
Geçirebilirim bu mavilikte,
Suda yüzen karpuz kabuğundan farksız,
Ağacın gökyüzüne vuran aksinden,
Her sabah erikleri saran buğudan,
Buğudan, sisten, ışıktan, kokudan...

II

Ne kâğıt yeter ne kalem,
Mesut sanmam için kendimi.
Bunların hepsi... Hepsi fasa fiso.
Ne takayım, ne tekneyim.
Öyle bir yerde olmalıyım,
Öyle bir yerde olmalıyım ki,
Ne karpuz kabuğu gibi,
Ne ışık, ne sis, ne buğu gibi...
İnsan gibi.

* * *

DALGACI MAHMUT

DALGACI MAHMUT

İşim gücüm budur benim,
Gökyüzünü boyarım her sabah,
Hepiniz uykudayken.
Uyanır bakarsınız ki mavi.

Deniz yırtılır kimi zaman,
Bilmezsiniz kim diker;
Ben dikerim.

Dalga geçerim kimi zaman da,
O da benim vazifem;
Bir baş düşünürüm başımda,
Bir mide düşünürüm midemde,
Bir ayak düşünürüm ayağımda,
Ne haltedeceğimi bilemem.$kitap$, 726) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('orhan-veli', 'tr', 1, $kitap$Dedikodu — İstanbul'u Dinliyorum$kitap$, $kitap$DEDİKODU

Kim söylemiş beni
Süheylâ'ya vurulmuşum diye?
Kim görmüş, ama kim,
Eleni'yi öptüğümü,
Yüksekkaldırımda, güpegündüz?
Melâhat'i almışım da sonra
Alemdara gitmişim, öyle mi?
Onu sonra anlatırım, fakat
Kimin bacağını sıkmışım tramvayda?
Gûya bir de Galataya dadanmışız;
Kafaları çekip çekip
Orada alıyormuşuz soluğu;
Geç bunları, anam babam, geç;
Geç bunları bir kalem;
Bilirim ben yaptığımı.

Ya o, Muallâ'yı sandala atıp,
Ruhumda hicranın'ı söyletme hikâyesi?

* * *

DEĞİL

Bilmem ki nasıl anlatsam;
Nasıl, nasıl, size derdimi!
Bir dert ki yürekler acısı,
Bir dert ki düşman başına.
Gönül yarası desem...
Değil!
Ekmek parası desem...
Değil!

Bir dert ki...
Dayanılır şey değil.

* * *

DELİ EDER İNSANI BU DÜNYA

DELİ EDER İNSANI BU DÜNYA;
BU GECE, BU YILDIZLAR, BU KOKU,
BU TEPEDEN TIRNAĞA ÇİÇEK AÇMIŞ AĞAÇ

* * *

DELİKLİ ŞİİR

Cep delik cepken delik
Yen delik kaftan delik
Don delik mintan delik

Kevgir misin be kardeşlik

* * *

DENİZ

Ben deniz kenarındaki odamda
Pencereye hiç bakmadan
Dışardan geçen kayıkların
Karpuz yüklü olduğunu bilirim.

Deniz, benim eskiden yaptığım gibi,
Aynasını odamın tavanında
Dolaştırıp beni kızdırmaktan
Hoşlanır.

Yosun kokusu
Ve sahile çekilmiş dalyan direkleri
Sahilde yasayan çocuklara
Hiçbir şey hatırlatmaz.

* * *

DENİZ KIZI

DENİZ KIZI

Denizden yeni mi çıkmıştı neydi;
Saçları, dudakları
Deniz koktu sabaha kadar;
Yükselip alçalan göğsü deniz gibiydi.

Yoksuldu, biliyorum
— Ama boyna da yoksulluk sözü edilmez ya —
Kulağımın dibinde, yavaş yavaş,
Aşk türküleri söyledi.

Neler görmüş, neler öğrenmişti kim bilir,
Denizle buğaz buğaza geçen hayatında!
Ağ yamamak, ağ atmak, ağ toplamak,
Olta yapmak, yem çıkarmak, kayık temizlemek...
Dikenli balıkları hatırlatmak için
Elleri ellerime değdi.

O gece gördüm, onun gözlerinde gördüm;
Gün ne güzel doğarmış meğer açık denizde!
Onun saçları öğretti bana dalgayı;
Çalkalandım durdum rüyalar içinde.

1943

* * *

DENİZİ ÖZLİYENLER İÇİN

Gemiler geçer rüyalarımda,
Allı pullu gemiler, damların üzerinden;
Ben zavallı,
Ben yıllardır denize hasret,
"Bakar bakar ağlarım".

Hatırlarım ilk görüşümü dünyayı,
Bir midye kabuğunun aralığından:
Suların yeşili, göklerin mavisi,
Lâpinaların en hârelisi...
Hâlâ tuzlu akar kanım
İstiridyelerin kestiği yerden.

Neydi o deli gibi gidişimiz,
Bembeyaz köpüklerle, açıklara!
Köpükler ki fena kalpli değil,
Köpükler ki dudaklara benzer;
Köpükler ki insanlarla
Zinaları ayıp değil.

Gemiler geçer rüyalarımda,
Allı pullu gemiler, damların üzerinden;
Ben zavallı,
Ben yıllardır denize hasret.

* * *

DERDİM BAŞKA

Sanma ki derdim güneşten ötürü;
Ne çıkar bahar geldiyse?
Bademler çiçek açtıysa?
Ucunda ölüm yok ya.
Hoş, olsa da korkacak mıyım zaten
Güneşle gelecek ölümden?
Ben ki her nisan bir yaş daha genç,
Her bahar biraz daha âşığım;
Korkar mıyım?
Ah, dostum, derdim başka...

* * *

DOĞURAN DAĞ

Gelmişti dağın doğum günü;
Bağırıyordu ciyak ciyak.
O kadar ki, gürültüsünü
İşitenler: - "Bu dağ muhakkak
Bir şehir doğurur," diyordu.
Oysa ki o, fare doğurdu.
Ne zaman getirsem aklıma
Bu, vakası tamamen saçma,
Manası derin hikâyeyi,
Bir yazar düşünürüm, hani
Hep: - "Harbi terennüm edeceğim, der,
Yüce tanrılarla savaşır o harpte devler."
Bu büyük büyük laflardan ne çikar çok defa?
Hava.

* * *

EDİT ALMERA

İhtimal ki şu anda o,
Brüksel'e yakın
Bir gölün kenarında
Edith Alméra’yı düşünmektedir.

Edith Almera
Kafeşantanlarda muhabbet toplayan
Bir Çigan orkestrasında
Keman çalar

O,
Kendisini alkışlayanlara
Selâm verirken
Tebessüm eder.

Kafeşantanlar güzeldir;
İnsan,
Orada çalışan kemancı kızlara
Âşık olabilir.

* * *

EFKÂRLANIRIM

Mektup alır, efkârlanırım;
Rakı içer, efkârlanırım;
Yola çıkar, efkârlanırım.
Ne olacak bunun sonu, bilmem.
"Kâzım'ım" türküsünü söylerler,
Üsküdar'da;
Efkârlanırım.

* * *

EROL GÜNEY'İN KEDİSİ

Erol Güney'in kedisinin
bahar mevsiminde toplum meseleleri
karşısında takındığı tavrı anlatır
şiirdir.

Bir erkek kediyle bir parça ciğer;
Dünyadan bütün beklediği.
Ne iyi!

Erol Güney'in kedisinin hamileliğini
anlatır şiirdir.

Çıkar mısın bahar günü sokağa,
İşte böyle olursun.
Böyle yattığın yerde
Düşünür düşünür,
Durursun.

* * *

ESKİ KARIM

Nedendir, biliyor musun;
Her gece rüyama girişin,
Her gece şeytana uyuşum,
Bembeyaz çarşafların üstünde;
Nedendir, biliyor musun?
Seni hâlâ seviyorum, eski karım.

Ama ne kadınsın, biliyor musun!

* * *

ESKİLER ALIYORUM

Eskiler alıyorum
Alıp yıldız yapıyorum
Musikî ruhun gıdasıdır
Musikîye bayılıyorum

Şiir yazıyorum
Şiir yazıp eskiler alıyorum
Eskiler verip Musikîler alıyorum

Bir de rakı şişesinde balık olsam

* * *

FENA ÇOCUK

Mektepten kaçıyorsun,
Kuş tutuyorsun,
Deniz kenarına gidip
Fena çocuklarla konuşuyorsun,
Duvarlara fena resimler yapıyorsun;
Bir şey değil,
Beni de baştan çıkaracaksın.
Sen ne fena çocuksun!

* * *

FESTİVAL

Ekmek karnesi tamam ya,
Kömür beyannamesi de verilmiş;
Düşünme artık parasızlığı;
Düşünme yapacağın yapıyı;
El tutar, ömür yeter;
Yarına Allah kerîm;
Dayan hovarda gönlüm!

* * *

GALATA KÖPRÜSÜ

Dikilir Köprü üzerine,
Keyifle seyrederim hepinizi.
Kiminiz kürek çeker, sıya sıya;
Kiminiz midye çıkarır dubalardan;
Kiminiz dümen tutar mavnalarda;
Kiminiz çımacıdır halat başında;
Kiminiz kuştur, uçar, şairâne;
Kiminiz balıktır, pırıl pırıl;
Kiminiz vapur, kiminiz şamandıra;
Kiminiz bulut, havalarda;
Kiminiz çatanadır, kırdığı gibi bacayı,
Şıp diye geçer Köprü'nün altından;
Kiminiz düdüktür, öter;
Kiminiz dumandır, tüter;
Ama hepiniz, hepiniz...
Hepiniz geçim derdinde.
Bir ben miyim keyif ehli, içinizde?
Bakmayın, gün olur, ben de
Bir şiir söylerim belki sizlere dair;
Elime üç beş kuruş geçer;
Karnım doyar benim de.

* * *

GANGSTER

Şiir yazdım bunca senedir,
Ne buldum?
Eşkıyalık edeceğim bundan sonra.

Haberi olsun yol kesenlerin:
İş yok artık kendilerine
Dağ başlarında.

Mademki ekmeklerini alıyorum
Ellerinden,
Buyursunlar onlar da benim yerime.

Münhal var edebiyat âleminde.

* * *

GELİRLİ ŞİİR

İstanbul'dan ayva da gelir, nar gelir,
Döndüm baktım, bir edalı yâr gelir,
Gelir desen dar gelir;
Gün aşırı alacaklılar gelir.
Anam anam,
Dayanamam,
Bu iş bana zor gelir.

* * *

GEMİLERİM

Elifbamın yapraklarında
Gemilerim, yelkenli gemilerim.
Giderler yamyamların memleketlerine
Gemilerim, yan yata yata;
Gemilerim, kurşun kalemiyle çizilmiş;
Gemilerim, kırmızı bayraklı.
Elifbamın yapraklarında
Kız Kulesi,
Gemilerim..

* * *

GEMLİĞE DOĞRU

gemliğe doğru
denizi göreceksin;
sakın şaşırma.

* * *

GİDERAYAK

Handan, hamamdan geçtik,
Gün ışığındaki hissemize razıydık;
Saadetinden geçtik,
Ümidine razıydık;
Hiçbirini bulamadık;
Kendimize hüzünler icadettik,
Avunamadık;
Yoksa biz...
Biz bu dünyadan değil miydik?

* * *

GÖLGEM

Bıktım, usandım sürüklemekten onu,
Senelerdir, ayaklarımın ucunda.
Bu dünyada biraz da yaşayalım,
O tek başına,
Ben tek başıma.

* * *

GÖZLERİM

Gözlerim,
Gözlerim nerde?

Şeytan aldı, götürdü;
Satamadan getirdi.

Gözlerim,
Gözlerim nerde?

* * *

GÜN OLUR

Gün olur, alır başımı giderim,
Denizden yeni çıkmış ağların kokusunda.
Şu ada senin, bu ada benim,
Yelkovan kuşlarının peşi sıra.

Dünyalar vardır, düşünemezsiniz;
Çiçekler gürültüyle açar;
Gürültüyle çıkar duman topraktan.

Hele martılar, hele martılar,
Her bir tüylerinde ayrı telâş!..

Gün olur, başıma kadar mavi;
Gün olur, başıma kadar güneş;
Gün olur, deli gibi...

* * *

GÜZEL HAVALAR

Beni bu güzel havalar mahvetti,
Böyle havada istifa ettim
Evkaftaki memuriyetimden.
Tütüne böyle havada alıştım,
Böyle havada âşık oldum;
Eve ekmek ve tuz götürmeyi
Böyle havalarda unuttum;
Şiir yazma hastalığım
Hep böyle havalarda nüksetti;

Beni bu güzel havalar mahvetti.

* * *

HARBE GİDEN

Harbe giden sarı saçlı çocuk,
Yine böyle güzel dön;
Dudaklarında deniz kokusu,
Kirpiklerinde tuz;
Harbe giden sarı saçlı çocuk!

* * *

HARDALNAME

Ne budala şeymişim meğer,
Senelerden beri anlamamışım
Hardalın cemiyet hayatındaki mevkiini.
"Hardalsız yaşanmaz"
Bunu Abidin de söylüyordu geçende.
Daha büyük hakikatlere
Ermiş olanlara,
Biliyorum, lâzım değil ama hardal

Allah kimseyi hardaldan etmesin.

* * *

HAY-KAY

Yosun kokusu
Ve bir tabak karides,
Sandıkburnu'nda

* * *

HAYAT BÖYLE ZATEN

Bu evin bir köpeği vardı;
Kıvır kıvırdı, adı Çinçon'du, öldü.
Bir de kedisi vardı: Mâviş,
Kayboldu.
Evin kızı gelin oldu,
Küçük Bey sınıfı geçti.
Daha böyle acı, tatlı
Neler oldu bir yıl içinde!
Oldu ya, olanların hepsi böyle..
Hayat böyle zaten!..

* * *

HİCRET

I

Damlara bakan penceresinden
Liman görünürdü
Ve kilise çanları
Durmadan çalardı, bütün gün.
Tren sesi duyulurdu yatağından
Arada bir
Ve geceleri.
Bir de kız sevmeye başlamıştı
Karşı apartımanda.
Böyle olduğu halde
Bu şehri bırakıp
Başka şehre gitti.

II

Şimdi kavak ağaçları görünüyor,
Penceresinden,
Kanal boyunca.
Gündüzleri yağmur yağıyor;
Ay doğuyor geceleri
Ve pazar kuruluyor, karşı meydanda.
Onunsa daima;
Yol mu, para mı, mektup mu;
Bir düşündüğü var.

* * *

HOY LÛ-LÛ

İsterim benim de acaip isimleri
Hiç duyulmamış zenci arkadaşlarım olsun.
Onlarla Madagaskar limanlarından
Çin'e kadar yolculuk yapmak isterim.
İsterim içlerinden bir tanesi
Vapurun güvertesinde yıldızlara karşı
"Hoy Lû-Lû" şarkısını söylesin her gece.

Ve bir gün ansızın bir tanesine
Rastgelmek isterim
Paris'te..

* * *

HÜRRİYETE DOĞRU

Gün doğmadan,
Deniz daha bembeyazken çıkacaksın yola.
Kürekleri tutmanın şehveti avuçlarında,
İçinde bir iş görmenin saadeti,
Gideceksin;
Gideceksin ırıpların çalkantısında.
Balıklar çıkacak yoluna, karşıcı;
Sevineceksin.
Ağları silkeledikçe
Deniz gelecek eline pul pul;
Ruhları sustuğu vakit martıların,
Kayalıklardaki mezarlarında,
Birden,
Bir kıyamettir kopacak ufuklarda.
Deniz kızları mı dersin, kuşlar mı dersin;
Bayramlar seyranlar mı dersin, şenlikler cümbüşler mi?
Gelin alayları, teller, duvaklar, donanmalar mı?
Heeeey!
Ne duruyorsun be, at kendini denize;
Geride bekliyenin varmış, aldırma;
Görmüyor musun, her yanda hürriyet;
Yelken ol, kürek ol, dümen ol, balık ol, su ol;
Git gidebildiğin yere.

* * *

ILLUSİON

Eski bir sevdadan kurtulmuşum;
Artık bütün kadınlar güzel;
Gömleğim yeni,
Yıkanmışım,
Tıraş olmuşum;
Sulh olmuş.
Bahar gelmiş.
Güneş açmış.
Sokağa çıkmışım, insanlar rahat;
Ben de rahatım.

* * *

İÇERDE

İÇERDE

Pencere, en iyisi pencere,
Geçen kuşları görürsün hiç olmazsa;
Dört duvarı göreceğine.

* * *

İÇİNDE

Denizlerimiz var, güneş içinde;
Ağaçlarımız var, yaprak içinde;
Sabah akşam gider gider geliriz,
Denizlerimizle ağaçlarımız arasında,
Yokluk içinde.

* * *

İÇKİYE BENZER BİR ŞEY

İçkiye benzer bir şey var bu havalarda.
Kötü ediyor insanı, kötü...
Hele bir hasretlik oldu mu serde;
Sevdiğin başka yerde,
Sen başka yerde;
Dertli ediyor insanı, dertli.

İçkiye benzer bir şey var bu havalarda,
Sarhoş ediyor insanı, sarhoş.

* * *

İNSANLAR

Ne kadar severim o insanları!
O insanlar ki renkli, silik
Dünyasında çıkartmaların
Tavuklar, tavşanlar ve köpeklerle beraber
Yaşayan insanlara benzer.

II

Her zaman, fakat, bilhassa
Beni sevmediğini
Anladığım zamanlarda
Görmek isterim seni de
Annemin kucağından
Seyrettiğim insanlar gibi,
Küçüklüğümde..

* * *

İNTİHAR

Kimse duymadan ölmeliyim.
Ağzımın kenarında
Bir parça kan bulunmalı.
Beni tanımayanlar
"Mutlak birini seviyordu" demeliler.
Tanıyanlarsa, "Zavallı, demeli,
Çok sefalet çekti."

Halbuki hakiki sebep
Bunlardan hiçbirisi olmamalı.

* * *

İSTANBUL İÇİN

Nisan

İmkânsız şey
Şiir yazmak,
Âşıksan eğer;
Ve yazmamak,
Aylardan nisansa.

Arzular ve Hâtıralar

Arzular başka şey,
Hâtıralar başka.
Güneşi görmeyen şehirde,
Söyle, nasıl yaşanır?

Böcekler

Düşünme,
Arzu et sade!
Bak, böcekler de öyle yapıyor.

Dâvet

Bekliyorum
Öyle bir havada gel ki,
Vazgeçmek mümkün olmasın.

* * *

İSTANBUL TÜRKÜSÜ

İstanbul'da, Boğaziçi'nde,
Bir fakir Orhan Veli'yim;
Veli'nin oğluyum,
Târifsiz kederler içinde.

Urumelihisarı'na oturmuşum;
Oturmuş da bir türkü tutturmuşum:

"İstanbul'un mermer taşları;
Başıma da konuyor, konuyor aman, martı kuşları;
Gözlerimden boşanır hicran yaşları;
Edalım,
Senin yüzünden bu hâlim."

"İstanbul'un orta yeri sinama;
Garipliğim, mahzunluğum duyurmayın anama;
El konuşur, sevişirmiş; bana ne?
Sevdalım,
Boynuna vebâlim."

İstanbul'da, Boğaziçi'ndeyim;
Bir fakir Orhan Veli;
Veli'nin oğlu;
Târifsiz kederler içindeyim.

* * *

İSTANBUL'U DİNLİYORUM

İSTANBUL'U DİNLİYORUM

Orhan Veli Kanık

İstanbul'u dinliyorum, gözlerim kapalı;
Önce hafiften bir rüzgâr esiyor;
Yavaş yavaş sallanıyor
Yapraklar, ağaçlarda;
Uzaklarda, çok uzaklarda
Sucuların hiç durmayan çıngırakları;
İstanbul'u dinliyorum, gözlerim kapalı.

İstanbul'u dinliyorum, gözlerim kapalı;
Kuşlar geçiyor, derken;
Yükseklerden, sürü sürü, çığlık çığlık,
Ağlar çekiliyor dalyanlarda;
Bir kadının suya değiyor ayakları;
İstanbul'u dinliyorum, gözlerim kapalı.

İstanbul'u dinliyorum, gözlerim kapalı;
Serin serin Kapalı Çarşı;
Cıvıl cıvıl Mahmutpaşa;
Güvercin dolu avlular.
Çekiç sesleri geliyor doklardan,
Güzelim bahar rüzgârında ter kokuları;
İstanbul'u dinliyorum, gözlerim kapalı.

İstanbul'u dinliyorum, gözlerim kapalı;
Başımda eski âlemlerin sarhoşluğu,
Loş kayıkhaneleriyle bir yalı;
Dinmiş lodosların uğultusu içinde
İstanbul'u dinliyorum, gözlerim kapalı.

İstanbul'u dinliyorum, gözlerim kapalı;
Bir yosma geçiyor kaldırımdan;
Küfürler, şarkılar, türküler, lâf atmalar.
Bir şey düşüyor elinden yere;
Bir gül olmalı;
İstanbul'u dinliyorum, gözlerim kapalı.

İstanbul'u dinliyorum, gözlerim kapalı;
Bir kuş çırpınıyor eteklerinde;
Alnın sıcak mı değil mi, biliyorum;
Dudakların ıslak mı değil mi, biliyorum;
Beyaz bir ay doğuyor fıstıkların arkasından
Kalbinin vuruşundan anlıyorum;
İstanbul'u dinliyorum.$kitap$, 754) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('orhan-veli', 'tr', 2, $kitap$İş Olsun Diye — Sizin İçin$kitap$, $kitap$İŞ OLSUN DİYE

Bütün güzel kadınlar zannettiler ki
Aşk üstüne yazdığım her şiir
Kendileri için yazılmıştır.
Bense daima üzüntüsünü çektim
Onları iş olsun diye yazdığımı
Bilmenin.

* * *

KAPALI ÇARŞI

Giyilmemiş çamaşırlar nasıl kokar bilirsin,
Sandık odalarında;
Senin de dükkânın öyle kokar işte.
Ablamı tanımazsın,
Hürriyette gelin olacaktı, yaşasaydı;
Bu teller onun telleri,
Bu duvak onun duvağı işte.
Ya bu camlardaki kadınlar?
Bu mavi mavi,
Bu yeşil yeşil fistanlı...
Geceleri de ayakta mı dururlar böyle?
Ya şu pembezar gömlek?
Onun da bir hikâyesi yok mu?
Kapalı Çarşı diyip geçme;
Kapalı Çarşı,
Kapalı kutu.

* * *

KARANFİL

Hakkınız var, güzel değildir ihtimal
Mübalağa sanatı kadar
Varşova'da ölmesi on bin kişinin
Ve benzememesi
Bir motorlu kıtanın bir karanfile,
"Yârin dudağından getirilmiş."

* * *

KARMAKARIŞIK

Bir okla yaralı kalbim,
Boyacının sandığında;
Güvercinim kâğıt helvasında;
Sevgilim kayığın burnunda;
Yarısı balık,
Yarısı insan;

İn miyim?
Cin miyim?
Ben neyim?

* * *

KARŞI

Gerin, bedenim, gerin;
Doğan güne karşı.
Duyur duyurabilirsen,
Elinin, kolunun gücünü,
Ele güne karşı.

Bak! dünya renkler içinde!
Bu güzel dünya içinde
Sevin sevinebilirsen,
İnsanlığın haline karşı.

Durmadan işliyen saatlerde
Dişli dişliye karşı;
Dişlilerin arasında,
Güçsüz güçlüye karşı.
Herkes bir şeye karşı.
Küçük hanım, yatağında, uykuda,
Rüyalarına karşı.

Gerin, bedenim, gerin,
Doğan güne karşı.

* * *

KASİDE

Elinde Bursa çakısı,
Boynunda kırmızı yazma;
Değnek soyarsın akşamlara kadar,
Fulya tarlasında.

Ben sana hayran,
Sen cama tırman.

* * *

KEŞAN

21.8.1942,
Cumhuriyet Hanı'nda;
Ne güzel bir geceydi!
Sabaha karşı yağmur yağdı.

Güneş doğdu, ufuk kana boyandı;
Çorbam geldi, sıcak sıcak;
Kamyon geldi kapımıza dayandı.

Karnım tok,
Sırtım pek;
Ver elini Edirne şehri.

* * *

KIZILCIK

İlk yemişini bu sene verdi,
Kızılcık,
Üç tane;
Bir daha seneye beş tane verir;
Ömür çok,
Bekleriz;
Ne çıkar?

İlâhi kızılcık!

* * *

KİTABE-İ SENG-İ MEZAR

I

Hiçbir şeyden çekmedi dünyada
Nasırdan çektiği kadar;
Hattâ çirkin yaratıldığından bile
O kadar müteessir değildi.
Kundurası vurmadığı zamanlarda
Anmazdı ama Allahın adını,
Günahkâr da sayılmazdı.

Yazık oldu Süleyman Efendi’ye.

II

Mesele falan değildi öyle,
To be or not to be kendisi için;
Bir akşam uyudu;
Uyanmayıverdi.
Aldılar, götürdüler.
Yıkandı, namazı kılındı, gömüldü.
Duyarlarsa öldüğünü alacaklılar
Haklarını helâl ederler elbet.
Alacağına gelince...
Alacağı yoktu zaten rahmetlinin.

III

Tüfeğini deppoya koydular,
Esvabını başkasına verdiler.
Artık ne torbasında ekmek kırıntısı,
Ne matrasında dudaklarının izi;
Öyle bir rûzigâr ki,
Kendi gitti,
İsmi bile kalmadı yadigâr.
Yalnız şu beyit kaldı,
Kahve ocağında, el yazısıyla:
"Ölüm Allahın emri,
Ayrılık olmasaydı."

* * *

KUMRULU ŞİİR

Duyduğum yoktu ne vakittir
Güvercin sesi, kumru sesi, pencerede;
İçime gene
Yolculuk mu düştü, nedir?
Nedir bu yosun kokusu,
Martıların gürültüsü havalarda;
Nedir?

Yolculuk olmalı, yolculuk.

* * *

KUŞ VE BULUT

Kuşçu amca!
Bizim kuşumuz da var,
Ağacımız da;
Sen bize bulut ver sade,
Yüz paralık.

* * *

KUŞLAR YALAN SÖYLER

İnanma ceketim, inanma
Kuşların söylediklerine;
Benim mahremi esrarım sensin.

İnanma, kuşlar bu yalanı
Her bahar söyler.
İnanma ceketim, inanma!

* * *

KUYRUKLU ŞİİR

Uyuşamayız, yollarımız ayrı;
Sen ciğercinin kedisi, ben sokak kedisi;
Senin yiyeceğin, kalaylı kapta;
Benimki aslan ağzında;
Sen aşk rüyası görürsün, ben kemik.

Ama seninki de kolay değil, kardeşim;
Kolay değil hani,
Böyle kuyruk sallamak tanrının günü.

* * *

KÜÇÜK BİR KALP

Asfaltın üzerinden
Bisikletle geçen kızın
Bacaklarının arasında
Bir güvercin çırpınmada
Ve küçük bir kalp..
Küçük bir kalp çarpmadadır.

* * *

LAKIRDILARIM

1914'de doğdum,
15'de konuştum;
Hâlâ konuşuyorum.
Lakırdılarım ne oldu?
Gökyüzüne mi gitti?
Belki de hepsi geri gelecek
Tayyare biçimine girip
1939'da.

Allah varsa eğer
Başka bir şey istemem ondan.
Bununla beraber istemem
Ne Allahın olmasını,
Ne de işimin
Allaha kalmasını.

* * *

MACERA

Küçüktüm, küçücüktüm,
Oltayı attım denize;
Bir üşüşüverdi balıklar,
Denizi gördüm.

Bir uçurtma yaptım, telli duvaklı;
Kuyruğu ebem kuşağı renginde;
Bir salıverdim gökyüzüne;
Gökyüzünü gördüm.

Büyüdüm, işsiz kaldım, aç kaldım;
Para kazanmak gerekti;
Girdim insanların içine,
İnsanları gördüm.

Ne yârdan geçerim, ne serden;
Ne denizlerden, ne gökyüzünden ama...
Bırakmıyor son gördüğüm,
Bırakmıyor geçim derdi.

Oymuş, diyorum, zavallı şairin
Görüp göreceği.

* * *

MAHZUN DURMAK

Sevdiğim insanlara kızabilirdim,
Eğer sevmek bana
Mahzun durmayı
Öğretmeseydi.

* * *

MANGAL

Mangal yanarmış kapılarında akşam vakitleri,
Karanlıkta bir şey görünmezmiş
Ateşten ve dumandan başka.
Kıtlık senelerinde kömürün bolluğu
Huzur ve saadet verirmiş çocuk ruhuna
Şair arkadaşım Oktay Rifat'ın
Ve Münevver Hanım, validesi,
Balık pişirirmiş mangalda ve dumanını
Mukavvadan yelpazesiyle
Genzine doldururmuş arkadaşım.

* * *

MANZARA

Karşı evin arkasından ay doğdu.
Akşam serinliği çıktı.
Tramvay sesleri geliyor
Deniz kokusu geliyor uzaktan.
Manzaradan pek fazla mütehassisim.

* * *

MEYHANE

Mademki sevmiyorum artık
O halde her akşam
Onu düşünerek içtiğim
Meyhanenin önünden
Ne diye geçeyim.

* * *

MİSAFİR

Dün fena sıkıldım akşama kadar;
İki paket cigara bana mısın demedi;
Yazı yazacak oldum, sarmadı;
Keman çaldım ömrümde ilk defa;
Dolaştım,
Tavla oynayanları seyrettim,
Bir şarkıyı başka makamla söyledim;
Sinek tuttum, bir kibrit kutusu;
Allah kahretsin, en sonunda,
Kalktım, buraya geldim.

* * *

MONTÖR SABRİ

Montör Sabri ile
Daima geceleyin,
Daima sokakta
Ve daima sarhoş konuşuyoruz.
O, her seferinde
"Eve geç kaldım" diyor.
Ve her seferinde
Kolunda iki okka ekmek.

* * *

NE KADAR GÜZEL

Çayın rengi ne kadar güzel,
Sabah sabah,
Açık havada!
Hava ne kadar güzel!
Oğlan çocuk ne kadar güzel!
Çay ne kadar güzel!

* * *

NEDEN?

Neden liman diyince
Hatırıma direkler gelir
Ve açık deniz diyince yelken?

Mart diyince kedi,
Hak diyince işçi
Ve neden ihtiyar değirmenci
Allaha inanır düşünmeden?

Ve rüzgârlı havalarda
Yağmur iğri yağar?

* * *

OKTAY'A MEKTUPLAR

I

10.12.37, Ankara, Saat 21

Kış, kıyamet...
Macar Lokantası'nda yazıyorum
İlk mektubumu.
Oktaycığım
Bu gece sana
Bütün sarhoşların selâmı var.

II

12.12.37,Ankara, Saat 14.30

Şu anda dışarda yağmur yağıyor
Ve bulutlar geçiyor aynadan
Ve bugünlerde Melih'le ben
Aynı kızı seviyoruz.

III

6.1.38, Ankara, Saat 10

Bir aydan beri iş arıyorum, meteliksiz..
Ne üstte var, ne başta.
Onu sevmeseydim
Belki de beklemezdim
İnsanlar için öleceğim günü.

* * *

ORHAN VELİ

ORHAN VELİ

Ben Orhan Veli,
«Yazık oldu Süleyman Efendiye»
Mısra meşhurunun mübdei
Duydum ki merak ediyormuşsunuz.
Hususi hayatımı,
Anlatayım:
Evvelâ adamım, yani
Sirk hayvanı filân değilim.
Burnum var, kulağım var,
Pek biçimli olmamakla beraber.
Bir evde otururum,
Bir işte çalışırım.
Ne başımda bulut gezdiririm,
Ne sırtımda mührü nübüvvet.
Ne İngiliz kıralı kadar
Mütevaziim,
Ne de Celâl Bayar'ın
Sabık ahır uşağı gibi aristokrat.
Ispanağı çok severim.
Puf böreğine hele
Biterim.
Malda mülkte gözüm yoktur.
Vallahi yoktur.
Oktay Rifatla Melih Cevdettir
En yakın arkadaşlarım,
Bir de sevgilim vardır pek muteber;
İsmini söyleyemem,
Edebiyat tarihçisi bulsun.
Ehemmiyetsiz şeylerle de uğraşırım
Meşgul olmadığım ehemmiyetsiz
Sadece ibda arasında.
Ne bileyim,
Belki daha bin bir huyum vardır.
Amma ne lüzum var hepsini sıralamaya?
Onlar da bunlara benzer.

* * *

ÖLÜME YAKIN

Akşamüstüne doğru, kış vakti;
Bir hasta odasının penceresinde;
Yalnız bende değil yalnızlık hâli;
Deniz de karanlık, gökyüzü de;
Bir acaip, kuşların hâli.

Bakma fakirmişim, kimsesizmişim;
— Akşamüstüne doğru, kış vakti —
Benim de sevdalar geçti başımdan.
Şöhretmiş, kadınmış, para hırsıymış;
Zamanla anlıyor insan dünyayı.

Ölürüz diye üzülüyoruz?
Ne ettik, ne gördük şu fâni dünyada
Kötülükten gayri?

Ölünce kirlerimizden temizlenir,
Ölünce biz de iyi adam oluruz;
Şöhretmiş, kadınmış, para hırsıymış,
Hepsini unuturuz.

* * *

PAZAR AKŞAMLARI

Şimdi kılıksızım, fakat
Borçlarımı ödedikten sonra
İhtimal bir kat da yeni esvabım olacak
Ve ihtimal sen
Yine beni sevmiyeceksin.
Bununla beraber pazar akşamları
Sizin mahalleden geçerken,
Süslenmiş olarak,
Zannediyor musun ki ben de sana
Şimdiki kadar kıymet vereceğim?

* * *

PIRPIRLI ŞİİR

Uyandım baktım ki bir sabah,
Güneş vurmuş içime;
Kuşlara, yapraklara dönmüşüm,
Pır pır eder durur, bahar rüzgârında.
Kuşlara, yapraklara dönmüşüm;
Cümle âzâm isyanda;
Kuşlara, yapraklara dönmüşüm;
Kuşlara,
Yapraklara.

* * *

PİRELİ ŞİİR

Bu ne acaip bilmece!
Ne gündüz biter, ne gece.
Kime söyleriz derdimizi;
Ne hekim anlar, ne hoca.

Kimi işinde gücünde,
Kiminin donu yok kıçında.
Ağız var, burun var, kulak var;
Ama hepsi başka biçimde.

Kimi peygambere inanır;
Kimi saat köstek donanır;
Kimi kâtip olur, yazı yazar;
Kimi sokaklarda dilenir.

Kimi kılıç takar böğrüne;
Kimi uyar dünya seyrine:
Karı hesabına geceleri,
Gündüzleri baba hayrına.

Bu düzen böyle mi gidecek?
Pireler filleri yutacak;
Yedi nüfuslu haneye
Üç buçuk tayın yetecek?

Karışık bir iş vesselâm.
Deli dolu yazar kalem.
Yazdığı da ne? Bir sürü
İpe sapa gelmez kelâm.

* * *

QUANTİTATİF

Güzel kadınları severim,
İşçi kadınları da severim;
Güzel işçi kadınları
Daha çok severim.

* * *

RAHAT

Şu kavga bir bitse dersin,
Acıkmasam dersin,
Yorulmasam dersin;
Çişim gelmese dersin,
Uykum gelmese dersin;

Ölsem desene!

* * *

RESİMLER

Hiçbiri ona ait değil,
Fakat ne hazin isimleri var
Şu resimlerin:
"Nisan sabahı",
"Yağmurdan sonra"
Ve "Dansöz".
Baktıkça ağlamak geliyor içimden..

* * *

ROBENSON

Haminnemdir en sevgilisi
Çocukluk arkadaşlarımın
Zavallı Robenson’u ıssız adadan
Kurtarmak için çareler düşündüğümüz
Ve birlikte ağladığımız günden beri
Biçare Güliver’in
Devler memleketinde
Çektiklerine.

* * *

RÖNESANS

Yarın rıhtıma gitmeli,
Rönesans çıkacak vapurdan.
Bakalım, nasıl şey Rönesans?
Kılığı, kıyafeti nasıl?
Şık mı, sünepe mi?
Siyasî mi, bastonu var mı elinde?
Yoksa kâküllü, bıyıklı;
Hokkabaza mı benziyor?
Ambardan mı çıkacak, kamaradan mı?
Yoksa ateşçi filân mı,
Çalışarak mı geliyor gemide?

* * *

RUBAİ

Ömrün o büyük sırrını gör bir bak da
Bir tek kökü kalmış ağacın toprakta
Dünya ne kadar tatlı ki binlerce kişi
Kolsuz ve bacaksız yaşayıp durmakta.

* * *

RÜYA

Annemi ölmüş gördüm rüyamda.
Ağlayarak uyanışım
Hatırlattı bana, bir bayram sabahı
Gökyüzüne kaçırdığım balonuma bakıp
Ağlayışımı.

* * *

SABAH

Elimi çok dallı bir ağaç gibi
Tutarım gökyüzüne
Ve seyrederim bulutları
Bir deve gürültüler içinde koşar, koşar, koşarken
Güneş doğmadan evvel varmak için
Ufka..

* * *

SABAHA KADAR

Şu şairler sevgililerden beter;
Nedir bu adamlardan çektiğim?
Olur mu böyle, bütün bir geceyi
Bir mısraın mahremiyetinde geçirmek?

Dinle bakalım, işitebilir misin
Türküsünü damların, bacaların
Yahut da karıncaların buğday taşıdıklarını
Yuvalarına?

Beklemesem olmaz mı güneşin doğmasını
Kullanılmış kafiyeleri yollamak için,
Kapıma gelecek çöpçülerle,
Deniz kenarına?

Şeytan diyor ki: "Aç pencereyi;
Bağır, bağır, bağır; sabaha kadar."

* * *

SAKA KUŞU

Güzel kız, sen küçüklüğümde
Bahçemizdeki erik ağacının
En yüksek dalına kurduğum
Öksenin üstünde dolaşan
Saka kuşu kadar
Sevimli değilsin.

* * *

SAKAL

Hanginiz bilir, benim kadar,
Karpuzdan fener yapmasını;
Sedefli hançerle, üstüne,
"Gülcemal" resmi çizmesini;
Beyit düzmesini;
Mektup yazmasını;
Yatmasını,
Kalkmasını;
Bunca yılın Halime'sini
Hanginiz bilir, benim kadar,
Memnun etmesini?

Değirmende ağartmadık biz bu sakalı!

* * *

SERE SERPE

Uzanıp yatıvermiş, sere serpe;
Entarisi sıyrılmış, hafiften;
Kolunu kaldırmış, koltuğu görünüyor;
Bir eliyle de göğsünü tutmuş.
İçinde kötülüğü yok, biliyorum;
Yok, benim de yok ama...
Olmaz ki!
Böyle de yatılmaz ki!

* * *

SEVDAYA MI TUTULDUM?

Benim de mi düşüncelerim olacaktı,
Ben de mi böyle uykusuz kalacaktım,
Sessiz, sedasız mı olacaktım böyle?
Çok sevdiğim salatayı bile
Aramaz mı olacaktım?

Ben böyle mi olacaktım?

* * *

SEYAHAT

Söğüt ağacı güzeldir.
Fakat trenimiz
Son istasyona vardığı zaman,
Ben, dere olmayı
Söğüt olmaya tercih ederim.

* * *

SEYAHAT ÜSTÜNE ŞİİRLER

I

Seyahat edildiği zamanlarda
Yıldızlar konuşur.
Söyledikleri şeyler
Ekseriya
Hüzünlüdür.

II

Sarhoş olunduğu akşamlar
Islıkla çalınan şarkı
Neşelidir.
Halbuki aynı şarkı
Bir treninin penceresinde
Neşeli değil.

* * *

SİCİLYALI BALIKÇI

Yüz sene sonra bugünkü dünyadan
Bir tek insan kalmadığı gün
Sicilya sahillerinde yaşayan balıkçı
Bir yaz sabahı ağlarını atarken denize
Her zamankinden daha geniş gökyüzüne bakıp
Benden bir mısra mırıldanacak şarkı halinde.
Bu dünyadan Mehmet Ali isminde bir şairin
Gelip geçtiğini bilmeksizin…

Bu güzel düşüncenin
Olmayacağından eminim
Fakat nedense bu iş
Benim pek tuhafıma gidiyor.

* * *

SİZİN İÇİN

Sizin için, insan kardeşlerim,
Her şey sizin için;
Gece de sizin için, gündüz de;
Gündüz gün ışığı, gece ay ışığı;
Ay ışığında yapraklar;
Yapraklarda merak;
Yapraklarda akıl;
Gün ışığında binbir yeşil;
Sarılar da sizin için, pembeler de;
Tenin avuca değişi,
Sıcaklığı,
Yumuşaklığı;
Yatıştaki rahatlık;
Merhabalar sizin için;
Sizin için limanda sallanan direkler;
Günlerin isimleri,
Ayların isimleri,
Kayıkların boyaları sizin için;
Sizin için postacının ayağı,
Testicinin eli;
Alınlardan akan ter,
Cephelerde harcanan kurşun;
Sizin için mezarlar, mezar taşları,
Hapishaneler, kelepçeler, idam cezaları;
Sizin için;
Her şey sizin için.$kitap$, 777) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('orhan-veli', 'tr', 3, $kitap$Sokakta Giderken — Zilli Şiir$kitap$, $kitap$SOKAKTA GİDERKEN

Sokakta giderken,
Kendi kendime
Gülümsediğimin
Farkına vardığım zaman
Beni deli zannedeceklerini düşünüp
Gülümsüyorum.

* * *

SOL ELİM

Sarhoş oldum da
Seni hatırladım yine;
Sol elim,
Acemi elim,
Zavallı elim!

* * *

SÖZ

Aynada başka güzelsin,
Yatakta başka;
Aldırma söz olur diye;
Tak takıştır,
Sür sürüştür;
İnadına gel,
Piyasa vakti,
Mahallebiciye.

Söz olurmuş,
Olsun;
Dostum değil misin?

* * *

SUCUNUN TÜRKÜSÜ

SUCUNUN TÜRKÜSÜ

Bu parça Orhan Veli'nin ALTINDAĞ

adlı uzun bir şiirinden alınmıştır.

Su taşırım, eşeğim önümde;
Deh, eşeğim, deh!
Bin kişinin canına can katar günde;
Deh, eşeğim, deh!

İki teneke bir yanına,
İki teneke öbür yanına;
Salına salına;
Can katar günde bin kişinin canına;
Deh, eşeğim, deh!

Şu dünyada varım yoğum:
Karım, eşeğim, oğlum.
Deh, eşeğim deh!
Hepinize uzun ömürler versin Tanrım.
Siz ölürseniz ben ne yaparım?
Deh, eşeğim, deh!

O su taşır, bana yağ bal,
Karıma süt olur.
Çamurlu su, içene âfiyet olur.
Günde yüz hane, bin nüfus
— Deh, eşeğim, deh! —
Hayat bulur,
Sıhhat bulur,
Bereket bulur.

* * *

ŞAHESERİM

Âşık olduğum zamanlarda
Şiir yazmak âdetim değildi.
Halbuki asıl şaheserimi
Onu en çok sevdiğimi
Anladığım zaman yazdım.

Onun için bu şiiri
İlk önce ona okuyacağım.

* * *

ŞANOLU ŞİİR

Kadehlerin biri gelir, biri gider;
Mezeler çeşit çeşit;
Bir sevdiğim şanoda şarkı söyler;
Biri yanıbaşımda;
İçer içer, ötekini kıskanır.
Kıskanma, güzelim, kıskanma;
Senin yerin başka,
Onun yeri başka.

* * *

ŞEHİR HARİCİNDE

Çatlamak üzere olan tomurcuklar
Güzel günler vâdetmededir.
Ve bir kadın, şehir haricinde;
Otların üstünde,
Güneşin altında,
Yüzükoyun uzanmış;
Göğsünde ve karnında
Baharı hissetmededir.

* * *

ŞOFÖRÜN KARISI

Şoförün karısı, kıyma bana;
El etme öyle pencereden,
Soyunup dökünüp;
Senin, eniştende gözün var;
Benimse gençliğim var;
Mapuslarda çürüyemem;
Başımı belâya sokma benim;
Kıyma bana.

* * *

TAHATTUR

Alnımdaki bıçak yarası
Senin yüzünden;
Tabakam senin yadigârın.
"İki elin kanda olsa gel" diyor
Telgrafın.
Nasıl unuturum seni ben,
Vesikalı yârim?

* * *

TENEZZÜH (ŞİİR)

Böyle gece yarısından sonra
Ne diye ışık yanar bu dağ evinde?
Ne yaparlar acaba içerdekiler?
Konuşurlar mı, tombala mı oynarlar?
Belki o, belki bu..

Konuşurlarsa ne konuşurlar?
Muharebeden mi, vergilerden mi?
Belki de hiçbir şey yapmazlar;
Çocuklar uyumuştur,
Efendi gazete okur;
Ayali dikiş dikmektedir.
Onu da yapmazlar belki de.
Kim bilir,
Belki de yazılmaz
Ne yaptıkları.

* * *

TEREYAĞI

Hitler amca!
Bir gün de bize buyur.
Kâkülünle bıyıklarını
Anneme göstereyim.
Karşılık olarak ben de sana
Mutfaktaki dolaptan aşırıp
Tereyağı veririm.
Askerlerine yedirirsin.

* * *

TREN SESİ

Garîbim;
Ne bir güzel var avutacak gönlümü,
Bu şehirde,
Ne de bir tanıdık çehre;
Bir tren sesi duymaya göreyim,
İki gözüm,
İki çeşme.

* * *

ÜSTÜNE

Kuşlar geçer bulutun üstünden,
Yağmur yağar bulutun üstüne.

Kuşlar geçer trenin üstünden,
Yağmur yağar trenin üstüne.

Kuşlar geçer gecenin üstünden,
Yağmur yağar gecenin üstüne.

Ve ay gelir, kuşlar nereye giderse..
Güneş doğar yağmurun üstüne.

* * *

VATAN İÇİN

Neler yapmadık şu vatan için!
Kimimiz öldük;
Kimimiz nutuk söyledik.

* * *

VEDA

Yolum asfalt,
Yolum toprak,
Yolum meydan,
Yolum gökyüzü
Ve ben neler düşünüyorum!

Aşkı, yağmuru,
Tramvay sesini,
Otelciyi..
Ve bir mısra mırıldanıyorum
Sıcak bir yemek lezzetinde.
*
Postacı, jandarma ve işsiz
Hâlâ gidip geliyorlar.
Yalnız Niyazi oturuyor,
Rahmetli Süleyman Efendinin oğlu,
Kahvede.
Ajans dinliyor, düşünüyor:
"Harp olur mu,
Kıtlık olur mu?" diye.

Yahut o da biliyor,
Yakında muharebeye gideceğini.

* * *

YALNIZLIK ŞİİRİ

| sonraki= | başlık= Yalnızlık Şiiri | bölüm= | yazar= Orhan Veli Kanık | notlar= }}

Bilmezler yalnız yaşamıyanlar,
Nasıl korku verir sessizlik insana;
İnsan nasıl konuşur kendisiyle,
Nasıl koşar aynalara,
Bir cana hasret,
Bilmezler.

* * *

YAŞIYOR MUSUN

Takmaya çalışırken kuyruğunu
Birlikte yaptığımız şeytan uçurtmasının
Görürdüm çırpınırdı ufacık kalbin.
Hatırımdan bile geçmezdi
Sana duyduklarımı söylemek.

Acaba hâlâ yaşıyor musun?

* * *

YATAĞIM

Ben ki her akşam yatağımda
Onu düşünüyorum,
Onu sevdiğim müddetçe
Yatağımı da seveceğim.

* * *

YAZISIZ MEKTUP

Derler ki: - "Düğün var falanca yerde.
Kazanlar dolusu pilavla zerde!
Galiba şimdi de yemek zamanı..."
Görmeyin Hoca'daki heyecanı.
Bir anda zihni allak bullak olur.
Ne yapsa da gitse düğün evine?
Düşünür taşınır, çareyi bulur.
Çabucacık bir zarf alır eline;
Alı al moru mor, kapıya damlar.
Açıp ne istediğini sorarlar.
- "Bir mektubu var da ev sahibinin;
Onu getirmiştim..." - "Eh! Buyrun, girin."
Sırtında samur bir kürk, görünür ev sahibi.
Hoca zarfı eline tutuşturduğu gibi
Geçer kurulur sofranın başına;
Çala kaşık dalar düğün aşına.
Adam bakar bakar zarfın üstüne;
Sonra Hoca'ya der ki: -- "Yahu, bu ne?
Üzeri yazılı değil bu zarfın."
Hoca içine gömülüp hoşafın:
- "Aceleye geldi, der, af buyurun;
İçi de yazılı değildir onun."

* * *

YOKUŞ

Öteki dünyada akşam vakitleri
Fabrikamızın paydos saatinde
Bizi evlerimize götürecek olan yol
Böyle yokuş değilse eğer
Ölüm hiç de fena bir şey değil.

* * *

YOL TÜRKÜLERİ

"Hereke'den çıktım yola,
Selâm verdim sağa sola,
Haydi, benim bu dünyaya garip gelmiş şairim,
Yolun açık ola!"

İzmit sokakları yaprak içindeydi;
Başımda, unutamadığım şehrin havası;
Dilimde hep oraların şarkıları;
Ellerim ceplerimde,
Bir aşağı, bir yukarı.
Sonbahar;
İzmit sokakları yaprak içindeydi.

"İzmit'in köprüsü betondur beton,
Nasıl kadrin bilmez yanında yatan,
Sensin gece gündüz gözümde tüten.
Yüreğim yanıktır, ciğerim delik,
Of of, kemirir bağrımı of, ince hastalık."

Arifiye!
Şoför durdu, Enistütü Mektebi, dedi.
Süleyman Edip bey müdürün adı.
Bir yol da burada duralım;
Ellerinde nasır, yüzlerinde nur,
Yarına ümitle yürüyenlere
Bir selâm uçuralım.

"Ada yolu kestane
Aman dökülür tane tane."

Ada demek, Adapazarı demek;
Kadehler şişe olur Çark'ın başında;
Zaten efkârlısın,
Ayağını denk al, şekerim.

"Hükümat önünden geçtim,
Oturdum bir kahve içtim,
Hendek'te bir güzel gördüm,
Yavuklumdan vazgeçtim;
Hendeğin yolları taştan,
Sen çıkardın beni baştan."

Sabahları erken kalkılıyor yolculukta;
Doğan güneşe karşı,
Dertler biraz daha unutulmuş,
Gurbete biraz daha alışılmış,
Yapılacak işler düşünülüyor.

"Düzce yolu düz gider,
Aman bir edalı kız gider."

Düzce'deyim Yeşil Yurt otelinde.
Otelin önü çarşı,
Salepçiler salep satar otele karşı.

Yine dertli geçirdim geceyi,
Şarkılar, türkülerle:

"Evlerinin yüzü aşı boyası,
İnsaf bilmez yüreğine acı değesi,
Duyduğumdan beterini duyası."

Alışamıyacak mıyım,
Unutamıyacak mıyım?
Güneşten sonra yattım,
Güneşten önce kalktım;
Pencereden dışarıya şöyle bir baktım:
Ufuk, yeşil yeşil, ağarıyordu.
Sevgilim, dedim,
Dördüncü uykudadır şimdi;
Galata Köprüsü açılmak üzeredir;
Kül rengi sulara
Kirli bir gün ışığı dökülecektir.
Çatanalar, mavnalar, kayıklar,
Limanda sıra bekliyen gemilerin arasında
İnsanlar hayat mücadelesinde;
Adamlar, kadınlar, çocuklar;
Ellerinde yemek çıkınları,
Rejiye giden işçi kızlar.

"Benden selâm olsun Bolu Beyi'ne,
Çıkıp şu dağlara yaslanmalıdır;
Ok gıcırtısından, kalkan sesinden,
Dağlar seda verip seslenmelidir."

Hey, hey!
Hey dağlar, hey dağlar, Bolu'nun dağları, hey!
Savulun geliyorum, hey Bolu beyleri!
Böyle olur yüksek yerin rüzgârı;
Böylesine söyletir insanı.
Yokuş çıkar, döne döne;
Yokuştan bir Döne çıkar;
İsa Balı'nın ardından
Hanoğlu Kocabey çıkar;
Ayvaz çıkar, Hoylu çıkar;
Bir yardan Köroğlu çıkar:

"Hemen Mevlâ ile sana dayandım,
Arkam sensin, kalem sensin, dağlar hey!"

Kır At'a nal mı dayanır?
Dağlar uykudan uyanır,
Yer gök kızıla boyanır.
Bu dağlardan geçmedinse,
Bu sulardan içmedinse,
Yaşadım deme be, ahbap.
El dayanmaz, diş dayanmaz pınar başlarında
Kavaklar yatar, boylu boyunca.
Ovaya kereste indiren arabalardan
Ses gelir, inceden ince:

"Arabalar yük indirir ovaya,
Arabacı değnek vurur düveye,
Başın döner, bakamazsın havaya."

Arabacı nasıl kıyar düvesine?
Varı yoğu bir çift öküzü,
Gelinlik bir kızı,
Üç tane kuzu;
Her şey ateş pahasına.

Korozman yaptık yolda posta ile,
Canım posta, gülüm posta,
Selâm götür eşe dosta.

Şehirliden vilâyete ilâm verilmiş,
Belediye meydanına radyo kurulmuş;
Verdiğimiz haberlerin özeti...
Falan filân;
Bir teneke benzin aldık karaborsadan,
"Dayan!" dedik.

Gerede'nin yolu,
Reşadiye gölü.
Bir göl ki...
İnsanın şair olup şiir söyliyeceği geliyor.

"Akşam oldu yine bastı kareler."

Oturdum sırtın üstüne.
Geçmiş günleri düşündüm.
Askerdim, Adilhan köyündeydim;
Böyle bir akşamdı yine;
İçimde yine İstanbul hasreti,
Dalmış düşünmüştüm;

"Bu dağlar Koru dağları değil,
Bu köy Adilhan köyü değil;
Ne şu değirmen Ferhat ağanın,
Ne de bu türkü hazin;
Ne açım, ne susuz,
Ne de gurbet elde yalnız.
Hele güneş bir çekilsin, m
Gideceğim bir ahçı dükkânına
Bu akşam da orada içeceğim;
Hele şu Haliç vapuru
İskeleye yanaşsın,
Yolcular çıksın hele;
En güzel saati şimdi Eyüp'ün."

Haydi yavrum, yolcu yolunda gerek.

Nihayet göründü Ibrıcık köyü.
— Selâmün aleyküm kahveci dayı!
— Aleyküm selâm, evlât,
Bir hastamız var, makine bekliyor.
Bir hastaları varmış, makine bekliyor .
Gübre kokuyor kahvenin peykeleri.
— Herkesin derdi başka;
— Memleket, hemşeri?
— Sinop.

"Uy neyimiş neyimiş, aman aman,
Kaderim böyle imiş,
Yâr üstüne yâr sevmek, aman aman,
Ateşten gömleğimiş."

"Gerede'ye vardık, günlerden Pazar
Kaldırımlarında yosmalar gezer;
Bilmem, bu gurbetlik ne kadar uzar.
Yüreğim yanıktır, ciğerim delik,
Of of, kemirir bağrımı of, ince hastalık."

Zonguldak yolundayız.
Dağların tepesinden,
Birdenbire denizi göreceğiz.
Denizi gökle bir göreceğiz,
Şimal rüzgârları gelecek uzaktan.
O yolcu, biz yolcu,
Şimal rüzgâriyle öpüşeceğiz.
Güneşli bir günde,
Masmavi göreceğiz Karadeniz'i.
Balkaya'dan Kapuz'a kadar,
Karış karış biliriz biz bu şehri;
E.K.İ.'nin çiçekli bahçeleri
Rıhtıma kömür taşıyan vagonlariyle;
Paydos saatlerinde yollara dökülen
Soluk benizli insanlariyle.

.................................................

"Siyah akar Zonguldağın deresi;
Yüz karası değil, kömür karası;
Böyle kazanılır ekmek parası."

Gemiler vardı limanda gemiler
Her biri yeni bir ufka gider.

* * *

YOLCULUK

Ne var ki yolculukta
Her sefer ağlatır beni,
Ben ki yalnızım bu dünyada?

Bir sabah kızıllığında
Yola çıkarım Uzunköprü'den.
Yaylının atları şıngır mıngır,
Arabacım on dört yaşında,
Dizi dizime değer bir tazenin,
Çarşaflı, ama hafifmeşrep;
Gönlüm şen olmalı değil mi?
Nerdee!...

Söyleyin, ne var bu yolculukta?

II

Yolculuk niyetinde değilim.
Fakat böyle bir iş yapmaya kalksam
Doğru İstanbula gelirim.
Beni bebek tramvayında görünce
Ne yaparsın acep?.

Mamafih söylediğim gibi
Yolculuk niyetinde değilim.

* * *

ZİLLİ ŞİİR

Biz memurlar,
Saat dokuzda, saat on ikide, saat beşte,
Biz bizeyizdir caddelerde.
Böyle yazmış yazımızı Ulu Tanrı;
Ya paydos zilini bekleriz,
Ya aybaşını.$kitap$, 622) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- nasreddin-hoca (7 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('nasreddin-hoca', $kitap$Halk anlatısı$kitap$, array['oyku', 'klasik']::text[], '#B4622A', '#FFF4E6', null, $kitap${"tr": "Göle maya çalan, eşeğine ters binen, kazanı doğuran Nasreddin Hoca'nın güldüren ve düşündüren 150'den fazla fıkrası.", "en": "More than 150 tales of Nasreddin Hodja, who rides his donkey backwards and argues that a cooking pot can give birth: funny, and wise.", "uz": "Eshagini teskari minadigan, qozon tugʻdi deydigan Nasriddin Afandining kuldiradigan va oʻylantiradigan 150 dan ortiq latifasi."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('nasreddin-hoca', 'tr', $kitap$Nasreddin Hoca Fıkraları$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'nasreddin-hoca' and lang = 'tr' and idx >= 7;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nasreddin-hoca', 'tr', 0, $kitap$Acemi Bülbül — Beni Baş Aşağı Gömün$kitap$, $kitap$ACEMİ BÜLBÜL

Nasreddin Hoca bir gün komşusunun bahçesine girer.

Bahçedeki armutları görünce dayanamaz.

Bir tane yer,dayanamaz bir daha,bir daha derken armut ağacına çıkıverir.

Başlar yemeye.

Tam bu sırada bahçenin sahibi çıkagelir.

Hoca şaşkınlıkla başlar bülbül gibi ötmeye.

Bahçenin sahibi şaşkın şaşkın Hocanın olduğu ağacın yanına varıp,

— Ne yapıyorsun burada, diye bağırır.

Hoca sakince cevap verir.

— Ben bülbülüm yuvam da burada, der.

Tekrar cırlak sesiyle ötmeye başlar.

Bahçe sahibi öfkeyle

— Bülbül böylemi öter be adam, diye bağırınca,

Hoca

— Ben acemi bülbülüm. Acemi bülbül ancak böyle öter.

* * *

ADAM OLMAK

Hocaya bir gün:

– Adam olmanın yolu nedir, diye sormuşlar.

Hoca şu cevabı vermiş:

– Bilenler söylerken, bilmeyenler can kulağıyla dinlemeli; bilmeyenler söylerken, susturmanın çaresine bakmalı.

* * *

AĞAÇTAN ÖTE BİR YOL

Mahallenin çocukları Nasreddin Hoca'ya muzip bir şaka yapmak istemişler. Plânlarını kurmuşlar. "Hocayı ağaca çıkaralım. Ayakkabılarını alıp uzaklaşarak biraz şaka yapalım, hem güler eğleniriz" diye düşünmüşler. Hocanın yoldan geçeceği saatlerde, uçurtmalarını büyükçe bir ağaca taktırmışlar. Hocayı beklemeye başlamışlar. Hoca oradan geçerken de hemen etrafını sarmışlar:

- "Hocam uçurtmamız ağaca takıldı. Biz çıkıp kurtaramadık. Bize yardımcı olur musunuz?" demişler.
- "Hay hay" demiş Hoca. Ayakkabılarını çıkarıp sırt çantasına yerleştirmeye başlamış.

Çocuklar :

- "Hoca efendi onları niye yanına alıyorsun? Ağaçta pabuçları ne yapacaksın?" demişler.
- "Belli olmaz ki evlâtlarım" demiş Hoca; "Bu iyiliğime karşı Rabbim, belki bana ağaçtan öte bir yol ikram eder."

* * *

AKILLI ÇOCUK

Nasreddin mektepte okurken hocasına her türlü soruyu sorarmış. Hocası bazı soruların cevabını bilmediği için Nasreddin'e kızmış:

– Sen kendi bilgini kendinde sakla! Yoksa bazen gençliğinde akıllı olanlar büyüdükten sonra deli olurlar, demiş.

Nasreddin de:

–Demek ki, siz gençliğinizde çok akıllıydınız.

* * *

AKLI

Nasreddin Hoca'ya bir gün:

– Karın aklını kaybetti, demişler. Hoca düşünmeye başlamış.

– Ne düşünüyorsun hocam, diye sormuşlar.

– Bizim karının aklı zaten yoktu ki, kaybetsin. Acaba başka bir şey mi kaybetti diye düşünüyorum!

* * *

AKLI YOKTU Kİ

Dimişler Nâsırüddin Hâceye âh
Düşüben oğlun ussı gitdi nâgâh

Dimiş ussı yoğ idi bu ne tan iş
Nesi gitdi ola idün ki teftiş

Çoğ oğlancuklar olur karı zîrek
Görüp işütdigin anlar tizirek

Cevabında sözine kâdir olur
Ulalub ilm okısa mâhir olur

Bir oğlancuk işüdün bir harife
Cevap ile ne hoş geçmiş lâtife

* * *

AL ELİMİ

Bir gün Nasreddin Hoca, dostları ile birlikte kıra pikniğe gitmiş.

Bir dere kenarında gezerlerken, içlerinden biri derin olan dereye yuvarlanıvermiş. Yüzme de bilmediğinden sulara dalıp dalıp çıkmaya ve boğulma alametleri göstermeye başlamış. Arkadaşları ellerini uzatarak onu kurtarmak istemişler.

– Ver elini! Ver elini! diye seslenmişler.

Ama deredeki kişi oralı bile olmamış. Neredeyse boğulup gidecekmiş. Birden Nasreddin Hoca devreye girmiş. Hemen kolunu sıvamış. Derenin kenarına varıp elini uzatmış.

– Al elimi! diye seslenmiş. Boğulmak üzere olan adam, bu söz üzerine hemen Hocanın eline sarılmış. Hoca da arkadaşlarının yardımıyla onu rahatça çekerek sudan çıkarmış.

Herkes bu işe şaşıp kalmış. Nihayet içlerinden biri dayanamayıp:

– Hoca, bu adam niçin hiçbirimizin elini tutmadı da, senin elini tuttu, diye sormuş. Nasreddin Hoca gülerek şu cevabı vermiş:

– Siz onu benim kadar tanımadığınız için nasıl sesleneceğinizi bilemediniz. O, cimrinin tekidir. Hayatında hiçbir şey vermeye alışmamıştır. Kendisine: “Ver elini!” diye seslendiğiniz vakit, aldırış etmemesi o yüzdendir. Buna karşılık ne bulursa almaya can atar. Ben onun bu huyunu iyi bildiğim için: “Al elimi!” dedim. Gördüğünüz gibi hemen yapışıverdi.

* * *

ALLAH TAKSİMİ Mİ KUL TAKSİMİ Mİ

Çocuklar, mahallede birbirlerine girmişler. Kavga döğüş, kıyamet. Ele geçirdikleri bir kucak cevizi bir türlü doğru dürüst bölüştüremiyorlarmış. Kavganın kızıştığı bir sırada Hoca da oradan geçiyormuş. Çocuklar koşarak ona başvurmuşlar:

– Hoca Efendi, ne olur, şunları bize güzelce bölüştürüver. Çocuklar bir kenara çekilmişler. Hoca geçmiş cevizlerin başına:

– Çocuklar demiş, Allah taksimi mi istersiniz, yoksa kul taksimi mi?

Çocukların hepsi birden:

– Allah taksimi, Allah taksimi! diye bağırmışlar.

Bunun üzerine Hoca bir avuç ceviz alıp bir çocuğa vermiş. Arkasından iki cevizi bir başkasına, birkaç avucu ötekine, beş altı taneyi berikine. Bazı çocuklara da hiç vermemiş. Çocuklar Hoca'ya itiraza başlamışlar.

– Bu nasıl taksim Hoca Efendi, haksızlık ettin, demişler.

Hoca da:

– Çocuklar, demiş, siz benden Allah taksimi istemediniz mi? Allah taksimi böyledir. O, dilediğine az, dilediğine çok verir, hiç vermediği de olur, herkes kısmetine boyun eğer!

* * *

ALLAH VERSİN

Nasreddin Hoca damda çalışırken aşağıdan geçen bir dilenci Hoca'ya seslenmiş:

—Hoca, aşağıya gel, bir şey söyleyeceğim.

Hoca aşağıya inmiş.

—Ne var?

Dilenci:

— Allah rızası için bir sadaka.

Hoca:

— Gel benle.

Hoca dilenciyi almış yukarı çıkarmış, yukarda: — Allah versin! demiş.

* * *

ALLAH'IN HİKMETİ

Hoca merhum, yazın sıcağında eşeğine binmiş bir köye gidiyormuş. Yolda büyük bir ceviz ağacının altında merkebinden inip hayvanı bir ağaca bağlamış. Kendisi de ağacın diğer bir cihetine koyu bir gölgeye çekilmiş. Kavuğunu başından çıkarıp göğsünü bağrını açarak hem serinliyor, hem de terini kurutuyormuş. O esnada tarladaki koca koca helvacı kabaklarına bakmış, bir aralık başını kaldırıp ceviz tanelerini de görmüş. Kendi kendine:

— Ya Rabbi! Şu incecik otta kocaman kuzu gibi kabaklar halk etmişsin. Şu dalları gökyüzüne çıkmış, çadırı bir evlek yeri kaplamış olan, bedenini iki kişi kucaklamadan aciz bulunan ceviz ağacında, ceviz taneleri de kabak otundan bitmesi münasip olurdu.

Derken meğer o esnada bir karga da bir cevizi oyup içini yemeğe uğraşıyormuş. Ceviz kabuğundan fırlayıp süratle inerken nasılsa tam Hoca'nın alnına rast gelir. Hoca'nın gözünden dehşetli bir şimşek sıçrar. Bir kere "Vay!" deyip iki eliyle kafasını tutar. Hemen kavuğunu bulup sıkı fıkı başına geçirir. Kalbini şiddetli bir Allah korkusu kaplayıp:

— Tövbe ya Rabbi! Bir daha senin işine karışmam. Her ne yaratmışsan hepsinde bir hikmet var. Allah saklasın! Şimdi ağaçta ceviz yerine kabak bulunmuş olsaydı, bizim tüysüz yalın kat kafa tuzlan buz olurdu. Demiştir.

* * *

ANAHTAR

Hoca bir gün anahtarını kaybetmiş. Bahçede döne döne anahtarını arıyormuş. Hanımı sormuş:

– Hocam, anahtarı nerede düşürdün?

– Be kadın, demiş Hoca, Nerede düşürdüğümü bilsem, hiç arar mıyım?

* * *

ARAPÇA ÖĞRETİYOR

Hoca bir gün bir komşusunun Arapça öğrenmek istediğini duyar. Hoca derse başlar ve komşusu da şöyle bir soru sorar:

– Hocam, Arapçada soğuk çorba ne demek?

O anda cevabı aklına gelmeyince:

– Haa, evet! Onu öğrenmen gerekmez. Sen hiçbir zaman soğuk çorba içmezsin. Bunun dışında da Araplar çorbalarını soğuk içmezler! diye cevap verir.

* * *

ATINCA UZARMIŞ

Nasreddin Hoca, bir gün çarşıda gezerken, adi görünüşlü bir kılıcın yüz akçeye satılmakta olduğunu görmüş. Şaşkınlık içinde:

– Yahu! Bu, alelade bir kılıç, demiş. Bunun yenisini on akçeye almak mümkün iken, neden yüz akçe istiyorsunuz?

Kılıcı dolaştıran kişi:

– Bu adi bir kılıç gibi görünüyor, ama öyle değildir. İleri doğru savruldu mu, kendiliğinden iki arşın uzar, demiş.

Hoca merhum, bunu öğrenince, hemen evine koşmuş. Maşayı kaptığı gibi çarşıya gelmiş. Başlamış iki yüz akçeye satmak için dolaştırmaya.

Görenler, kendisine takılmışlar:

– Sen delirdin mi Hoca? Bir akçe etmez maşaya kim iki yüz akçe verir ki, demişler. Hoca hemen karşılık vermiş:

– Az önce burada atıldığı zaman iki arşın uzayan bir kılıç için yüz akçe istenmiyor muydu? Bizim karı bana kızıp da attı mı, bu maşa da on arşından fazla uzar.

* * *

BABA SÖZÜ DİNLEYECEĞİ TUTMUŞ

Nasreddin Hoca'nın bir oğlu varmış. Ne denirse tam tersini yaparmış. Bir gün Nasreddin Hoca ile oğlu Akşehir'e gidip oradan iki çuval tuz almışlar. Eşeğe yükleyip köylerine dönmek için yola koyulmuşlar. Köylerinin yakınındaki dereye geldiklerinde, Nasreddin Hoca, derenin en sığ yerinden karşı tarafa geçmiş. Oğlu da eşeği sudan geçirmeye çalışıyormuş. Ama eşeğin sırtındaki çuvallardan biri, neredeyse suya değmek üzereymiş. Hoca, oğlunun ters huyunu bildiği için seslenmiş:

– Sevgili oğlum. Çuvallardan biri suya değecek. Biraz daha asıl da, iyice suya gömülsün.

Ne var ki çocuğun o gün uysallığı üzerindeymiş. Tutup, babasının dediğini yapmış. Neticede iki çuval birden suyun içine düşmüş. Nasreddin Hoca:

– Ne yapıyorsun şaşkın oğlum! diye bağırmış, ama bu arada tuzlar da suda eriyip gitmiş.

Nasreddin Hoca'nın oğlu, babasının kızgınlığı karşısında şöyle söyleniyormuş:

– Kırk yılda bir baba sözü dinleyelim dedik, gene de yaranamadık.

* * *

BALIK BAŞI

Hoca yolculuk sırasında mola verip bir hana girer, bu sırada hana bir başka yolcu daha girer ve ikisi birden hancıdan yiyecek bir şeyler isterler. Fakat hancı yiyecek olarak sadece bir balık olduğunu söyler ve bunu paylaşmalarını önerir. Bunun üzerine Hoca:

– Ben balığın sadece başını yiyeceğim, der. Hancı bunun nedenini sorar.

Hoca da:

– Balık başı zekâyı arttırır, balık başı yiyen insan akıllı olur, der. Bunun üzerine diğer yolcu hemen atılır ve Hocaya:

– Balık başını niye sen yiyeceksin, ben yemek istiyorum, der. Hoca da itiraz etmez ve balığın koca gövdesini Hoca yer ve bir güzel karnını doyurur, diğer yolcu ise sadece balığın başını yer ve sonra Hocaya seslenir:

– Sen koca gövdeyi yedin karnını doyurdun ben sadece kafayı yedim aç kaldım, der. Hoca da bunun üzerine:

– Bak nasıl da hemen akıllandın, der.

* * *

BELKİ DE BİLİYORDUR

Nasreddin Hoca, boş vakitlerinde oğlu ile konuşmaktan çok zevk alırdı. Ona sorular sorar, aldığı cevaplardan pek memnun kalırdı. Oğlunun gözlerinde, sanki kendi zekâsının pırıltılarını görürdü.

Bir gün yine evde baba oğul konuşurlarken, oğlan:

– Baba, ben senin doğduğunu bilirim! diye bir söz söyledi.

Karısı bu sözü düyunca, hemen oğlunu azarlamaya başladı. Bu sözün çok saçma olduğunu, hiçbir çocuğun babasının doğduğunu bilemeyeceğini söyledi.

Hoca ise, oğlunu bozmamak için hemen söze atıldı:

– Bu sözlerinle çocuğu ne diye incitip duruyorsun? Görüyorsun ki çocuk akıllıca. Belki de biliyordur, deyiverdi.

* * *

BEN DE SENİN GİBİ DÜŞÜNÜYORUM

Nasreddin Hoca günlerden bir gün bahçeye giderek orada ne bulduysa karpuz, kavun, havuç, şalgam koparıp çuvala doldurmuş. Tam iş başındayken bahçıvan ona doğru gelmiş:

– Burada ne arıyorsun, demiş.

Hoca şöyle cevap vermiş:

– Geceki korkunç fırtına beni buraya attı.

– Öyle mi? Ya bunları kim kopardı?

– Nasıl fırtına beni oradan buraya kadar fırlattıysa kendisine tutunduğum şeyler de elimde kaldı. Bahçıvan:

– Peki bunları çuvalına kim doldurdu?

Hoca hayret ederek şöyle der:

– Ben de sizin düşündüğünüz şeyi düşünüyorum

* * *

BEN SAĞ İKEN

Civar köylüleri Hoca'yı yığılıvermiş görünce başına üşüşerek,

— Biçare adam ölmüştür, diyerek hemen köyden bir tabut getirip Hoca'yı koyarlar.

Şehre götürürken yolda çamurlu sarp bir bataklığa tesadüf ederler. Yol çatallanıp birkaç geçit görünse de hangisinin daha iyi olduğunu kestiremeyerek:

— Acaba şuradan mı gitsek yoksa buradan mı? diye müşavereye koyulmalarıyla Hoca tabuttan başını kaldırarak:

— Ben sağ iken şuradan geçerdim, demiştir.

* * *

BEN UYUYORUM

Bir gün Nasreddin Hoca şehre gelip, bir arkadaşıyla birlikte handa kalmış.

Gece yarısı arkadaşı sormuş:

- Hocam, uyudunuz mu?

- Buyurun bir şey mi var?

- Biraz borç para isteyecektim.

Nasreddin Hoca derhal horlamaya başlayıp, ben uyuyorum, demiş.

* * *

BEN YAPACAĞIMI BİLİRİM

Nasreddin Hoca, bıkıp usanmış artık Timur’un yaptıklarından. Bir gün, her şeyi göze alarak huzuruna çıkmış. Timur’a:

– Bana bak, demiş. Akşehir’den gidecek misin, yoksa gitmeyecek misin?

Timur, Nasreddin Hoca’nın bu sorusuna önce şaşırmış. Sonra sinirli bir biçimde:

– Gitmeyeceğim. Ne olacak, diye sormuş. Nasreddin Hoca:

– Eğer sen Akşehir’den gitmezsen, ben yapacağımı bilirim, demiş.

Timur’un bu tehditkâr söz karşısında sinirleri iyice bozulmuş.

– Ne yaparsın ki be adam, diye bağırmış.

Nasreddin Hoca ne yapacağını şu sözlerle açıklamış:

– Eğer sen buradan gitmezsen, kasabalıyı alıp ben buradan gideceğim.

* * *

BENİ BAŞ AŞAĞI GÖMÜN

Nasreddin Hoca bir gün dostları ile bir mecliste konuşurken:

– Vasiyetim olsun, dedi. Öldüğüm zaman beni baş aşağı gömün!

Onun bu isteği, herkes tarafından garip karşılandı, içlerinden biri:

– Bunu neden istiyorsun Hoca, diye sordu.

Nasreddin Hoca'nın cevabı hazırdı:

– Yarın kıyamet koptuğu zaman, dünya altüst olacak, değil mi? Ben işte o zaman dosdoğru kalkarım.$kitap$, 749) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nasreddin-hoca', 'tr', 1, $kitap$Bildiği — Çömlek$kitap$, $kitap$BİLDİĞİ

Nasreddin Hoca bir gün eşeğini bulamaz ve basar yaygarayı:

–Eğer eşeği hemen bulmazsam ben bilirim yapacağımı! diye. Bir kaç saatte eşek bulunur ve Hocaya birisi sorar:

– Hocam bulunmasaydık ne yapacaktın? Hoca biraz tebessümle:

– Ne olacak gidip yenisini alacaktım.

* * *

BİLENLER BİLMEYENLERE ANLATSIN

Hoca Nasreddin Efendi Akşehir'de bir gün vaaz için kürsüye çıkıp:

— Ey mü'minler! Ben size ne söyleyeceğim bilir misiniz? Demiş.

Cemaatin "Bilmeyiz" demeleriyle Hoca:

— Siz bilmeyince ben size ne söyleyeyim, deyip kürsüden iner, bırakır gider.

Yine bir gün kürsüye çıkıp evvelki sualini tekrar edince bu sefer de cemaat "Biliriz" derler. Hoca:

— Madem ki biliyorsunuz, o surette benim söylemekliğime ne lüzum kalır? Der, yine çekilir gider.

Cemaat hayrette kalarak:

— Efendi bir daha kürsüye çıkarsa kimimiz bilir, diğer kimimiz bilmeyiz diyelim, diye karar verirler.

Hoca yine bir gün kürsüye çıkıp ahaliye evvelki sualini tekrar ederek "Kimimiz biliriz, kimimiz bilmeyiz" cevabını alınca, ciddiyetine hiç halel getirmeyerek:

— Ne kadar âlâ, öyle ise bileniniz bilmeyeninize anlatsın, demiş

* * *

BİNDİĞİ DALI KESMEK

Hoca, bir ağaca çıkıp dalı kesmeye başlar. Aşağıdan biri bu hali görüp:

— Hoca ne yapıyorsun? Şimdi düşeceksin, der.

Hoca buna hiç ehemmiyet vermezse de akabinde dal çatır çutur kırılır, Hoca da paldır küldür düşer. Hoca yarasına beresine bakmayarak hemen fırlayıp o adamı bulur:

— Ay oğul anlaşıldı, sen erbab-ı mükaşefeden bir adamsın. Madem ki benim düşeceğimi bildin, öleceğimi de bilirsin. İlla benim öleceğim zamanı haber ver, diye yakasına sarılır, bırakmaz.

Herif yakasını kurtarıp yoluna devam etmek için:

— Eşeğine odunu yükletip yukarı giderken eşek bir zırlayınca canının yarısı gider, ikincisinde hepsi çıkar.

Yolunda amiyane bir cevap verir, yoluna gider. Hoca'ya zaten havanın sıcaklığından ve fevkalâde yorgunluktan bir halsizlik gelmiş olmakla o esnada eşeğin birinci zırlamasında kendisinde ölüm alametleri hissedip ikincisinde büsbütün sinirleri boşanarak:

— Eyvah! Ben öldüm, der, kendisini bırakıverir.

* * *

BİR PUL EKSİK VERİNİZ

Hoca bir gün ırmak kenarında yürürken on kör gelir. Kendilerini adam başı bir pula ırmaktan karşıya geçirmesi için Hoca ile pazarlık ederler. Hoca bunları geçirirken, birini ırmak suyu alır götürür. Körler feryada başlar. Bunu gören Hoca, "Niçin feryat edersiniz, bir pul eksik veriniz" demiş.

* * *

BİRAZ DA KATRAN İLAVE ET

Bir köylünün keçisi uyuz olur. Kendisine katran sürmesini tavsiye ederler, ama köylü, keçiyi alıp Hoca'ya getirir.

– Hoca, senin nefesin uyuz illetine birebirmiş. Şu keçiye bir nefes et, der. Hoca, ona şu tavsiyeyi yapar:

– Nefes ederim amma, hastalığın bir an evvel hayvandan kaybolmasını istersen, benim nefesime sen de biraz katran ilave et!

* * *

BİRİ BENDEN YANADIR

Nasreddin Hoca’nın ehli bir gece daralıp döşeğinde yatarken ensesini Hoca’ya döner. Hoca ehline dönerek:

–Ne tarafa dönsen deliğin biri benden yanadır, der.

* * *

BİZ YAŞITIZ

Sen mi, yoksa senin kardeşin mi büyük, diye Hoca'ya sormuşlar.

–Annem geçen sene, “Kardeşin senden bir yaş büyük,” demişti. Bir sene geçti, artık ikimiz yaşıtız, diye yanıt vermiş Hoca.

* * *

BİZİM ÇOCUKLAR

Nasreddin Hoca'nın karısı ölür. Ölen karısından beş çocuğu olan Hoca, beş çocuğu olan bir dul kadınla evlenir. Hoca'nın yeni eşinden de iki çocuğu olur. Bir gün karısı feryadı basar:

– Hoca Hoca yetiş! Senin çocuklarla benim çocuklar bir olmuş, bizim çocukları dövüyorlar.

* * *

BOŞ MEKTUP

Hoca komşusunun düğün evinde yemek yenilmekte olduğunu tahmin ettiği bir zamanda bir kağıdı dürüp büküp bir tarafına koyarak kapıyı çaldı.

— Ne istersin? Dediklerinde:

— Hane sahibine mektup getirdim, demekle uşak Hoca'yı içeri aldı.

Hoca hemen selam verip çöktü. Yemeği atıştırmağa başladı. Hane sahibi:

— Bunun üzeri yazılı değildir, deyince Hoca:

— Efendim! Kusra bakmayınız. Aceleye geldiğinden onun içi de yazılı değildir, demiştir

* * *

BOŞ MİDEYLE UYKU

Hoca bir gün misafirliğe gitmiş. Ev sahipleri de yemek yemişler. Hoca‟yı da yemek yedi sanmışlar ve yemek getirmemişler. O da sıkılmış, bir şey söyleyememiş. Konuşulmuş, görüşülmüş, şerbetler içilmiş, Hoca‟yı öbür odaya götürüp yatağını göstermişler.

– Allah rahatlık versin, deyip gitmişler. Hoca, aç karnına bir türlü uyuyamamış. Sağa dönmüş, sola dönmüş, ama yine de uyuyamamış. Kalkıp ev sahiplerinin odasına gitmiş, kapıyı çalmış.

– Hayrola, Hocam ne var, demişler. Hoca demiş ki:

– Efendim, yumuşak bir yatak yapmışsınız, rahatım kaçtı, uyuyamadım. Bilirsiniz, biz fukaralıktan yetişmiş adamlarız. Siz bana bir kül pidesi verin de yarısını yatak, yarısını yorgan yapayım, mışıl mışıl uyuyayım.

* * *

BOZUKLUK ÇÖMLEKTE

Nasreddin Hoca merhumun Konya'da bir işi çıkmış. Oradaki kadıdan bir ilâm alması gerekiyormuş. Gitmiş, derdini dökmüş. Kadı oralı bile olmadan bu işin çıkmayacağını, kendisine istediği ilâmı veremeyeceğini söylemiş. Ne kadar ısrar etmişse de kararından dönmemiş. Hoca mahkemeden küskün küskün çıkınca, bir ahbabına rastlamış. Adamcağız Hoca'nın bu halini görünce:

— Hayrola Hoca, nedir bu halin? diye sormuş. Hoca da zaten dert dökecek birini arıyormuş.

Hemen başından geçenleri anlatarak sözlerini şöyle tamamlamış:

— Bunca masraf ederek, kalktık Konya'ya kadar geldik. Kadı ise haklı olduğum halde ilâmı vermedi. Nasıl dertlenmem?

Ahbabı hangi kadıya başvurmuş olduğunu öğrenince:

— Sen de tam adamına düşmüşsün, demiş. O kadı, Konya'da rüşvet almakla meşhurdur. Rüşvet almadan kimseye ilâm filân vermez. Balı da çok sever. Sen çarşıdan bir çömlek bal alarak ona götür. Hemen ilâmı alırsın!

Nasreddin Hoca bunu öğrenince, rüşvetçi kadıya bir oyun oynamaya karar vermiş. Önce bir çömlek satın alarak bunu sarı balçıkla doldurmuş. Üzerine de bir parmak kalınlığında süzme bal koymuş. Yeniden aynı kadıya başvurmuş. Kadı içi bal dolu büyük çömleği görünce, hemen Nasreddin Hoca'ya istediği ilâmı mühürleyip vermiş. Nasreddin Hoca dışarı çıkar çıkmaz da hemen çömleğe kaşığını daldırmış. Daldırmasıyla beraber de altının sarı balçık dolu olduğunu görmüş ve nasıl bir oyuna geldiğini anlayınca, adamını Hoca'nın arkasından göndermiş:

— Demin buraya gelen Hoca'yı önle! Ona verdiğim ilâmda bir bozukluk var. Buraya gelsin de düzgününü vereyim, demiş.

Tabiî maksadı ilâmı alıp yırtmak, yenisini de vermemek. Adam koşmuş ve oradan henüz fazla uzaklaşmamış bulunan Nasreddin Hoca'ya yetişerek:

— Hey Hoca Efendi, demiş. Kadı Efendi Hazretlerinin sana vermiş olduğu ilâmda bir bozukluk varmış. Şunu bana ver. Benimle beraber gel de sana düzgününü versin, demiş.

Tabiî Hoca meseleyi anlamış:

— Bozukluk ilâmda değil, bal çömleğindedir, diyerek yoluna devam etmiş.

* * *

BÖYLE OLMALI

Hoca kıyı boyunca uzun bir yolculuk yapmaktadır. Fakat gel gör ki, bu sıcak havada suyu da bitince susuzluktan dudakları bile kurumuş. Ne kadar kendini sıksa da susuzluğa dayanamaz ve biraz olsun susuzluğumu dindirir diye deniz suyundan içmeye karar verir. Ama nerede! Susuzluğunu dindirmesi bir yana Hoca tuzlu suyu içince içi bir kat daha yanar. Yola bir miktar devam edince bir tatlı su birikintisine rast gelir ve kana kana içer. Sonra da kavuğunu çıkararak içine su doldurur ve kendinden emin adımlarla denizin kıyısına gelir ve kavuğundakini denize doğru savurarak:

– Bırak kabarmayı, dalgalanıp köpürmeyi su dediğin böyle olur, der.

* * *

BU GİDİŞLE HİÇ

Hoca merhum rüzgarlı havada deve üstünde kavut yermiş. Fakat ağzına attıkça yel alır götürür, hiç boğazına gitmek kısmet olmazmış. Arkadaşlarından biri:

— Hoca Efendi nedir o yediğin? deyince Hoca merhum:

— Bu gidişle hiç, demiştir.

* * *

BU MÜMKÜN DEĞİL

Hoca, bir ara, zeytin satmaya heveslenmiş. Bir küfe zeytin alarak pazarda satmaya başlamış. Kadının biri zeytin küfesine yaklaşıp fiyatını sormuş ve zeytini pahalı bulmuş. Hoca:

– Hele bir tane ye de tadına bak, demiş. Kadın:

– Baksam ve beğensem bile peşin para ile alacak değilim. deyince, Hoca:

– Canım sen yabancı mısın? Rahmetli kocanla dostluğumuz vardı. Ne olacak, sonra verirsin parasını! Lakin şu zeytinden bir tane tat da gör, demiş. Kadın ise nazlanmakta devam etmiş:

– İmkânsız, bugün oruçluyum. Üç yıl önce Ramazanda hastalanmıştım da bir hafta oruç tutamamıştım. Bugünlerde o borcumu ödüyorum. Bu söz üzerine Hoca, başını sallamış:

– Haydi, güle güle git! Ben vazgeçtim bu alışverişten. Zira Allah'a olan borcunu üç yıl sonra ödeyen bir kimse, kulun zeytin borcunu kim bilir ne zaman verir!

* * *

BU NASIL ÜLKE?

Nasreddin Hoca, bir kış günü köye gitmek için yola çıkar. Her taraf buz tutmuştur. Birden çevresini köpekler sarar. Taş almak için eğilir. Ama hangi taşa el atsıysa bir türlü yerinden kıpırdatamaz. Köpeklere bakarak elini açar:

– Ey Allah'ım bu nasıl ülke? Taşları bağlayıp köpekleri salmışlar.

* * *

BU ZAVALLI DEVE Mİ Kİ?

Hoca akşam üzeri hanesine giderken mahallesinin çocuklarından biri gelip:

— Hoca Efendi şu çocuk benim kulağımı ısırdı, diye şikayet eylediği sırada o çocuk da:

— Hayır! Ben ısırmadım, kendi ısırdı, deyince Hoca:

—Sus haşarı! Bu zavallı deve mi ki kendi kulağını ısırabilsin, demiştir.

* * *

BULDUNUZ YA SAHİBİ ÖLMÜŞ EŞEĞİ

Hoca bir kış günü ormanda odun keserken eli ayağı üşüyünce:

– Ben öldüm, deyip bir kenara uzanmış. Biraz sonra kurtlar gelip ileride ağaca bağlı eşeğini yemeye başlamışlar. Bu hale bakmış ve:

– Yiyin bakalım, yiyin! Buldunuz ya sahibi ölmüş eşeği, demiş.

* * *

BULMAK ZEVKİ

Hoca yine bir gün merkebini kaybetmiş, çarşıda bağıra bağıra:

– Benim merkebimi kim bulursa, yularıyla, semeriyle müjde olarak ona vereceğim, diyerek herkese bildirmiş.

Birisi:

– Hoca, merkebi semeriyle, yularıyla bulana tekrar verdikten sonra, ha kaybetmişsin, ha kaybetmemişsin bir şey fark eder mi? Bundan sen ne kazanmış olacaksın, diye sormuş!

Hoca gülerek:

– İyi; ama bulmak zevkini o kadar önemsiz mi zannediyorsun!

* * *

BUZLU HOŞAF

Yazın sıcak günlerinden biriymiş. Nasreddin Hoca'yı bir ziyafete davet etmişler. Sofraya gelen lezzetli yemekler yenilmiş. Sıra buzlu hoşafa gelmiş. Ev sahibi, önüne konan kepçe gibi büyük bir kaşıkla hoşafı içmeye başlamış. Hoşaftan her alışta:

– Oh! Aman, yandım, öldüm, diyormuş. Hoca ise elindeki küçük kaşıkla hoşaftan bir tad alamıyormuş. Sağa bakmış; sola bakmış; olmamış. Nihayet dayanamayarak ev sahibine:

– Aman efendi, demiş. Elinizdeki kepçeyi bana lütfediniz de bir kere de ben yanıp öleyim!

* * *

CENNET FIKRASI

Bir gün Padişah, Nasreddin hocaya sormuş;

— Ben öldüğümde cennete mi gideceğim, cehenneme mi?

Hoca, Padişahdan korkmadan;

— Tabii ki cehenneme gideceksiniz.

Öfkeden padişahın sakalı kabarır. Nasreddin hoca;

— Cennete gideceğinizi söylemek isterdim ama cellatlarınızın öldürdüğü insanlar yüzünden cennete sığamazsınız. O yüzden mecbur cehenneme gideceksiniz.

* * *

CEZA

Nasreddin Hoca kadı iken yanına bir kız gelmiş ve delikanlının birinin onu zorla öptüğünü söyleyerek şikâyet etmiş.

Hoca ona:

–Bence bunu, aynı şekilde cezalandırmak gerekir. Sen de zorla onu öp! diye ceza vermiş.

* * *

CÜBBENİN İÇİNDE BEN DE VARDIM

Bir gün Hoca’nın evinde bir gürültü kopmuş. Hoca hiddet içinde evden çıkınca, onu gören komşusu:

– Hayrola Hoca Efendi, demiş. Sizin evde bu sabah epeyce gürültü vardı.

Nasreddin Hoca içini çekerek cevap vermiş:

– Evlilik hali. Hanımla biraz atıştık da.

– Kavganızı duyduk. Ama arkasından çıkan gürültü neydi?

– Bizim hanım bana kızdı. Cübbeme bir tekme attı. Cübbem de paldır küldür merdivenlerden aşağıya yuvarlandı. Duyduğunuz, herhalde onun gürültüsüdür.

– Aman Hoca Efendi. Hiç cübbe merdivenden düşerken bu kadar gürültü çıkarır mı?

Nasreddin Hoca anlayışsızlığın bu kadarına artık dayanamamış:

– Sen de amma uzun ettin be komşu, demiş. Yuvarlanırken cübbenin içinde ben de vardım işte.

* * *

ÇOK GEZSEYDİ BİZİM EVE DE UĞRARDI

Bir gün Nasreddin Hoca'nın evine, komşu kadınlardan birisi gelerek:

– Hocam, demiş, senin karın çok geziyor.

Nasreddin Hoca:

– Yanlışın var, demiş.

Kadın iddiasında diretmiş:

– Ben, senin karının çok gezdiğini, kendi gözlerimle görüyorum, demiş.

Nasreddin Hoca da fikrinde diretmiş:

– Ben de, yanlış olduğunu söylüyorum. Eğer senin dediğin gibi, bizim hanım çok gezseydi, arada sırada bizim eve de uğrardı

* * *

ÇÖMLEK

Günün birinde Hoca’nın Kadı’ya işi düşmüş. Hoca Kadı’nın yaptığı her iş için bir hediye istediğini duyunca “Ne vermeliyim acaba?” diye düşünmeye başlamış. Hoca çömleğini yanına alarak nehrin kenarına gitmiş. Çömleği çamurla doldurmuş ve üstüne de bal koymuş. Kadı, Hoca’nın elinde çömleği görür görmez, işi gücü bırakır ve çömleği alıp belgeyi Hoca’nın lehine onaylar. Nasreddin Hoca gittikten sonra Kadı bir parmak alınca anlamış ki çömleğin altı koyu balçıkla dolu. Hemen Hoca’ya bir adam yollamış. Gelen adam:

– Hocam, Kadı Efendi seni çağırıyor. Belgenin bir yerinde bozukluk varmış, onu düzeltecekmiş.

Hoca, bu sözü duyunca demiş ki:

– Bozukluk belgede değil, bal çömleğinde.$kitap$, 768) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nasreddin-hoca', 'tr', 2, $kitap$Çömlek Hesabı — Hazır Cevap$kitap$, $kitap$ÇÖMLEK HESABI

Bir Ramazan-ı Şerif geldiğinde Hoca merhum kendi kendine:

— Ne için halka uyup da oruç tutacağım? Bir çömlek tedarik ederim. Günde çömleğe birer tane taş bırakırım. Taş otuzu bulunca bayramımı ederim.

Diyerek peyda eylediği çömleğe günde birer taş atmağa başlar. Kızı görüp bir avuç taş da o doldurur. Bir gün Hoca'ya: "Bugün ayın kaçıdır?", derler. Hoca:

— Biraz sabredin de bakayım, haber vereyim, deyip eve gelir, çömleği boşaltır, saymağa başlar.

Bakar ki taş tam yüz yirmi adet olmuş. Kendi kendine:

— Eğer ben bunun doğrusunu söylersem, sersemliğime hükmederler, deyip halkın yanına gelince: "Bugün ayın tam kırk beşidir", der.

— Hoca Efendi bu nasıl iş? Bir ay topu topu otuz gündür, demeleriyle Hoca cevaben der ki:

— Siz ne söylüyorsunuz, eğer çömlek hesabına bakacak olursanız, bu gün ayın yüz yirmisidir.

* * *

DAVETİYE

Nasreddin Hoca'nın komşusu evlenirken Hoca'dan davetiye dağıtmasını istemiş. Hoca şehirde kendini beğenmiş olarak ün kazanan bir zenginin davetiyesini vermeye gitmiş. Hoca'yı gören zengin sinirinden :

– Davetiyeleri dağıtmaya iyi bir insan bulamamışlar mı, demiş.

Nasreddin Hoca:

– İyi insanlar da vardı, ama onlar iyi insanların davetiyelerini vermeye gitti, diye cevap vermiş.

* * *

DÖRT AYAKLI KADI

Birgün şehrin kadısı Nasreddin hoca ile alay edebilmek için:

–Efendi duyduğuma göre siz her şeyi çift görüyormuşsunuz. Doğru mu?

Nasreddin Hoca cevap vermiş:

–Doğru efendim, şimdi de sizi dört ayaklı görüyorum.

* * *

DÖRTTEN DÖRDÜ ÇIKARIRKEN

Hoca mektepte okurken öğretmeni Hoca'ya:

–Dörtten dördü çıkarırsan ne olur, diye sormuş.

Hoca biraz düşünmüş.

Öğretmen:

–Bak, bunu şöyle çözelim: Senin cebinde dört metelik var diyelim. Onlar cebinden düşmüş. Sonra cebinde ne kalır?

–Delik! diyerek Hoca cevap vermiş.

* * *

DÖVE DÖVE HELVA YEDİRİRLER

Bir gün Hoca Konya'ya varıp bir helvacı dükkanına girer. Hemen bismillah deyip helva yemeğe başlar. Helvacı, "Bre adam ne yaparsın?" diye Hocayı dövmeye başlayınca Hoca, "Ne güzel belde imiş, bu Konyalı helvayı döve döve yedirir" demiş.

* * *

DÜŞMESEM DE ZATEN İNECEKTİM

Nasreddin Hoca bir gün eşeğini koştururken düşer. Onu düşerken gören çocuklar:

– A... Nasreddin Hoca eşekten düştü. Nasreddin Hoca eşekten düştü, diye alaya alırlar.

Nasreddin Hoca, hiçbir şey olmamış gibi:

– Önemi yok, çocuklar, der. Düşmesem de zaten inecektim.

* * *

ELİN AĞZI TORBA DEĞİL Kİ BÜZESİN

Nasreddin Hoca oğlunu okulundan alırken eşekle gelmiş. Oğluyla eşeğin üzerinde evin yolunu tutmuşlar. Aradan zaman geçmiş. Bir grup insan önlerine çıkmış. İçlerinden biri;

-"Hoca ayıp değil mi, eşek o kadar yükü nasıl taşısın?"

Hoca da oğlunu eşekten indirip yoluna devam etmiş. Aradan zaman geçmiş bir insan;

- "Ayıp hoca ayıp. Küçücük çocuk yürütülür mü?"

Hoca çocuğu eşeğe oturtmuş. Kendi yoluna devam etmiş. Aradan yine zaman geçmiş birisi;

- "Bu zamane çocukları böyle işte, ihtiyar babaları yürür kendileri eşeğe biner."

Bu söz çocuğun ağrına gider ve eşekten iner, ikisi de yayan giderler. Oradan gevezenin birisi:

- "Enayilere bakın eşek önde gidiyor bunlar yayan."

Bunun üzerine Nasreddin Hoca:

- "Görüyorsun ya oğlum, elin ağzı torba değil ki büzesin."

* * *

EN TEHLİKELİ YARATIK

Bir gün dostları Hoca'ya:

– Dünyada en tehlikeli ve korkunç hayvan hangisidir, diye sormuşlar.

Hoca tereddütsüz:

– İnsandır, demiş.

Dostları bu cevaba hayret etmişler ve itiraz ederek:

– Bu, nasıl olur, demişler.

Hoca şu açıklamayı yapmış:

– Köpek ekmeğini yediği adama hıyanet etmez. Yılan kendisine dokunmayanı sokmaz. Kurt, insanın bulunduğu yerlerden uzakta yaşar. Halbuki insan, hiç de böyle değildir. O kendisine iyilik edene bile fenalık yapar. Siz, hiç dünyada, kendi cinsine insanlar kadar kötülük eden bir varlık gördünüz ve duydunuz mu?

* * *

ESKİ AYLAR

Bir gün Hoca kıra gezmeğe çıkmış. Bir çobanla karşılaşmış. Çoban Hoca’ya şu soruyu sormuş:

– Ay, küçücük doğar, büyür, tekerlek olur, on beşinden sonra gene küçülüp hilal şeklini alır; acaba eskiyi ne yaparlar?

Hoca gülmüş:

– İlahi çoban, bu kadarcık şeyi bilemedin mi, demiş. Eski ayı uzatırlar, şimşek yaparlar. Görmez misin, gök gürleyince kılıç gibi nasıl uzayıp parlar

* * *

EŞEĞE NEDEN TERS BİNMİŞ?

Bir gün Hoca, eşeğine binerek , arkasına takılan bir kısım insanlarla birlikte, camiden eve dönerken birdenbire durur, hayvandan iner ve yüzü insanlara dönük olarak eşeğe ters biner, yani semere ters oturur. Bunu görenler yaptığı hareketin nedenini sorarlar.

Hoca şöyle der:

— Düşündüm taşındım, eşeğime böyle binmeye karar verdim çünkü saygısızlığı hiç sevmem. Siz önüme düşseniz, arkanızı bana dönmüş olacaksınız; usulsüzlük saygısızlık olur. Ben önde gitsem, size arkamı çevirmiş olacağım ki bu da doğru değildir. Böyle ters bindiğim zaman ise hem ben önünüzden giderim, siz de ardımdan gelmiş olursunuz; hem de karşı karşıya bulunuruz!

* * *

ETRAFLICA İLGİ

Nasreddin Hoca, kendi köyünde hâkim olarak çalışırken, adamın biri gayet heyecanlı bir şekilde ona doğru koşmuş ve hakkını istemiş:

– Saldırıya uğradım ve soyuldum! diye bağırıyormuş. Hemen bu köyün önünde.

Buradan biri olmalı. Suçluyu bulmanızı istiyorum. Benim pelerinimi, kılıcımı ve hatta çizmemi de çaldı!

– Gördüğüm kadarıyla atletini çalmamış?

– Hayır, onu çalmadı.

Hoca:

–O halde o bizim köyden değil. Burada her şeyle etraflıca ilgilenilir. Sen suçluyu aramızda haksız yere arıyorsun.

* * *

EV YANMIŞ AMA TAHTAKURUSUNDAN DA KURTULMUŞ

Bir gün, Hoca'nın evi yanıyormuş. Karısı ve komşuları telaş içinde evden taşıyabildikleri eşyayı kurtarmaya çalışırlarken Hoca yanan evin karşısına geçip keyifli keyifli gülüyormuş. Onun bu tasasız halini şaşkınlık içinde seyredenler, dayanamayıp sormuşlar:

– Yahu Hocam, sen deli misin? Evin yanarken neden böyle gülüp seyrine bakıyorsun? Hoca'nın cevabı hazırmış:

– A dostlar, ben sevinmeyeyim de kimler sevinsin. Allah'a binlerce şükür ki, artık tahtakurusundan kurtuluyorum.

* * *

EVİN ÇATISINDA TARTIŞMA

Bir yaz gecesi Nasreddin ile hanımı çatıda yatarlarken tartışmaya başlamışlar. Tartışmanın sonu dövüşmeye varmış ve Nasreddin birden aşağıya düşüp kendini kaybetmiş. Bunu gören komşuları gelip Nasreddin'i zorlukla kendine getirmişler ve ona nasıl düştüğünü sormuşlar.

Nasreddin:

–Benim nasıl düştüğümü öğrenmek isteyen damın üstünde hanımı ile tartışsın, diyerek cevap vermiş

* * *

EVLİLİK HAZIRLIĞI

Hoca habire döşeme tahtalarını söküp tavana, tavan tahtalarını da söküp döşemeye çakıyormuş. Bunu gören komşular merakla olayın nedenini sormuşlar.

– Yakında evleneceğim, demiş Hoca. İnsan evlenince evin altı üstüne gelir derler ya, ben de bari şu tamirle iki masrafı bir edeyim dedim!

* * *

FİNCANCI KATIRLARI

Hoca bir gece mezarlıktan geçerken aniden ayağı kayar ve eski bir mezarın içine düşer. O anda aklına geceyi orada bir ölü gibi geçirerek yazıcı melekleri görme fikri gelir. Hemen yatar ve beklemeye başlar. Bir süre sonra mezarlığa yaklaşmakta olan fincancı kervanından yükselen katırların çan sesleri, katırcıların konuşmaları, homurtular derken iyice yaklaşan seslerden korkan Hoca kıyamet vakti geldi sanarak dışarıda ne olduğunu görmek için mezardan dışarı çıkınca, bir anda yarı çıplak Hoca'yı gören katırlar ürker. Hortlak görmüş gibi her biri bir tarafa kaçışan katırlar bütün yükleri yerlere yuvarlar, fincanları zayi ederler. Bunun üzerine sinirlenen fincancılar koşup Hoca'yı yakalarlar:

– Be adam gecenin bir vakti ne yapıyorsun burada? derler. Hoca korkudan kekeleyerek:

– Be be ben öbür dünyadan geldim. Bir bakayım burada işler nasıl gidiyor, deyince adamlar Hoca'yı bir güzel pataklarlar.

Bin perişan eve dönen Hoca'yı telaşlı karısı karşılar:

– Eee, anlat bakalım ne bu halin? Öbür dünya nasıl? Ne var? Hoca biraz vakurlu biraz üzgün:

– Hiç bir şey. Ta ki fincancı katırlarını ürkütene kadar.

* * *

GEÇ YİĞİDİM

Hoca, Akşehir'de bir akşam evine dönerken karşıdan iri yarı bir köpeğin geldiğini görür. Köpek bir an durur ve hemen köşe başındaki mezarlıktaki bir mezar taşına işemeye başlar. Hoca, korkutmak için köpeğe hoşt der ama ne çare ki, köpek cevap olarak kocaman dişlerini göstererek Hoca'ya hırlar. Hoca ister ki, köpek kaçsın veya kenara çekilsin ama hayvan üstüne üstüne gelmektedir. Hoca bakar ki iş kötü, hemen kenara çekilir ve hafifçe eğilerek köpeğe döner:

– Geç yiğidim geç!

* * *

GÖNLÜM RAZI OLMADI

Nasreddin Hoca, kasabadan Kur’an-ı Kerim, tefsir ve ilmihal gibi bazı kitaplar almış. Bir çuvala yerleştirmiş. Çuvalı sırtına almış, eşeğine binmiş düşmüş köyün yoluna.

Yolda Hoca'yı görenler :

- “ Bre Hoca, çuvalı niye kendi sırtına aldın ?”

diye sormuşlar.

- “Ne yaparsın” demiş Hoca, “Zavallı hayvan zaten benim bütün kahrımı çekiyor. Kendi bindiğim yetmiyormuş gibi çuvalı da ona taşıtmaya gönlüm razı olmadı.”

* * *

GÖREV AYRIMI

Hocanın evinde, bir gün kaza ile yangın çıkar. Komşuları koşup Hoca’yı bulurlar.

– Efendi, evin yanıyor, derler.

Hoca umursamaz bir tavır takınarak:

–Vallahi komşular, der. O benim sorumluluğumda değil. Biz hatunla işleri aramızda taksim ettik. Ben evin dışında olup bitenlerle meşgul olurum. Hatun da evin içişlerine bakar. Varın, siz yangın haberini, bizim hatuna yetiştirin!

* * *

GÜLMEZ SULTAN

Nasreddin Hoca'nın karısı, hep asık suratlıymış. Gülmek nedir hiç bilmezmiş. Hoca pek çok kere ona bu sevimsiz huyunu terk etmesi için ricada bulunmuş, ama bir türlü yüzünü güler hale getirememiş. Bir akşam yorgunluktan bitkin bir halde eve dönen Hoca, kapıyı çalmış. Karısı her zamanki gibi asık suratla onu karşılamış.

Nasreddin Hoca:

– Nedir bu suratın? Yüzünden düşen bin parça oluyor. Bu gülmez sultanlıktan ne zaman vazgeçeceksin, diye karısına söylenmeye başlamış.

Kadın kendine bir bahane bulmak için:

– Komşularımızdan bir kadın öldü de, ailesine başsağlığı dilemeye gittim. Cenaze evinden gelen kimse gülmez ki, demiş.

Hoca bu bahanenin geçersiz olduğunu şu sözlerle ifade etmiş:

– Haydi, haydi! Ben senin düğün evinden geldiğin zamanı da bilirim.

* * *

GÜNAHI AFFETTİRMEK

Nasreddin Hoca'nın çirkin bir hanımı varmış. Bir akşamüzeri Nasreddin Hoca saatlerce gözünü ayırmadan hanımını seyretmiş. Bu olaya şaşıran hanımı kocasına bakarak:

–Ne oldu, niye beni böyle seyrediyorsun, demiş.

–Ben güzel bir kadın gördüm ve gözümü ayırmadan saatlerce onu seyrettim; birkaç defa kendimi zorlayarak bakmamak istedim, olamadı. Şimdi de yaptığım günahı affettirmek için kaç saat ona baktıysam o kadar da sana gözümü ayırmadan bakacağım, demiş.

* * *

GÜVERCİN ERKEK MİYDİ, DİŞİ Mİ

Nasreddin Hoca, vaizliği sırasında bir gün Nuh Peygamber kıssasını anlatıyormuş. Cemaat de kendisini can kulağıyla dinliyormuş. Nihayet kıssanın son kısmına gelinmiş. Nuh Peygamberin, tufandan sonra sular çekilirken bir güvercini salıverdiğini ve güvercinin ağzında bir otla döndüğünü, böylece artık karanın yakın bulunduğunun anlaşıldığını nakletmiş. Cemaat arasında bulunan geveze bir kadın, beklenmedik bir soru sormuş:

– Hoca efendi, Nuh Peygamberin salıverdiği bu güvercin, erkek miydi, dişi miydi, demiş.

Nasreddin Hoca, bir süre düşündükten sonra, sorunun cevabını hemen bulmuş:

– Erkek idi, demiş.

– Nereden bildin? Kitapta yeri mi var?

– Hayır! Kitaplarda bu yolda bir kayıt yok. Ama insanda akıl var. Hiç Nuh Peygamberin salıverdiği güvercin dişi olsaydı, çenesini o kadar müddet kapalı tutabilir miydi? Taşıdığı otu, gemiye getirmeden yolda çoktan düşürürdü.

* * *

HAKİKAT NEREDE?

Günlerden bir gün Hoca’ya:

–Hoca, hakikat nerede, diye sormuşlar.

Hoca:

–Ben onun nerede olduğunu bulurum, ama hakikatin olduğu yer mi var, diye cevap vermiş.

* * *

HALEP ORADAYSA ARŞIN BURADA

Palavracının biri başına topladığı üç beş cahile karşı övünüp duruyormuş :

- İşte ben güçlü ve maharetli bir adamım. Evet ben Halep'te bulunduğum sıralarda altmış arşın uzağa atlamış bir kimseyim!.. Nasreddin Hoca da bu sırada oradan geçiyormuş. Palavracının yanına yaklaşıp :

- Yaa demiş demek sen altmış arşın atlarsın. Haydi atla da görelim. Adam hık mık etmiş.

- Ama demiş ben Halep'te atladım. Hoca kızmış :

- Canım demiş, Halep oradaysa arşın burada.

* * *

HAMALLIĞINI KENDİ ÇEKER

Bir gün Hoca’ya sorarlar: “Zekeri büyük olan kimsenin cima vaktinde safası var mıdır.” diye. Hoca da:

– Hamallığını kendisi çeker ama zevkini eller sürer, demiş.

* * *

HANGİSİ?

Hoca'nın bir zamanlar iki karısı vardır. Bunlardan biri yaşlı diğeri genç ve güzeldir. Bunlar bir gün Hoca'ya beklenmeyen bir soru sorarlar:

– Akşehir gölünde kayığımız devrilse hangimizi kurtarırsın?

Hoca cevap vermeden kurtulamayacağını anlayınca, yaşlı karısına döner ve şöyle der:

– Hanım sen biraz yüzme biliyordun galiba?

* * *

HAZIR CEVAP

Nasreddin çölden eşekle geliyormuş ve devamlı eşeğini dövüyormuş. Onunla karşılaşan birisi ona:

–Siz ne biçim insansınız! Dilsiz, ağızsız, konuşmayı bilmeyen hayvanı niye böyle dövüyorsunuz, demiş.

–Özür dilerim, ben ne bileyim onun sizin gibi akrabasının olduğunu.$kitap$, 760) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nasreddin-hoca', 'tr', 3, $kitap$Hepsini — İstediğin Kadar Vade Vereyim$kitap$, $kitap$HEPSİNİ

Zengin bir adam Hoca'yla alay etmek için:

– Hocam sen bu kitapların hepsini okuyor musun gerçekten? der.

Hoca:

– Senin kaç evin ve koyunun var, diye sorunca, adam:

– O kadar çok ki, sayısını ben bile bilmiyorum, deyince Hoca, cevabı yapıştırır:

– Sen o evlerin hepsinde yaşayıp koyunların hepsini de yiyor musun!

* * *

HEPSİNİN TADI AYNI

Hoca, eşeğine iki küfe üzüm yüklemiş, evine götürüyormuş. Şehre girince çocuklar başına üşüşüp:

– Hocam, bize birer salkım üzüm ver, demişler. Hoca, çocukların çokluğunu görünce her birine üçer beşer üzüm vermiş.

– Hocam, bu kadar az verilir mi, diye sormuşlar.

Hoca demiş ki:

– Çocuklar, küfelerdeki bütün üzümlerin tadı da, bir tanesinin tadı da aynı. Az yemekle çok yemek arasında bir fark yok ki!

* * *

HERKESİ MEMNUN EDEMEZSİN

Hoca merhum, oğlu ile bir köye gidiyormuş. Oğlunu eşeğe bindirmiş. Bazı kimseler görüp:

— Hey gidi zamane gençleri, ağzının ilmiyle şu ihtiyar babasını yayan yürütüyor da kendisi rahat rahat eşeğe binip gidiyor, demişler.

Çocuk:

— Bak baba! sana ısrar etmedim mi? Haydi artık daha ziyade inat etme, şu eşeğe bin, demiş.

Hoca eşeğe binmiş. Biraz gitmişler. Bir kaç kişi tesadüf edip:

— Ayol senin kemiğin kartlaşmış, hem işte geldin işte gidiyorsun. Bu taze fidanı bu kadar zahmete koşup da kavurmak layık mı? derler.

Hoca tutar, çocuğu da arkasına bindirir. Birkaç adım gider gitmez, bir bölük herze-vekile daha tesadüf ederler. Bunlar da bakıp:

— Amma insafsızlık ha! Bir eşekçiğe iki kişi birden biner de uzun yola gider mi? Bakın şu herife, hoca da olacak! derler.

Hoca artık kızıp eşekten kendi de oğlu da inerler. Önlerine katarlar. Çok geçmez bittesadüf birkaç adama rast gelirler.

— Allah Allah! Bu ne budalalık. Eşek önlerinde bomboş hoplaya sıçraya koşsun da kendileri bu sıcakta toza toprağa bulanarak kan ter içinde yayan yürüsünler. Dünyada ne şaşkın adamlar var!

Dediklerini işitince Hoca oğluna dönerek demiş ki:

— Lakin yahu! Bu halkın dilinden kurtulabilen varsa ona aşkolsun. Ne yaparsan yap, herkesi memnun edemezsin. Sen yalnızca Allah'ı memnun etmeye bak.

* * *

HİÇ HAKKI

Nasreddin Hoca'ya kadılığı sırasında bir adam başvurmuş. Yanında da kılıksız bir hamal varmış.

– Bu adamdan davacıyım Kadı Efendi, demiş. Hakkımı vermiyor bana!

– Ne hakkın var onda?

Adam anlatmış:

– Bu hamal odun yüklemiş gidiyordu. Bir ara ayağı kaydı. Odunlar sırtından yere döküldü. Benden odunları sırtına yüklemem için yardım istedi. Ben de zahmetime karşılık bana ne vereceğini sordum. “Hiç!” dedi. İstediğini yaptım. O da odunları götüreceği yere götürdü, ücretini aldı. Ben kendisinden bana vaatte bulunduğu “hiç”i vermesini istiyorum, o ise oralı bile olmuyor. Hakkımı versin!

Nasreddin Hoca:

– Haklısın, demiş. Şöyle yanıma yaklaş! Davacı sevinerek Hoca'ya yaklaşmış. Nasreddin Hoca, oturduğu pöstekinin bir ucunu tutarak kaldırmış. Ve adama sormuş:

– Orada ne görüyorsun?

Adam:

– Hiç! diye cevap vermiş.

– Güzel, demiş Nasreddin Hoca. Al o “hiç”i de buradan hemen uzaklaşmaya bak! Hakkın kalmasın!

* * *

HİSSELİ MAL

Nasreddin Hoca'nın Akşehir'de yarı hissesi kendine ait ortak bir evi varmış. Bir gün bu yarım hisseyi satılığa çıkarmış.

Emlakçı:

– Hocam, acelen ne idi? İleride daha yüksek fiyata satardın, deyince:

– Ben hisseli malı sevmem, demiş Nasreddin Hoca. On seneden beri ortağımın gönlünü yapmaya çalışıyordum. Nihayet satmaya bugün razı edebildim.

* * *

HOCA KABAKTAN BIKINCA

Nasreddin Hoca, bir Ramazanda civar köylerden birine gitmiş. Daha ilk gün, vaaz sırasında kabaktan “cennet yemeğidir” diye bahsetmiş. Mevsim de kabak mevsimi olduğundan köylüler artık Hoca‟ya her akşam kabak yemeği göndermeye başlamışlar. Bir gün, iki gün, beş gün, yedi gün derken, Hoca‟ya kabak yemekten bıkkınlık gelmiş. Köylüye kabağın cennet yiyeceği olduğunu söylediğine bin defa pişman olmuş. Ama ok bir defa yaydan çıkmış olduğu için, yapacak bir şey de yokmuş. Canı da müthiş tavuk istiyormuş. Nihayet, bir ikindi vakti vaaza başlayınca, sözü döndürüp dolaştırıp yine yemek bahsine getirmiş. Kabağın cennet yiyeceği olduğunu tekrarlamış. Ancak arkasından da:

– Sizin şu fukara hocaya, her gün cennet yiyeceğini layık görmeniz, onu gurura sevk edebilir. Onun için, arada bir ayağı çamurlu bir tavuk da gönderirseniz, tevazu yönünden daha uygun olur! deyivermiş.

* * *

HOCA ÜZERİNE NE ALDI?

Nasreddin Hoca ile bir grup arkadaşı kırda piknik yapmaya karar verirler. Herkes sıra ile bir şeyler hazırlamayı üzerine alır.

Biri:

– Kuzu dolması benim üzerime olsun, der.

İkincisi:

– Börek benim üzerime olsun, der.

Üçüncüsü:

– Yenecek yemişler benim üzerime olsun, der.

Böylece her biri, bir şeyi üzerine alırken, bakarlar ki Nasreddin Hoca hiç oralı olmuyor. Sadece ağzını iştahla şapırdatıp duruyor. İçlerinden biri dayanamayıp sorar:

– Bre Hoca!.. Herkes üzerine bir şey aldı. Sen ise ağzını açmıyorsun. Böyle şey olmaz, sen de üzerine bir şey almalısın.

Hoca bu ısrarlı istek karşısında, üzerine alacağı şeyi şu şekilde açıklar:

– Hepiniz üzerinize bir şeyler aldınız. Bu kır sıvışmaya gelmez, bol bol yiyip içmezsem; Allah'ın ve Peygamber'in bütün laneti de benim üzerime olsun! der.

* * *

HOCA'NIN KILICI

Nasreddin Hoca zamanında, Akşehir´de silah taşıma yasağı ilan edilmiş. Hoca da bir kılıç kuşanıp, sokağa çıkmış. Bu işin kontrolü ile vazifeli memur, onu bu şekilde görünce yanına yaklaşıp:

— "Neden böyle kılıçla dolaşıyorsun?"

diye sormuş.Hoca:

— "Bu kılıç, medresede, kitaplardaki yazı hatalarını düzeltmeye yarar"

cevabını verince, memur alaylı alaylı:

— "O işi küçük bir çakı da görür, bu biraz büyük değil mi?"

demiş. Bunun üzerine Hoca:

— "Efendi efendi!" sen ne diyorsun, bazan öyle büyük hatalar oluyor ki, bu bile küçük geliyor"

cevabını vermiştir.

Tabii ki Nasreddin Hoca böyle söylemekle, ilmin ve ilim ehlinin önemini dile getirip, eğer ilim ehli doğruyu öğrenmez ve öğretmezse, cemiyetin karışacağını, hatta bu sebeple savaş bile çıkacağını bildirmiştir.

* * *

HOCA'NIN KÜPÜ

Nasreddin Hoca, evindeki çatlak küpü pazara götürüp satışa çıkarmış. Küpün çatlak olduğunu gören aşçılar:

– Bu küp çatlak Hoca, işe yaramaz, içindekini dışarı döker, demişler.

– Allah Allah, demiş Hoca. Anlaşılan sizin almaya niyetiniz yok. Bari kimsenin malını açık açık kötülemeyin. Bunun içindeki pamuğu karım az önce boşalttı. Bir parçası bile dökülmemişti.

* * *

HOCA'NIN OĞLUNUN ZEKASI

Hoca bir gün, oğlunun zekâsını ölçmek için onu küçük bir sınavdan geçirmeye karar vermiş. Çağırmış yanına:

– Al şu on akçeyi, bana bakkaldan bir minare al da gel, demiş.

Oğlan parayı almış, dışarı çıkmış. Önüne gelen ilk arkadaşına dert yanmış:

– Şu babamın yaptığı işe bak sen. Bana on akçe verdi, “Git bakkaldan minare al!” dedi.

Arkadaşı:

– Eee, demiş, sen ne yaptın?

– Eee'si me'si mi var. Ne yapayım yani! Bugün tatil günü değil mi? Bakkallar kapalı!

* * *

HOCA'NIN TEHDİDİ

Hoca büyük bir açlık hissetmeye başladığı anda uzak bir köye gelir. Oraya vardıktan sonra bütün çiftçileri muhtarın yanına çağırttırır ve kızgınlıkla şöyle der:

– Ben köyünüzde kaldığım müddetçe bana yeterince yemek vereceksiniz. Aksi halde gittiğim son köyde beni aç bıraktıklarında onlara yaptığımın aynısını size de yaparım! Onu büyük bir büyücü sandıklarından önce korkarlar. Bundan dolayı da istediği kadar ona yemek verirler. Birkaç gün sonra tekrar yola koyulmak istediğinde köydeki meraklının biri sorar:

– Eğer size yiyecek bir şey vermeseydik ne yapardınız?

Hoca o zaman gülerek cevap verir:

– O zaman aç olarak yoluma devam ederdim. Son gittiğim köyde de aynı şeyi yapmıştım.

* * *

IŞIĞI GÖREN DIŞARI ÇIKIYOR

Hoca'nın karısı hamileymiş. Bir gece ansızın ağrısı tutmuş. Hoca hemen ebeye koşmuş. Ebe gelmiş, komşu kadınlar da toplanmışlar. Hoca'nın karısı biraz sonra nur topu gibi bir oğlan doğurmuş. Hoca'yı çağırıp kucağına vermişler. Hoca çok memnun olmuş. Bu sırada kadının ağrıları yeniden tutmaya başlamış. Ebe:

– İkiz galiba, demiş.

Derhal gereken önlemleri alıp Hoca'ya da bir mum vermişler. Az sonra bir kız dünyaya gelmiş.

Hoca:

– Kız çocuğu, annesine yoldaş olur, demiş.

Hoca'nın karısının ağrıları kesilmiyormuş. Aman demeye kalmadan, bir oğlan daha dünyaya getirmiş. Hoca, çocukların arka arkaya geldiklerini görünce, derhal üfleyerek mumu söndürmüş. Kadınlar şaşırmışlar. Hayretle Hoca'ya:

– Ne yaptın Hoca Efendi? Böyle zamanda mum söndürülür mü, demişler.

Hoca:

– Ne yapayım? Işığı gören dışarı çıkıyor, cevabını vermiş.

* * *

İDDİA

Bir gün Nasreddin Hoca ve arkadaşları iddiaya tutuşmuşlar.

Eğer Hoca karanlık ve soğuk bir gecede, sabaha kadar köy meydanında bekleyebilirse arkadaşları ona güzel bir ziyafet çekecekmiş.

Şayet bunu beceremezse o, arkadaşlarına ziyafet çekecek.

Kararlaştırılan gün Hoca meydanın ortasında, sabaha kadar tir, tir titreyerek beklemiş. Sonra yanına gelenlere :

- Tamam demiş. İddiayı kazandım.

- Ne oldu ne yaptın demişler.

- Bekledim sabaha kadar demiş. - Hayır demişler.

Sen uzaktaki bir mum ışığı ile ısınmışsın. İddiayı kaybettin!

Ziyafetimizi hazırla. Hoca çaresiz kabul etmiş. Ziyafet vakti kocaman bir kazanın altına minicik bir mum koymuş.

Güya yemek pişirecek. - Ne yapıyorsun? demişler. Kıs, kıs gülerek cevap vermiş :

- Bu mum sıcağıyla size yemek pişireceğim arkadaşlar. Uzaktaki bir mum ışığıyla ben nasıl ısındıysam, bu kazandaki yemek de öyle pişecek!...

* * *

İLK KOYDUĞU YERDE OTLAMAK

Nasreddin Hoca bir gün eşeğiyle dağa, odun kesmeye gitmiş. Odunları eşeğine yükledikten sonra:

– Haydi, doğru eve git! Bakalım sen mi, yoksa ben mi daha çabuk varacağız, diyerek hayvanı serbest bırakmış, kendi de kestirmeden evin yolunu tutmuş.

Fakat eve vardığında, eşeğinin hâlâ gelmemiş olduğunu görmüş. Ondan önce geldiğine sevinerek beklemeye başlamış. Beklemiş, beklemiş, ama eşek hâlâ görünmeyince meraka düşmüş. Yola koyulup yeniden dağa gitmiş. Bir de ne görsün? Eşek hâlâ ilk bıraktığı yerde otlayıp durmuyor mu? Bu işe fena halde canı sıkılan Hoca:

– Ne biçim hayvansın, diye eşeği paylamış. Ben taa eve kadar gittim, geldim. Sen ise hâlâ ilk bıraktığım yerde otluyorsun!

Hocanın bu sözü, daha sonra atasözleri arasında yer almış.

* * *

İNANMAZSAN SAY

Nasreddin Hoca'nın zamanında, üç ecnebi bilgin, Osmanlı ülkesinde seyahate çıkmışlar. Hoca'nın hazırcevaplığını işiterek onunla da bazı konuları tartışmak istemişler. Meydanda bir ziyafet tertip edilmiş. Hoca ile ecnebi bilginler karşılaşmışlar.

Tanışma merasiminden sonra birinci bilgin sualini sormuş:

– Hoca Hazretleri, dünyanın ortası neresidir?

Hoca, hiç düşünmeden, bastonuyla eşeğinin sağ ön ayağını göstererek:

– İşte, eşeğimin şu ayağını bastığı yerdedir, demiş.

Bilgin:

– Ne ile belli, deyince Hoca:

– İnanmazsanız, ölçebilirsiniz, demiş. Birinci bilgin söyleyecek söz bulamayarak çekilmiş.

İkinci bilgin ortaya çıkmış.

– Gökyüzündeki yıldızların sayısı ne kadardır, diye sormuş. Hoca da:

– Eşeğimin vücudunda ne kadar kıl varsa, o kadardır, demiş. İkinci bilgin:

– O kadar olduğu ne ile belli, deyince Hoca:

– İnanmazsan say, demiş.

İkinci bilgin:

– Hocam, eşeğin kılları sayılır mı, deyince Hoca da:

– Ya gökteki yıldızlar sayılır mı, cevabını vermiş. Bu bilgin de söyleyecek bir söz bulamayarak çekilmiş.

Üçüncü bilgin ileri çıkarak:

– Ey Hoca, şu benim sakalımın kaç teli var, diye sormuş. Hoca hiç düşünmeden:

– Eşeğimin kuyruğunda ne kadar kıl varsa, o kadardır, demiş. Üçüncü bilgin:

– Ne ile ispat edersin, diye sormuş.

Hoca:

– O kolaydır, bir kıl senin sakalından, bir kıl benim eşeğimin kuyruğundan koparırız, eğer sayısı uymazsa galibiyet senindir, demiş.

Bilginler, Hoca'nın hazırcevaplığına ve zekâsına hayran kalarak Müslüman olurlar.

* * *

İPE UN SERMEK

Komşuları, Nasreddin Hoca'dan devamlı olarak öte beri istedikleri için, Nasreddin Hoca, komşularından bıkmış. İstenen şeyleri vermemek için, bir bahane öne sürüyormuş.

Yine bir gün komşularından biri, Nasreddin Hoca'nın kapısını çalmış.

- Hoca, demiş, karım çamaşır yıkadı. Çamaşırı asmak için, çamaşır ipi verir misin?.. Nasreddin Hoca, komşudan bir şey istemenin böylesine rastlamadığı için, kızgınlıkla:

- İp boş değil, üzerine un serdim, demiş.

Komşu, hayretle sormuş:

- Amma yaptın Hoca? İpe un serilir mi?

Nasreddin Hoca dayanamamış:

- İnsanın vermeye gönlü olmayınca, ipe un da serer, demiş.

Kaynak : http://www.kalem.biz

* * *

İSTEDİĞİN KADAR VADE VEREYİM

Dostlarından biri Hoca'dan ileri bir tarihte ödemek üzere, vade ile bir miktar borç istemiş. Hoca şu cevabı vermiş:

– Vallahi birader, hiç birikmiş param yok, borç veremem. Fakat sen benim dostumsun, ne kadar istersen vade vereyim.$kitap$, 749) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nasreddin-hoca', 'tr', 4, $kitap$İyi ki İçinde Değilmiş — O Konuşursa Bu da Düşünür$kitap$, $kitap$İYİ Kİ İÇİNDE DEĞİLMİŞ

Nasreddin Hoca, bir gece, ay ışığında, bahçede iri yarı bir kimsenin ellerini gerip durduğunu görür. Hırsız sanır. Hemen karısını uyandırır:

– Yahu, çabuk ol, şu benim okumu, yayımı getir! der.

Hemen oku yaya sağlamca yerleştirip hızla savurur. Adamın tam göbeğinden oku yediğini görür. O koca heykel, bir anda sarsılıp yere yuvarlanır. Hoca, kapıyı sağlamca kapatıp yatar. Gün doğmadan bahçeye çıkıp baktığında gece vurduğu şeyin kendi kaftanı olduğunu görür. Meğer gündüzün karısı yıkayıp sabaha kadar kurusun diye ipe sermiş. Göbeği hizasından kaftana büyük bir delik açıldığını gören Hoca, Allah'a şükretmeye başlar. Karısı bu şükrün sebebini sorunca Hoca cevap verir:

– Karıcığım, görmüyor musun, ok nereden delip nereden çıkmış? Ya ben içinde olsaydım; ne olurdu halim benim.

* * *

KADINLARIN DEDİKODUSU

Bir vakit Hoca hastalanır. Komşu kadınları işitip hatır sormağa gelirler. Hoca'yı iyi bulup kadınlardan biri latife kasdıyla:

— Efendi, Allah gecinden versin, şayet sana bir emr-i hak vaki olursa ne diyerek yas tutalım?

Diye sorunca Hoca o halinde de latifeleşmekten vazgeçmeyip:

— Kadınların sohbetine doymazdı diye ağlayınız, diyerek kadınları güldürmüştür.

* * *

KARANLIKTA SAĞ SOL NASIL FARK EDİLİR?

Nasreddin Hoca ile karısı bir gece yarısı uyanırlar. Ortalık zifiri karanlıktır. O tarihlerde geceleri ışık meselesi ya çıra, yahut da mumla halledilmektedir.

Karısı:

–Efendi, şu mumu yakıver! der.

Hoca:

– Mum neredeki, diye sorar.

– Sağ tarafında olacak.

Hoca cevap verir:

– Aman hatun! Bu zifiri karanlıkta sağımı solumu nereden bileceğim?

* * *

KARININ MALIDIR

Nasreddin Hoca su dökerken zekerine arı sokar. Hoca arıya bakarak söylenir:

– İyi buldun bal alacak çiçeği, der. Durma hemen kaç, zira karının malıdır, senin ile kavga eder, demiş.

* * *

KAZ GİBİ

Hoca, abdest alırken suyu bitmiş. Bunun için tek ayağını yıkayamamış. Namaz esnasında tek ayağı üzerinde duruyormuş.

– Hoca, neden tek ayak üzerinde duruyorsun, diye sormuşlar.

Hoca şöyle cevap vermiş:

– Bu ayak abdestli değildir.

* * *

KAZAN DOĞURDU

Bir gün Hoca, komşusundan bir kazan ister, işini bitirince kazanın içine küçük bir tencere koyup iade eder. Kazan sahibi tencereyi görünce:

– Bu nedir, diye sorar.

Hoca cevap verir:

– Müjde! Kazanınız doğurdu.

Bu haber komşusunun hoşuna gider.

– "Pekâlâ!" diyerek tencereyi kabullenir.

Hoca yine bir gün komşusundan kazanı ister. Alır ama bu sefer iade etmez. Sahibi bir süre bekler. Kazanın gelmediğini görünce, Hocanın evine gelir, kazanı geri ister. Hoca üzüntülü bir çehre ile:

– Sizlere ömür, kazan öldü! der.

Komşu hayretle:

– Aman Hocam, hiç kazan ölür mü, deyince, Hoca'nın cevabı hazırdır:

– Kazanın doğurduğuna inanırsın da, öldüğüne niçin inanmazsın?

* * *

KEMİKLERİNDEN DİRİLEN KURBAN

Hocalarının üç öğrencisine ziyafet için kullandığı bir kuzu varmış. Yemekten sonra, kuzunun bütün kemikleri biraraya getirilir ve hocaları el açıp dua edince, yine dirilirmiş. Hocalarının olmadığı bir gün, üç arkadaş kuzuyu gizlice dere kenarına getirip kesmiş. Kemikleri toplamışlar ve dua etmişler, kuzu dirilmiş. Ancak, muzip Nasreddin bir kemiği saklamış ve bu yüzden de kuzu aksayarak yürümeye başlamış. Derler ki, Hocası, Nasreddin'e "Dünya durdukça insanlar da sana hep böyle gülsün." diye dua etmiş.

* * *

KENDİ ÖLDÜ KENDİ HABER VERDİ

Evvela Hüseyin Çelebi der ki: Nasreddin Hoca hikâyetidir ki meğer (Hoca) meger (ve) vehimden olmuş bir sahrada yitmiş kimesne gelip kaldırmamış, ahi acıkur, varır hatunına kendi kande ve ne yerde olduğun ve öldüğün beyan eder. Hatunu ehli mahalleye "Hoca öldü, gelin varalım getürelim." der. Halk der ki: "Kim geldi haber getüdi?" diyecek hatuni der ki: "Garip Hoca'nın kimi var? Öz kendi öldi ve kendi haber verdi, yine gitti. Pes bizim gibi fakirlerin kimi ola?"

* * *

KENEFTE SAKIZ ÇİĞNEMEK

Hoca'ya birisi şaka olsun diye:

– Hoca, demiş, ben kenefte bile sakız çiğnerim, Bunun kitapta yeri var mı?

Hoca, bu adamı bozmamak için:

– Bak oğlum, demiş, bunu bir daha yapma.

Fakat adam:

– Anladık Hoca da, sen bunun yerini kitap da gördün mü görmedin mi, diye yılışınca, Hoca:

– Hayır oğlum, demiş, ben görmediğim şeyi gördüm diyemem. Ama seni öyle keneften sakız çiğneyerek çıkarken görenler, oraya ettiğin şeyi yediğini zannederler.

* * *

KIRK YILLIK SİRKE

Bir gün, kapı komşusu Nasreddin Hoca'ya:

– Hocam, sizde kırk yıllık sirke var mı? Hastamıza ilaç için lazım oldu da, der.

Hoca:

– Var, ama veremem! diye cevap verir.

Komşu:

– Canım Hoca, bir parça versen ne olur, diye rica eder.

Hoca yine:

– Veremem, deyince bu sefer sebebini sorar.

Hoca şu açıklamayı yapar:

– Eğer şuna buna dağıtsaydım, evde hiç kırk yıldan beri sirke kalır mıydı!

* * *

KİBİR

Adamın biri, Hocam senin evliyalar katında ulu bir kişi olduğun söylenir aslı var mıdır, diye sorar.

Hoca'nın böyle bir iddiası elbette yoktur, ama bir kere soruldu ya.

– Her halde öyle olmalı, der.

Çevresindekiler hemen:

– O zaman göster bakalım kerametini, derler.

Hoca:

– Ey ulu çınar çabuk yanıma gel, der. Der ama tabii ne gelen ağaç var ne giden. Hoca kendisi ağacın yanına gider.

Orada bulunanlar:

– Ne oldu Hoca, ağacı getiremedin, kendin oraya gittin, derler ve gülerler.

Hoca:

– Bizde kibir yoktur, dağ yürümezse kul yürür, der.

* * *

KİLİM

Hoca, bir köye konuk olmuş. Birkaç gün sonra Hoca'nın heybesi kaybolmuş.

Hoca, köy ağalarına:

– Bana bakın, demiş, heybemi bulursanız bulun, yoksa ben yapacağımı bilirim!

Ağaları bir telaştır almış, köylüleri sıkıştırmışlar, nihayet heybe bulunmuş. Ağalardan biri merak edip:

– Hocam, demiş, heybe bulunmasaydı ne yapacaktın bize?

Hoca cevap vermiş:

– Size yapacağım bir şey yoktu. Evde eski bir kilim vardı, onu bozup heybe yapacaktım.

* * *

KİM DAHA BÜYÜK?

Hoca’ya, "Efendi, padişah mı büyük yoksa çiftçi mi?" demişler.

Hoca:

“Çiftçi büyük elbet” demiş ve eklemiş;

“Çünkü çiftçi buğday yetiştirip vermezse pâdişah acından ölür.”

* * *

KİM HABER VERDİ?

Nasreddin Hoca merhum, bir gün pazardan bir okka şeftali almış, ceplerine doldurmuş. Mahalle çocuklarının cıvıl cıvıl oynaştıkları bir arsanın önünden geçerken onları yanına çağırmış:

– Çocuklar, demiş, şu iki cebimdeki meyvelerin ne olduğunu ilk bilene, şeftalinin en büyüğünü vereceğim. Bilin bakalım cebimde hangi meyve var?

Çocuklar hep birden:

– Şeftali! diye bağırmışlar. Hoca bu cevaba pek şaşırmış:

– Vay canına, demiş. Acaba bunu size hangi boşboğaz haber verdi?

Daha sonra da ceplerindeki bütün şeftalileri çocuklara dağıtmış.

* * *

KİM TUHAF?

Hoca, bir gün yolda giderken, birisi ona gülünç bir soru sormuş:

– Hoca, senden önce ve senden sonra evlenenleri tuhaf bulmuyor musun?

– Her ikisini de tuhaf buluyorum, demiş Hoca.

– Neden böyle, diye bir daha sormuş arkadaşı.

– Neden mi? Benden önce evlenenlere, bana hiç öğüt vermedikleri için kızıyorum. Benden sonra evlenenler de, onlara hiç öğüt vermediğim için, bana kızıyorlar.

* * *

KİME GÖRÜNEYİM?

Hoca evlendiği ilk gece karısının yüzünü ilk kez görünce, felaket derecede çirkin olduğunu fark eder. Fakat olan olmuştur. Ertesi sabah, kadın nazlanarak Hoca'ya sorar:

– Kocacığım, kime görüneyim, kime görünmeyeyim? Bu konuda bana bir şey söylemedin.

Bu soru, Hoca'nın bütün sabrını bitirir. Hoca cevap verir:

– Bana görünme de, kime görünürsen görün!

* * *

KİMİ KİMDEN SORARSINIZ

Hoca'nın karısı ölür. Cenazesinin evden çıkarılacağı sırada imam, usule uyarak cemaate hitaben sorar:

– Merhumeyi nasıl bilirsiniz? Herkes beraberce:

– İyi biliriz! der denmez koşa koşa imamın yanına gelen Hoca:

– Aman, aman! Sen onu benden sor; kimi kimden soruyorsun!

* * *

KÖR DÖVÜŞÜ

Nasreddin Hoca çocukluğunda çok haşarı ve şakacıymış. Bir gün birkaç kör, bir kahvenin önünde oturuyorlarmış. Küçük Nasreddin de çarşıya gitmek için oradan geçiyormuş. Elindeki para kesesini körlerin kulakları dibinde şangır şungur şakırdatarak:

– Alın şu paraları da, aranızda paylaşın, demiş. Fakat kimseye hiçbir şey vermeden uzakta bir köşeye çekilmiş, olacakları seyre başlamış. Körler: “Sana verdi, yok bana vermedi” diyerek birbirlerine düşmüşler, yaka paça kavgaya tutuşmuşlar. Ortalık iyice karışmış.

Küçük Nasreddin, karşıdan olanları seyredip şöyle söylüyormuş:

– İşte kör dövüşü buna derler

* * *

LÜTFUN DA HOŞ KAHRIN DA

Günün birinde uzun bir yolculuktan dönen Hoca, güneş altında koşmaktan yorulur ve dua etmeye başlar.

– Aman Allah'ım çok yoruldum, daha fazla yürüyemiyorum. Lütfen bana bir eşek gönder. Kısa bir zaman sonra Hoca yanında eşek de taşıyan bir atlı genç görür. Buna çok sevinir.

Atlı yaklaşınca Hoca'yı görür ve ona şöyle der:

– Sen tembel adam! Niçin burada oturuyorsun? Bak benim eşek yolculuktan ve sıcaktan bitkinleşti. Buraya gel ve onu bir sonraki şehre kadar taşı!

Önce Hoca itiraz etmek ister, fakat genç adamın kendisini döveceğini hissedince korkar.

Böylece Hoca eşeği bir sonraki şehre kadar taşımaya razı olur. Yorucu birkaç saatten sonra şehre varırlar.

Genç adam Hoca'yı dışarıda bırakarak hana girer. Bunu gören Hoca yorgunluktan yere yığılır ve şöyle dua eder:

– Oh, aman Allah'ım, artık çok şey öğrendim. Bundan sonra dualarımda dikkatli olacağım.

* * *

MAVİ BONCUK

Nasreddin Hoca'nın iki tane hanımı varmış. Bunlara değişik zamanlarda birer mavi boncuk vererek kesinlikle diğer eşine veya başka bir kimseye göstermemesini tembih etmiş. Bir gün hanımlar Hoca'nın yanına gelerek sormuş:

– Hocam hangimizi daha çok seviyorsun?

Hoca hemen işi bağlamış:

– Sadece mavi boncuk verdiğimi daha çok seviyorum.

* * *

MİNARE NASIL YAPILIR?

Nasreddin Hoca, Konya'ya giderken yolda bir köylüsüyle karşılaşır. Selamlaşırlar, birlikte yol almaya başlarlar. Köylü o güne kadar hiç minare görmemiştir. Konya'ya yaklaşırlarken, minareleri görür ve nasıl yapıldıklarına bir türlü akıl erdiremez. Hoca'ya sorar:

– Hoca Efendi, şu sivri sivri yüksek şeyleri nasıl yaparlar?

Hoca gülerek cevap verir:

– Bunu bilmeyecek ne var? Kuyuların içini dışına çevirirler, olur biter.

* * *

NASIL

Hoca bir gün karısının bilgisini denemek amacıyla sorar:

– Karıcığım, ölü bir adamın, ölmüş olduğunu nasıl anlarsın?

Karısı şu cevabı vermiş:

– Kendisine sorarım.

* * *

NEREDE KADI YOKSA

Günlerden bir gün Nasreddin Hoca'ya sormuşlar, “Efendi cehenneme mi girsek daha iyi; yoksa cennete mi?”

Nasreddin Hoca cevap vermiş:

– Nerede kadı yoksa oraya girin.

* * *

NEUZÜ BİLLAH

Timurlenk, bir gün Hoca'ya sormuş:

– Hoca, bilirsin ki Abbasi halifelerinden her birinin unvanı Muvaffak Billah, Mütevekkil Alallah gibi şeylerdir. Ben de onların arasında olsaydım, unvanım ne olurdu?

Hoca, derhal şu cevabı vermiş:

–Hiç şüphe yok, sizinki de Neuzü billah olurdu.

* * *

NİÇİN HELVA YAPMAZSIN?

Akşehir’in çarşısında dolaşırken, Hoca’nın canı helva çekmiş. Canı çekmiş çekmesine de, ne yapsın, cepte metelik yok. İlk dükkâna girip sormuş:

– Un var mı?
– Var.
– Şeker?
– Var!
– Yağ?
– O da var.
– Eee, mübarek, niçin duruyorsun, helva yapsana!

* * *

O DUA SİZDE, BU AKIL BİZDE İKEN

Nasreddin Hoca bir gece, damda bir hırsızın gezindiğini hisseder. Sesini yükselterek karısına şu sözleri söyler:

– Hatun! Geçen gece geldim. Kapıyı çaldım, duymadın. Ben de şu duayı okudum ve ayın ışığına yapışıp eve girdim!

Bacadan konuşmaları dinlemekte olan hırsız, hocanın okuduğu duayı hemen ezberler. Sonra duayı okur, iki eliyle ayın ışığına sarılıp yavaşça ineceği zannıyla kendini damdan aşağıya bırakıverir. Büyük bir gürültüyle yere çakılır. Hoca hemen koşup hırsızın yakasına yapışır.

– Hanım, çabuk mumu getir, hırsızı yakaladım! diye hanımını da yardıma çağırır.

Acıdan inlemekte olan hırsız ise, şöyle sızlanır:

– Hocam acele etme. O dua sizde, bu akıl bizde iken öyle kolay kolay elinizden kurtulamayız.

* * *

O KADAR İNCE ELEYİP SIK DOKUMAYIN

Nasreddin Hoca bir gün evini tamire koyulur. Tamir bitince, evin önünde bir hayli moloz yığılır. Halk sokaktan gelip geçerken rahatsız olurlar. Hoca'ya, bunu kaldırmasını söylerler.

O da kazma küreği alarak moloz yığınının yanında bir çukur kazmaya başlar. Dostlarından biri, bunu görünce:

– Ne yapıyorsun Hoca, diye sorar.

Hoca, moloz yığınını gösterdikten sonra:

– Halk, şu moloz yığınından şikâyet ediyor. Bir çukur kazıyorum ki, bunları gömeyim. Halk da sokaktan rahat geçebilsin! der.

Adam:

– İyi ama, ya bu çukurdan çıkan toprak ne olacak? Onu nasıl kaldıracaksın, diye sorar. Hoca şaşırır. Bir anda verecek cevap bulamaz.

– Canım sen de o kadar ince eleyip sık dokumasan olmaz mı? deyiverir.

* * *

O KONUŞURSA BU DA DÜŞÜNÜR

Bir gün pazarda bir papağanın 100 altına satıldığını gören Nasreddin Hoca, evinden bir hindi getirip, 200 altın ister. Herkes Hoca'ya şöyle der;

—Hindi hiç 200 altın olur mu?
—Az önce bunun yarısı kadar kuş, 100 altına satıldı, bu neden 200 altın etmesin.
—O; marifeti olan, nadir bir kuş. Senin benim gibi konuşur.
—"O da marifet mi; o kuş konuşursa, bu da düşünür" cevabını vererek, düşünmenin ve az konuşmanın önemini dile getirir.$kitap$, 789) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nasreddin-hoca', 'tr', 5, $kitap$O Zaman Başka — Sudan Gelen Sele Gider$kitap$, $kitap$O ZAMAN BAŞKA

Hoca'nın kadılık yaptığı sıralarda bir adam gelmiş:

-Hoca efendi demiş,size bir şey danışacağım.

-Buyrun sorun. Demiş Hoca, adam sözünü sürdürmüş:

-Geçen gün , komşuların size ait olduğunu söyledikleri bir inek, tarlada bizim ineğin karnını vurup öldürmüş. Şimdi ne yapmam gerek? Hoca , sakallarını sıvazlayıp bir an düşündükten sonra :

-Hayvan bu, demiş, dava edecek değilsin ya!..

-Teşekkür ederim kadı efendi.

-Sahibinin de bu işte suçu yok;ne bilsin böyle olacağını? Adamın yüzü gülmüş, tekrar söze başlamadan önce:

-Kusura bakma kadı efendi, demin ben bir yanlışlık yaptım, ölen inek benimki değil, seninki imiş. Hoca , yerinden doğrulup:

-Bak demiş, şimdi iş değişti. O halde verin raftaki kara kaplı kitabı da hele bir bakalım! ...

* * *

OCAK

Hoca, bir gün evde ocak yakmağa kalkmış. Üfler, üfler, ocağı bir türlü yakamazmış. Ne yaptıysa kâr etmemiş. Buna fena halde kızan Hoca, yukarı çıkıp karısının hotozunu aldığı gibi ocak başına inmiş. Hoca, hotozu kendi başına takarak başlamış yine ocağı üflemeğe. Bu sefer odunlar, bir iki üfleyişte parlayıverince Hoca, söylenmeğe başlamış:

– Meğer ocak da bizim hatundan korkarmış; hotozu görür görmez imana geldi.

* * *

ÖKÜZÜN SUÇU

Bir gün Nasreddin Hoca'nın tarlasına bir öküz girmiş. Ortalığı dağıtmış. Bunu gören hoca da, eline bir değnek alıp hayvanı kovalamaya başlamış. Hayvan, kaçıp kurtulmuş Nasreddin Hoca'nın elinden. Aradan günler geçmiş. Nasreddin Hoca, Akşehir pazarına giderken yolda, aynı öküzü bir kağnıyı çekerken görmüş. Hemen eline almış sopasını ve hayvanın karşısına geçip başlamış azarlamaya. Öküzün sahibi olan köylü şaşmış kalmış bu duruma. Nasreddin Hoca'ya:

– Hoca, Hoca, ne yapıyorsun? Suçu ne bu hayvanın, diye sormuş.

Nasreddin Hoca:

– Sen karışma! diye cevap vermiş adama. Suçunun ne olduğunu o çok iyi bilir!

* * *

ÖLÜ ADAMIN ÖLMÜŞ OLDUĞUNU ANLAMAK

Hoca bir gün karısının bilgisini denemek amacıyla sorar:

– Karıcığım, ölü bir adamın, ölmüş olduğunu nasıl anlarsın?

Karısı şu cevabı vermiş:

– Kendisine sorarım.

* * *

ÖLÜNÜN ELİ AYAĞI SOĞUR

Nasreddin Hoca'ya bir gün sormuşlar, ölmüş adam neresinden bellidir, diye.

Hoca da:

–Ölünün eli ayağı soğur, demiş.

* * *

ÖNSEZİ

Hoca ormana gitmiş. Oturmuş bir dalın üstüne, başlamış kesmeye. Aşağıdan geçen bir yolcu Hoca'ya seslenmiş:

– Hocam, insan oturduğu dalı keser mi? Şimdi düşeceksin.

Hoca adama aldırmamış; işine devam etmiş. Az sonra dal kırılmış. Hoca, düşmüş. Düştüğü yerden perişan seslenmiş:

– Düşeceğimi bildin, ne zaman öleceğimi de söyle bari.

* * *

ÖRDEK ÇORBASI İÇİYORMUŞ

Nasreddin Hoca, bir pınarın oluğunda yıkanan bir sürü ördek görmüş, içlerinden birini tutmak için koşmuş. Ancak ördekler kaçmışlar. Hoca, eline biraz ekmek alıp pınarın başına oturmuş. Elindeki ekmeği ördeklerin yıkandığı oluğun suyuna batıra batıra yemeye başlamış. Bir adam gelip Hoca'yı bu halde görünce:

– Hocam, ne yaparsın, diye sormuş.

Hoca:

– Ördeğini yiyemedim, ama çorbasını içiyorum, demiş.

* * *

PARAYI VEREN DÜDÜĞÜ ÇALAR

Nasreddin Hoca, bir gün, Akşehir pazarına gitmek üzere yola çıkar. Mahallenin çocukları onu görünce başına toplanıp istekte bulunurlar.

– Hoca Efendi, ne olur bize pazardan düdük al, derler.

Nasreddin Hoca da çocukların dilinden kurtulmak için:

– Peki, alayım, der.

Sadece çocuklardan birisi, elindeki parayı vererek:

– Şu parayı al ve benim düdüğümü sakın unutma Hocam , der.

Parayı alıp cebine koyan Hoca, çocukların yanından uzaklaşarak yoluna devam eder. Çocuklar, akşamüstü, Nasreddin Hoca’nın yolunu gözlerler. Bir süre sonra, Hoca’nın eşeği uzaktan görünür. Çocuklar, onun döndüğünü anlayınca, hep bir ağızdan:

– Hoca Efendi, hani bizim düdüklerimiz, diye etrafına toplanırlar.

Nasreddin Hoca, sadece parayı veren çocuğa düdüğü uzatarak şöyle der:

– Hiçbirinize bir şey yok. Yalnız bu arkadaşınıza var. Çünkü parayı veren, düdüğü çalar.

* * *

PERDEYİ BEN BULDUM

Bir ahbap topluluğunda Hoca'nın eline iş olsun diye bir saz tutturmuşlar:

-Hadi bize güzel güzel bir şeyler çal da dinleyelim! Demişler. Hoca sazı eline alınca mızrabı bir aşağı bir yukarı teller üzerinde rastgele dolaştırmaya ve böylece tuhaf tuhaf sesler, gıcırtılar çıkarmaya başlamış:

-Aman Hoca demişler, saz dediğin böyle mi çalınır? Perdeler üzerinde usulüyle gezinmek gerek ... Hoca , elindeki sazı dımbırdatmayı sürdürürken:

-Onlar perdeyi bulamazlar, aramak için gezinip dururlar. Ben buldum işte. Niçin boşu boşuna gezinip durayım?

* * *

PEŞİN PARAYI GÖRDÜN YA

Nasreddin Hoca bir ahbabından borç almış. Elde avuçta olsa Hoca hemen ödeyecek ama yoksulluğun iki gözü de kör olsun. Daha vadesi gelmeden adam alacağı için Hoca'nın kapısını aşındırmaya başlamış. Bir böyle iki böyle derken yine bir gün adam borcunu istediğinde;

– Şu anda yok ama demiş, çok yakında ödeyeceğim,

Böylesi düşman başına, adam yüzsüz mü yüzsüz:

– Söyle Hoca, ne zaman vereceksin, kimden bulup vereceksin!
– Evin önüne çalı ektim!
– Niye?
– Koyun sürüsü geçerken yünleri çalıya takılacak.
– Sonra?
– Bizim hatun bu yünleri toplayacak, yıkayacak, tarayacak, eğirecek, dokuyacak, ben de götürüp satacağım.
– Eee?
– Ne e'si be adam, sordun ya, senin paranı o zaman öyle ödeyeceğim.

Buna kim gülmez; adam da kasıklarını tuta tuta gülünce Hoca:

– Gidi hâlden bilmez, demiş, peşin parayı gördün ya gül bakalım!

* * *

PEŞTEMAL

Timur ile Hoca bir gün hamama giderler. Hoşbeş ederken Timur, Hoca'ya sorar:

"Hoca, ben köle olsam bana kaç para değer biçerdin?"

Hoca:

"Ben bu işin tellalı değilim ama bir 15 akçe ederdin!"

Bu laf üstüne Timur çok sinirlenir:

"Hoca, senin dediğini kulağın duyuyor mu? Sadece bu peştemal 15 akçe eder be!"

Hoca hiç istifini bozmadan:

"Ben zaten peştemale biçtim bu fiyatı!" der.

* * *

PUSULA

Hoca bir gün ciğer almış giderken ahbabından biri tesadüf edip:

— Bunu nasıl pişireceksin? diye sual eder. Hoca:

— Âdeta, deyince,

— Hayır! Bunun güzel pişmesi var. Size tarif edeyim de öyle yapınız, demiş. Hoca:

— Bu tarif ettiğin şeyler hatırımda kalmaz, bir kağıda yaz da ona bakarak pişirteyim, demekle o adam da tarifeyi yazar, verir.

Hoca, ballandıra ballandıra tarif etmenin verdiği hulya-yı iştiha ile dalgın dalgın eve giderken bir çaylak elinden ciğeri kapar, kaçar. Yıldırım süratiyle havaya uçar. Hoca hiç eser-i telaş göstermeyerek elindeki tarifeyi çaylağa gösterip:

— Nafile, ağız tadıyla yiyemezsin, pusula bende! Demiştir.

* * *

RİYAKÂR (NASREDDİN HOCA FIKRASI)

Bir kimse Nasreddin Hoca´yı her gördüğünde iltifat gösterip, diller dökerek, evine davet eder. Bir gün adamın gönlünü almak için evine gidip, kapısını çalar. Adam pencereden kafasını uzatıp, baktıktan sonra, hemen geri çekilir. Biraz sonra da hizmetcisi kapıyı açıp: "Teşrifinize çok memnun olduk, fakat, efendim biraz önce dışarı çıktı evde yok! Geldiğinizi duyunca, ne kadar üzülecek" der.

Adamın davetinde samimi olmadığını, riyakarlık yaptığını anlayıp, kapıya gönderdiği hizmetçisine:

"Ya öyle mi? Ne yapalım, hayırlısı olsun! Yalnız efendine selam söyle, bir daha dışarı çıkarken, başını içerde unutmasın!" der.

* * *

RÜYAMDA KOMŞU KADINLARIN EVLENME TEKLİFİ

Rüyasında komşu kadınlar toplanarak Hoca'yı yeniden evlendirmek istemişler. Bu bulduğumuz sana layık, evlen, demişler. Hoca kalkıp hanımını uyararak:

– Kalk, niye rahat uyuyorsun, hiçbir şeyden haberin yok, sırtını bana dönüp uyuma, git komşu kadınlarla konuş. Onlar bana tekrar evlenme teklifi getirdiler, hem de genç bir kızla. Sonra pişman olacaksın, söylemedin deme, ben seni uyarıyorum. Genç kadınla evlendikten sonra yaşlı kadına bakılmaz, demiş.

* * *

SAÇ SAKALDAN NEDEN DAHA ÖNCE BEYAZLADI?

Nasreddin Hoca yaşlanmaya başlayınca. İlk olarak saçları ağarmış. Sakalının ise bir tek kılı bile beyazlaşmamış. Bir gün berberde saçlarını kestirip sakalını düzeltirken, dostlarından biri sormuş:

– Hocam! Senin saçların hemen hemen tamamıyla beyazlaşmış. Sakalında ise bir tek beyaz kıl yok. Bunun hikmeti nedir acaba?

Hoca:

– Gayet basit, cevabını vermiş. Saçlarım sakalımdan yirmi yaş daha ihtiyar olduğu için.

* * *

SANA NE!

Nasreddin Hoca akşamüstü, yorgun argın evine gidiyordu. Yolda kendine vazife olmayan işlere burnunu sokmayı alışkanlık haline getirmiş biri karşısına çıkıp:

– Hoca Efendi, demin biri bir tepsi baklava ile buradan geçti, gözlerimle gördüm. Hoca, bu zevzekliğe kızmış. Yürümeye devam ederken adamı da terslemiş:

– Bundan bana ne?

Ama zevzek adam Hoca'dan ayrılmaya niyetli değilmiş.

– Sözümü tamamlamaya fırsat vermedin Hoca Efendi, demiş. Baklava tepsisini taşıyan kişi, sizin eve girdi.

Hoca bu haddini bilmeze son sözünü söylemiş:

– İyi, ama bundan sana ne!

* * *

SARHOŞ KADI

Hoca'nın memleketi olan Sivrihisar'ın bekri bir kadısı var imiş. Bir gün bağında sarhoş olup yatmış. Kavuğunu, binişini şuraya buraya atmış. Hoca da tilmizi İmad ile o gün seyrana çıkmış imiş. Kadının o halini görüp binişini almış, sırtına giymiş gitmiş. Kadı ayılıp binişini bulamayınca muhzıra:

— Bak göz kulak ol, bulursan al getir, der.

Muhzır, Hoca'nın sırtında görüp mahkemeye getirir. Bir muhakeme zamanına tesadüf eder. Hoca, kadıya:

— Dün İmad ile gezmeye çıktık, baktık ki bir bağda bir sarıklı adam sarhoş olmuş, kusmuş yatıyor. Ben de binişi aldım, sırtıma giydim. Buna şahit ve emare de gösterebilirim. Bulun sahibini vereyim, deyince kadı:

— Kim bilir hangi sefihtir! Hele sen afiyetle git, giydiğine bak, ben karışmam, demiştir.

* * *

SEN DE DÖRT AYAKLI OLURSUN

Hoca bir gün kaz pişirip Timurlenk'e götürmüş. Fakat yolda çok acıkınca, dayanamayıp kazın bir budunu koparıp yemiş. Timurlenk:

– Bunun bir bacağı nereye gitti, diye sormuş.

Hoca:

– Bizim diyarın kazları bir ayaklıdır, inanmazsan çeşme başında dikilen şu kazlara bak, demiş.

Timurlenk bir adamına emretmiş. Adam elindeki çomağı çeşme başında tek ayakları üzerinde dikilmiş duran kazlara fırlatmış. Kazlar birden iki ayaklı oluvermişler. Timurlenk onları Hoca'ya göstermiş. Fakat Hoca laf altında kalır mı? Hemen cevabı yapıştırmış:

– O çomağı sen yesen, sen de dört ayaklı olursun!

* * *

SENİNLE DE KONUŞULMUYOR Kİ

Nasreddin Hoca bir gün karısına:

- "Hatun" demiş, "Şu bizim komşu, çarıkçı, Mehmet Ağa'nın adı neydi?
- "Kendin söyledin ya, efendi" demiş karısı, "Mehmet Ağa."
- "Canım, dilim sürçtü işte... Ne iş yapar diyecektim." demiş Hoca.
- "A efendi" demiş karısı, "kendin çarıkçı demedin mi?"
- "Anlasana işte" demiş Hoca, "nerede oturuyor demek istedim."
- "Efendi, bugün sana ne oluyor?" demiş karısı "Komşu” dedin ya..."

Hoca artık sinirlenmiş.

- "Aman be kadın... Seninle de konuşulmuyor ki!

* * *

SİZİN EVE TAŞINMIYOR MUYUZ?

Bir gün, Nasreddin Hoca'nın evine hırsız girmiş. Hoca, gürültüden uyanmış. Bakmış ki, adamın biri, evin içinde, eline her geçeni çuvalına dolduruyor. Kapının arkasına geçip hırsızın işini bitirmesini beklemiş. Aradan bir süre geçmiş. Hırsız, alacağını aldıktan sonra dışarı çıkmış. Nasreddin Hoca da onun peşine takılmış. Hırsız çok geçmeden Nasreddin Hoca'nın ardı sıra geldiğini görmüş. Hayretle sormuş:

– Ne o Hoca Efendi? Gecenin bu saatinde, niçin peşimden geliyorsun?

Nasreddin Hoca gülümseyerek cevaplamış:

– Niçin olacak, bizim evdeki bütün eşyaları yüklenip buraya getirdiğine göre, sizin eve taşınmıyor muyuz?

* * *

SOLAK HAYVAN

Hoca bir ara kervanla uzun bir yolculuğa çıkmış. Bir sabah, erkenden herkes hayvanına binerken Hoca’ya da bir at göstererek:

–Haydi, sen de bin, demişler.

Hoca’nın aceleyle hayvana ters tarafından atladığını görenlerden biri:

–Efendi, bu ne şaşkınlık. Hayvana ters bindin! diye uyarıda bulununca Hoca yiğitliği bozmamak için:

–Hayır, ben ters binmedim. Hayvan solakmış. Benim bunda ne günahım var, cevabını vermiş.

* * *

SUBAŞININ EŞEĞİ

Eşeği kaybolan Subaşı, ateş püskürmüş:

-Çabuk benim hayvanımı bulun, yoksa karışmam! Diye bağırmaya başlamış. Herkesi bir telaş , bir korkudur almış. Eşeği aramak için dört bir tarafa dağılan Akşehirliler , yolda Hoca'ya rastlamışlar:

-Aman Hocam, bize yardım et. Yolda sahipsiz bir eşek bulursan hemen yakala n'olur.

-Eşek kimin?

-Subaşının. Demişler.

Hoca da: "Peki ararım" demiş ve türkü söyleye söyleye yolunu sürdürmüş. Karşısına çıkan bir köylü :

-Hocam, böyle türkü söyleyerek ne yapıyorsun? Deyince ,

Hoca:

-Subaşının kaybolan eşeğini arıyorum! Demiş. Adam , yine sormuş:

-Peki , böyle türkü söyleyerek eşek mi aranır a Hoca?

-El elin eşeğini elbette türkü söyleyerek arar...

* * *

SUDAN GELEN SELE GİDER

Nasreddin Hoca'nın mahallesinde hilekâr bir sütçü vardı. Süte su katarak halis süt diye satardı. Yaptığı yoğurt da, yoğurttan başka her şeye benzerdi. Hele kaymağı yağsız mı yağsızdı. Bu sütçü kendisine insanlar itimat etsinler diye, başına değirmen taşı kadar sarık sarar ve elinden de uzun bir tesbihi hiç eksik etmezdi. Bir sene, kış fazla oldu. Fırtına, yağmur ve sel her tarafı yıkıp götürdü. Bizim sütçü de, o sene iyi haberler almadı. Zira sürülerini seller götürmüş, ağılları da fırtınadan yıkılmıştı. Adam neye uğradığını bilememişti. Artık sütçünün eski neşesi yoktu. Dükkânında eski bolluk kalmamıştı.

Bir gün Hoca, bu sütçünün dükkânının önünden geçiyordu. Her zaman kendisine:

– Buyurunuz Hocam, diyen sütçü, ortalarda yoktu.

Dükkânda da eski neşeyi göremeyen Hoca:

– Heyyy, sütçü baba! Neredesin yahu, diye seslendi.

Biraz sonra, perişan kıyafetiyle, sütçü ortaya çıktı. Hoca hayret etti ve ona: – Ne oldu sana sütçü efendi? Benzin solmuş ve dükkânın da perişan olmuş, diye sordu.

Sütçü de başından geçen felaketleri birer birer anlattı. O anda Hoca, sütçünün bütün hilekârlıklarını gözünün önünden geçirdi ve ciddi bir tavırla:

– Sütçü baba! dedi. Bunlara katlanman gerek. Süte su kattığın günleri düşün de, hiç kederlenme. Çünkü sudan gelen sele gider.$kitap$, 813) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('nasreddin-hoca', 'tr', 6, $kitap$Tanrı Misafiri — Zelzele$kitap$, $kitap$TANRI MİSAFİRİ

Bir akşamüstü, onun bunun sırtından geçinmeye çalışan bir adam, Nasreddin Hoca'nın evinin önüne gelir, kapısını çalar, Nasreddin Hoca, pencereden seslenir:

– Kim o? Ne istiyorsun?

Adam:

– Benim Hoca Efendi, Tanrı misafiri, der.

Nasreddin Hoca, çok yakından tanıdığı bu yüzsüz adamı, başından savmak ister. Hemen aşağıya iner, kapıya çıkar.

Adama:

– Gel arkamdan. der. Bir süre yürürler. En sonunda, mahallenin camisinin önüne gelirler.

Nasreddin Hoca:

– Efendi, der adama. Sen yanlış kapıyı çaldın.

Adam şaşırıp kalır. Nasreddin Hoca'ya:

– Niçin yanlış kapı çalmışım, diye sorar.

Hoca güler:

– Madem ki Tanrı misafirisin. Al işte, Tanrı'nın evi, burada istediğin kadar kalabilirsin. Ne işin var, yoksul Hoca'nın evinde!

* * *

TARTILAN ET Mİ KEDİ Mİ

Hoca'nın canı et yemek ister. İki okka et alarak eve bırakır ve karısına akşama pişirmesini söyler. Hoca gün boyunca, akşama yiyeceği etin hayalini kurar, iştahı kesilmesin diye o gün öğle yemeği bile yemez. Aksilik bu ya, o gün öğle vakti Hoca'nın evine karısının akrabaları misafirliğe gelirler. Kadıncağız akrabalarına karşı küçük düşmemek için, Hoca'nın getirdiği eti onlara yedirir. Nasreddin Hoca akşam üzeri, eve gelip iştahla sofraya oturur. Ama önüne sade suda pişmiş bulgur pilavı konur. Hoca hem bozulur, hem de şaşırır:

– Et yemeği nerede, diye sorar.

Kadın, eti akrabalarına yedirdiğini söyleyemez. Bahane olarak:

– Kedi yedi, der. Hoca bu bahaneyi yutmaz. Hemen odanın bir köşesinde yatmakta olan kediyi alır, tartıya vurur. Kedi tam iki okka gelir.

Hoca, öfkeli bir sesle:

– Bak, hanım der. Kedi tam iki okka çekiyor. Ben de sana iki okka et bırakmıştım. Eğer bu iki okka çeken, kedi ise, et nerede? Yok, tarttığım et ise, kedi nerede!

* * *

TAVŞANIN SUYUNUN SUYU

Köylünün biri Hoca'ya bir tavşan getirir. Hoca, köylüyü elinden geldiği kadar yedirir, içirir. Bir hafta sonra aynı adam yine gelir. Hoca tanıyamaz.

– Geçen hafta size tavşan getiren köylüyüm, der.

Hoca yine güler yüz gösterip çorba çıkarır:

– Tavşan suyundan çorbaya buyurun! diye de ufak bir laf dokundurur.

Aradan birkaç gün geçer, üç köylü gelip hocaya misafir olmak isterler. Hoca:

– Siz kimlersiniz, diye sorar.

– Tavşan getiren köylünün komşusuyuz! derler.

Hoca, la havle çeke çeke bunlara da çorba çıkarır, misafir eder.

Ne var ki, bir hafta sonra yine birkaç kişi gelir. Hoca, bunlara kim olduklarını sorar.

– Tavşanı getirenin komşusunun komşusuyuz! derler.

Hoca bozulur. Ama belli etmez. Misafirlere:

– Hoş geldiniz! der.

Ancak, ortalık kararmadan yemek olarak önlerine bir tas su getirir. Köylüler tasa şaşkın şaşkın baktıktan sonra, bunun ne olduğunu sorarlar.

Hoca, yapılan bir iyiliği istismar eden bu insanlara, gereken dersi şu sözlerle verir.

– Ne olacak? Tavşanın suyunun suyudur.

* * *

TEKE BURCU

“Bir gün Hocaya: “Senin yıldızın nedir?” derler. Hoca: “Tekedir”der. “Ey efendi yıldızlarda teke yoktur” derler. Hoca: “Ben çocuk iken anam yıldızıma baktırdıydı da oğlaktır, dedilerdi” der. Hocaya: “Ey ama oğlak teke değildir” dediklerinde, Hoca: “Be şaşkınlar o günden bu güne dek kırk elli yıl oldu. Oğlak teke olmadı mı?

* * *

TERZİ

Annesi küçük Nasreddin'i terziye çırak olarak verir. Aradan iki yıl geçmiştir. Bir gün annesi oğlundan bir şeyler dikmesini isteyince, Nasreddin:

– Anneciğim şimdiye kadar işin yarısını öğrendim, bu ise dikilmiş şeyleri sökmektir. Ömrüm yeterse terzi amca elbise dikmeyi de öğretecek

* * *

TIP BİLGİSİ

Hoca’ya:

–Tıp bilir misin, demişler.

–Bilirim, demiş. Hem de şöyle ifade ederim: Ayağını sıcak tut, başını serin, Kendine bir iş bul, düşünme derin.

* * *

TİLKİ

Günün birinde Hoca komşu köyle gitmiş. Köye geldiğinde büyük bir heyecan varmış. Köylüler ona bir tilkinin birçok tavuğu, kazı, ördeği ve hindiyi yediğini anlatmışlar. Köylüler tilkiyi yakalamış, intikam almak için de hayvanı basit bir şekilde değil, aksine işkence yaparak öldürmek istemişler. Hoca'ya sormuşlar:

– Hoca, bize öğüt verir misin?

Hoca cevap vermiş:

– Evet, tabii arkadaşlar. Siz her şeyi bana bırakın.

Köylüler de Hoca'ya güvenmişler. Hoca paltosunu ve kavuğunu çıkarıp her ikisini de tilkiye giydirmiş. Daha sonra tilkiyi salıvermiş. Köylüler Hoca'ya sormuşlar:

– Neden böyle yaptın?

Hoca cevap vermiş:

– Korkmayın, ahali! Tilkiyi gören herkes onu imam zannedecek. Böylece birkaç gün aç kalacak.

* * *

UN HELVASI

Nasreddin Hoca, bir sohbet sırasında, un helvasını çok sevdiğini, ama bir türlü yemek kısmet olmadığını söyler. Orada bulunanlardan biri:

– Helva öyle zor pişirilecek bir şey değil, der.

Nasreddin Hoca, adamı doğrular:

– Çok haklısın, ama bir türlü pişirip yiyemedik işte! Bazen un bulundu, ama yağ bulunmadı. Sonra yağ bulundu, ama şeker bulunamadı.

Adam, Nasreddin Hoca’nın sözünü keserek:

– Peki Hoca’m! Bu üç şeyi bir araya getirmek mümkün olmadı mı hiç, diye sorar.

Nasreddin Hoca, bir süre acı acı gülümsedikten sonra şu cevabı verir:

– Bazen belki üçünün bir araya geldiği oldu ama, o zaman da ben helvanın yapıldığı yerde bulunamadım!

* * *

UYKUSU KAÇMIŞ DA

Bir yaz gecesi Hoca'nın uykusu kaçmış. Uykusuzluktan ve can sıkıntısından evde duramayınca kendini sokağa atmış. Yolda, nöbetçi subaşıya rastlamış.

Subaşı:

– Hoca, böyle gece yarısı burada ne arıyorsun, diye sorunca Hoca, esneyerek cevap vermiş:

– Hiç, uykum kaçtı da onu arıyorum!

* * *

UYURKEN FARE AĞZIMA KAÇTI

Nasreddin Hoca pazara giderken mahalleden şakacı biri yanına gelip:

-Efendim akşam uyurken fare ağzıma kaçtı. Bunun çaresi nedir?

-Çaresi kolay demiş Nasreddin Hoca, acıkmış bir kediyi ağzınıza sokup yut!

* * *

ÜÇ NESNE

Sarı Saltuk, Nasreddin'e Akşehir'de rastlar. Nasreddin, Saltuk'a altın, gümüş tabaklar içinde yiyecek ikram eder. Bu debdebe karşısında Sarı Saltuk, kendi kendine sorar:

-Bu adam acaba bu kadar serveti babasından miras mı aldı yoksa kendisi mi kazandı?

Misafirinin aklından geçenleri sezen Nasreddin der ki:

-Bütün bunlar babamdan kaldı. Benim, bu dünyaya gelirken getirdiğim ve bir gün dünyayı terk ederken de götüreceğim üç nesnedir.

Saltuk sorar:

-Bu üç nesne nedir?
-Bir sikimle iki taşağım.

Bu kaba sözler garibine gider ama düşüncesini yüksek sesle anlatmaya cesaret edemez, kendi kendine: "Böyle bilge bir adam manasız şeyler söylemez, her halde sözlerinin gizli bir manası vardır. Acaba ne demek istedi?" der. Nasreddin misafirinin aklından geçenleri sezer ve der ki:

-Kafanı boş yere yorma, söyleyeyim; bu üç şeyden maksadım: Birincisi iman, ikincisi amel, üçüncüsü de ihlâstır.

* * *

YA KOKUSU

Birisi Nasreddin Hoca’nın yanında otururken kazara seslice yellenmiş. Sonra kabahatini belli etmemek için ayağı ile tahtayı gıcırdatmış. Hoca demiş ki:

– Haydi sesini onun sesine benzettin diyelim. Ya kokusunu ne yapacaksın?

* * *

YABANCISIYIM

Bir gün Nasreddin Hoca, şehrinden pek fazla uzak olmayan bir köyü ziyaret etmiş. Gezerken bir köylü ona:

– Bugün günlerden hangi gündür, demiş.

Bizim Hoca:

– Bilmem ki! Ben buranın yabancısıyım.

* * *

YARASAYDI SAHİBİNE YARARDI

At nalının insanlara uğur getirdiğine inanan biri, Hoca'ya sormuş:

– Hocam, at nalı insana uğur getirirmiş, evin kapısına assak günah olur mu?

Böyle hurafelerin dine aykırı olduğunu her zaman anlatan hoca, bu sefer farklı bir yöntemle cevap vermiş:

– Eğer uğur getiriyorsa, asabilirsin. Ama bence getirmez. Çünkü atlarda bir değil, dört nal olmasına rağmen şimdiye kadar bir faydası olduğunu görmedim, aksine akşama kadar yediği kamçının, taşıdığı yükün ve koşturulduğu yolun hesabı yoktur.

* * *

YAS

Hoca'nın tavuğu kaybolmuş. Bir siyah bez bulmuş, parça parça kesmiş, her parçayı delip diğer tavukların boynuna takmış. Bunları görenler,

– Hoca demişler, bu ne?

– Analarının yasını tutuyorlar, demiş.

* * *

YAŞI HAKKINDA MI?

Bir komşusu Hoca'ya koşa koşa gelmiş:

– Aman Hoca! Bizim evde karılarımız kavga ediyorlar, çabuk gel, demiş.

Hoca hiç aldırış etmeden şöyle sormuş:

– Yaş hakkında mı, yoksa görünüş hakkında mı?

– Hayır, başka bir şey hakkında, diye cevaplandırmış komşu!

– Öyle ise evine git ve merak etme şimdiye kadar çoktan barışmışlardır.

* * *

YE KÜRKÜM YE

Akşehir'in beyleri Hoca'yı yemeğe davet etmişler. Hoca nereden bilsin; davete, günlük kıyafetiyle katılmış. Katılmış ama ne hoş geldin, ne sefa getirdin diyen var. Herkes, allı pullu kıyafetlilere el pençe duruyormuş. Hoca, bir koşu evine giderek, sandıktaki işlemeli kürkünü giyip yemeğe geri dönmüş. Az evvel hoş geldin bile demeyenler, önünde yerlere kadar eğilmişler. Hoca'yı, yere göğe sığdıramayıp baş köşeye oturtmuşlar. Kuzunun en hasını önüne koymuşlar. Herkes Hoca'nın yemeğe başlamasını bekliyormuş. Hoca, bir taraftan kürkünün kolunu sofrada sallamaya, bir taraftan da "Ye kürküm ye, ye kürküm ye!" demeye başlamış.

– İlahi Hoca, demişler, kürkün yemek yediğini kim görmüş?

Hoca taşı gediğine koymakta gecikmemiş:

– Kürksüz adamdan sayılmadık… İtibarı o gördü, yemeği de o yesin.

* * *

YEMESİ KOLAY OLSUN DİYE

Timur’un defterdarı hesapta bir yanlışlık yapar. Bunun üzerine Timur o defterdara kâğıtları yedirir ve işten kovar. Yerine Nasrettin Hoca’yı alır. Hoca hesapları yufka üzerinde yapmaya başlar. Timur bunu görür ve sebebini sorar. Hoca aynen şu cevabı verir:

–Yemesi kolay olsun diye!

* * *

YENİSİ

Günün birinde Hoca’nın karısı ölür. Fakat Hoca’da ciddi bir üzüntü belirmez. Bir müddet sonra eşeği de ölünce hoca yas tutmaya başlar. Bu işe şaşıran komşuları sorar:

– Bu nasıl iş Hocam, karının öldüğüne bu kadar üzülmedin, eşeğin öldü bir haftadır ağzını bıçak açmıyor?

Hoca:

– Karım öldüğünde hepiniz, “Üzülme daha genç ve güzel yeni bir hatun buluruz.” diye beni teselli ettiniz, fakat hiç kimse yeni bir eşek alalım demiyor.

* * *

YİNE DÖVÜLMEDİ

Nasreddin Hoca bir gün yine kızıp karısına bir tokat atmış ve karısı oracıkta vefat etmiş. Hoca karısına daha çok darılıp:

- Yine dövülmedi bu avrat, demiş.

* * *

YORGAN GİTTİ KAVGA BİTTİ

Nasreddin Hoca, bir kış günü, gece yarısı, kapısının önünde bir gürültü duymuş. Soğuktan dolayı yorganını sırtına alarak dışarı çıkmış. Birkaç kişinin kavga ettiğini görmüş. Hemen yorganını bir kenara bırakarak onları ayırmaya girişmiş. Bu arada açıkgözün birisi, Nasreddin Hoca'nın yorganını çalıp kaçmış. Az sonra Hoca'nın da gayretleriyle kavga bitmiş, taraflar barışmış. Ama Nasreddin Hoca, evine yorgansız dönmüş.

Karısı:

– Kavga neden çıkmış, öğrendin mi, diye sormuş Hoca'ya.

Nasreddin Hoca, gülerek cevaplamış:

– Hatun, ne sorup duruyorsun. Kavga bizim yorgan yüzündenmiş. Yorgan gitti, kavga bitti işte.

* * *

YUNUS PEYGAMBER

Nasreddin'in babası, evlerine üç tane pişmiş balık getirmiş.

Nasreddin'in annesi:

–Balıkları Nasreddin gelmeden yiyelim, gelirse rahat yiyemeyiz, demiş. Tam o sırada Nasreddin kapıyı vurmuş, annesi iki balığı tahtanın altına gizlemiş ve sadece bir balığı görünür bir yere koymuş. Nasreddin bu olayları kapının arasından görmüş ve içeri girmiş. Nasreddin'in babası, konuyu dağıtmak için:

–Sen Yunus Peygamber hikâyesini duymuş muydun, diye sormuş.

–Benim bunu balıktan sormam gerekiyor, diyerek Nasreddin cevap vermiş ve balığın ağzına kulağını dayayıp:

–Bu balık, “Yunus Peygamber zamanında ben küçüktüm, bu soruya tahtanın altındaki balıklar cevap verir.” dedi, demiş.

* * *

ZAMAN HESABI

Nasreddin mektepte okurken molla, öğrencilerine tabiatta yaşayışın, mevsimlerin, gündüzle gecenin izlenişi gibi konuları anlatırken:

–Şimdi yaz, gün uzayıp gece de kısalır. Yine bir ay sonra bahar mevsiminde ise gündüz bir saat uzar, demiş.

Bir ay geçtikten sonra tekrar derste mevsimlerle ilgili konuşurken molla, Nasreddin'e:

–Sen söyle, bir gece gündüz kaç saattir, diye sormuş.

Nasreddin:

–Bir gece gündüz başka zamanlar yirmi dört saat olsa da, bugünler yirmi beş saat, diye cevap vermiş.

* * *

ZELZELE

Nasreddin Hoca, bir gün tarlasından evine dönerken yolda çok şiddetli bir yer sansıntısı olur. Hoca, hemen eşeğinden yere inip secdeye kapanır. Hoca'yı bu halde görenler:

– Hocam, neden böyle aniden secdeye kapandın, diye sorarlar.

Hocanın cevabı hazırdır:

– Bu zelzelede bizim kulübe sanırım yıkılmıştır. O esnada, ya ben içinde olsaydım? Allah'a onun için secdeye kapanıp şükrettim.$kitap$, 725) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- yunus-emre (6 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('yunus-emre', $kitap$Yunus Emre$kitap$, array['siir', 'klasik', 'felsefe']::text[], '#3E5A3A', '#EEF5EB', null, $kitap${"tr": "\"Gelin tanış olalım\" diyen Yunus Emre'nin sevgi, ölüm ve hakikat üzerine 90'dan fazla şiiri ve ilahisi (13. yüzyıl).", "en": "More than 90 poems and hymns on love, death and truth by Yunus Emre, the 13th-century mystic poet of Anatolia.", "uz": "Yunus Emroning muhabbat, oʻlim va haqiqat haqidagi 90 dan ortiq sheʼr va ilohiylari (XIII asr)."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('yunus-emre', 'tr', $kitap$Şiirler$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'yunus-emre' and lang = 'tr' and idx >= 6;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yunus-emre', 'tr', 0, $kitap$Âdem Oğlu — Ben Bir Aceb İle Geldim$kitap$, $kitap$ÂDEM OĞLU

Miskin Âdem oğlanı, nefse zebun olmuşdur
Hayvan canavar gibi, otlamağa kalmıştır

Hergiz ölümün sanmaz, ölesi günin anmaz
Bu dünyadan usanmaz, gaflet önin almışdur

Oğlanlar öğüt almaz, yiğitler tevbe kılmaz
Kocalar taat kılmaz, sarp rüzgâr olmuştur

Beğler azdı yolundan, bilmez yoksul halinden
Çıktı rahmet gölünden, nefs gölüne dalmışdur

Yunus sözi alimden, zinhar olma zalimden
Korkadurın ölümden,cümle doğan ölmüşdür.

* * *

AH N'İDEYİM ÖMRÜM SENİ

Ömrüm beni sen aldadın
Ah n'ideyim ömrüm seni
Beni deprenimez kodun
Ah n'ideyim ömrüm seni

Benim derdim hey sen idin
Canım içinde can idin
Hem sen bana sultan idin
Ah n'ideyim ömrüm seni

Gönlüm sana eğler idim
Gül deyüben yiyler idim
Garipseyip ağlar idim
Ah n'ideyim ömrüm seni

Gider imiş bunda gelen
Dünya işi cümle yalan
Ağlar ömrüm yavı kılan
Ah n'ideyim ömrüm seni

Hayrım şerrim yazılısar
Ömrüm ipi üzüliser
Gidip suret bozulısar
Ah n'ideyim ömrüm seni

Bari koyuban kaçmasan
Göçgüncü gibi geçmesen
Ölüm şarabın içmesen
Ah n'ideyim ömrüm seni

Bir gün ola sensiz kalam
Kurda kuşa öyün olam
Çürüyüben toprak olam
Ah n'ideyim ömrüm seni

Miskin Yunus bilmez misin
Yoksa nazar kılmaz mısın
Ölenleri anmaz mısın
Ah n'ideyim ömrüm seni

* * *

AHIR ZAMAN

İşidün ey ulular,
Ahır zaman olusar,
Sağ müslüman seyrekdür,
Ol da güman olusar.

Danışman okur tutmaz,
Derviş yolun gözetmez,
Bu halk öğüt işitmez,
Ne sarp zaman olısar.

Gitti beyler mürveti,
Binmişler birer atı,
Yediğü yoksul eti,
İçtiğü kan olısar.

Ne acayip sergüzeştler,
Bağrım dolu serzenişler,
Durmaz akar kanlı yaşlar,
Aksa gerek şimden gerü.

Bu eser telif hakları sahibi tarafından, serbestçe kullanılmak üzere kamu malı olarak kullanıma sunulmuştur veya telif hakkı gerektiren orijinalliğe sahip değildir veya kamuya ait ortak bir simge olması sebebiyle telif hakkı korumasına sahip olmadığından Copyleft ile etiketlenmiştir.

Telif hakları ayrıntılı bilgi için Yardım:Telif sayfası incelenebilir

Eser ile ilgili yorum yapmak veya bilgi vermek isterseniz lütfen maddenin tartışma sayfasını kullanınız

* * *

ARİFLER ORTASINDA

Arifler ortasında Sufilik satmayalar
Cun Sufiye ihlas oldu, Aşka riya katmayalar
Ya gel bildiğinden eyit, yahut bilenlerden işit
Teslimin ucun tutup, hiç sözü uzatmayalar

Kuran'ı virip idi, gönüle evim dedi
Gönül ev ıssın bilmez ademden tutmayalar
Mumsuz baldır şeriat, tortusuz yağdır tarikat
Dost için balı yağa ne için katmayalar

Evvel Adem yanıldı, uçmakta buğday yedi
İşi Hak'tan bilenler şeytandan tutmayalar
Şirin huylar eyleğil, tatlı sözler söyleğil
Sohbetlerde Yunus'u hergiz unutmayalar

* * *

ÂŞIK MIDIR

Canını aşk yoluna vermeyen âşık mıdır
Cehdeyleyip ol dosta ermeyen âşık mıdır
Dost sevgisin gönülde, can ile berkitmeyen
Tul-i emel defterin dürmeyen âşık mıdır

Nefs arzusundan geçip, aşk kadehinden içip
Dost yoluna er gibi, durmayan âşık mıdır
Dün ü gün ü riyazetde halvetlerde diz çöküp
Sohbetlerde baş çatıp, durmayan âşık mıdır

Yunus imdi ol dostun, cefasına sabreyle
Yüreğine aşk odun, Urmayan âşık mıdır

* * *

ÂŞIKLARA DİN NE HACET

Din u millet sorar isen, âşıklara din ne hacet
Âşık kişi harab olur, harab bilmez din diyanet
Âşıkların gönlü gözü maşuk diye gitmiş olur
Ayruk surette ne kalır kim kılısar zühd u taat

Taat kılan uçmağ için din tutmayan tamu için
Ol ikiden farig olur, neye benzer bu işaret
Her kim dostu sever ise, dosttan yana gitmek gerek
İşi gücü dost olucak, cümle işten olur azat

Onun gibi maşukanın haberini kim getirir
Cebrail-i Mürsel sığmaz, böyle olundu işaret
Soru hesap olmayısar, dünya ahret kovana
Münker u nekir ne sorar terkolucak cümle murad
Havf u reca gelmez onda varlık yokluk bırakana
İlm u amel sığmaz onda ne terazi var ne sırat

Ol kıyamet pazarında her bir kula BAŞ kaygısı
Yunus sen âşıklar ile hiç görmeyesin kıyamet

* * *

AŞK

İşitin ey yarenler, kıymetli nesnedir aşk
Sultanları kul eyler, hikmetli nesnedir aşk
Akilleri şaşırır deryalara düşürür
Kayaları söyletir, kuvvetli nesnedir aşk

Aşksızlara verme öğüt, öğüdünden ala değil
Aşksız adem hayvan olur, hayvan öğüt bilir değil

* * *

AŞK BAHRİSİ

Benem ol aşk bahrisi denizler hayran bana
Derya benim katremdir zerreler umman bana
Kafdağı zerrem değil ay u güneş bana
Haktır aslım şek değil, mürşittir Kur'an bana

Yok iken ol barigâh, var idi ol padişah
Ah bu aşk elinden ah, dert oldu derman bana
Adem yaratılmadan can kalıba girmeden
Şeytan lanet olmadan arş idi seyran bana

Yaratıldı Mustafa, yüzü gül gönlü safa
Ol kıldı bize vefa, ondandır ihsan bana
Şeriat ehli ırak eremez bu menzile
Ben kuş dilin bilirim, söyler Süleyman bana
Yunus bu halk içinde eksikliktir Hak bilir
Divane olmuş çağırır, dervişlik buhtan bana

* * *

AŞK BEZİRGANI

Harici video
Aşk Bezirganı (Ender Doğan)
Aşk Bezirganı (Nağmeden Gönüle programı)
Aşk Bezirganı (koro)
Aşk Bezirganı
Aşk Bezirganı (Ahmet Hakkı Turabi)
Aşk Bezirganı (The Secret Ensemble feat. Mahsa Vahdat)

Aşk bezirganı, sermaye canı
Bahadır gördüm, cana kıyanı

Zehi bahadır can terkin urur
Kılıç mı keser himmet giyeni

Kamusun bir gör, kemterin er gör
Alu görmegil, palas giyeni

Tez çıkarırlar fevkal'ulaya
Bin İsa gibi dünya yakanı

Tez indirirler tahtesseraya
Bir Karun gibi dünya kovanı

Aşık olanın nişanı vardır
Melamet olur belli beyanı

Zühdüm var deyu ta'n eylemegil
Merdut ederler mağrur olanı

İlmim var deyu mağrur olmagil
Hak kabul etti kefen soyanı

Atlası kodu, abalar geydi
İbrahim Ethem Sırdan duyanı

Çün Mansur gördü, Ol benem dedi
Od'a yaktılar, işittik anı

Od'a yandırdın, külün savurdun
Öyle mi gerek Seni seveni

Zinhar ey Yunus, gördüm demegil
Od'a yakarlar gördüm deyeni

* * *

AŞK İMAMDIR BİZE

Aşk imamdır bize, gönül cemaât,
Kıblemiz dost yüzü daimdir salât.

Dost yüzün görücek, şirk yağmalandı,
Anınçün kapıda kaldı şeriat.

Gönül secde kılar, dost mihrabında,
Yüz yere vuruban eder münacat.

Münacat gibi vakt olmaz arada,
Kim ola dost ile bu demde halvet.

Biz kimse dinine hilaf demeziz,
Din tamam olucak doğar mûhabbet.

Erenler nefesi devletli rumûz,
Onunla fitneden olduk selâmet,

Kalu bela dedik evvel ki demde,
Dahi bugündür o dem-ü bu saat.

Derildi beşimiz, bir vakte geldi,
Beşi bir eyleyip, kim kıla tâat.

Şeriat eydur, sakın şartı bırakma,
Şart ol kişiye kim ede hiyanet.

Doğruluk bekleyen dost kapısında,
Gümansız ol bulur ilâhi devlet.

Yunus ol kapıda kemine kuldur,
Ezelden ebede dektir bu izzet.

* * *

AŞK MAKAMI

Aşk makamı âlidir, aşk kadim ezelidir
Aşk sözünü söyleyen, cümle kudret dilidir
Diyen o, işiten o, gösteren o
Her sözü söyleyen o, suret can menzilidir

Suret söz kanda buldu, söz sahibi kaçan oldu
Surete kendi geldi, dil hikmetin yoludur
Bu bizim işretimiz, oldur bu lezzetimiz
İçip esridiğimiz, aşk şerbeti gölüdür
Yunus sözünde yalan, görmedi mumin olan
Ömrün zülmete salan, marifet yoksuludur

* * *

AŞK ODU

Aşkın odu ciğerimi, Yaka geldi yaka gider;
Garip başım bu sevdayı, çeke geldi çeke gider;

Kâr etti firak canıma, Âşık oldum canânıma;
Aşk zincirin dost boynuma, Taka geldi taka gider.

Sadıklar durur sözüne, Gayri görünmez gözüne;
Bu gözlerim dost yüzüne, Baka geldi, baka gider;

Bülbül eder ah-ü figan, Hasret ile yandı bu can;
Benim gönülcüğüm ey can, Çıka geldi, çıka gider.

Arada olmasın naşı, Onulmaz bağrımın başı;
Gözlerimin kanlı yaşı, Aka geldi aka gider;

Miskin Yunus'un sözleri, Efgan eder bülbülleri;
Dost bahçesinde gülleri, Koka geldi koka gider.

* * *

AŞK VER BANA

İlahi bir aşk ver bana, kandalığım bilmeyeyim
Yavı kılayım ben beni, isteyiben bulmayayım
Al gider benden benliği, doldur içime şenliği
Diriliğimde öldür beni, varıp orda ölmeyeyim

Bülbül olup öteyim, dost bahçesinde yatayım
Gül oluben açılayım, ayruk dahi solmayayım
Aşkdır derdin dermanı, aşk yoluna koydum canı
Yunus Emre eydur bunu, bir dem aşksız olmayayım.

* * *

AŞKIN ALDI BENDEN BENİ

— 4 —

Aşkın aldı benden beni bana seni gerek seni
Ben yanaram dün ü günü bana seni gerek seni
Ne varlığa sevinirem ne yokluğa yerinürem
Aşkın ile avunuram bana seni gerek seni
Aşkın âşıklar öldürür aşk denizine daldırır
Tecelliyile doldurur bana seni gerek seni
Aşkın şarabından içem Mecnun olup dağa düşem
Sensin dün ü gün endişem bana seni gerek seni
Sofilere sohbet gerek ahilere ahret gerek
Mecnun’lara Leylâ gerek bana seni gerek seni
Eğer beni öldüreler külüm göğe savuralar
Toprağım anda çağıra bana seni gerek seni
Yunus dürür benim adım gün geldikçe artar odum
İki cihanda maksudum bana seni gerek seni

—4—
Aşkın aldı beni benden

Bana seni gerek seni
Ben yanarım dünü günü
Bana seni gerek seni

Ne varlığa sevinirem
Ne yokluğa yerinirem
Aşkın ile öğünürem
Bana seni gerek seni

Âşıklara sohbet gerek
Zâhidlere cennet gerek
Mecnunlara Leylâ gerek
Bana seni gerek seni

Eğer beni öldüreler
Külüm göğe savuralar
Toprağım anda çağırır
Bana seni gerek seni

Cennet cennet dedikleri
Bir ev ile birkaç huri
İsteyene ver anları
Bana seni gerek seni

YUNUS dürür benim adım
Dün gün artar benim derdim
İki cihanda maksudum
Bana seni gerek seni

* * *

AŞKIN OKU

Dost senin aşkın oku key katı taştan geçer
Aşkına düşen kişi can ile baştan geçer
Dün ü günü zar olur aşkın ile yar olur
Endişesi sen olan, cümle tesvişten geçer

Aşkına düşenlerin, yüreği yanar olur
Kendini sana veren, düğeli işten geçer
Dünyanın muhabbeti agülü aşa benzer
Ahırın sanan kişi, agülü aştan geçer

Başında aklı olan, ücrete amel etmez
Hurilere aldanmaz, göz ile kaştan geçer
Yunusun gönlü gözü, doludur Hak sevgisi
Sohbet ihtiyar eden, yad u bilişten geçer

* * *

AŞKLA GELEN ERENLER

Aşkla gelen erenler içer aguyu nuş eder
Topuğa çıkmayan sular, deniz ile savaş eder
Bu sohbete gelmeyenler, Hak nefesi almayanlar
Sürün onu burdan gitsin, durur ise çok iş eder

Cahildir mâni'den almaz oturur kararı gelmez
Öleceğini hiç sanmaz, yüzbin yıllık teşviş eder
Dağ ne kadar yüksek ise yol onun üstünden aşar
Yunus Emre'm yolsuzlara yol gösterdi vu hoş eder

* * *

AYETLER İLE BİLİNEN

Ayetler ile bilinen, Her yerde hazır bulunan
Cennet içinde salınan, Hasan ile Hüseyin'dir

Bundan Âşura eyleyen, Hem ruhunu şâd eyleyen
Anda şefaât eyleyen, Hasan ile Hüseyin'dir

Muhammed'dürür dedesi, Gayet oldu ol gün ıssı
Evliyâlar ser-çeşmesi, Hasan ile Hüseyin'dir

Kanlı gömleğini alan, Düşmanına karşı duran
Yezid'e kılıçlar salan, Hasan ile Hüseyin'dir

Yunus eyder onda kalan, Bu dünyanın sonu viran
Kerbelâ'da şehit olan, Hasan ile Hüseyin'dir

* * *

BANA NAMAZ KILMAZ DİYEN

Bana namaz kılmaz diyen
Ben kılarım namazımı
Kılarısam kılmazısam
Ol Hak bilir niyazımı

Hak'tan ayrı kimse bilmez
Kâfir müselman kimdürür
Ben kılarım namazımı
Hak geçirdiyse nazımı

Ol nazı dergâhtan geçer
Ma'ni şarabından içer
Hicabsız can gözüm açar
Kendisi siler gözümü

Gizli sözü şerheyleyip
Türlü nükteler söyleyip
Değme arif şerhetmeye
Bu benim gizli razımı

Sözüm ma'nisine erin
Bi-nişandan haber verin
Dertli âşıklara sorun
Bu benim dertli sözümü

Dost isteyen gelsin bana
Göstereyim dostu ona
Budur sözüm önden sona
Ben bilirim kend’özümü

Yunus şimdi söyle sözün
Münkir ister istemesin
Pişir kurtar kendi özün
Arifler tatsın tuzunu

* * *

BEN BİR ACEB İLE GELDİM

Ben bir aceb ile geldim kimse hâlim bilmez benim
Ben söylerem ben dinlerem kimse dilim bilmez benim
Benim dilim kuş dilidir benim ilim dost ilidir
Ben bülbülem dost gülümdür bilin gülüm solmaz benim

Ol dost bana gelsin demiş sundum kadeh alsın demiş
Aldım kadeh içtim şarab ayruk gönlüm ölmez benim
Ne Tür'üm var ne durağım hiç yerde yoktur kararım
Hakk'a münacaat etmeye belli yerim olmaz benim

Sor durduğum yeri bana gelirsen gösteren sana
Bir zerrece Hak'tan ayrı gözüm nesne görmez benim
Tur dağında bir tecelli gör Musi'ye neler kıldı
Yunus eydur Hak katında sözüm geri kalmaz benim$kitap$, 725) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yunus-emre', 'tr', 1, $kitap$Ben Yürürüm Yana Yana — Dertli Dolap$kitap$, $kitap$BEN YÜRÜRÜM YANA YANA

— 3 —

Ben yürürem yana yana
Aşk boyadı beni kana
Ne âkilem ne divane
Gel gör beni aşk neyledi

Gâh eserim yeller gibi
Gâh tozarım yollar gibi
Gâh çağlarım seller gibi
Gel gör beni aşk neyledi

Ben yürürem elden ele
Dost sorarım dilden dile
Gurbette halim kim bile
Gel gör beni aşk neyledi

Benzim sarı gözlerim yaş
Bağrım yara ciğerim taş
Halim bilen derdli kardaş
Gel gör beni aşk neyledi

Aşkın beni mest eyledi
Aldı gönlüm hast-eyledi
Öldürmeğe kast eyledi
Gel gör beni aşk neyledi

Ben YUNUS-i biçareyim
Aşk elinden avareyim
Baştan ayağa yareyim
Gel gör beni aşk neyledi

* * *

BENEM OL AŞK BAHRİSİ

—1 —

Benem ol aşk bahrısı denizler hayran bana
Deryâ benim katremdir zerreler umman bana
Kaf dağı zerrem değil ay ü güneş bana kul
Hak’dır aslım şek değil mürşiddir Kur’an bana
Çün dosta gider yolum mülk-i ezeldir ilim
Aşkdan söyler bu dilim aşk oldu seyran bana

Yoğiken ol bârigâh varidi ol pâdişâh
Ah bu aşk elinden ah derd oldu derman bana
Âdem yaradılmadan can kalıba girmeden
Şeytan lâ’net olmadan arş idi seyran bana
Yaradıldı Mustafâ yüzü gül gönlü safâ
Ol kıldı Hak’ka vefâ andandır ihsan bana
Âşık halden bilmeyen ya delidir ya diri
Ben kuş dili bilürem söyler Süleyman bana
Şeriat ehli ırak iremez bu menzile
Aslım Hak’dır şek değil Mürşidim Kur’an bana
Yunus bu halk içinde eksiklidir Hak bilür
Dîvane olmuş çağırır dervişlik Bühtan bana

* * *

BENİM CANIM UYANIKTIR

Benim canım uyanıktır dost yüzüne bakan benem
Hem denize karışmağa ırmak olup akan benem
Irmak gibi ben çağlaram geh gülerem geh ağlaram
Nefsin ciğerin doğraram kibr u kini yıkan benem

Kırdım bu nefsin çerisin bir itdim burc u barusun
Pak eyledim içerisin milketini yuyan benem
Ben hazrete tutum yüzüm ol aşk eri açtı gözüm
Gösterdi bana kendozum ayet-i kul denen benem

Şah didarın gördüm ayan hiç gumansuz belli beyan
Kafir ola inanmayan ol didara bakan benem
Benim durur bu cümle iş hikmetimle yaz u kış
Ben bilirim yad u biliş ırılmadan duran benem

Bu cümle canda oynayan damarlarımda kaynayan
Kulli dillerde söyleyen kulli dili diyen benem
Nemrud odun İbrahim'e ben bag u bostan eyledim
Küfür yüzünden doğuban gene ödü yakan benem

Ol Hallac-ı Mansur ile söyler idim enel Hakk'ı
Benem gi'nönün boynuna dar urganın takan benem
Ol Hak habibi Mustafa mi'raca edicek sefer
Ol dem canım hak eyledim ol sırrı duyan benem

Şimdi adım Yunus durur ol demde İsmail idi
Ol dost için Arafat'a kurban olup çıkan benem
Cerh benim hükmümdedir her kanda ben oturmusam
Mülk benim elimdedir yıkan benem yapan benem

Sa'd benem said benem Yunus dahi benimledir
İlm-i ledundur ustadım ol esrarı duyan benem

* * *

BİR KEZ GÖNÜL YIKTIN İSE

Bir kez gönül yıktın ise
Bu kıldığın namaz değil
Yetmişiki millet dahi
Elin yüzün yumaz değil

Yol odur ki, doğru vara
Göz odur ki, Hakkı göre
Er odur ki alçak dura
Yüceden bakan göz değil

* * *

BİR KEZ YÜZÜN GÖREN SENÜN ÖMRÜNCE HİÇ UNUTMAYA

Bir kez yüzün gören senün 'ömrünce hîç unutmaya
Tesbîhi sensin dilinde ayruk nesne eyitmeye

Tâ'atuna turan zâhid nazaruna irerise
Tesbîhini unıdup ol ayruk secde de itmeye

Agzına şekker aluban gözleri sana tuş olan
Unıda şekkerini ayruk çeyneyüben yutmaya

Görse yüzün nûrınun balkıdugını gelüp
Ayın on dördi gicesi senden sebak itmeye

Ben seni sevdügüm içün eger bahâ dirlerise
İki cihân milkin virem dahı bahâsı yitmeye

İki cihân toptolu bâg u bostân olurısa
Senün kokundan eyü gül bostân içinde bitmeye

Gül ü reyhânun kokusı 'âşıkıla ma'şûkadur
'Âşık olanun ma'şûkı hergiz öginden gitmeye

İsrâfil sûrın urıcak mahlûkât turugelicek
Senün ününden artuk hîç kulagum işitmeye

Zühre yire inübeni sazın nüvaht eylerise
'Âşıkun 'işreti sensüz gözi ol yana gitmeye

N'ider 'âşık hânumânı sensüz cihânı yâ cânı
İki cihân fidâ sana kimsene gümân dutmaya

Sekiz Uçmagun Hûrîsi eger bezenüp geleler
Senün sevgünden özgeyi gönlüm hîç kabûl itmeye

Bu dünyede ne ola kim âhiretde ol olmaya
Hûrıla Gılmân gelicek 'âşık elin uzatmaya

Yûnus seni seveliden beşâret oldı cânına
Her dem yeni dirlikdedür hergiz 'ömrin eskitmeye

* * *

BİR NAZARDA KALMAYALIM

Bir nazarda kalmayalım gel dosta gidelim gönül
Hasret ile ölmeyelim gel dosta gidelim gönül
Gel gidelim can durmadan suret terkini urmadan
Araya düşman girmeden gel dosta gidelim gönül

Gel gidelim kalma ırak dost için kılalım yarağ
Şeyhin katındadır durak gel dosta gidelim gönül
Terk edelim il u şarı dost için kılalım zarı
Ele getirelim yarı gel dosta gidelim gönül

Bu dünyaya kanmayalım fanidir aldanmayalım
Bir iken ayrılmayalım gel dosta gidelim gönül
Biz bu cihandan göçelim ol dost iline uçalım
Arzu hevadan geçelim gel dosta gidelim gönül

Kılavuz ol sen bana günilelim dosttan yanate
Bakmayalım önden sona gel dosta gidelim gönül
Bu dünya olmaz payidar aç gözünü canın uyar
Olgıl bana yoldaş u yar gel dosta gidelim gönül

Ölüm haberi gelmeden ecel yakamız almadan
Azrail hamle kılmadan gel dosta gidelim gönül
Gerçek erene varalım Hakk'ın haberin soralım
Yunus Emre'yi bulalım gel dosta gidelim gönül

* * *

BİR SAKİDEN İÇTİK ŞARAP

— 5 —

Bir sâkiden içdik şarap arşdan yüce meyhânesi
Ol sâkinin mestleriyüz canlar anın peymânesi
Aşk oduna yananların külli vücudu nûr ola
Ol od bu od’a benzemez hiç belürmez zebânesi

Bizim meclis mestlerinin demleri Enelhak olur
Yüz Hallac-ı Mansur gibi anın kemin dîvânesi
Ol meclis ki bizde vardır bunda ciğer kebâb olur
Ol şem’a kim bizde yanar ay ü güneş pervânesi
Bizim meclis Bekrîleri şol Şâh-ı Edhem gibidir
Belh şehrinde yüz bin ola her gûşede vîrânesi
Yunus bu cezbe sözlerin câhillere söylemegil
Bilmez misin câhillerin niçe geçer zamânesi

* * *

BİR SUALİM VAR SANA

Bir sualim var sana,

Ey dervişler gecesi.

Şehit vermek yulha benim hecesi,

Marifetin sonrası her şekilde.

İkincisi tarikat buldu al beni bakmaya.

Üçüncüsü marifet buldu zeni sakmaya.

Cümle vücutta buldu.

* * *

BİZ DÜNYADAN GİDER OLDUK

Biz dünyadan gider olduk
Kalanlara selâm olsun
Bizim için hayır dua
Kılanlara selâm olsun

Ecel büke belimizi
Söyletmiye dilimizi
Hasta iken halimizi
Soranlara selâm olsun

Tenim ortaya açıla
Yakasız gömlek biçile
Bizi bir âsan vechile
Yuyanlara selâm olsun

Sela verin kastımıza
Gider olduk dostumuza
Namaz için üstümüze
Duranlara selâm olsun

Eceli gelenler gider
Hepsi gelmez yola gider
Bizim halimizden haber
Soranlara selâm olsun

Derviş Yunus söyler sözün
Yaş doludur iki gözün
Bilmiyen ne bilsin bizi
Bilenlere selâm olsun.

* * *

BU BİR ACAİB HALDİR

Bu bir acaip haldir bu hale kimse ermez
Alimle davi kılar, Veli değme göz görmez
İlm ile hikmet ile, kimse ermez bu sırra
Bu bir acaib sırdır, ilme kitaba sığmaz

Alem ilmi okuyan, dört mezhep sırrın duyan
Aciz kaldı bu yolda, bu aşka el uramaz
Yunus canını terk et, bildiklerini terk et
Fena olmayan suret, şahına vasıl olmaz

* * *

BU ZAMANDA MÜSLÜMANLAR

Müslümanlar zamane yatlı oldu
Helal yenmez, haram kıymetli oldu
Fakirler miskinlikten çekti elin
Gönüller yıkıben heybetli oldu

Peygamber yerine geçen hocalar
Bu halkın başına zahmetli oldu
Yunus gel aşık isen tevbe eyle
Nasuh'a tevbe ucu kutlu oldu

* * *

BULDUK OL CÂNI

Aşk ile ister idik yine bulduk ol cânı
Gömlek edinmiş giyer suret ile bu teni
Girmiş surette geçer, cümle işleri düzer
Geri kendiye söyler, gevher ile bu kanı

Bu dünya bir pazardır, suretler dükkan olmuş
Bu dükkana giriben, oldur satan bu kanı
Bir niceler kayırır, bunca malım kaldı der
Veren oldur alan ol, sormaz nedir ziyanı
Yunus imdi sen senden, ayrı değilsin candan
Sen sende bulmaz isen, nerde bulasın ânı

* * *

CAN İÇİNDE CAN OL

Can olgil can içinde, kalma guman içinde
İstediğin bulasın, yakın zaman içinde
Rüku secde de kalma, Ameline dayanma
İlm u amel gark olur, naz u niyaz içinde

İkiligi terketgil birlik makamın tutgil
Canlar canın bulasın, işbu dirlik içinde
Şeriat korucudur, hakikat ordusunda
Senin için korunur, hasıl ordu içinde

Aynel-yakin görüptür, Yunus mecnun oluptur
Bir ile bir oluptur, Hakkel-yakin içinde

* * *

CANIM KURBAN OLSUN

Canım kurban olsun senin yoluna
Adı güzel kendi güzel Muhammed
Şefaat eyle bu kemter kuluna
Adı güzel kendi güzel Muhammed

Mü'min olanların çoktur cefası
Ahirette olur zevk u sefası
Onsekiz bir alemin Mustafa'sı
Adı güzel kendi güzel Muhammed

Yedi gökleri seyran eyleyen
Kürsi'nin üstünde cevlan eyleyen
Mi'racda ümmetini dileyen
Adı güzel kendi güzel Muhammed

Dört caryar anun gökçek yaridur
Anı seven günahlardan beridur
On sekiz bin alemin sultanıdur
Adı güzel kendi güzel Muhammed

Aşık Yunus nider dünyayı sensiz
Sen hak Peygambersin şeksiz şüphesiz
Sana uymayanlar gider imansız
Adı güzel kendi güzel Muhammed

* * *

CANLAR CÂNINI BULDUM

Canlar cânını buldum bu cânım yağma olsun
Assı ziyandan geçtim dükkânım yağma olsun
Ben benliğimden geçtim gözüm hicabın açtım
Dost vaslına eriştim gumanım yağma olsun

Benden benliğim gitti hep mülkümü dost yuttu
Lâ-mekâna kavm oldum mekânım yağma olsun
Taalluktan üzüştüm ol dosttan yana uçtum
Aşk divanına düştüm divanım yağma olsun

İkilikten usandım birlik hanına kandım
Derd-i şarabın içtim dermanım yağma olsun
Varlık cun sefer kıldı dost andan bize geldi
Viran gönül nur doldu cihanım yağma olsun

Geçtim bitmez sağınçtan usandım yaz u kıştan
Bostanlar başın buldum bostanım yağma olsun
Yunus ne hoş demişsin bal u şeker yemişsin
Ballar balını buldum kovanım yağma olsun

* * *

CEFANIN ADI AŞK

Türlü türlü cefanın, adını aşk vermişler
Bu cefaya katlanan, dosta halvet vermişler
Kime ki aşk ulaşa, her dem kaynaya taşa
İyi dirlik hem yavuz, dört yanında durmuşlar

Her kim aşk eri ise, aşka müşteri ise
Aşk onun yarı ise, canına öd urmuşlar
Miskin Yunus'un canı başında serencamı
Aşka münkir ademi bu meydandan sürmüşler

* * *

ÇAĞIRAYIM MEVLAM SENİ

Dağlar ile taşlar ile
Çağırayım mevlam seni
Seherlerde kuşlar ile
Çağırayım mevlam seni

Sular dibinde mahi ile
Sahralarda ahu ile
Abdal olup ya hu ile
Çağırayım mevlam seni

Gökyüzünde İsa ile
Tur Dağı’nda Mûsâ ile
Elindeki asa ile
Çağırayım mevlam seni

Derd-i aşkın Eyyüb ile
Gözü yaşlı Yakub ile
Ol Muhammed mahbub ile
Çağırayım mevlam seni

Hamd ü şükrullah ile
Vasf-ı "kul hüvallah" ile
Daima zikrullah ile
Çağırayım mevlam seni

Bilmişim dünya halini
Terk ettim kıyl u kalini
Baş açık ayak yalını
Çağırayım mevlam seni

Yunus okur diller ile
Kumrular bülbüller ile
Hakk'ı seven kullar ile
Çağırayım mevlam seni

Notlar

* * *

ÇIKTIM ERİK DALINA

Çıktım Erik Dalına, Anda Yedim Üzümü,
Bostan Issı Kakıyıp, Der Ne Yersin Kozumu,

Uğruluk Yaptı Bana, Bühtan Eyledim Ona,
Çerçi de Geldi Aydur, Hani Aldın Gözgünü,

Kerpiç Koydum Kazana, Poyraz İle Kaynattım,
Nedir Diye Sorana, Bandım Verdim Özünü,

İplik Verdim Cullaha, Sarip Yumak Etmemiş,
Becid Becid Ismarlar, Gelsin Alsın Bezini,

Bir Serçenin Kanadın, Kırk Katıra Yüklettim,
Çift Dahi Çekemedi, Şöyle Kaldı Kazını,

Bir Sinek Bir Kartalı, Salladı Vurdu Yere,
Yalan Değil Gerçektir, Bende Gördüm Tozunu,

Bir Küt İle Güreştim, Elsiz Ayağım Aldı,
Güreşip Basamadım, Gövündürdü Özümü,

Kafdağı'ndan Bir Taşı, Şöyle Attılar Bana,
Öylelik Yola Düştü, Bozayazdı Yüzümü,

Balık Kavağa Çıkmış, Zift Turşusun Yemeğe,
Leylek Kodok Doğurmuş, Baka Şunun Sözünü,

Gözsüze Fısıldadım, Sağır Sözüm İşitmiş,
Dilsiz Çağırıp Söyler, Dilimdeki Sözümü,

Bir Öküz Boğazladım, Kakladım Sere Kodum,
Öküz Issı Geldi Der, Boğazladın Kazımı,

Bundan Da Kurtulmadım, Ni'deyim Bilemedim,
Bir Çerçi De Geldi Der: Kani Oldum Gözgümü,

Tosbağaya Sataştım, Gözsüz Sepek Yoldaşı,
Sordum Sefer Nereye? Kayseri'ye Azami,

Yunus Bir Söz Söylemiş, Hiçbir Söze Benzemez,
Münafıklar Elinden, Örter Mana Yüzünü.

* * *

DERTLİ DOLAP

Dolap niçin inilersin?
Derdim vardır inilerim,
Ben Mevlâ'ya Aşık oldum,
Onun için inilerim

Benim adım dertli dolap,
Suyum akar yalap yalap,
Böyle emreylemiş Çalap,
Derdim vardır inilerim.

Suyum alçaktan çekerim,
Dönüp yükseğe dökerim,
Görün ben neler çekerim,
Derdim vardır inilerim.

Beni bir dağda buldular,
Kolum kanadım kırdılar,
Dolaba lâyık gördüler,
Derdim vardır inilerim.

Ben bir dağın ağacıyım,
Ne tatlıyım ne acıyım,
Ben Mevlâ'ya duacıyım,
Derdim vardır inilerim.

Dağdan kestiler hezenim,
Bozuldu türlü düzenim,
Ben bir usanmaz ozanım,
Derdim vardır inilerim.

Şol dülgerler beni yondu,
Her azam yerine kondu,
Bu iniltim Hak'tan geldi,
Derdim vardır inilerim.

Yunus burda gelen gülmez,
Kişi muradına ermez,
Bu fanide kimse kalmaz,
Derdim vardır inilerim.

Derviş Yunus eydür ahı,
Gözyaşı döker günahı,
Hakk'a aşıkım vallahi,
Onun için inilerim.$kitap$, 780) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yunus-emre', 'tr', 2, $kitap$Dervişlik Dedikleri — Her kaçan anarsam seni$kitap$, $kitap$DERVİŞLİK DEDİKLERİ

— 8 —

Dervişlik dedikleri bir acâip duzakdır
Derviş olan kişiye evvel dirlik gerekdir
Çün erde dirlik ola Hak ile birlik ola
Varlığı elden koyup ere kulluk gerekdir
Kulluk ile erene bakup Hak’kı görene
Senden haber sorana key miskinlik gerekdir
Hak ere benim didi varlığın erde kodu
Erenlerin himmeti yerden göğe direkdir
Bu dervişlik berâtın okumadı müftiler
Anlar ne bilsün anı bu bir gizli varakdır
Yunus sen ârif isen anladım bildim deme
Tut miskinlik eteğin âhır sana gerekdir

* * *

DERVİŞLİK DER Kİ BANA

Dervişlik der ki bana
Sen derviş olamazsın
Gel ne diyeyim sana
Sen derviş olamazsın

Derviş bağrı baş gerek
Gözü dolu yaş gerek
Koyundan yavaş gerek
Sen derviş olamazsın

Döğene elsiz gerek
Söğene dilsiz gerek
Derviş gönülsüz gerek
Sen derviş olamazsın

Dilin ile şakırsın
Çok mâniler dokursun
Vara yoğa kakırsın
Sen derviş olamazsın

Kakımak varmışsa ger
Muhammed de kakırdı
Bu kakımak sende var
Sen derviş olamazsın

Doğruya varmayınca
Mürşide ermeyince
Hak nasib etmeyince
Sen derviş olamazsın

Derviş Yunus gel imdi
Ummanlara dal imdi
Ummana dalmayınca
Sen derviş olamazsın

* * *

DERVİŞLİK YOLU

Bu dervişlik yoluna,
Aşk ile gelen gelsin
Ya dervişlik neydiğin,
Bir zerre duyan gelsin

Hele biz iş bu yola,
Gelmedik riya ile
Bu melametlik donun,
Bizimle giyen gelsin

Gözüyle gördüğünü,
Örte eteği ile
Bu yol çok ince yoldur,
Yüreği duyan gelsin

Her kim sever Allah'ı,
Rahmet kılar vallahi
Dil sevgisiyle olmaz,
Aşk ile yanan gelsin

İşbu sözü diyenden,
Bize nişan gerektir
Sözün kısası budur,
Canına kıyan gelsin

Yunus söz ile kimse,
Kabliyete geçmedi
Bud u vücud dermiyan
Ortaya koyan gelsin

* * *

DİLSİZLER HABERİN

Dilsizler haberin kulaksız dinleyesi
Dilsiz kulaksız sözü, can gerek anlayaşı
Dinlemeden anladık, anlamadan eyledik
Gerçek erin bu yolda yokluktur sermayesi

Biz sevdik aşık olduk, sevildik maşuk olduk
Her dem yeni dirlikte, bizden kim usanası
Miskin Yunus ol veli, yerde gökte dopdolu
Her taş altında gizli, bin imran oğlu MUSİ

* * *

ELHAMDULİLLAH

Haktan gelen şerbeti
İçtik elhamdulillah
Şol kudret denizini
Geçtik elhamdulillah

Şol karşıki dağları,
Meşeleri bağları
Sağlık safalık ile
Aştık elhamdulillah

Kuru idik yaş olduk,
Kanatlandık kuş olduk
Birbirmize eş olduk,
Uçtuk elhamdulillah

Vardığımız illere
Şol safa gönüllere
Halka tapduk manisin
Saçtık elhamdulillah

Beri gel barışalım,
Yad isen bilişelim
Atımız eğerlendi
Estik elhamdulillah

İndik Rum'u kışladık,
Çok hayır şer işledik
Uş bahar geldi geri
Göçtük elhamdulillah

Dirildik pınar olduk,
İrkildik ırmak olduk
Artık denize dolduk,
Taştık elhamdulillah

Taptuğun tapusuna,
Kul olduk kapusuna
Yunus miskin çiğ idik,
Piştik elhamdulillah

* * *

ERENLER NEREDEDİR

Bilir misiniz ey yarenler, gerçek erenler kandadır
Kanda baksam anda hazır, Kanda isterem andadır
Aşksızlara benim sözüm, benzer kaya yankısına
Bir zerre aşkı olmayan, belli bilin yabandadır

Yalancılık eylemeğil aşka yalan söylemeğil
Bunda yalan söyleyenin, anda yeri zindandadır
Ey kend'özün bilmeyen söz manisin bulmayan
Hak varlığın istersen, Us ilm ile Kuran'dadır

Allah benim dediğine, vermiş verir aşk varlığın
Kimdeki var bir zerre aşk Calap varlığı ondadır
Niceler eydur Yunus'a Kocaldın sen aşkı koğıl
Bu aşk bize yeni geldi, henuz dahi turfandadır

* * *

ERENLER YOLU

Canım erenler yolu, inceden ince imiş,
Süleyman'a yol kesen, şol bir karınca imiş,
Eydürler idi bana, âşık avare olur,
Geldi başıma gördüm, ol söz yerince imiş,

Dört kitabın manisin, okudum tahsil ettim,
Aşka gelicek gördüm, bir uzun hece imiş,
İki kişi söyleşir, Yunus'u görsem diye,
Biri eydur ben gördüm, bir ÂŞIK koca imiş.

* * *

EY ÂŞIKAN EY ÂŞIKAN

— 2 —

Ey âşıkan ey âşıkan aşk mezheb ü dindir bana
Gördü gözüm aşk yüzünü yas kamu düğündür bana
Ayruk bize yas eylemez gönlümüzü pas eylemez
Zehi Hak’dan gelen âvaz andan gelen ündür bana
Ayruk bana ben dimeyem kimesneye sen dimeyem
Ya kul ya sultan dimeyem kalsun işidenler tana
Ben bu aşktan ırılmayam dergâhından sürülmeyem
Bundan dahi gider isem senin ile varam sana
Ol dost beni viribidi var dünyayı bir gör didi
Geldim ü gördüm nicedir seni seven kalmaz sana
Kullarına va’deyleyen yarın gün görünem deyen
Ol dostların sevindiği yarının bu gündür bana
Yunus seni din edindi din nedir îman edindi
Aşka bu gün yarın nolur işi nedir önden sona

— 1 —

Ey âşıkan ey âşıkan
Aşk mezhebi dindar bana
Gördü gözüm dost yüzini
Kamu yas düğündür bana

Ayruk bize yas eylemes
Gönlümüzü pas eylemez
Zihi dosttan gelen âvaz
Andan gelen ündür bana

Ayruk bana ben dimeyim
Kimseneye sen dimeyim
Ya kul ya sultan dimeyim
İşidenler kalsun tana

Ben aşkından ayrılmayam
Dergâhından sürülmiyem
Bundan dahi giderisem
Senünile varam sana

Ol dost beni dirübidi
Var dünyayı bir gör didi
Geldüm gördüm hoş ârâyiş
Seni seven kalmaz ana

Kullarına va'de kıldı
Yarınki gün görem didi

Ol dostların sevindüği
Yarın mı bu gündür bana

YUNUS seni din idindi
Din nedür iman idindi
Aşka bugün yarın nolur
İşi nedür önden sona

* * *

EY BENİ AYIPLAYAN

Ey beni ayıplayan, gel beni aşktan kurtar
Elinden gelmez ise, söyleme fasid haber
Hiç kimsene kendinden, hâlden hâle gelmedi
Cümlemizin halini, maşuk eder mukarrer

Âşıkların her hâli, Maşuk katında biter
Sözün var ona söyle, benim elimde ne var
Her kim aşk kadehinden, içti ise bir cura
Ona ne yad ne biliş, ona nesrik ne humar

Dost yüzünden nikabı, her kim giderdi ise
Hicap kalmadı ona, ayruk ne hayr u ne şer
Şeriat edebinden korkaram söylemeye
Yok ise eydeyidim daha ayrıksı haber
Dost kılıçından Yunus ölürse gam değil
Dost göğünden uyanan, Maşuk burcundan doğar

* * *

EZELDEN VAR İDİ

Ezeliden var idi, canımda bu aşk odu
Eşkere etmez idim, bilirdim ki dost koydu
Ben razıyam bu yolda, günde bin kez yanarsam
Şekerden daha tatlı, şirindir aşkın tadı

Aşk anadan doğmadı, kimseye kul olmadı
Hükmüne kıldı esir, cümle bilişi, yadı
Aşka mecnun olanlar, assı ziyandan farig
Korkmaz ıssı soğuktan, pes ne biliser odu

* * *

GELDİ GEÇTİ ÖMRÜM BENİM

Geldi geçti ömrüm benim, şol yel esip geçmiş gibi
Hele bana şöyle geldi, şol göz yumup açmış gibi
İşbu söze hak tanıktır, Bu can gövdeye konuktur
Bir gün ola çıka gide, kafesten kuş uçmuş gibi

Bir hastaya vardın ise, bir içim su verdin ise
Yarın anda karşı gele, Hak şarabın içmiş gibi
Bir miskini gördün ise, bir eskice verdin ise,
Yarın anda karşı gele, Hak libasın biçmiş gibi
Yunus Emre bu dünyada iki kişi kalır derler
Meğer HIZIR, İLYAS ola, Ab-ı hayat içmiş gibi

* * *

GÖNÜL CALAB'IN TAHTI

Miskinlikte buldular, kimde erlik var ise
Merdivenden ittiler, yüksekten bakar ise
Gönül yüksekte gezer, dem-be-dem yoldan azar
Dış yüzüne o sızar içinde ne var ise

Ak sakallı pir hoca, bilemez hali nice
Emek vermesin hacca, bir gönül yıkar ise
Sağır işitmez sözü, gece sanar gündüzü
Kördür münkirin gözü, alem münevver ise

Gönül Calab'ın tahtı, Calap gönüle baktı
İki cihan bedbahtı, kim gönül yıkar ise
Sen sana ne sanırsan ayruga da onu san
Dört kitabın manası budur eğer var ise

Bildik gelenler geçmiş, konanlar geri göçmüş
Aşk şarabından içmiş, kim mana duyar ise
Yunus yoldan azuban, yüksek yerde durmasın
Sinle sırat görmeye, sevdiği didar ise

* * *

GÖNÜLLER YAPMAYA GELDİM

Benim bunda kararım yok, bunda gitmeye geldim
Bezirganım mataım çok, alana satmağa geldim.
Ben gelmedim dâvi için benim işim sevi için
Aşkın yeri gönüllerdir, gönüller yapmaya geldim

Dost eşruğu deliliğim, aşıklar bilir neliğim
Devşuruben ikiliğim, birliğe bitmeye geldim
Yunus Emre aşık olmuş, ma'şuka derdinden olmuş
Gerçek erin kapısında ömrüm harcamaya geldim

* * *

HABER EYLEN ÂŞIKLARA

Haber eylen âşıklara,
Aşka gönül veren benem
Aşk bahrisi oluban
Denizlere dalan benem

Gördüm göğün meleklerin,
Her biri bir işteymis
Hak Calabın zikrin eden
İncil benem Kuran benem

Gördüm diyen değil, gören
Bildim diyen değil, bilen
Bilen O'dur, gösteren O,
Aşka esir olan benem

Deli oldum adım Yunus
Aşk oldu bana kılavuz
Hazrete değin yalınız
Yüz sürüyü varan benem

* * *

HAK BİR GÖNÜL VERDİ

Hak bir gönül verdi bana, ha demeden hayran olur,
Bir dem gelir şâdân olur, bir dem gelir giryan olur,

Bir dem sanırsın kış gibi, şol zemheri olmuş gibi,
Bir dem beşâretten doğar, hoş bağ ile bostan olur,

Bir dem gelir söyleyemez, bir sözü şerh eyleyemez,
Bir dem dilinden dürr döker, dertlilere derman olur,

Bir dem çıkar arş üzere, bir dem iner taht-es serâ,
Bir dem sanırsın katredir, bir dem taşar ummân olur,

Bir dem cehâlette kalır, hiç nesneyi bilmez olur,
Bir dem dalar hikmetlere, Câlînus û Lokmân olur,

Bir dem dev olur ya peri, viraneler olur yeri,
Bir dem uçar Belkıs ile, sultân-ı ins û can olur,

Bir dem varır mescitlere, yüz sürer anda yerlere,
Bir dem varır deyre girer, incil okur ruhban olur,

Bir dem gelir İsa gibi, ölmüşleri diri kılar,
Bir dem girer kibr evine, Fir’avn ile (Firavunla) Haman olur,

Bir dem döner Cebrail’e, rahmet saçar her mahfile,
Bir dem gelir gümrah olur, miskin Yunus hayran olur.

* * *

HAK CALABIM HAK CALABIM

Hak Calabım Hak Calabım sencileyin yok Calabım
Günahlarımız yarlığa ey rahmeti çok Calabım
Ben eydürem kim ey gani nedir bu derdin dermanı
Zinhar esirgeme beni aşk oduna yak Calabım

Kullar senin sen kulların günahları çok bunların
Uçmağına koy bunları binsinler Burak Calabım
Ne sultan ne baylardasın ne köşk ü saraylardasın
Girdin miskinler gönlüne edindin durak Calabım

Ne ilmim var ne taatım ne gücüm var ne takatım
Meğer senin inayetin kıla yüzüm ak Calabım
Yarlığağıl sen Yunusu günahlı kulların ile
Eğer yarlıgamaz isen key katı firak Calabım

* * *

HAK İSTEYEN

Ey dünü gün HAK isteyen, bilmezmisin HAK kandadır
Her kandasam anda hazır, kanda bakarsam andadır
İstemegil HAKKI ırak, Gönüldedir HAKKA durak
Sen senliğin elden bırak, tenden içeri candadır

Gir gönüle bul andadır, benliğinin defterin dur
Ol has gevher bil andadır sanam kim ol ummandadır
Ol ummanda yüzbin gevher bir zerreden oldu kemter
Ol cana zeval mi erer, canı ab-ı hayvandadır

Eyleğil suretin viran, can sırrıdır ona eren
Batın gözüdür dost gören zahir gözü yabandadır
Kim ki gaflet icre geçer, canı zeval suyun içer
Derviş gönlü arşta uçar, çünki mekanı ondadır

* * *

HAKİKATİN MÂNÂSI

Hakikatin manisin şerh ile bilmediler
Erenler bu dirliği, riya dirilmediler
Hakikat bir denizdir, şeriattır gemisi
Çoklar gemiden çıkıp, denize dalmadılar

Bunlar gelip kapıya, şeriatta durdular
İçeri giribeni ne vardır bilmediler
Dört kitabı şerh eden, Âsidir Hakikatte
Zira tefsir okuyup, Manisin bilmediler

Yunus adın sâdıktır, bu yola geldin ise
Adın değşirmeyenler, bu yola gelmediler

* * *

HAKKI BULDUM CÂN İÇİNDE

Baştan ayağa değin,
Haktır ki seni tutmuş
Haktan ayrı ne vardır,
Kalma guman içinde

Bir isen birliğe gel,
İkiyi bırak elden
Bütün mânâ bulasın,
Sıdk u iman içinde

Girdim gönül şehrine,
Daldım onun bahrine
AŞK ile gider iken,
İz buldum can içinde

Bu izimi izledim,
Sağım solum gözledim
Çok acaibler gördüm,
Yoktur cihan içinde

Yunus senin sözlerin,
Manadır bilenlere
Söylenecek sözlerin
Devr-i zaman içinde

* * *

HAK’DAN İNEN ŞERBETİ İÇTİK ELHAMDÜLİLLAH

— 3 —

Hak’dan inen şerbeti içtik elhamdülillâh
Şol kudret denizin geçtik elhamdülillâh
Şu karşıki dağları meşeleri bağları
Sağlık safalık ile aştık elhamdülillâh

Kuruyıdik yaş olduk ayak idik baş olduk
Kanatlandık kuş olduk uçtuk elhamdülillâh
Vardığımız illere şol safâ gönüllere
Baba Taptuk ma'nisin saçtık elhamdülillâh
Beri gel barışalım yad isen bilişelim
Atımız eyerlendi eştik elhamdülillâh
İndik Rûm’u kışladık çok hayr ü şer işledik
Uş yine bahar geldi göçtük elhamdülillâh
Dirfillü pınar olduk irkildük ırmağ olduk
Akduk denize dolduk taşduk elhamdülillâh
Taptuğ’un tapusunda kul olduk kapısında
Yunus miskin çiğ idi pişdik elhamdülillâh

* * *

HER KAÇAN ANARSAM SENİ

Her kaçan anarsam seni kararım kalmaz Allah'ım
Senden gayrı gözüm yaşın kimseler silmez Allah'ım
Sensin ismi baki olan sensin dillerde okunan
Senin aşkına dokunan kendini bilmez Allah'ım

Sen yarattın cism u canı sen yarattın bu cihanı
Mülk senindir kerem kanı kimsenin olmaz Allah'ım
Okunur dilde destanın açılır bag u bostanın
Sen baktığın gülistansın gülleri solmaz Allah'ım

Aşk bahrına dalmayan canını feda kılmayan
Senin cemalin görmeyen meydana gelmez Allah'ım
Zor olur aşıkın işi durmaz akar gözün yaş
Senden ayrı düşen kişi didarın görmez Alah'ım

Aşık Yunus seni ister lütf eyle cemalin göster
Cemalin gören aşıklar ebedi ölmez Allah'ım$kitap$, 776) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yunus-emre', 'tr', 3, $kitap$Her kancaru döner isem — Sırra erdim$kitap$, $kitap$HER KANCARU DÖNER İSEM

Her kancaru döner isem aşk iledir işim benim
Öldür gönlümde teşvişim hem aşktır yoldaşım benim
Aşıklara göynür özüm onuncun faşolur razım
Göreceğiz aşıkları kaynar içim dışım benim

Bu aşk bize rahmanidir hem canımızın canıdır
Onun icin şeytan ile her dem bu savaşım benim
Benim canım bir kuştur kim gövdem onun kafesidir
Dosttan haber geliceğiz birgün uçar kuşum benim

Geldim dünyayı seyrettim ya bugün ya yarın gittim
Ben bunda eğlenemezem bunda bitmez işim benim
Yunus eydur ben aşıkam hem aşıkam hem sadıkam
Bu ayruk aşıklar gibi yoktur arayışım benim

* * *

HİÇ BİR KİŞİ BİLMEZ BİZİ

Hiç bir kişi bilmez bizi, biz ne işin içindeyiz
Ne hırsımız baydır bizim, ne nefsimiz içindeyiz
Bir kimsenin devletine, ta'nediben biz gülmeyiz
Ne munkiriz alimlere, ne tersanın Hacındayız
Yunus eydur hey sultanım, özge şahım vardır benim
Ko dünya altın gümüşün, ne bakır-u tacındayız

* * *

IŞK DA'VÎSİN KILAN KİŞİ HİÇ ANMAYA HIRS U HEVÂ

'Işk da'vîsin kılan kişi hîç anmaya hırs u hevâ
'Işk evine girenlere ayruk ne meyl ü ne vefâ

Girçek 'âşık olan kişi anmaya dünyâ-âhiret
'Âşık degüldür ol kişi yüriye 'izzeti kova

Her kim 'izzetden geçmedi 'âşıklık bühtândur ana
Hergiz girdügi yok durur 'ışkıla 'izzet bir eve

Diliyile 'ışk diyenler bilmediler 'ışk neydügin
Benüm cevâbum sen eyit 'ışka 'izzet midür bahâ

İzzet ü erkân kamusı bunlardur dünyâ sevgüsi
'Işkdan haber eyitmesün kim dünyâ 'izzetin seve

Dünyâ vü 'izzet 'ışkıla bunlar sâz-kâr olmadı
Vallah nükte benüm degül 'ışk hâzırdur görmez revâ

Her kimde kim 'ışk varısa ayruk ne sıgar ol yire
Dost döşegine geçemez at u katır yâhûd deve

Bu cümle 'âşık olanlar 'ışkıla geldiler bile
Müşâhadeye gark olan düşmeyiserdür ol eve

Yûnus'ı 'âşık diyüben zinhâr özenüp gelmenüz
Çok bezirgân ziyân ider varıcagız ırak çava

* * *

İLİM İLİM BİLMEKTİR

— 9 —

İlim ilim bilmekdir ilim kendin bilmekdir
Sen kendini bilmezsin ya nice okumakdır

Okumakdan ma’nâ ne kişi Hak’kı bilmekdir
Çün okudun bilmezsin ha bir kuru emektir
Okudum bildim deme çok tâat kıldım deme
Eri Hak bilmez isen abes yere yelmektir
Dört kitabın ma’nâsı bellidir bir elifte
Sen elifi bilmezsin bu nice okumakdır
Yigirmi dokuz hece okusan ucdan uca
Sen elif dersin hoca ma’nâsı ne demektir
Yunus Emre der Hoca gerekse bin var Hacca
Hepisinden iyice bir gönüle girmektir.

* * *

İŞİTİN EY YARENLER

Harici video
Kaybolanın Şarkısı (Latif Bolat)

İşitin ey yarenler
Aşk bir güneşe benzer
Aşkı olmayan gönül
Misâl-i taşa benzer

Taş gönülde ne biter
Dilinde agu tüter
Nice yumuşak söylese
Sözü savaşa benzer

Geç Yunus endişeden
Gerekse bu bişeden
Ere aşk gerek evvel
Ondan dervişe benzer

* * *

KIYAMET GÜNÜNDE MAHŞER YERİNE

Kıyamet gününde mahşer yerine
Yeşil berat ile gelir Fâtıma
Sağında Hatice solunda Havva
Yeşil berat ile gelir Fâtıma

Nurdan beratını almış eline
Seğirdiben gelir mahşer yerine
Müminler müjdeler birbirine
Yeşil berat ile gelir Fâtıma

Mahşer yerinde feryad ediyor
Ümmetlerin diye niyaz ediyor
Alıp cehennemden azad ediyor
Yeşil berat ile gelir Fâtıma

Yedikleri arpa darı danesi
Habibullah imiş onun babası
Oldur Hasan Hüseyin'in anası
Yeşil berat ile gelir Fâtıma

Yedi kat göklerden iner melekler
Arş altında kabul olur dilekler
Hûriler gılmanlar yolunu bekler
Yeşil berat ile gelir Fâtıma

Derviş Yunus'ta kıyamet olacak
Kişi ettiğini onda bulıcak
Zaif ümmetini şef'i olıcak
Yeşil berat ile gelir Fâtıma

* * *

KİME GÖNÜL VERİR İSEM

Kime gönül verir isem, benim ile yar olmadı
Halim bilip derdim sorup bana vefadar olmadı
Haktan meğer takdir idi, Aşık oldu gönlüm sana
Hiç kimseler bencileyin, aşka giriftar olmadı

İbrahim'e Nemrud odunu, aşktır gülistan eden
Aşktan nazar ericeğiz, gülzar oldu nar olmadı
Aşkta kahırlar çok olur, Aşıklara gayret gerek
Yunus aşık oldun ise, aşıklarda ar olmadı

* * *

KO BEN ŞEYHİN EŞİĞİNDE YANAYIM

Ko ben şeyhin eşiğinde yanayım
Dönmezem şeyhimden ya ne döneyim
Kıyamet gününde mahrum kalmayım
Dönmezem şeyhimden ya ne döneyim

Münkirler ki yolumu da basarsa
İşte gerdan işte urgan asarsa
Eğerleyim başımı da keserse
Dönmezm şeyhimden ya ne döneyim

Benim şeyhim gayet ulu kişidir
Üçler kırklar yedilerin eşidir
On iki İmam'ın sır yoldaşıdır
Dönmezem şeyhimden ya ne döneyim

Derviş Yunus bu cihana gelicek
Arayıp derdine derman bulicek
Koyun şeyhe hizmet eden ölicek
Dönmezem şeyhimden ya ne döneyim

* * *

KOĞIL ÖLÜM ENDİŞESİN

Koğıl ölüm endişesin, Âşıklar ölmez bâkidir
Ölüm âşıkın nesidir cun nur-u ilahidir
Ölümden ne korkarsın çünkü hakka yararsın
Bil ki ebedi varsın, Ölmek fasid işidir

Kal u bela denmeden, Kadimde bile idik
Biz bir uçar kuş idik, vücut can budağıdır
Yunus beşaret sana, gel derler dosttan yana
Ol kimseye ol ana KULLUN YERCİ aslıdır

* * *

LÂ ŞERİKE OKURSUN

Lâ şerike okursun,
Sonra şerik katarsın
Bire iki demegil,
Fitne kimden tutarsın

Cun KURAN gökten indi,
Onu Allah buyurdu
Ondan haber ver bana,
Ha kitaptan ötersin

İlim okumaktan gerek
Kendözünü bilmektir
Kendözünü bilmezsen
Bir hayvandan betersin

Kılarsın riya namaz,
Günahın çok hayrın az
Dinle neye varır söz,
Cehennemde bitersin

Halka fetva verirsin,
Ne için sen tutmazsın
İhlas ile gelirsen
Bizden nesne utarsın

Sen fakihsin ben fakir,
Sana hiç tan'umuz yok
İlmin var amelin yok,
Günahlara batarsın

* * *

MANA ERİ BU YOLDA

— 5 —

Mana eri bu yolda
Melül olası değül
Mana duyan gönüller
Her giz ölesi değil

Ten fânidir can ölmez
Çün gitti giru gelmez
Ölür ise ten ölür
Canlar ölesi değül

Gevhersiz gönüllere
Yüz bin söz ider isen
Hak'tan nasîb olmasa
Nasîb olası değül

Yarattı Hak dünyâyı
Muhammed dostluğuna
Dünyâya gelen gider
Bâkî kalası değül

YUNUS gözün görürken
Yerağın eyleyi gör
Gelmedi anda varan
Giru gelesi değül

* * *

NE ZAMAN ANARSAM SENİ

Ne zaman anarsam seni kararım kalmaz Allahım
Senden gayrı gözüm yaşın kimseler silmez Allahım
Sensin ismi baki olan sensin dillerde okunan
Senin aşkına dokunan kendini bilmez Allahım

Sen yarattın cism u cani sen yarattın bu cihanı
Mülk senindir kerem kkaıl kimsenin olmaz Allahım
Okunur dilde destanın açılır bag u bostanın
Sen baktığım gülistansın güllerin solmaz Allahım

Aşk bahrina dalmayan canını feda kılmayan
Senin cemalin görmeyen meydana gelmez Allahım
Zor olur aşıkın işi durmaz akar gözün yaş
Senden ayrı düşen kişi didarın görmez Allahım

Aşık Yunus seni ister lütf eyle cemalin göster
Cemalin gören aşıklar ebedi ölmez Allahım

* * *

NİCE BİR BESLEYESİN

— 6 —

Nice bir besleyesin bu kaddile kameti
Düştün dünyâ zevkine unuttun kıyâmeti
Derviş kazan ye yedir bir gönül ele getir
Yüz Kâbeden yeğrekdir bir gönül ziyâreti
Uslu değil delidir halka salûsluk satan
Nefsin müslüman etsin var ise kerâmeti
Yüz bin peygamber gele hiç şefâat olmaya
Vay eğer olmaz ise Allah’ın inâyeti
Nefsin müslüman eden Hak yolun doğru varır
Yarın ana oliser Muhammed şefâati
Yunus imdi sen dahi gerçeklerden oligör
Gerçek erenler imiş cümlenin ziyâreti

* * *

NİTELİĞİM SORAN

Niteliğim soran işit hikayet
Su vu toprak od u yel oldu suret
Dört muhalif nesneden dört duvarın
Sazıkar eyledi verdi keramet

Yel ile toprağı kıldı muallak
Su içinde odu tuttu selamet
Rızkı ömrü tamam eyledi henüz
Şeş cihet olmadan tuttugu kisvet

Baki tertiplerimi şerh edeyim
İnayet mevcudu sem'u basaret
Aklımın haberi bugünkü değil
Onu er derisen evvelki ayet
Yunus ile bu ne denli nasibim
Gönül dost durağı, dilim şehadet

* * *

OL CALABIMIN AŞKI

Ol Calab'ımın aşkı bağrımı baş eyledi
Aldı benim gönlümü, sırrımı faş eyledi
Hergiz gitmez gönülden hiç eksik olmaz dilden
Calab kendi nurunu gözüme tuş eyledi

Can gözü onu gördü, dil ondan haber verdi
Can içinde oturdu, gönlümü arş eyledi
Bir kadeh sundu cana, can içti kana kana
Dolu geldi peymane, canı sarhoş eyledi

Esruk oldu canımız, dur döker lisanımız
Ol calabımın aşkı, beni sarhoş eyledi
Yunus imdi avunur, dostu gördü sevinir
Erenler mahfilinde aşka cünbüş eyledi

* * *

SELAM OLSUN

Azrail alır canımız,
Kurur damarda kanımız
Yuyıcağız kefenimiz,
Saranlara selam olsun

Gider olduk dostumuza,
Eremedik kastımıza
Namaz için üstümüze,
Duranlara selam olsun

Sözdür söylenir araya,
Kimse değmez bu yaraya
İltup bizi makbereye,
Koyanlara selam olsun

ÂŞIK oldur HAKKI seve,
HAK derdine kıla deva
Bizim için hayır dua
Edenlere selam olsun

Âşık Yunus söyler sözü,
Kan yaş ile doldu gözü
Bilmeyenler bilsin bizi,
Bilenlere selam olsun

* * *

SEMA

Bu sema'a girmeyen sonra peşiman olur
Erişir bizim ile ser-be-ser düşman olur
Dosttur bizi okuyan, üstümüzde şakıyan
Şimd'üçbuçuk okuyan derin Danışman olur

Hey biçare Danışman, Et dervişi dervişhan
Dervişlere erişen, işine pişman olur
YUNUS eydur MEVLÂNA, epsem otur yerinde
Bu sohbete doymayan sonra sevişken olur

* * *

SENSİN KERİM

Sensin kerim sensin rahim,
Allah sana sundum elim
Senden artuk yoktur emim,
Allah sana sundum elim

Ecel geldi vade erdi,
Bu ömrüm kadehi doldu
Kimdir ki içmeden kaldı,
Allah sana sundum elim

Gözlerim göğe süzüldü,
Canım göğüsten üzüldü
Dilim tetiği bozuldu,
Allah sana sundum elim

Geldim salacam sarılır,
Dört yana sela verilir
El namazıma derilir,
Allah sana sundum elim

Cun cenazeden şeştiler,
Üstüme toprak saçtılar
Hep koyubeni kaçtılar,
Allah sana sundum elim

Yunus tap uzattın sözü,
Allah'ına tutgil yüzü
Didardan ayırma bizi,
Allah sana sundum elim

* * *

SENSÜZ YOLA GİRÜRİSEM ÇÂREM YOK ADIM ATMAGA

Sensüz yola girürisem çârem yok adım atmaga
Gevdemde kuvvetüm sensin başum götürüp gitmege

Gönlüm canum 'aklum bilüm senün ile karâr ider
Pervâz ururlar dem-be-dem uçuban dosta gitmege

Kendüliginden geçeni togan ider ma'şûk anı
Ördek ü keklige salar sürü idüben tutmaga

'Âşık mı diyem ben ana Tanrı'nun uçmagın seve
Uçmak dahı tuzagımış mü'min cânların tutmaga

Ganî Cebbâr 'ışk erine bin Hamza'ca kuvvet virür
Tagları yirinden ırar yol eyler dosta gitmege

Yüz bin Ferhâd külüng almış kazar taglar bünyâdını
Kayalar kesüp yol eyler Âb-ı Hayât akıtmaga

Âb-ı Hayât'un çeşmesi 'âşıklarun visâlidür
Kadehi tolu yüridür susamışları yakmaga

'Âşık kişi miskîn olur yol içinde teslîm olur
Kim n'iderse boyun bura çâre yok gönül yıkmaga

Yidi veyil Tamu'sını kül eyler 'âşıklar âhı
Kasd ider sekiz uçmagı nûr ide nûra katmaga

Bildük gelenler geçdiler gördük konanlar göçdiler
'Işk şarâbın içen cânlar uymaz göçmege konmaga

Tutulmadı Yûnus cânı geçdi Tamu'dan Uçmak'dan
Yola düşüp dosta gider gine aslın ulaşmaga

* * *

SEVELİM SEVİLELİM

Hak cihana doludur,
Kimseler Hakkı bilmez
O'nu sen senden iste,
O senden ayrı olmaz

Dünyaya gelen geçer,
Bir bir şerbetin içer
Bu bir köprüdür geçer,
Cahiller onu bilmez

Gelin tanış olalım,
İşin kolayın tutalım
Sevelim sevilelim,
Dünya kimseye kalmaz

Yunus sözün anlar isen,
Mani'sini dinler isen
Sana iyi dirlik gerek,
Bunda kimseler kalmaz.

* * *

SEVEREM BEN SENİ CANDAN İÇERİ

Severem ben seni candan içeri
Yolum vardır bu erkândan içeri
Beni sorma bana benden değilem
Suretim boş yürür dondan içeri

Tecelliden nasib erdi kimine
Kiminin maksudu bundan içeri
Senin aşkın beni benden alıptır
Ne Şirin dert bu dermandan içeri

Şeriat tarikat yoldur varana
Hakikat Marifet andan içeri
Süleyman kuş dili bilir dediler
Süleyman var Süleyman'dan içeri

Unuttum din diyanet, kaldı benden
Bu ne mezheptir, dinden içeri
Dinin terk edenin küfürdür işi
Bu ne küfürdür imandan içeri
Geçer iken Yunus şeş oldu dosta
Ki kaldı kapıda andan içeri

* * *

SIRRA ERDİM

Ben bunda seyr eder iken, aceb sırra erdim ahi
Bir siz dahi sizde görün, dostu bende gördüm ahi
Bende baktım bende gördüm, benim ile BİR olanı
Suretime can vereni, Kimduğini bildim ahi

İsteyuben bulamazam, o ben isem ya ben hani
Seçemedim ondan beni, bir kez o oldum ahi
Maşuk benimledir bile, ayrı değil kıldan kıla
Irak sefer bizden kala, dostu yakın gördüm ahi

Munim oldum yoksul iken, benim oldu kevn-i mekan
Yerden göğe magrib meşrik, yere göğe doldum ahi
Nitekim ben beni bildim, bu oldu ki HAKKI buldum
Korkum onu buluncadı, korkudan kurtuldum ahi
Yunus kim öldürür seni, veren alır tatlı canı
Bu canlara hükmedenin, kim olduğun buldum ahi$kitap$, 752) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yunus-emre', 'tr', 4, $kitap$Sordum Sarı Çiçeğe — Yunus Emre$kitap$, $kitap$SORDUM SARI ÇİÇEĞE

Sordum sarı çiçeğe benzin neden sarıdır
Çiçek eydür ey derviş ahım dağlar eridir
Yine sordum çiçeğe sizde ölüm var mıdır
Çiçek eydür ey derviş ölümsüz yer var mıdır

Yine sordum çiçeğe kışın nerde olursuz
Çiçek eydür ey derviş kışın türab oluruz
Yine sordum çiçeğe tamuya girermisiz
Çiçek eydür ey derviş ol münkirler yeridir

Yine sordum çiçeğe uçmağa girermisiz
Çiçek eydür ey derviş uçmak adem şehridir
Yine sordum çiçeğe gül sizin neniz olur
Çiçek eydür ey derviş gül Muhammed teridir

Yine sordum çiçeğe Ademi bilirmisiz
Çiçek eydür ey derviş Adem binde biridir
Yine sordum çiçeğe kırkları bilirmisiz
Çiçek eydür ey derviş kırklar Allah yaridir

Yine sordum çiçeğe rengi kandan alırsız
Çiçek eydür ey derviş ay ile gün nurudur
Yine sordum çiçeğe boynun neden eğridir
Çiçek eydür ey derviş kalbim Hakka doğrudur

Yine sordum çiçeğe atan anan var mıdır
Çiçek eydür ey derviş bu ne aceb sorudur
Yine sordum çiçeğe sen Kabeyi gördün mü
Çiçek eydür ey derviş Kabe Allah evidir

Yine sordum çiçeğe bahçene girsem nola
Çiçek eydür ey derviş kokla beni geri dur
Yine sordum çiçeğe sen Sıratı gördün mü
Çiçek eydür ey derviş cümlenin ol yoludur

Yine sordum çiçeğe gözün neden yaşlıdır
Çiçek eydür ey derviş bağırcığım başlıdır
Yine sordum çiçeğe Yunusu bilirmisiz
Çiçek eydür ey derviş Yunus kırklar yarıdır.

* * *

SÖYLEYEMEM

Ey yarenler eydemezem, canım neye yandığını
Dil ile vasfedemem, gönlümü kim aldığını
Gönlüm dolu sığmaz dile, Âşıktır ol kim hal bile
Aşk niceyi verdi yele, anlayamaz nolduğunu

Aşktan haber bilenlerin, Aşk derdiyle dolanların
Küfrü iman olanların, ayıplaman güldüğünü
Ağlamak gülmektir aşıka, dirilmek ölmektir âşığa
Kahr ile lütfü bir bilir, bilmez melul olduğunu

Aşık yunus eyledi lâl, Yunus kanı aşka helal
Koy verin etsin paymal, görmesin ayrıldığını

* * *

SÖZ İSTEYEN

Ey dünü gün Hak isteyen, bilmez misin Hakk kandadır
Her kandasam anda hazır, kanda bakarsam andadır
İstemegil Hakk'ı ırak, Gönüldedir Hakk'a durak
Sen senliğin elden bırak, tenden içeri candadır

Gir gönüle bul andadır, benliğinin defterin dur
Ol has gevher bil andadır sanam kim ol ummandadır
Ol ummanda yüzbin gevher bir zerreden oldu kemter
Ol cana zeval mi erer, canı ab-ı hayvandadır

Eyleğil suretin viran, can sırrıdır ona eren
Batın gözüdür dost gören zahir gözü yabandadır
Kim ki gaflet icre geçer, canı zeval suyun içer
Derviş gönlü arşta uçar, çünki mekanı ondadır

* * *

SÖZLERİN ASLI

Ey sözlerin aslın bilen, gel de bu söz kandan gelir
Söz aslını anlamayan, sanır bu söz benden gelir
Söz karadan aktan değil, yazıp okumaktan değil
Bu yürüyen halktan değil, halık avazından gelir

Ne elif okudum ne cim varlığındandır kelecim
Bilmeye yüzbin müneccim, taliim ne ıldızdan gelir
Şule bize aydan değil, Aşk eri bu soydan değil
Rızkımız bu evden değil, derya-yı ummandan gelir

Biz bir bahane arada, Ayruk de elden ne gele
Hak cun emir eyler, Cana bu keleci andan gelir
Yunus bir dert ile âh et, Kahr evinde neyler rahat
Bu derde derman keffaret, bir ah ile suzdan gelir

* * *

SUFİYİM HALK İÇİNDE

Sufiyim halk içinde, tesbih elimden gitmez
Dilim mârifet söyler gönlüm hiç kabul etmez
Söylerim mârifeti, saluslanırım katı
Miskinliğe dönmeye gönlümden kibir gitmez

Görenler elim öper, tac u hırkaya bakar
Söyle sanırlar beni, zerrece günah etmez
Dışımda ibadetim sohbetim hoş taatım
İç pazara gelince bin yıllık ayyar etmez

Dışım derviş içim boş, dilim tatlı sözüm hoş
Amma ettiğim işi dinin değişen etmez
Yunus eksikliğini Allah'ına arz eyle
Onun keremi çoktur sen ettiğin o etmez

* * *

SUN KADEHİ EY SAKİ

Doldur bize sun kadehi, Aşk şarabından ey saki
Ol denizden içir bize, k'andan içer seyh u faki
Kim ki bir dem sohbet ola, mufti müderris mat ola
Bir ilahi devlet ola, ondan içen oldu baki

Okudun yedi mushafı, ha taat gösterir safi
Çünki amel eylemedin, gerekse var yüzyıl oku
Bin kez hacca vardın ise, Bin kez gaza kıldın ise
Bir kez gönül kırdı, ise gerekse var yollar doku

Gönül mü yeğ, Kabe mi yeğ, eyit bana aklı eren
Gönlü yeğ-durur zira kim gönüldedir dost durağı
Yunus işin budur,hemen tutgil gönüller eteğin
Dilersen baki olasın, gönüller oldu baki

* * *

ŞOL CENNETİN IRMAKLARI

Şol cennetin ırmakları,
Akar Allah deyu deyu.
Çıkmış İslâm bülbülleri,
Öter Allah deyu deyu.

Salınır tûbâ dalları,
Kur'an okur hem dilleri.
Cennet bağının gülleri,
Kokar Allah deyu deyu.

Kimi yiyip kimi içer,
Hep melekler rahmet saçar.
İdrîs nebî hulle biçer,
Diker Allah deyu deyu.

Altındandır direkleri,
Gümüştendir yaprakları.
Uzandıkça budakları,
Biter Allah deyu deyu.

Aydan arıdır yüzleri,
Misk-i amberdir sözleri.
Cennet'te hûrî kızları,
Gezer Allah deyu deyu.

Hakk'a âşık olan kişi,
Akar gözlerinin yaşı.
Pür nûr olur içi dışı,
Söyler Allah deyu deyu.

Ne dilersen Hak'tan dile,
Kılâvuzla gir bu yola.
Bülbül âşık olmuş güle,
Öter Allah deyu deyu.

Açıldı gökler kapısı,
Rahmetle doldu hepisi.
Sekiz Cennet'in kapısı,
Açar Allah deyu deyu.

Rıdvan-durur kapı açan,
İdrîs-durur hulle biçen.
Kevser şarabını içen,
Kanar Allah deyu deyu.

Miskin Yûnus var yarına,
Koma bugünü yarına.
Yarın Hakk'ın dîvânına,
Varam Allah deyu deyu.

* * *

ŞÖYLE GARİP BENCİLEYİN

İLAHİ
Aceb şu yerde var m’ola
Şöyle garîb bencileyin
Bağrı başlı gözü yaşlı
Şöyle garîb bencileyin

Gezdim Urum ile Şam’ı
Yukarı illeri kamu
Çok istedim bulamadım
Şöyle garîb bencileyin

Kimseler garîb olmasın
Hasret oduna yanmasın
Hocam kimseler olmasın
Şöyle garîb bencileyin

Söyler dilim ağlar gözüm
Garîblere göynür özüm

Meğer ki gökde yıldızım
Şöyle garîb bencileyin

Niçe bu derd ile yanam
Ecel ere birgün ölem
Meğer ki sinimde bulam
Şöyle garîb bencileyin

Bir garîb ölmüş diyeler
Üç günden sonra duyalar
Soğuk su ile yuyalar
Şöyle garîb bencileyin

Hey Emre'm Yûnus bî-çâre
Bulunmaz derdine çâre
Var imdi gez şârdan şâra
Şöyle garîb bencileyin (Tatcı, 2018, s. 275-276).

* * *

TAŞTIN YİNE DELİ GÖNÜL

Taştın yine deli gönül
Sular gibi çağlar mısın
Aktın yine kanlı yaşım
Yollarımı bağlar mısın

Nidem elim ermez yare
Bulunmaz derdime çare
Oldum ilimden avare
Beni bunda eğler misin

Yavı kıldım ben yoldası
Onulmaz bağrımın başı
Gözlerimin kanlı yaşı
Irmak olup çağlar mısın

Ben toprak oldum yoluna
Sen aşırı gözetirsin
Şu karşıma göğüs geren
Taş bağırlı dağlar mısın

Harami gibi yoluma
Arkuri inen karlı dağ
Ben yarimden ayrı düştüm
Sen yolumu bağlar mısın

Karlı dağların başında
Salkım salkım olan bulut
Saçın çözüp benim için
Yaşın yaşın ağlar mısın

Esridi Yunusun canı
Yoldayım illerim kanı
Yunus düşte gördü seni
Sayru mısın sağlar mısın

* * *

TEHİ GÖRME KİMSEYİ

Tehi görme kimseyi hiç kimsene boş değil
Eksiklik ile nazar erenlere hoş değil
Gönlünü derviş eyle dost ile biliş eyle
Aşk eri şol ma'nide derviş içi boş değil

Derviş bilir dervişi Hak yoluna durmuşu
Dervişler Huma kuşu çaylak u baykuş değil
Dervişlik aslı candan geçti iki cihandan
Haber verir sultandan bellidir yad kuş değil

Ey Yunus Hakk'ı bilen söylemez hergiz yalan
İkilik ile gelen doğru yol bulmuş değil

* * *

TEHİ GÖRMEN SİZ BENİ

— 7 —

Tehi görmen siz beni dost yüzün görüp geldim
Bâkî devlet rûzigâr dost ile sürüp geldim
Oldur söyleyen dilde varlık dostundur kulda
Varlığım her ol ilde ben bunda garip geldim
Bazergânım mata’ çok destgirum üstadım Hak
Ben ziyanum assıya anda denşirup geldim
Yedi gök yaradıldı aşk ile bünyâd oldu
Toprağa nazar oldu ahsırup durup geldim
Gördüm yedi tamusun sekiz uçmak kamusun
Korkudan günahımı anda sızırup geldim

Nuh oldum Tufan için çok duruştum din için
Fir’avnı Mûsâ ile suya boğdurup geldim
Zekerriyyâ ben oldum kaçtım ağaça girdim
Kanım dört yana saçtım depem dildirüp geldim
Eyyup oldum tenime cefâ kıldum canıma
Çağırdım Sübhân’ıma kurtlar doyurup geldim
Bir çöp oldum basıldım Mansur oldum asıldım
Hallaç panbuğu gibi bunda atılıp geldim
İsâ oldum Kudretten bahâne bir avretten
İnâyet oldu Hak’dan ölü dirgürüp geldim
Mûs- oldum Tûr’a ağdım bin bir kelime kıldım
Halâyık ne olasın ben anda bilüp geldim
Âdem oldum durmadım nefs boynunu burmadım
Yanılup buğday yedim uçmakdan sürlüp geldim
Muhammed’i bir gece Hak okudu Mi’race
Serteser ucdan uca bile yüz sürüp geldim
Yalınız Sübhân idi peygamberler cân idi
Yunus'da pinhân idi sûret değşirüp geldim

* * *

VÜCUD ŞEHRİ

İşbu vücud şehrine bir dem giresim gelir
İçindeki sultanın yüzün göresim gelir
İşidirim sözünü, göremezem yüzünü
Yüzünü görmekliğe, canım veresim gelir

Erenlerin sohbeti, arttırır marifeti
Bi-dertleri sohbetden, her dem süresim gelir
Miskin Yunusun canı, dört tabiat içinde
Aşk ile can sırrına pinhan varasım gelir

* * *

YA MUHAMMED CANIM ARZULAR SENİ

{{söz| Arayı arayı bulsam izini, İzinin tozuna sürsem yüzümü. Hak nasip eylese görsem yüzünü, Ya Muhammed canım arzular seni.

Bir mübarek sefer olsa da gitsem Kabe yollarında kumlara batsam Hup cemalin bir kez düşte seyretsem Ya Muhammed canım arzular seni.

Zerrece kalmadı kalbimde hile Sıtk ile girmişim ben hak yola Ebu Bekir, Ömer, Osman´da bile Ya Muhammed canım arzular seni.

Ali ile Hasan Hüseyin anda, Sevgisi gönülde, muhabbeti canda. Yarın mahşer gününde, ulu divanda Ya Muhammed canım arzular seni.

Arafat dağıdır bizim dağımız Anda kabul olur bizim duamız Medine´de yatar Peygamberimiz Ya Muhammed canım arzular seni

Yitirdim o dostu bilmem ne yanda? Sevgisi gönülde, muhabbet canda. Yarın mahşer günü ulu divanda, Ya Muhammed canım arzular seni.

Yunus senin methin eder dillerde, Sevilirsin bütün bu gönüllerde. Ağlayı ağlayı gurbet ellerde, Ya Muhammed canım arzular seni.

Yunus Emre

* * *

YAR YÜREĞİM YAR

Yar yüreğim yar, gör ki neler var

Bu halk içinde bize gülen var

Ko gülen gülsün, HAK bizim olsun

Gafil ne bilir, HAKKI seven var

Bu yol uzaktır menzili çoktur

Geçidi yoktur, derin sular var

Girdik bu yola Aşk ile bile

Gurbetlik ile bizi salar var

Her kim merdane, gelsin meydane

Kalmasın cana kimde hüner var

Yunus sen bunda meydan isteme

Meydan içinde merdaneler var

* * *

YEMEN ELLERİNDE VEYSEL KARANİ

-3-

-Şehnaz ilâhi, G. Yunus-

Rûm'da Acem'de âşık olduğum
Yemen ellerined Veyselkarânî
Allah'ın habibi dostum dediği
Yemen ellerinde Veyselkarranî

Asâsı var idi hurma dalından
Hırkası var idi deve yününden
Gözünü ayırmaz Kâ'be yolundan
Yemen ellerinde Veyselkaranî

Seher vakitlerde kalkar giderdi
Dâimâ Allah'ı tevhid ederdi
Âdeti bu idi deve güderdi
Yemen ellerinde Veyselkarâni

Yunus bunda idi kendisi anda
Arzum kaldı yine benim ol yerde
Aslını sorarsan Karen köyünde
Yemen ellerinde Veyselkaranî

* * *

YUNUS EMRE

YUNUS EMRE

XIII üncü asrın son nısfında yetişen Bektaşîlerdendir. Hayatı hakkındaki malûmat, ekseriyetle menkıbevî bir mahi­yet arzediyor. Fakat onun Hacı Bektaş halîfelerinden Taptuk Emre’ye mensub olduğu muhakkaktır. Nitekim kendisi de müteaddid şiirlerinde bu intisab keyfiyetini bahis mevzuu et­miş ve şeyhi hakkında gayet hürmetkâr bir lisan kullanmış­tır.

Yunus Emre, tanıdığımız ilk Bektaşî şairidir. Ve Bektaşî edebiyatının teşekkülünde büyük tesirleri olmuştur. Fakat bu kıymetli san’atkâr, yalnız Bektaşîler üzerinde müessir olmakla kalmamış, bütün tarikat mensublarınca benim­senmiş ve bütün mutasavvıf şairler tarafından taklid edilmiş­tir.

Bu değerli şahsiyet hakkında burada tafsilâta girişecek değilim. Onun bir kaç şi’rini örnek olarak dercetmekle iktifa ediyorum:

—1 —

Benem ol aşk bahrısı denizler hayran bana
Deryâ benim katremdir zerreler umman bana
Kaf dağı zerrem değil ay ü güneş bana kul
Hak’dır aslım şek değil mürşiddir Kur’an bana
Çün dosta gider yolum mülk-i ezeldir ilim
Aşkdan söyler bu dilim aşk oldu seyran bana

Yoğiken ol bârigâh varidi ol pâdişâh
Ah bu aşk elinden ah derd oldu derman bana
Âdem yaradılmadan can kalıba girmeden
Şeytan lâ’net olmadan arş idi seyran bana
Yaradıldı Mustafâ yüzü gül gönlü safâ
Ol kıldı Hak’ka vefâ andandır ihsan bana
Âşık halden bilmeyen ya delidir ya diri
Ben kuş dili bilürem söyler Süleyman bana
Şeriat ehli ırak iremez bu menzile
Aslım Hak’dır şek değil Mürşidim Kur’an bana
Yunus bu halk içinde eksiklidir Hak bilür
Dîvane olmuş çağırır dervişlik Bühtan bana

— 2 —

Ey âşıkan ey âşıkan aşk mezheb ü dindir bana
Gördü gözüm aşk yüzünü yas kamu düğündür bana
Ayruk bize yas eylemez gönlümüzü pas eylemez
Zehi Hak’dan gelen âvaz andan gelen ündür bana
Ayruk bana ben dimeyem kimesneye sen dimeyem
Ya kul ya sultan dimeyem kalsun işidenler tana
Ben bu aşktan ırılmayam dergâhından sürülmeyem
Bundan dahi gider isem senin ile varam sana
Ol dost beni viribidi var dünyayı bir gör didi
Geldim ü gördüm nicedir seni seven kalmaz sana
Kullarına va’deyleyen yarın gün görünem deyen
Ol dostların sevindiği yarının bu gündür bana
Yunus seni din edindi din nedir îman edindi
Aşka bu gün yarın nolur işi nedir önden sona

— 3 —

Hak’dan inen şerbeti içtik elhamdülillâh
Şol kudret denizin geçtik elhamdülillâh
Şu karşıki dağları meşeleri bağları
Sağlık safalık ile aştık elhamdülillâh

Kuruyıdik yaş olduk ayak idik baş olduk
Kanatlandık kuş olduk uçtuk elhamdülillâh
Vardığımız illere şol safâ gönüllere
Baba Taptuk ma'nisin saçtık elhamdülillâh
Beri gel barışalım yad isen bilişelim
Atımız eyerlendi eştik elhamdülillâh
İndik Rûm’u kışladık çok hayr ü şer işledik
Uş yine bahar geldi göçtük elhamdülillâh
Dirfillü pınar olduk irkildük ırmağ olduk
Akduk denize dolduk taşduk elhamdülillâh
Taptuğ’un tapusunda kul olduk kapısında
Yunus miskin çiğ idi pişdik elhamdülillâh

— 4 —

Aşkın aldı benden beni bana seni gerek seni
Ben yanaram dün ü günü bana seni gerek seni
Ne varlığa sevinirem ne yokluğa yerinürem
Aşkın ile avunuram bana seni gerek seni
Aşkın âşıklar öldürür aşk denizine daldırır
Tecelliyile doldurur bana seni gerek seni
Aşkın şarabından içem Mecnun olup dağa düşem
Sensin dün ü gün endişem bana seni gerek seni
Sofilere sohbet gerek ahilere ahret gerek
Mecnun’lara Leylâ gerek bana seni gerek seni
Eğer beni öldüreler külüm göğe savuralar
Toprağım anda çağıra bana seni gerek seni
Yunus dürür benim adım gün geldikçe artar odum
İki cihanda maksudum bana seni gerek seni

— 5 —

Bir sâkiden içdik şarap arşdan yüce meyhânesi
Ol sâkinin mestleriyüz canlar anın peymânesi
Aşk oduna yananların külli vücudu nûr ola
Ol od bu od’a benzemez hiç belürmez zebânesi

Bizim meclis mestlerinin demleri Enelhak olur
Yüz Hallac-ı Mansur gibi anın kemin dîvânesi
Ol meclis ki bizde vardır bunda ciğer kebâb olur
Ol şem’a kim bizde yanar ay ü güneş pervânesi
Bizim meclis Bekrîleri şol Şâh-ı Edhem gibidir
Belh şehrinde yüz bin ola her gûşede vîrânesi
Yunus bu cezbe sözlerin câhillere söylemegil
Bilmez misin câhillerin niçe geçer zamânesi

— 6 —

Nice bir besleyesin bu kaddile kameti
Düştün dünyâ zevkine unuttun kıyâmeti
Derviş kazan ye yedir bir gönül ele getir
Yüz Kâbeden yeğrekdir bir gönül ziyâreti
Uslu değil delidir halka salûsluk satan
Nefsin müslüman etsin var ise kerâmeti
Yüz bin peygamber gele hiç şefâat olmaya
Vay eğer olmaz ise Allah’ın inâyeti
Nefsin müslüman eden Hak yolun doğru varır
Yarın ana oliser Muhammed şefâati
Yunus imdi sen dahi gerçeklerden oligör
Gerçek erenler imiş cümlenin ziyâreti

— 7 —

Tehi görmen siz beni dost yüzün görüp geldim
Bâkî devlet rûzigâr dost ile sürüp geldim
Oldur söyleyen dilde varlık dostundur kulda
Varlığım her ol ilde ben bunda garip geldim
Bazergânım mata’ çok destgirum üstadım Hak
Ben ziyanum assıya anda denşirup geldim
Yedi gök yaradıldı aşk ile bünyâd oldu
Toprağa nazar oldu ahsırup durup geldim
Gördüm yedi tamusun sekiz uçmak kamusun
Korkudan günahımı anda sızırup geldim

Nuh oldum Tufan için çok duruştum din için
Fir’avnı Mûsâ ile suya boğdurup geldim
Zekerriyyâ ben oldum kaçtım ağaça girdim
Kanım dört yana saçtım depem dildirüp geldim
Eyyup oldum tenime cefâ kıldum canıma
Çağırdım Sübhân’ıma kurtlar doyurup geldim
Bir çöp oldum basıldım Mansur oldum asıldım
Hallaç panbuğu gibi bunda atılıp geldim
İsâ oldum Kudretten bahâne bir avretten
İnâyet oldu Hak’dan ölü dirgürüp geldim
Mûs- oldum Tûr’a ağdım bin bir kelime kıldım
Halâyık ne olasın ben anda bilüp geldim
Âdem oldum durmadım nefs boynunu burmadım
Yanılup buğday yedim uçmakdan sürlüp geldim
Muhammed’i bir gece Hak okudu Mi’race
Serteser ucdan uca bile yüz sürüp geldim
Yalınız Sübhân idi peygamberler cân idi
Yunus'da pinhân idi sûret değşirüp geldim

— 8 —

Dervişlik dedikleri bir acâip duzakdır
Derviş olan kişiye evvel dirlik gerekdir
Çün erde dirlik ola Hak ile birlik ola
Varlığı elden koyup ere kulluk gerekdir
Kulluk ile erene bakup Hak’kı görene
Senden haber sorana key miskinlik gerekdir
Hak ere benim didi varlığın erde kodu
Erenlerin himmeti yerden göğe direkdir
Bu dervişlik berâtın okumadı müftiler
Anlar ne bilsün anı bu bir gizli varakdır
Yunus sen ârif isen anladım bildim deme
Tut miskinlik eteğin âhır sana gerekdir

— 9 —

İlim ilim bilmekdir ilim kendin bilmekdir
Sen kendini bilmezsin ya nice okumakdır

Okumakdan ma’nâ ne kişi Hak’kı bilmekdir
Çün okudun bilmezsin ha bir kuru emektir
Okudum bildim deme çok tâat kıldım deme
Eri Hak bilmez isen abes yere yelmektir
Dört kitabın ma’nâsı bellidir bir elifte
Sen elifi bilmezsin bu nice okumakdır
Yigirmi dokuz hece okusan ucdan uca
Sen elif dersin hoca ma’nâsı ne demektir
Yunus Emre der Hoca gerekse bin var Hacca
Hepisinden iyice bir gönüle girmektir.$kitap$, 1070) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('yunus-emre', 'tr', 5, $kitap$Yunus Emre$kitap$, $kitap$YUNUS EMRE

YUNUS EMRE

XIII üncü asrın son nısfında Garbî Anadoluda yetişen Yunus Emre Tasavvufî halk şiirinin ilk ve en kuvvetli san'atkârıdır.

— 1 —

Ey âşıkan ey âşıkan
Aşk mezhebi dindar bana
Gördü gözüm dost yüzini
Kamu yas düğündür bana

Ayruk bize yas eylemes
Gönlümüzü pas eylemez
Zihi dosttan gelen âvaz
Andan gelen ündür bana

Ayruk bana ben dimeyim
Kimseneye sen dimeyim
Ya kul ya sultan dimeyim
İşidenler kalsun tana

Ben aşkından ayrılmayam
Dergâhından sürülmiyem
Bundan dahi giderisem
Senünile varam sana

Ol dost beni dirübidi
Var dünyayı bir gör didi
Geldüm gördüm hoş ârâyiş
Seni seven kalmaz ana

Kullarına va'de kıldı
Yarınki gün görem didi

Ol dostların sevindüği
Yarın mı bu gündür bana

YUNUS seni din idindi
Din nedür iman idindi
Aşka bugün yarın nolur
İşi nedür önden sona

— 2 —

Bir ben değil seni seven
Cümle âlemler sevici
Yüz bin ola her gûşede
Yoluna canlar verici

Ben kim olam seni sevem
Ya yoluna canım verem
Sevenleri görüceğiz
Ben de bir boyun eğici

Gel varalım şol mürşide
Soralım bu derde çare
Kim ola kim dosta ere
Düşman ile dost olucu

Âşıkım der dava kılur
Arifler yanına girür
Yatır supha değin uyur
Ey yalancı lâf urucu

YUNUS gibi biçareyim
Şöyle mahrum günahı çok
Ararlarsa bulunmaya
Nefsü hevasın koyucu

— 3 —

Ben yürürem yana yana
Aşk boyadı beni kana
Ne âkilem ne divane
Gel gör beni aşk neyledi

Gâh eserim yeller gibi
Gâh tozarım yollar gibi
Gâh çağlarım seller gibi
Gel gör beni aşk neyledi

Ben yürürem elden ele
Dost sorarım dilden dile
Gurbette halim kim bile
Gel gör beni aşk neyledi

Benzim sarı gözlerim yaş
Bağrım yara ciğerim taş
Halim bilen derdli kardaş
Gel gör beni aşk neyledi

Aşkın beni mest eyledi
Aldı gönlüm hast-eyledi
Öldürmeğe kast eyledi
Gel gör beni aşk neyledi

Ben YUNUS-i biçareyim
Aşk elinden avareyim
Baştan ayağa yareyim
Gel gör beni aşk neyledi

—4—
Aşkın aldı beni benden

Bana seni gerek seni
Ben yanarım dünü günü
Bana seni gerek seni

Ne varlığa sevinirem
Ne yokluğa yerinirem
Aşkın ile öğünürem
Bana seni gerek seni

Âşıklara sohbet gerek
Zâhidlere cennet gerek
Mecnunlara Leylâ gerek
Bana seni gerek seni

Eğer beni öldüreler
Külüm göğe savuralar
Toprağım anda çağırır
Bana seni gerek seni

Cennet cennet dedikleri
Bir ev ile birkaç huri
İsteyene ver anları
Bana seni gerek seni

YUNUS dürür benim adım
Dün gün artar benim derdim
İki cihanda maksudum
Bana seni gerek seni

— 5 —

Mana eri bu yolda
Melül olası değül
Mana duyan gönüller
Her giz ölesi değil

Ten fânidir can ölmez
Çün gitti giru gelmez
Ölür ise ten ölür
Canlar ölesi değül

Gevhersiz gönüllere
Yüz bin söz ider isen
Hak'tan nasîb olmasa
Nasîb olası değül

Yarattı Hak dünyâyı
Muhammed dostluğuna
Dünyâya gelen gider
Bâkî kalası değül

YUNUS gözün görürken
Yerağın eyleyi gör
Gelmedi anda varan
Giru gelesi değül

— 6 —

Haktan nazar oldu bana
Hak kupusun açar oldum
Girdim Hak'kın haznesine
Dürlü güher seçer oldum

Devlet tâcı başa kondu
Aşk kadehin bana sundu
Susadığınca ben dahi
Her dem anı içer oldum

Esritti aşka düşürdü
Ciğerim aşka bişürdü
Aklım başıma düşürdü
Hayrı şerden seçer oldum

Hayır oldu benim işim
Endîşeli oldu duşum
Nefsim başını kesüben
Şer işlerden kaçar oldum

Kesildi nefis baş oldu
Fiskü fesad işler kıldı
Hak'tan bana nazar oldı
Kanatlandım uçar oldum

Uçdum bir hoş yere kondum
Bu dünyâyı bâkî sandum
Ey yârenler ben usandum
Kondum giru göçer oldum

Dutsak idi cânum anda
Kalmış idim bir vîranda
Gel didiler vardır anda
Yöneldim uş geçer oldum

YUNUS Hak'ka bilişeli
Cânü gönül virişeli
Şol Taptuğ'a irişeli

Gözlerümi açar oldum

— 7 —
Yakdun beni yandırdun

Noldun hey gönül noldun
Âlemden usandırdun
Noldun hey gönül noldun

Uçdun hey gönül uçdun
Yidi deryâyı geçdün
Ol dost iline göçdün
Noldun hey gönül noldun

Uçarsın usanmazsın
Bir budağa konmazsın
Hiç ölümün sanmazsız
Noldun hey gönül noldun

Pervâneye sordılar
Niçün yanmazsın oda
Dosttan haber mi geldi
Noldun hey gönül noldun

Pervâne kamu gelsün
Gelsün nazar eylesün
Yanmak nic-olur görsün
Noldun hey gönül noldun

Çün aşk oldu mihmânun
Ana fedâ kul cânun
Yanmaktur işün senün
Noldun hey gönül noldun

— 8 —

Sen bu cihan mülküni
Kafadan kafa tutdun tut
Ya bu dünyâ mâlini
Oynayuben ütdün tut

Sen Feridun hazinesin
Nûşirevân-ı gencile

İletüp Karun malini
Sen mâline katdın tut

Ömrün dilim bir ok idi
Yay içinde dopdolu
Dolmuş oka ne durmak
Ha sen anı attın tut

Bu cümle bir taamdır
Ağzında çiğnenmiş bil
Çiğnenmişe ne durmak
Ha sen ani yutdun tut

Ahır bir gün ölürsün
Ölüm vardur billürsün
Kamulardan ayrılup
Varup sen de yatdun tut

Sen Süleyman köşküne
Taht kurup oturdun bil
Div periye dübedüz
Sen hükümler itdün tut

Çün denize gark oldun
Buğazına geldi su
Deliv gibi dalınma
Ey bîçâre bitdün tut

Yüz yıllar hoşluğile
Ömrün geçerse YUNUS
Son ucu bir nefesdür
Sen anı düketdün tut$kitap$, 315) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
-- mehmet-akif (7 bölüm)
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('mehmet-akif', $kitap$Mehmet Âkif Ersoy$kitap$, array['siir', 'klasik']::text[], '#6E2A2A', '#F6E3D3', null, $kitap${"tr": "İstiklal Marşı'nın şairi Mehmet Âkif'in Safahat'tan şiirleri: Köse İmam, Seyfi Baba, Çanakkale Şehitlerine ve daha fazlası.", "en": "Poems from the Safahat by Mehmet Âkif Ersoy, author of the Turkish national anthem, including \"To the Martyrs of Çanakkale\".", "uz": "Turkiya madhiyasi muallifi Mehmet Okif Ersoyning «Safahat»dan sheʼrlari."}$kitap$::jsonb, true, 0) on conflict (id) do update set author = excluded.author, categories = excluded.categories, color = excluded.color, ink = excluded.ink, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('mehmet-akif', 'tr', $kitap$Şiirler$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'mehmet-akif' and lang = 'tr' and idx >= 7;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('mehmet-akif', 'tr', 0, $kitap$Adamlığın Yolu Nerdense, Bul Da Girmeye Bak — Bayram$kitap$, $kitap$ADAMLIĞIN YOLU NERDENSE, BUL DA GİRMEYE BAK

Nasihatım sana: Her şeyle iştigali bırak;
Adamlığın yolu nerdense, bul da girmeye bak.
Adam mısın: Ebediyyen cihanda hürsün, gez;
Yular takıp seni bir kimsecikler sürükleyemez.
Adam değil misin, oğlum: Gönüllüsün semere;
Küfür savurma boyun kestiğim semercilere.

* * *

AH O DİN NERDE

Ah o din nerde, o azmin, o sebatın dini;
O yerin gökten inen dini, hayatın dini?
Bu nasıl dar, ne kadar basmakalıp bir görenek?
Müslümanlık mı dedin? ... Tövbeler olsun, ne demek!

* * *

ÂHİRET YOLU

sokakta sâde bir 'âmîn!' sadâsıdır gidiyor:
mahalle halkı birikmiş, imam duâ ediyor.
basık bir ev; kapının iç yanında bir tâbût,
başında çınlayan âvâzı dinliyor, mebhût;
denildi: 'fâtiha!'; âmîni kestiler bu sefer,
göğüsler inledi, derken, açık duran eller,
hazîn alınları bir kerre okşayıp indi;
deminki zemzemeler bir zaman için dindi.
duyuldu sonra imâmın nidâ-yı mağmûmu,
diyordu:
- söyleyin allâh için şu merhûmu,
nasıl bilirsiniz ey müslümanlar?
- iyi biliriz!
- yarın huzûr-i ilâhîde toplanıp hepiniz,
bu yolda hüsn-i şehâdet edersiniz ya?
- evet!
- imâm efendi, helâllık da iste, merhamet et...
- helâl edin hadi öyleyse şimdi hakkınızı.
- helâl edin hadi bekletmeyin adamcağızı!

cemâatin yüreğinden kopup 'helâl olsun! '
nidâ-yı saffeti, birden cenâze, ah-ı derûn,
misâli uğradı evden; fezâda yükseldi
içerde başladı bir cûş-i nevhadır şimdi;
baş örtüsüyle kadınlar gözüktü pencereden:
- bıraktın öyle mi, en sonra kardeşim, bizi sen!
- yıkıldı dostlar evim, barkım... ah gitti kocam! ..
- dayım melek gibi insandı; ben nasıl yanmam!
- tamam otuz senedir komşuyuz da bir kerre,
kızıp da 'ey!' demiş insan değildi, hemşîre!
- zavallı remziye! boynun büküldü evlâdım...
- babam ne oldu?
- baban... öldü.
- etme ayşe hanım,
bu söylenir mi ya? hicrân olur zavallı kıza...
ayol, şu öksüzü bir parçacık avutsanıza...
açın da cumbayı etrâfa baksın ağlamasın...

göründü cumbada baktım ki tombalak, sarışın,
sevimli bir küçücek kız... beşinde ancak var.
donuk yanakları üstünde parlayan yaşlar,
zavallının eriyen ruh-i bî-günâhı idi.
benim o mersiye yâdımda ağlıyor ebedî.
sefine pâre ki sırtında mevc-i bî-hissin,
yüzer... önünde ademden nişâne bir engin,
çeker durur onu sâhil-cüdâ açıklarına;
bakar mı bir taşın üstünde durmuş ağlıyana?
cenâze dûş-i cemâatte çalkalandıkça,
o tahta pâreye benzerdi, düşmüş emvâca.
nasıl duyar ki uzaklarda inleyen kadını?
nasıl görür ki yetîmin huruş eden yaşını?
bu hây ü hûy-i kıyâmet-nümûn içinde söner,
samîm-i hilkati sûzân eden enîn-i beşer.

değilmiş öyle geniş nâlenin hudûdu meğer:
sokak bitip dönülürken kesildi mâtemler.
o tahta pâre-i câmid, o iğbirâr-ı samût,
güzer-gehindeki eşbâhı bir mehîb sükût
içinde haşr ederek dalgalarla seyrediyor;
zemîne bakmıyor artık semâ deyip gidiyor.
bu mahmilin neye sık sık değişsin efrâdı?
suâli fikre büyük bir hakîkat anlattı:
evet bekâ ezecek cism-i zâr-ı fânîyi,
vücûd çekmiyecek ömr-i câvidânîyi,
bu bâr-ı müdhişin altında titreyip dizler,
dayanmıyor üç adımdan ziyâde dûş-i beşer!
ağır ağırgidiyorken cenâze kâfilesi,
nihâyet oldu musallâ birinci merhalesi.
çıkınca üstüne son minberin hatîb-i memât,
açıldı dîde-i im'âna perde perde hayât.

senin en son serîrindir şu bî pervâ uzanmış taş;
ki nermin hâb-gâhından çıkar, bir gün vurursun baş!
elinden yok halâs imkânı, mâdâme'l-hayât uğraş...
o, mutlak sedd-i râhındır, aşılmaz.. muktedirsen aş! '

musallâ: müncemid bir mevcidir eşk-i yetîmânın;
musallâ: ahıdır, berceste, mâtem-zâr-ı dünyânın;
musallâ: minber-i teblîğidir dünyâda, ukbânın;
musallâ: ders-i ibrettir durur pîşinde, irfânın.

bu minberden iner nâsûta en müdhiş hakîkatler,
bu yerden yükselir lâhûta en hâlis kanâ'atler.
civârından geçer zulmette bî pâyan hayâletler:
kefen-ber-dûş geçmişler, kalan üryan sefâletler!

babam, kardeşlerim, evlâdım, annem... belki bunlardan
muazzez bildiğim kıymetli birçok yâr-ı can el'ân
bu taştan atfeder zanneylerim dünyâya son im'ân...
benim rûhum bu heykelden duyar hâmûş bin efgân!
serîr-i saltanatlar devrilir, alt üst olur dünyâ;
müşeyyed bürc ü bârülar düşer bir bir, bu taş hâlâ,
zamânın dest-i tahrîbiyle, durmuş, eyler istihzâ;
bütün mevcûda hâkim bir adem timsâlidir gûyâ.

namaz kılındı; duâ bitti. kârban, yoluna
düzüldü taht-ı memâtın girip birer koluna.
yarım sâat henüz olmuştu. yolcular durdu;
demek ki; komşusu dünyânın âhiret yurdu.
cenâze indi omuzdan yavaş yavaş, sonra,
sokuldu servilerin ortasında bir çukura,
atıldı üstüne üç beş kürek kemikli çamur
kabardı toprağın altında bir an, bir ur!
evet, çıban, ki yatan duymuyorsa dehşetini,
dönün de arkadakinden sorun fecâ'atini·
sükûn içinde uyurken şu bir yığın toprak
ilel'ebed o küçük rûh çırpınıp duracak! ...

* * *

AHLAKIMIZ YÜKSELMELİ

Sade bir sözdür fakat hikmetlerin en mücmeli:
Bir halas imkanı var: Ahlakımız yükselmeli,
Yoksa pek korkunç olur katmerleşip hüsranımız...
Çünkü hem dünya gider, hem din, eğer yapmazsanız.

* * *

ASIMIN NESLİ

Şu Boğaz Harbi nedir? Var mı ki dünyâda eşi?
En kesîf orduların yükleniyor dördü beşi,
-Tepeden yol bularak geçmek için Marmara’ya-
Kaç donanmayla sarılmış ufacık bir karaya.
Ne hayâsızca tehaşşüd ki ufuklar kapalı!
Nerde -gösterdiği vahşetle “Bu: Bir Avrupalı!”
Dedirir- yırtıcı, his yoksulu, sırtlan kümesi,
Varsa gelmiş, açılıp mahbesi, yâhud kafesi!

Eski Dünyâ, Yeni Dünyâ, bütün akvâm-ı beşer,
Kaynıyor kum gibi, tûfan gibi, mahşer mahşer.
Yedi iklîmi cihânın duruyor karşına da,
Ostralya’yla berâber bakıyorsun: Kanada!
Çehreler başka, lisanlar, deriler rengârenk;
Sâde bir hâdise var ortada: Vahşetler denk.
Kimi Hindu, kimi yamyam, kimi bilmem ne belâ...
Hani, tâ’ûna da züldür bu rezîl istîlâ!
Ah o yirminci asır yok mu, o mahlûk-i asîl,
Ne kadar gözdesi mevcûd ise hakkıyle sefîl,
Kustu Mehmedçiğin aylarca durup karşısına;
Döktü karnındaki esrârı hayâsızcasına.
Maske yırtılmasa hâlâ bize âfetti o yüz...
Medeniyyet denilen kahbe, hakîkat, yüzsüz.
Sonra mel’undaki tahrîbe müvekkel esbâb,
Öyle müdhiş ki: Eder her biri bir mülkü harâb.

Öteden sâikalar parçalıyor âfâkı;
Beriden zelzeleler kaldırıyor a’mâkı;
Bomba şimşekleri beyninden inip her siperin;
Sönüyor göğsünün üstünde o arslan neferin.
Yerin altında cehennem gibi binlerce lağam ;
Atılan her Iağamın yaktığı: Yüzlerce adam.

Ölüm indirmede gökler, ölü püskürmede yer;
O ne müdhiş tipidir: Savrulur enkâz-ı beşer...
Kafa, göz, gövde, bacak, kol, çene, parmak, el, ayak,
Boşanır sırtlara, vâdîlere, sağnak sağnak.
Saçıyor zırha bürünmüş de o nâmerd eller
Yıldırım yaylımı tûfanlar, alevden seller
Veriyor yangını, durmuş da açık sînelere,
Sürü hâlinde gezerken sayısız tayyâre .
Top tüfekten daha sık, gülle yağan mermîler...
Kahraman orduyu seyret ki bu tehdîde güler!
Ne çelik tabyalar ister, ne siner hasmından;
Alınır kal’a mı göğsündeki kat kat îman?
Hangi kuvvet onu, hâşâ, edecek kahrına râm?
Çünkü te’sîs-i İlâhî o metîn istihkâm.

Sarılır, indirilir mevki’-i müstahkemler,
Beşerin azmini tevkîf edemez sun’-i beşer ;
Bu göğüslerse Hudâ’nın ebedî serhaddi;
“O benim sun’-i bedî’im, onu çiğnetme” dedi.
Âsım’ın nesli... diyordum ya... nesilmiş gerçek:
İşte çiğnetmedi nâmûsunu, çiğnetmeyecek.

Şühedâ gövdesi, bir baksana, dağlar, taşlar...
O, rükû olmasa, dünyâda eğilmez başlar,
Yaralanmış temiz alnından, uzanmış yatıyor;
Bir hilâl uğruna, yâ Rab, ne güneşler batıyor!
Ey, bu topraklar için toprağa düşmüş, asker!
Gökten ecdâd inerek öpse o pâk alnı değer.
Ne büyüksün ki kanın kurtarıyor Tevhîd’i...
Bedr’in arslanları ancak, bu kadar şanlı idi...
Sana dar gelmeyecek makberi kimler kazsın?
“Gömelim gel seni târîhe” desem, sığmazsın.
Herc ü merc ettiğin edvâra da yetmez o kitâb...
Seni ancak ebediyyetler eder istîâb.
“Bu, taşındır” diyerek Kâ’be’yi diksem başına;
Rûhumun vahyini duysam da geçirsem taşına;
Sonra gök kubbeyi alsam da, ridâ nâmıyle,
Kanayan lâhdine çeksem bütün ecrâmıyle;
Mor bulutlarla açık türbene çatsam da tavan,
Yedi kandilli Süreyyâ’yı uzatsam oradan;
Sen bu âvîzenin altında, bürünmüş kanına,
Uzanırken, gece mehtâbı getirsem yanına,
Türbedârın gibi tâ fecre kadar bekletsem;
Gündüzün fecr ile âvîzeni lebrîz etsem;
Tüllenen mağribi, akşamları sarsam yarana...
Yine bir şey yapabildim diyemem hâtırana.

Sen ki, son ehl-i salîbin kırarak savletini,
Şarkın en sevgili sultânı Salâhaddîn’i,
Kılıç Arslan gibi iclâline ettin hayran...
Sen ki, İslâm’ı kuşatmış, boğuyorken hüsran,
O demir çemberi göğsünde kırıp parçaladın;
Sen ki, rûhunla berâber gezer ecrâmı adın;
Sen ki, a’sâra gömülsen taşacaksın... Heyhât,
Sana gelmez bu ufuklar, seni almaz bu cihât...

Ey şehîd oğlu şehîd, isteme benden makber,
Sana âgûşunu açmış duruyor Peygamber.

* * *

ATİYİ KARANLIK GÖREREK AZMİ BIRAKMAK

Âtiyi karanlık görerek azmi bırakmak...
Alçak bir ölüm varsa, emînim, budur ancak.
Dünyâda inanmam, hani görsem de gözümle.
İmânı olan kimse gebermez bu ölümle:
Ey dipdiri meyyit, 'İki el bir baş içindir.'
Davransana... Eller de senin, baş da senindir!
His yok, hareket yok, acı yok... Leş mi kesildin?
Hayret veriyorsun bana... Sen böyle değildin.
Kurtulmaya azmin neye bilmem ki süreksiz?
Kendin mi senin, yoksa ümîdin mi yüreksiz?
Âtiyi karanlık görüvermekle apıştın?
Esbâbı elinden atarak ye'se yapıştın!
Karşında ziyâ yoksa, sağından, ya solundan
Tek bir ışık olsun buluver... Kalma yolundan.
Âlemde ziyâ kalmasa, halk etmelisin, halk!
Ey elleri böğründe yatan, şaşkın adam, kalk!
Herkes gibi dünyâda henüz hakk-i hayâtın
Varken, hani herkes gibi azminde sebâtın?
Ye's öyle bataktır ki; düşersen boğulursun.
Ümîde sarıl sımsıkı, seyret ne olursun!
Azmiyle, ümidiyle yaşar hep yaşayanlar;
Me'yûs olanın rûhunu, vicdânını bağlar
Lânetleme bir ukde-i hâtır ki: çözülmez...
En korkulu câni gibi ye'sin yüzü gülmez!
Mâdâm ki alçaklığı bir, ye's ile şirkin;
Mâdâm ki ondan daha mel'un daha çirkin
Bir seyyie yoktur sana; ey unsur- îman,
Nevmid olarak rahmet-i mev'ûd-u Hudâ'dan,
Hüsrâna rıza verme... Çalış... Azmi bırakma;
Kendin yanacaksan bile, evlâdını yakma!

Evler tünek olmuş, ötüyor bir sürü baykuş...
Sesler de: 'Vatan tehlikedeymiş... Batıyormuş! '
Lâkin, hani, milyonları örten şu yığından,
Tek kol da yapışsam demiyor bir taraftan!
Sâhipsiz olan memleketin batması haktır;
Sen sâhip olursan bu vatan batmayacaktır.
Feryâdı bırak, kendine gel, çünkü zaman dar...
Uğraş ki: telâfi edecek bunca zarar var.
Feryâd ile kurtulması me'mûl ise haykır!
Yok, yok! Hele azmindeki zincirleri bir kır!
'İş bitti... Sebâtın sonu yoktur! ' deme, yılma.
Ey millet-i merhûme, sakın ye'se kapılma.

* * *

ÂTİYİ KARANLIK GÖREREK AZMİ BIRAKMAK

"Oğullarım! Gidiniz de Yûsuf'la kardeşini araştırınız,hem sakın Allah'ın inâyetinden ümîdinizi kesmeyiniz;zîrâ,kafirlerden başkası Allah'ın inâyetinden ümîdini kesmez."(Yûsuf(12) sûresi,87.âyet)

Âtiyi karanlık görerek azmi bırakmak...
Alçak bir ölüm varsa, emînim, budur ancak.
Dünyâda inanmam, hani görsem de gözümle.
İmânı olan kimse gebermez bu ölümle:
Ey dipdiri meyyit, "İki el bir baş içindir."
Davransana... Eller de senin, baş da senindir!
His yok, hareket yok, acı yok... Leş mi kesildin?
Hayret veriyorsun bana... Sen böyle değildin.
Kurtulmaya azmin neye bilmem ki süreksiz?
Kendin mi senin, yoksa ümîdin mi yüreksiz?
Âtiyi karanlık görüvermekle apıştın?
Esbâbı elinden atarak ye'se yapıştın!
Karşında ziyâ yoksa, sağından, ya solundan
Tek bir ışık olsun buluver... Kalma yolundan.
Âlemde ziyâ kalmasa, halk etmelisin, halk!
Ey elleri böğründe yatan, şaşkın adam, kalk!
Herkes gibi dünyâda henüz hakk-i hayâtın
Varken, hani herkes gibi azminde sebâtın?
Ye's öyle bataktır ki; düşersen boğulursun.
Ümîde sarıl sımsıkı, seyret ne olursun!
Azmiyle, ümidiyle yaşar hep yaşayanlar;
Me'yûs olanın rûhunu, vicdânını bağlar
Lânetleme bir ukde-i hâtır ki: çözülmez...
En korkulu câni gibi ye'sin yüzü gülmez!
Mâdâm ki alçaklığı bir, ye's ile şirkin;
Mâdâm ki ondan daha mel'un daha çirkin
Bir seyyie yoktur sana; ey unsur- îman,
Nevmid olarak rahmet-i mev'ûd-u Hudâ'dan,
Hüsrâna rıza verme... Çalış... Azmi bırakma;
Kendin yanacaksan bile, evlâdını yakma!

Evler tünek olmuş, ötüyor bir sürü baykuş...
Sesler de: "Vatan tehlikedeymiş... Batıyormuş!"
Lâkin, hani, milyonları örten şu yığından,
Tek kol da demiyor bir tarafından!
Sâhipsiz olan memleketin batması haktır;
Sen sâhip olursan bu vatan batmayacaktır.
Feryâdı bırak, kendine gel, çünkü zaman dar...
Uğraş ki: telâfi edecek bunca zarar var.
Feryâd ile kurtulması me'mûl ise haykır!
Yok, yok! Hele azmindeki zincirleri bir kır!
'İş bitti... Sebâtın sonu yoktur!' deme, yılma.
Ey millet-i merhûme, sakın ye'se kapılma.

* * *

AYRILIK HİSSİ NASIL GİRDİ SİZİN BEYNİNİZE?

Müslümanlık sizi gayet sıkı, gayet sağlam,
Bağlamak lazım iken, anlamadım, anlıyamam,

Ayrılık hissi nasıl girdi sizin beyninize?
Fikr-i kavmıyyeti şeytan mı sokan zihninize?

Birbirinden muteferrik bu kadar akvamı,
Aynı milliyetin altında tutan İslam'ı,

Temelinden yıkacak zelzele, kavmiyettir.
Bunu bir lahza unutmak ebedi haybettir...

Arnavutlukla, Araplıkla bu millet yürümez..
Son siyasetse bu! Hiç böyle siyaset yürümez!

Sizi bir aile efradı yaratmış Yaradan;
Kaldırın ayrılık esbabını artık aradan.

Siz bu davada iken yoksa, iyazen-billah,
Ecnebiler olacak sahibi mülkün nagah.

Diye dursun atalar: 'Kal'a içinden alınır.'
Yok ki hiç bir kişiden... Millet-i merhume sağır!

Bir değil mahvedilen devlet-i İslamiyye...
Girdiler aynı siyasetle bütün makbereye.

Girmeden tefrika bir millete, düşman giremez;
Toplu vurdukca yürekler, onu top sindiremez.

Bırakın eski hükümetleri meydandakiler
Yetişir, şöyle bakıp ibret alan varsa eğer.

İşte Fas, işte Tunus, işte Cezayir, gitti!
İşte Irak'ı da taksim ediyorlar şimdi.

30 Muharrem 1331
27 Kanunuevvel 1328
1913

* * *

AZMİNE SARIL

Ye's öyle bir bataktır ki,
Düşersen boğulursun
Azmine sarıl sımsıkı
Bak ne olursun.

* * *

BAYRAM

Âfâk bütün hande, cihan başka cihandır;
Bayram ne kadar hoş, ne şetâretli zamandır!

Bayramda güler çehre-i mâ'sûm-i sabâvet,
Ümmîd çocuk sûret-i sâfında ıyandır

Her cebhede bir nûr-i mücerred lemeânda;
Her dîdede bir rûh demâdem cevelândır.

Âlâm-ı hayâtın iki kat büktüğü ecsâd
Feyzindeki te'sîr ile âsûde revandır.

Ferdâ-yı sükûn perveridir sâl-i cidâlin,
Nevmîd düşen kalbe ümîd-âver-i candır.

Heycâ-yi maîşetteki feryâd-ı mehîbin
Dünyâda biraz dindiği an varsa bu andır.

Subhunda bahârın şu sabâhat bulunur mu?
Bak çehre-i gabrâya: Nasıl şen, ne civandır!

Her sînede bir kalb-i meserret darabanda,
Her kalbde bir âlem-i eşvâk nihandır.

Raksân oluyor cünbüş-i dûşiyle anâsır,
Gûya ki bütün sadr-ı zemin pür-galeyandır.

Eşbahı da cûşân ediyor feyz-i mübîni,
Yâ Rab bu nasıl rûh-i avâlim-sereyandır!

Bayramda gelir yâ da ne hoş hâtıralar ki:
Bin ömre verilmez, o kadar kadri girandır,

Iydin bana dâim görünür levh-i kerîmi:
Mâzî-i tufûliyyetimin yâd-ı besîmi.

Birinci gün hava bir parça nâ-müsâiddi;
İkinci gün açılıp, sonra pek güzel gitti.

Dedim ki: 'Fâtih'e çıksam yavaşça, bir yanda
Durup o âlemi seyreylesem de meydanda,

Ziyâret etsem ehibbâyı sonradan... Hoş olur.
Bütün gün evde oturmak ne olsa pek boştur. '

Bu arzû-yi tenezzüh gelince, artık ben
Durur muyum? Ne gezer! Fırladım hemen evden.

Gelin de bayramı Fâtih'te seyredin, zirâ
Hayâle, hâtıra sığmaz o herc ü merc-i safâ,

Kucakta gezdirilen bir karış çocuklardan
Tutun da, tâ dedemiz demlerinden arta kalan,

Asırlar ölçüsü boy boy asâli nesle kadar,
Büyük küçük bütün efrâd-i belde, hepsi de var!

Adım başında kurulmuş beşik salıncaklar,
İçinde darbuka, teflerle zilli şakşaklar,

Biraz gidin; Kocaman bir çadır... Önünde bütün,
Çoluk çocuk birer onluk verip de girmek için

Nöbetle bekleşiyorlar. Acep içinde ne var?
'Caponya'dan gelen insan suratlı bir canavar! '

Geçin: sırayla çadırlar. Önünde her birinin.
Diyor: 'Kuzum, girecek varsa durmasın girsin.'

Bağırmadan sesi bitmiş ayaklı bir îlân,
'Alın gözüm buna derler...' sadâsı her yandan.

Alettirikçilerin keyfi pek yolunda hele:
Gelen yapışmada bir mutlaka o saplı tele.

Terazilerden adam eksik olmuyor; birisi
İnince binmede artık onun da hemşerisi:

'Hak okka çünkü bu kantar... Frenk îcâdı gıram
Değil! Diremleri dörtyüz, hesapta şaşmaz adam.'

- Muhallebim ne de kaymak!
- Şifalıdır macun!
- Simit mi istedin ağa?
- Yokmuş onluğun, dursun.

O başta: Kuşkunu kopmuş eğerli düldüller,
Bu başta: Paldimi düşmüş semerli bülbüller!

Baloncular, hacıyatmazlar, fırıldaklar,
Horoz şekerleri, civ civ öten oyuncaklar;

Sağında atlıkarınca, solunda tahtırevan
Önünde bir sürü çekçek, tepende çifte kolan

Öbek öbek yere çökmüş kömür çeken develer...
Ferâğ-ı bâl ile birden geviş getirmedeler.

Koşan, gezen, oturan, mâniler düzüp çağıran.
Davullu zurnalı 'dans' eyliyen, coşup bağıran,

Bu kâinât-ı sürûrun içinde gezdikçe,
Çocukların tarafındaydı en çok eğlence,

Güzelce süslenerek dest-i nâz-ı mâderle;
Birer çiçek gibi nevvâr olan bebeklerle

Gelirdi safha-i mevvâc-ı ıyde başka hayât...
Bütün sürûr u şetâretti gördüğüm harekât!

Onar parayla biraz sallandırdılar... Derken,
Dururdu 'Yandı! ' sadâsıyle türküler birden,

- Ayol, demin daha yanmıştı a! Herif sen de,
- Peki kızım, azıcık fazla sallarım ben de.

'Deniz dalgasız olmaz
Gönül sevdasız olmaz
Yâri güzel olanın
Başı belâsız olmaz!

Haydindi mini mini maşallah
Kavuşuruz inşallah...'

Fakat bu levha-i handâna karşı, pek yaşlı,
Bir ihtiyar kadının koltuğunda gür kaşlı,

Uzunca saçlı güzel bir kız ağlayıp duruyor.
Gelen geçen 'Bu niçin ağlıyor? ' deyip soruyor.

- Yetim ayol... Bana evlâd belâsıdır bu acı
Çocuk değil mi? 'Salıncak' diyor...

- Salıncakçı!
Kuzum, biraz da bu binsin... Ne var sevâbına say...
Yetim sevindirenin ömrü çok olur...
- Hay hay!

Hemen o kız da salıncakçının mürüvvetine
Katıldı ağlamayan kızların şetâretine.$kitap$, 1014) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('mehmet-akif', 'tr', 1, $kitap$Bir arıza — Edirne$kitap$, $kitap$BİR ARIZA

Ey bâd-ı sabâ uğrayacaksın ya şimâle?
Bilmem, bir işim var, sana etsem mi havâle?

Vaktâ ki sekiz yüz mili bir nefhada geçtin;
Vaktâ ki bizim yerleri rü'yâ gibi seçtin;

Dikkatle bakın: Marmara'nın göğsüne yatmış,
Sırtındaki örtüyse bütün zümrüde batmış,

Bir, Heybeli, derler - bileceksin - ada vardır.
Etrâfı da az çok ona benzer adalardır...

Gördün ya? Evet. Şimdi bu sâhilde biraz dur:
Herkes gibi Abbas Paşa'nın köşküne başvur.

Sen yolcu adamsın, bakan olmaz ki kusûra...
Arz ettirerek ismini, çıktın mı huzura

Hilvanlılann hepsinin ihlâsını, ilkin,
Bir bir sayıver. Bitti mi defter, de ki:
“Lâkin,

Mevzun düşürür saçmayı bir saçma adam var.
Manzûm sayıklar gibi manzûme sayıklar!

Zannım, mütekâid şuarâdan olacak ki:
Hiçbir yenilik yok herifin her şeyi eski.

Hâlâ ne sakaldan geçebilmiş, ne bıyıktan;
Âsârı da memnun görünür köhne kılıktan.

Hicrî, kamerî ayları ezber sayar amma,
Yirminci asır zihnine sığmaz ne muamma!

Ma'mûre-i dünyâyı dolaştıysa da, yer yer,
Son son, "Hadi sen, kumda biraz oyna!" demişler.

Yâhu! Sorunuz bir. Bakalım tâkati var mı?
Kaynarken adam oynamak ister mi? Sarar mı?

Ey Heybeli iklîmine kıştan çekilenler,
Ey Afrika temmûzunu efsâne bilenler.

Ey yağ gibi üç çifte kayıklarla kayanlar,
Ey Maltepe'den Pendik'i bir hamle sayanlar!

Ey çamların altında serilmiş, uzananlar!
Ey her nefes aldıkça ömürler kazananlar!

Siz, camları örter, sakınırken cereyandan;
Biz, bodruma sarkar da kaçarken galeyandan!

Siz, mercanın a'lâsını attıkça şişerken;
Biz, kumda çirozlar gibi piştikçe pişerken!

Siz, Marmara âfâkını dürbünle süzerken;
Biz, poyrazı görsek diye, damlarda gezerken!

Siz, yelkeni açmış, suyun üstünden akarken;
Biz küplere binmiş, size hasretle bakarken!

İnsâf ediniz: Kopmayacak, şey mi kıyâmet?
Elbette kopar. Dinle Paşam, ceddine rahmet:

Ben Heybeli'den vazgeçerim şimdilik, ancak,
Üç beş gün için pek hoş olur Remle'de kalmak.

* * *

BİR GECE

Ondört asır evvel, yine bir böyle geceydi,
Kumdan, ayın ondördü, bir öksüz çıkıverdi!
Lâkin o ne hüsrandı ki: Hissetmedi gözler;
Kaç bin senedir, halbuki, bekleşmedelerdi!
Nerden görecekler? Göremezlerdi tabî'î:
Bir kere, zuhûr ettiği çöl en sapa yerdi;
Bir kere de, ma'mure-i dünyâ, o zamanlar,
Buhranlar içindeydi, bugünden de beterdi.
Sırtlanları geçmişti beşer yırtıcılıkta;
Dişsiz mi bir insan, onu kardeşleri yerdi!
Fevzâ bütün âfâkını sarmıştı zemînin
Salgındı, bugün Şark'ı yıkan, tefrika derdi.

Derken, büyümüş, kırkına gelmişti ki öksüz,
Başlarda gezen kanlı ayaklar suya erdi!
Bir nefhada kurtardı insanlığı o ma'sum,
Bir hamlede kayserleri, kisrâları serdi!
Aczin ki, ezilmekti bütün hakkı, dirildi;
Zulmün ki, zevâl akılına gelmezdi, geberdi!
Âlemlere, rahmetti, evet, Şer'-i mübîni,
Şehbâlini adl isteyenin yurduna gerdi.
Dünya neye sâhipse, onun vergisidir hep;
Medyûn ona cem'iyyeti, medyûn ona ferdi.
Medyûndur o ma'sûma bütün bir beşeriyyet...
Yâ Rab, bizi mahşerde bu ikrâr ile haşret.

* * *

BİRLİK

Cehennem olsa gelen, göğsümüzde söndürürüz.
Bu yol ki Hak yoludur, dönme bilmeyiz, yürürüz;

Düşer mi tek taşı sandın harim-i namusun,
Meğer ki harbe giden son nefer şehid olsun.

Şu karşımızdaki mahşer kudursa, çıldırsa,
Denizler ordu, bulutlar donanma yağdırsa,

Bu altımızdaki yerden bütün yanardağlar
Taşıp da kaplasa âfakı bir kızıl sarsar,

Değil mi cephemizin sinesinde iman bir;
Sevinme bir, acı bir, gaye aynı, vicdan bir;

Değil mi ortada bir sine çarpıyor, yılmaz,
Cihan yıkılsa emin ol bu cephe sarsılmaz!

* * *

BİRLİK BAĞI

Müslümanlık nerde bizden geçmiş insanlık bile
Alem aldatmaksa maksat aldanan yok nafile
Kaç hakiki Müslüman gördümse hep makberdedir
Müslümanlık bilmem ama galiba göklerdedir

Varsa şayet söyleyin bir parçık insafınız
Böyle kansız mıydı haşa kahraman eslafınız
Böyle düşmüş müydü herkes ayrılık sevdasına
Benzeyip şirasesiz bir mushafın eczasına
Hiç görülmüş müydü olsun kayd-ı vahdet tarumar
Böyle olmuş muydu millet can evinden rahnedar
Böyle açlıktan boğazlar mıydı kardeş kardeşi
Böyle adet miydi biperva yemek insan leşi

Irzımızdır çiğnenen evladımızdır doğranan
Hey sıkılmaz ağlamazsan bari gülmekten utan

Kurt uzaklardan bakar dalgın görürmüş merkebi
Saldırırmış ansızın yaydan boşanmış ok gibi
Lakin aşk olsun ki aldırmaz da otlarmış eşek
Sanki tavşanmış gelen yahud kılıksız köstebek
Kar sayarmış bir tutam fazla olsun yutmayı
Hasmı derken çullanırmış yutmadan son lokmayı

Bir hakikattır bu bildiğin usluba sok
Halimiz merkeple kurdun aynı asla farkı yok
Burnumuzdan tuttu düşman biz boğaz kaynındayız
Bir bakın hala mı hala ihtiras ardındayız
Saygısızlık elverir bir parça olsun arlanın
Vakti çoktan geldi hem geçmektedir arlanmanın
Davranın haykırmadan nakus-u izmihlaliniz
Öyle bir buhrana sapmıştır ki zira haliniz
Zevke dalmak şöyle dursun vaktiniz yok mateme
Davranın zira gülünç olduk aleme
Bekleşirken gökte yüzbinlerce ervah intikam
Yerde kalmış naşa benzer kavm için durmak haram
Kahraman ecdadınızdan sizde bir kan yok mudur
Yoksa istikbalinizden korkulur pek korkulur

* * *

BÜLBÜL (MEHMET ÂKİF ERSOY)

→Benzer başlıklı diğer eserlere bakınız.
BÜLBÜL

Bütün dünyaya küskündüm, dün akşam pek bunalmıştım;
Nihâyet, bir zaman kırlarda gezmiş, köyde kalmıştım.
Şehirden kaçmak isterken sular zaten kararmıştı.
Pek ıssız bir karanlık sonradan vadiyi sarmıştı.
Işık yok, yolcu yok, ses yok, bütün hilkat kesilmiş lâl;
Bu istiğrâkı tek bir nefha olsun etmiyor ihlâl.
Muhitin hâli insaniyetin timsalidir sandım;
Dönüp maziye tırmandım, ne hicranlar.. neler andım!
Çıkarken haşrolup beynimden artık bin müselsel yâd,
Zalâmın sinesinden fışkıran memdad bir feryad,
O müstağrak, o durgun vecdi nâ-gâh öyle coşturdu:
Ki vadiden bütün yer yer enînler çağlayıp durdu.
Ne muhrik nağmeler, yâ Rab, ne mevc-a-mevc demlerdi!
Ağaçlar, taşlar ürpermişti, güya Sûr-ı Mahşer'di!
– Eşin var, aşiyanın var, baharın var, ki beklerdin,
Kıyametler koparmak neydi, ey bülbül, nedir derdin?
O zümrüd tahta kondun, bir semâvî saltanat kurdun;
Cihanın yurdu hep çiğnense, çiğnenmez senin yurdun.
Bugün bir yemyeşil vâdî, yarın bir kıpkızıl gülşen..
Gezersin, hân u manın şen, için şen, kainatın şen.
Hazansız bir bahar isterse şayed ruh-ı ser-bazın,
Ufuklar, bu'd-i mutlaklar bütün mahkûm-ı pervazın.
Değil bir kayda, sığmazsın -kanatlandın mı- eb'ada;
Hayatın en muhayyel gayedir ahrara dünyâda.
Neden öyleyse matemlerle eyyamın perişandır?
Niçin bir damlacık göğsünde bir umman huruşandır?
Hayır! Matem senin hakkın değil.. Mâtem benim hakkım:
Asırlar var ki, aydınlık nedir, hiç bilmez âfâkım.
Teselliden nasibim yok.. hazan ağlar baharımda..
Bugün bir hân u mansız serseriyim öz diyarımda!
Ne hüsrandır ki: Şark'ın ben vefasız, kansız evlâdı,
Ser-â-pâ Garb'a çiğnettim de çıktım hâk-i ecdâdı!
Hayâlimden geçerken şimdi fikrim herc ü merc oldu,
Salahaddin-i Eyyubi'lerin, Fatih'lerin yurdu.
Ne zillettir ki: Nâkûs inlesin beyninde Osman'ın;
Ezan sussun, fezalardan silinsin yâdı Mevlâ'nın!
Ne hicrandır ki en şevketli bir mâzi serab olsun;
O kudretler, o satvetler harab olsun, turab olsun!
Çökük bir kubbe kalsın ma'bedinden Yıldırım Han'ın;
Şenaatlerle çiğnensin muazzam kabri Orhan'ın;
Ne heybettir ki, vahdetgahı dinin devrilip, taş taş,
Sürünsün şimdi milyonlarla mevasız kalan dindaş!
Hesabsız bî-günah işkenceler altında kıvransın;
Serilmiş gövdeler, binlerce, yüz binlerce doğransın;
Dolaşsın sonra İslâm'ın haremgâhında nâ-mahrem!....
Benim hakkım.. sus ey bülbül!.. Senin hakkın değil matem.

Ankara – Tâceddin Dergâhı
Mehmed Âkif

* * *

CANAN YURDU

Eyvah! sevgilininyurdu ıssız kalmış
Ayak bastığı heryer kırgın bir mezar olmuş
İçindeki ahenk uçmuş da
Ses seda kalmamış yuvada
Yer yer gömülü durur emeller
Sanki kıyamet gününü beklerler...
Ya rab! niye böyle bir yığın toprak
Olmuş yatıyor o temiz saha?
Ya rab! niçin o parıltı ortada yok?
Ya rab! niçin uzayıp gitmekte bu gölge?
Ya rab! sevgilinin yuvası üzerine
Gerilmiş bu kat kat aydınlık perdesinin anlamı ne?

* * *

CENK MARŞI

ey sürüden arkaya kalmış yiğit
arkadaşın gitti haydi sen de git
bak ne diyor ceddi şehidin işit
haydi git evladım uğurlar ola
haydi git evladım açıktır yolun
zalimlere karşı bükülmez kolun
bayrağı çek ön safa geçmiş bulun
uğurun açık olsun uğurlar ola.

eşele bir yerleri örten karı
ot değil onlar dedenin saçları
dinle şehit sesleridir rüzgârı
haydi git evladım uğurlar ola
haydi git evladım açıktır yolun
zalimlere karşı bükülmez kolun
bayrağı çek on safa geçmiş bulun
uğurun açık olsun uğurlar ola
haydi levent asker uğurlar ola

yerleri yırtan sel olup taşmalı
dağ demeyip taş demeyip aşmalı
sendeki coşkunluğa el şaşmalı
kahraman askerim uğurlar ola
haydi git evladım açıktır yolun
zalimlere karşı bükülmez kolun
bayrağı çek ön safa geçmiş bulun
haydi levent asker uğurlar ola
haydi git evladım uğurlar ola.

* * *

ÇANAKKALE ŞEHİTLERİNE

«Asım»dan bir parça

ÇANAKKALE ŞEHİTLERİNE

Şu Boğaz Harbi nedir? Var mı ki dünyâda eşi?
En kesîf orduların yükleniyor dördü beşi,
-Tepeden yol bularak geçmek için Marmara'ya
Kaç donanmayla sarılmış ufacık bir karaya.
Ne hayâsız tehaşşüd ki ufuklar kapalı!
Nerde - gösterdiği vahşetle “bu: bir Avrupalı!”
Dedirir - yırtıcı, his yoksulu sırtlan kümesi:
Varsa gelmiş, açılıp mahbesi, yâhud kafesi!
Eski dünyâ, yeni dünyâ, bütün akvâm-ı beşer,
Kaynıyor kum gibi.. mahşer mi, hakîkat mahşer.
Yedi iklîmi cihânın duruyor karşında;
Avustralya’yla beraber bakıyorsun: Kanada!

Çehreler başka, lisânlar, deriler rengârenk;
Sâde bir hâdise var ortada: Vahşetler denk.
Kimi Hindû, kimi yamyam, kimi bilmem ne belâ..
Hani, tâ'ûna da züldür bu rezil istîlâ!
Ah o yirminci asır yok mu, o mahlûk-i asîl,
Ne kadar gözdesi mevcûd ise, hakkıyla sefîl,
Kustu Mehmedciğin aylarca durup karşısına;
Döktü karnındaki esrârı hayâsızcasına.
Maske yırtılmasa hâlâ bize âfetti o yüz..
Medeniyyet denilen kahbe, hakîkat, yüzsüz.
Sonra mel'ûndaki tahrîbe müvekkel esbâb,
Öyle müdhiş ki eder her biri bir mülkü harâb.
Öteden sâikalar parçalıyor âfâkı;
Beriden zelzeleler kaldırıyor a'mâkı.
Bomba şimşekleri beyninden inip her siperin;
Sönüyor göğsünün üstünde o arslan neferin.
Yerin altında cehennem gibi binlerce lağam,
Atılan her lağamın yaktığı: Yüzlerce adam.
Ölüm indirmede gökler, ölü püskürmede yer;
O ne müdhiş tipidir: Savrulur enkâz-ı beşer..
Kafa, göz, gövde, bacak, kol, çene, parmak, el, ayak
Boşanır sırtlara, vâdîlere sağnak sağnak.
Saçıyor zırha bürünmüş de o nâ-merd eller,
Yıldırım yaylımı tûfânlar, alevden seller.
Veriyor yangını durmuş da açık sînelere,
Sürü halinde gezerken sayısız tayyâre.
Top tüfekten daha sık, gülle yağan mermiler...
Kahraman orduyu seyret ki bu tehdîde güler:
Ne çelik tabyalar ister, ne siner hasmından;
Alınır kal'a mı göğsündeki kat kat iman?
Hangi kuvvet onu, hâşâ, edecek kahrına râm?
Çünkü tesis-i İlahi o metin istihkâm.
Sarılır, indirilir mevki-i müstahkemler,
Beşerin azmini tevkif edemez sun'-i beşer;
Bu göğüslerse Hudâ'nın ebedi ser-haddi;
"O benim sun'-i bedî'im, onu çiğnetme." dedi.
Âsım'ın nesli... diyordum ya.. nesilmiş gerçek:
İşte çiğnetmedi nâmûsunu, çiğnetmeyecek.
Şühedâ göğdesi, bir baksana, dağlar, taşlar..
O, rükû olmasa, dünyâda eğilmez başlar,
Lekesiz, tertemiz alnından urulmuş yatıyor;
Bir hilâl uğruna yâ Rab, ne güneşler batıyor!
Ey, bu topraklar için toprağa düşmüş, asker!
Gökten ecdâd inerek öpse o pâk alnı değer.
Ne büyüksün ki kanın kurtarıyor tevhîdi..
Bedr'in arslanları ancak bu kadar şânlı idi.
Sana dar gelmeyecek makberi kimler kazsın?
"Gömelim gel seni tarihe." desem, sığmazsın.
Herc ü merc ettiğin edvâra da yetmez o kitâb..
Seni ancak ebediyyetler eder istiâb.
"Bu, taşındır." diyerek Ka'be'yi diksem başına;
Rûhumun vahyini duysam da geçirsem taşına;
Sonra gök kubbeyi alsam da, ridâ namıyla,
Kanayan lahdine çeksem bütün ecrâmıyla;
Ebr-i nîsânı açık türbene çatsam da tavan,
Yedi kandilli Süreyyâ'yı uzatsam oradan;
Sen bu âvîzenin altında, bürünmüş kanına,
Uzanırken, gece mehtâbı getirsem yanına,
Türbedâr gibi tâ fecre kadar bekletsem;
Gündüzün fecr ile âvîzeni leb-rîz etsem;
Tüllenen mağribi, akşamları, sarsam yarana...
Yine bir şey yapabildim diyemem hâtırana.
Sen ki son ehl-i salîbin kırarak savletini,
Şarkın en sevgili sultânı Salâhaddîn'i,
Kılıç Arslan gibi iclâline ettin hayran..
Sen ki İslâm'ı kuşatmış, boğuyorken hüsrân,
O demir çenberi göğsünde kırıp parçaladın:
Sen ki rûhunla berâber gezer ecrâmı adın;
Sen ki a'sâra gömülsen taşacaksın... Heyhât,
Sana gelmez bu ufuklar, seni almaz bu cihât..
Ey şehîd oğlu şehîd, isteme benden makber;
Sana âgûşunu açmış duruyor Peygamber.

Mehmed Âkif

* * *

ÇOCUKLARA

Ne odunmuş babanız: Olmadı bir baltaya sap!
Ona siz benzemeyin, sonra ateştir yolunuz.
Meşe halide yaşanmaz, o zamanlar geçti;
Gelen incelmiş adam devri, hemen yontulunuz.
Ama dikkatli olun: Bir kafanız yontulacak;
Sakın aldanmayın: İncelmeye gelmez kolunuz!

* * *

DURMAYALIM

Sa'di diyor ki: 'Bir gece biz kervan ile
Ağır ağır gitmekte iken yolumuz düştü bir çöle.
Hızla geçmek için o korkutucu ıssız çölü,
Bütün yolcular istirahati feda ederek,
Gitmektelerdi. Bir aralık bende yürümeye güç
Hiç kalmamış ki düşmüşüm artık uykuya yenik.
Avare bir yolcuyu bekler mi kafile?
Çaresiz yola devam edecek varıncaya dek konak yerine.
Bir de uyandım ki başucuma dikilmiş bir deveci şunları
söylemekte:
'Kalk ey zavallı yolcu, uzaklaştı kervan!
Uykum benim de yok değil ama bu çöl,
İstirahat yeri olur mu ki bin türlü korku var?
Varmak istediği yere varıp durmayıp giden;
Yoktur kurtuluş ümidi bu çöller geçilmeden.
Yazık ki yolda böyle düşen uyku derdine,
Hep yolcular gider de kalır kendi kendine!'

Gerçi olayın kendisi önemsizdir, bunda haklısın, ancak düşün:
İnsaflı ol, bundan başka hikmet dolu bir prensip var mı bugün?
Varmak istersen -diyor Sa'di eğer maksada,
Tuttuğun yollar hiç bitmeyecek gibi olsa da;
Yola devam et, durmayıp git, yolda kalmaktan sakın!
Azim sahibi insan için neymiş uzak, neymiş yakın?
Hangi güçlüktür ki gayrete gelince kolaylaşmasın?
Hangi korkunç şey var ki insandan korkmasın?

* * *

DUYGUSUZ OLMAK

Duygusuz olmak kadar dünyada lakin derd yok;
Öyle salgınmış ki me'lun: Kurtulan bir ferd yok!
Kendi sağlam... Hissi ölmüş, ruhu ölmüş milletin!
İşte en korkuncu hüsranın, helakin, haybetin!

* * *

EDİRNE

Edirne kal'asıdır gördüğün hisâr-ı mehîb
Şu zirvesinde biten simsiyah ağaç da salîb
Murâd-ı evveli koynunda gezdiren tepeler
Nasıl rükû ediyor Ferdinand'a bak bu sefer
Bizim midir sanıyorsun şu yükselen bayrak?
Çeken Savof, Lala Şahin değil kuzum, iyi bak
Edirne! İşte o İslamın ahenin suru
Edirne! İşte o şarkın cebin-i mağruru
İkinci aşr-ı teâlisi Al-i Osman'ın
Birinci mevki-i feyyâzı belki dünyanın
Edirne! İşte o şarkın demir kilidi
Sefil ayakları altında Bulgar'ın şimdi
Muzaffer ordusu hakkıyla(!) intikam alıyor
Kadın, çoluk, çocuk, erkek, ne bulsa parçalıyor
Bu katliâma da râzıyım ihtiram olsa
Harîm-i dîni de geçtik, harîm-i nâmûsa
Şu dört minareli cami ki yoktu hiçbir eşi
Ki parlıyordu hilâlinde san'atın güneşi
Salîbi sîneye çekmiş de bekliyor. Nevmid$kitap$, 868) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
commit;
