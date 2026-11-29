# Yazar biyografileri (kendi yazdığımız kısa metinler) — build.py bunları Wikidata fotoğraf/yıl bilgisiyle birleştirir.
# match: kitaplardaki "author" alanında geçen yazımlar
A = {}
def a(id, match, tr, en, uz, names=None, years=None):
    A[id] = dict(match=match, bio=dict(tr=tr, en=en, uz=uz), names=names or {}, years=years)

a('sabahattin-ali', ['Sabahattin Ali'],
  "Cumhuriyet dönemi Türk edebiyatının en sevilen yazarlarından. Kürk Mantolu Madonna, Kuyucaklı Yusuf ve İçimizdeki Şeytan romanlarıyla, Anadolu insanını anlatan öyküleriyle tanınır.",
  "One of the best-loved writers of modern Turkish literature, known for the novels Madonna in a Fur Coat, Yusuf of Kuyucak and The Devil Within, and for his stories of ordinary Anatolian people.",
  "Turk adabiyotining eng sevimli yozuvchilaridan biri. «Mo‘ynali po‘stindagi Madonna», «Kuyujaqlik Yusuf» romanlari va Anado‘li odamlari haqidagi hikoyalari bilan mashhur.")
a('abdulla-qodiriy', ['Abdulla Qodiriy', 'Qodiriy'],
  "Özbek romanının kurucusu. Taşkent'te doğdu; O'tkan kunlar (Geçmiş Günler) ve Mehrobdan chayon (Mihraptan Akrep) ilk büyük Özbek romanlarıdır. 1938'de Stalin baskılarında kurşuna dizildi.",
  "The founder of the Uzbek novel. Born in Tashkent, he wrote Bygone Days and The Scorpion from the Pulpit, the first great Uzbek novels. He was executed in Stalin's purges in 1938.",
  "O‘zbek romanchiligining asoschisi. Toshkentda tug‘ilgan; «O‘tkan kunlar» va «Mehrobdan chayon» — ilk yirik o‘zbek romanlari. 1938-yilda qatag‘on qurboni bo‘lgan.",
  names=dict(tr='Abdullah Kadiri'))
a('cholpon', ['Cho‘lpon', "Cho'lpon", 'Cholpon'],
  "Andijanlı şair, romancı ve çevirmen; modern Özbek şiirinin öncüsü. Kecha va kunduz (Gece ve Gündüz) romanının yazarı. 1938'de Stalin baskılarında öldürüldü.",
  "Poet, novelist and translator from Andijan, a pioneer of modern Uzbek poetry and author of the novel Night and Day. He was killed in Stalin's purges in 1938.",
  "Andijonlik shoir, yozuvchi va tarjimon, yangi o‘zbek she’riyatining asoschilaridan. «Kecha va kunduz» romani muallifi. 1938-yilda qatag‘on qurboni bo‘lgan.",
  names=dict(tr='Çolpan'))
a('omer-seyfettin', ['Ömer Seyfettin'],
  "Türk hikâyeciliğinin ustalarından. Sade Türkçeyle yazdığı Kaşağı, Forsa, Bomba gibi kısa hikâyeleri okul kitaplarından bugüne kadar okunur.",
  "A master of the Turkish short story. His stories in plain Turkish, such as The Curry-Comb and The Galley Slave, are still read by every generation.",
  "Turk hikoyachiligining ustalaridan. Sodda turk tilida yozgan «Qashag‘i», «Forsa», «Bomba» kabi hikoyalari bugungacha sevib o‘qiladi.")
a('yunus-emre', ['Yunus Emre'],
  "13. yüzyılda Anadolu'da yaşamış tasavvuf şairi. Sevgi ve hoşgörüyü anlatan ilahileri, yedi yüz yıldır Türkçenin en çok sevilen şiirleri arasındadır.",
  "A 13th-century Sufi poet of Anatolia. His hymns of love and tolerance have been among the best-loved poems in Turkish for seven hundred years.",
  "XIII asrda Anado‘lida yashagan tasavvuf shoiri. Muhabbat va bag‘rikenglikni kuylagan ilohiylari yetti yuz yildirki turk tilining eng sevimli she’rlari qatorida.",
  years='y. 1240–1320')
a('tevfik-fikret', ['Tevfik Fikret'],
  "Servet-i Fünun döneminin en güçlü şairi. Rübab-ı Şikeste'deki şiirleri ve çocuklar için yazdığı Şermin ile tanınır; özgürlük ve adalet temalarını işledi.",
  "The leading poet of the Servet-i Fünun movement in late Ottoman literature, known for The Broken Lute and his children's poems; he wrote about freedom and justice.",
  "Usmonli adabiyotidagi «Servet-i Fünun» davrining eng kuchli shoiri. «Rubobi shikasta» to‘plami va bolalar uchun she’rlari bilan mashhur.")
a('sait-faik', ['Sait Faik Abasıyanık', 'Sait Faik'],
  "Türk öykücülüğünün yenileyicisi. İstanbul'u, Burgazada'yı, balıkçıları ve sıradan insanları anlatan Semaver, Sarnıç, Lüzumsuz Adam gibi kitapların yazarı.",
  "The renewer of the Turkish short story, author of The Samovar and A Useless Man, tender stories of Istanbul, the islands, fishermen and ordinary people.",
  "Turk hikoyachiligini yangilagan yozuvchi. Istanbul, orollar, baliqchilar va oddiy odamlar haqidagi «Samovar», «Keraksiz odam» kitoblari muallifi.")
a('ruben-dario', ['Rubén Darío'],
  "Nikaragualı şair; İspanyolca şiirde modernizmin babası. Azul (Mavi) kitabıyla Latin Amerika edebiyatını değiştirdi.",
  "Nicaraguan poet, father of modernismo in Spanish-language poetry. His book Azul transformed Latin American literature.",
  "Nikaragualik shoir, ispan tilidagi she’riyatda modernizm asoschisi. «Azul» (Moviy) kitobi bilan Lotin Amerikasi adabiyotini o‘zgartirgan.")
a('stevenson', ['Robert Louis Stevenson'],
  "İskoç romancı. Define Adası ve Dr. Jekyll ile Bay Hyde gibi macera ve gerilim klasiklerinin yazarı.",
  "Scottish novelist, author of adventure and suspense classics such as Treasure Island and Strange Case of Dr Jekyll and Mr Hyde.",
  "Shotlandiyalik yozuvchi, «Xazinalar oroli» va «Doktor Jekill va janob Xayd» kabi sarguzasht klassikalarining muallifi.")
a('oscar-wilde', ['Oscar Wilde'],
  "İrlandalı yazar ve oyun yazarı. Esprili oyunları ve tek romanı Dorian Gray'in Portresi ile tanınır.",
  "Irish writer and playwright, famous for his witty comedies and his only novel, The Picture of Dorian Gray.",
  "Irlandiyalik yozuvchi va dramaturg, o‘tkir komediyalari va yagona romani «Dorian Grey portreti» bilan mashhur.")
a('orhan-veli', ['Orhan Veli'],
  "Garip akımının kurucusu Türk şair. Günlük konuşma diliyle yazdığı kısa, esprili şiirleriyle Türk şiirini kökten değiştirdi.",
  "Turkish poet and founder of the Garip movement, who transformed Turkish poetry with short, witty poems in everyday language.",
  "«G‘arib» oqimini boshlagan turk shoiri. Kundalik so‘zlashuv tilidagi qisqa va hazilomuz she’rlari bilan turk she’riyatini o‘zgartirgan.",
  names=dict(en='Orhan Veli Kanık'))
a('unamuno', ['Miguel de Unamuno'],
  "İspanyol yazar ve filozof; 98 Kuşağı'nın önde gelen ismi. Niebla (Sis) romanında karakter yazarına başkaldırır.",
  "Spanish writer and philosopher of the Generation of '98. In his novel Mist, a character rebels against his own author.",
  "Ispan yozuvchisi va faylasufi. «Niebla» (Tuman) romanida qahramon o‘z muallifiga qarshi chiqadi.")
a('cervantes', ['Miguel de Cervantes'],
  "İspanyol edebiyatının en büyük yazarı. Modern romanın ilk örneği sayılan Don Kişot'un yaratıcısı.",
  "The greatest writer in the Spanish language, creator of Don Quixote, often called the first modern novel.",
  "Ispan adabiyotining eng buyuk yozuvchisi, ilk zamonaviy roman deb hisoblanadigan «Don Kixot»ning muallifi.")
a('mehmet-akif', ['Mehmet Âkif Ersoy', 'Mehmet Akif Ersoy'],
  "İstiklal Marşı'nın şairi. Safahat'taki manzum hikâyeleriyle dönemin İstanbul'unu ve insanını canlı bir dille anlattı.",
  "Poet of the Turkish national anthem. His verse stories in Safahat paint a vivid picture of Istanbul and its people.",
  "Turkiya madhiyasi muallifi. «Safahat» to‘plamidagi she’riy hikoyalarida o‘z davri Istanbuli va odamlarini jonli tasvirlagan.")
a('mary-shelley', ['Mary Shelley'],
  "İngiliz yazar. Henüz 20 yaşındayken yazdığı Frankenstein, bilimkurgunun ilk romanı sayılır.",
  "English writer. Frankenstein, which she wrote when she was just twenty, is often called the first science fiction novel.",
  "Ingliz yozuvchisi. Atigi 20 yoshida yozgan «Frankenshteyn» ilk ilmiy-fantastik roman hisoblanadi.")
a('gorky', ['Maksim Gorkiy', 'Maxim Gorky'],
  "Rus yazar. Ana romanı, Çocukluğum üçlemesi ve yoksul insanları anlatan oyunlarıyla tanınır.",
  "Russian writer known for the novel Mother, his autobiographical trilogy and plays about the poor.",
  "Rus yozuvchisi. «Ona» romani, avtobiografik uchligi va kambag‘allar haqidagi pyesalari bilan mashhur.",
  names=dict(tr='Maksim Gorki', uz='Maksim Gorkiy'))
a('lope-de-vega', ['Lope de Vega'],
  "İspanyol Altın Çağı'nın en verimli oyun yazarı; yüzlerce oyun yazdığı söylenir. En ünlüsü köylülerin zulme başkaldırışını anlatan Fuenteovejuna'dır.",
  "The most prolific playwright of the Spanish Golden Age, said to have written hundreds of plays; the best known is Fuenteovejuna.",
  "Ispan «Oltin asri»ning eng sermahsul dramaturgi. Eng mashhur asari — dehqonlarning zulmga qarshi chiqishi haqidagi «Fuenteovexuna».")
a('tolstoy', ['Leo Tolstoy', 'Lev Tolstoy', 'Tolstoy'],
  "Rus romancı; Savaş ve Barış ile Anna Karenina'nın yazarı. Hayatının son yıllarında halk için sade, öğretici hikâyeler yazdı.",
  "Russian novelist, author of War and Peace and Anna Karenina. In later life he wrote simple moral tales for ordinary readers.",
  "Rus yozuvchisi, «Urush va tinchlik» hamda «Anna Karenina» muallifi. Umrining oxirida xalq uchun sodda, ibratli hikoyalar yozgan.",
  names=dict(tr='Lev Tolstoy', uz='Lev Tolstoy'))
a('jane-austen', ['Jane Austen'],
  "İngiliz romancı. Gurur ve Önyargı, Akıl ve Tutku gibi romanlarında aile, evlilik ve toplumu ince bir mizahla anlattı.",
  "English novelist whose books, including Pride and Prejudice and Sense and Sensibility, observe family, marriage and society with sharp humour.",
  "Ingliz yozuvchisi. «G‘urur va xurofot» kabi romanlarida oila, nikoh va jamiyatni nozik yumor bilan tasvirlagan.")
a('barrie', ['J. M. Barrie'],
  "İskoç yazar ve oyun yazarı; hiç büyümeyen çocuk Peter Pan'ın yaratıcısı.",
  "Scottish novelist and playwright, creator of Peter Pan, the boy who never grows up.",
  "Shotlandiyalik yozuvchi va dramaturg, hech qachon katta bo‘lmaydigan bola — Piter Penning yaratuvchisi.")
a('quiroga', ['Horacio Quiroga'],
  "Uruguaylı öykü yazarı; Latin Amerika kısa öyküsünün ustası. Ormanı, doğayı ve ölümü anlatan öyküleriyle tanınır.",
  "Uruguayan master of the Latin American short story, known for his tales of the jungle, nature and death.",
  "Urugvaylik hikoyanavis, Lotin Amerikasi qissachiligining ustasi. O‘rmon, tabiat va o‘lim haqidagi hikoyalari bilan mashhur.")
a('gibran', ['Halil Cibran', 'Kahlil Gibran'],
  "Lübnanlı şair, yazar ve ressam. Ermiş (The Prophet) dünyanın en çok çevrilen kitaplarından biridir.",
  "Lebanese-American poet, writer and painter. The Prophet is one of the most translated books in the world.",
  "Livanlik shoir, yozuvchi va rassom. «Payg‘ambar» kitobi dunyoda eng ko‘p tarjima qilingan kitoblardan biri.",
  names=dict(tr='Halil Cibran', en='Kahlil Gibran', uz='Xalil Jubron'))
a('kafka', ['Franz Kafka'],
  "Prag doğumlu, Almanca yazan yazar. Dönüşüm, Dava ve Şato ile modern insanın yalnızlığını ve bürokrasinin absürtlüğünü anlattı.",
  "Prague-born German-language writer whose works, including The Metamorphosis and The Trial, capture modern loneliness and absurd bureaucracy.",
  "Pragada tug‘ilgan, nemis tilida yozgan yozuvchi. «Evrilish» va «Jarayon» asarlarida zamonaviy inson yolg‘izligini tasvirlagan.")
a('fitzgerald', ['F. Scott Fitzgerald'],
  "Amerikalı romancı; Caz Çağı'nın sesi. Muhteşem Gatsby, Amerikan rüyasının en ünlü romanıdır.",
  "American novelist, voice of the Jazz Age; The Great Gatsby is the defining novel of the American dream.",
  "Amerikalik yozuvchi, «Jaz davri»ning ovozi. «Buyuk Getsbi» — Amerika orzusi haqidagi eng mashhur roman.")
a('jahiz', ['Câhiz', 'Al-Jahiz', 'Jahiz'],
  "Basralı Arap edebiyatçı ve düşünür. Mizahi Cimriler Kitabı (Kitâbü'l-Buhalâ) Arap nesrinin klasiklerindendir.",
  "Arab writer and thinker from Basra; his humorous Book of Misers is a classic of Arabic prose.",
  "Basralik arab adibi va mutafakkiri. Hajviy «Baxillar kitobi» arab nasrining durdonalaridan.",
  names=dict(tr='Câhiz', en='Al-Jahiz', uz='Johiz'), years='776–869')
a('charlotte-bronte', ['Charlotte Brontë'],
  "İngiliz romancı. Bağımsızlığı için mücadele eden bir kadını anlatan Jane Eyre, İngiliz edebiyatının en sevilen romanlarındandır.",
  "English novelist whose Jane Eyre, the story of a woman fighting for her independence, is one of the best-loved English novels.",
  "Ingliz yozuvchisi. Mustaqilligi uchun kurashgan ayol haqidagi «Jeyn Eyr» romani ingliz adabiyotining sevimli asarlaridan.")
a('dickens', ['Charles Dickens'],
  "Viktorya döneminin en popüler İngiliz yazarı. Oliver Twist, Büyük Umutlar ve Bir Noel Şarkısı ile yoksulluğu ve insan iyiliğini anlattı.",
  "The most popular English novelist of the Victorian era, author of Oliver Twist, Great Expectations and A Christmas Carol.",
  "Viktoriya davrining eng mashhur ingliz yozuvchisi; «Oliver Tvist», «Katta umidlar» va «Rojdestvo qo‘shig‘i» muallifi.")
a('bram-stoker', ['Bram Stoker'],
  "İrlandalı yazar. Mektuplar ve günlüklerle anlatılan Drakula, vampir edebiyatının temel taşıdır.",
  "Irish author of Dracula, the novel in letters and diaries that defined the vampire story.",
  "Irlandiyalik yozuvchi. Maktublar va kundaliklar orqali hikoya qilinadigan «Drakula» vampir adabiyotining asosi.")
a('galdos', ['Benito Pérez Galdós'],
  "Cervantes'ten sonra İspanyol romanının en büyük ismi sayılır. Marianela ve Doña Perfecta gibi gerçekçi romanların yazarı.",
  "Often considered the greatest Spanish novelist after Cervantes, author of realist novels such as Marianela and Doña Perfecta.",
  "Servantesdan keyingi eng buyuk ispan romannavisi hisoblanadi; «Marianela» va «Donya Perfekta» romanlari muallifi.")
a('conan-doyle', ['Arthur Conan Doyle'],
  "İskoç yazar ve doktor; dünyanın en ünlü dedektifi Sherlock Holmes'un yaratıcısı.",
  "Scottish writer and physician, creator of Sherlock Holmes, the world's most famous detective.",
  "Shotlandiyalik yozuvchi va shifokor, dunyodagi eng mashhur detektiv — Sherlok Xolmsning yaratuvchisi.",
  names=dict(uz='Artur Konan Doyl'))
a('chekhov', ['Anton Chekhov', 'Anton Chexov', 'Chexov'],
  "Rus öykü ve oyun yazarı; modern kısa öykünün ustası. Martı ve Vişne Bahçesi oyunlarının yazarı.",
  "Russian short-story writer and playwright, a master of the modern short story and author of The Seagull and The Cherry Orchard.",
  "Rus hikoyanavisi va dramaturgi, zamonaviy hikoyaning ustasi; «Chayka» va «Olchazor» pyesalari muallifi.",
  names=dict(tr='Anton Çehov', uz='Anton Chexov'))
a('navoiy', ['Alisher Navoiy', 'Navoiy'],
  "Herat'ta yaşamış büyük Türk şairi ve devlet adamı; Çağatay Türkçesinin zirvesi. Hamse'si ve gazelleriyle Özbek edebiyatının temelidir.",
  "The great Turkic poet and statesman of Herat, master of the Chagatai language; his Khamsa and ghazals are the foundation of Uzbek literature.",
  "Hirotda yashagan buyuk turkiy shoir va davlat arbobi. «Xamsa» va g‘azallari o‘zbek adabiyotining poydevori.",
  names=dict(tr='Ali Şir Nevai', en='Alisher Navoi', uz='Alisher Navoiy'))
a('ahmet-hasim', ['Ahmet Haşim'],
  "Sembolist Türk şair. Akşam, ışık ve renk imgeleriyle dolu Göl Saatleri ve Piyale kitaplarıyla tanınır.",
  "Turkish symbolist poet known for the collections Lake Hours and Piyale, full of images of dusk, light and colour.",
  "Turk simvolist shoiri. Shom, nur va rang obrazlariga boy «Ko‘l soatlari» va «Piyola» to‘plamlari bilan mashhur.")
a('fitrat', ['Abdurauf Fitrat', 'Fitrat'],
  "Buharalı yazar, şair ve düşünür; Cedit hareketinin önderi. Özbek dilinin ve tiyatrosunun yenilenmesinde büyük rol oynadı; 1938'de öldürüldü.",
  "Bukharan writer, poet and thinker, a leader of the Jadid reform movement who shaped modern Uzbek language and drama; he was killed in 1938.",
  "Buxorolik yozuvchi, shoir va mutafakkir, jadidchilik harakatining yetakchisi. O‘zbek tili va dramaturgiyasini yangilagan; 1938-yilda qatl etilgan.",
  names=dict(tr='Abdurrauf Fıtrat'))
a('avloniy', ['Abdulla Avloniy', 'Avloniy'],
  "Taşkentli Cedit eğitimci, şair ve yazar. Okullar için yazdığı Turkiy Guliston yoxud axloq (Türkçe Gülistan ya da Ahlak) bugün de okunur.",
  "Jadid educator, poet and writer from Tashkent; his school book Turkiy Guliston, or Ethics is still read today.",
  "Toshkentlik jadid ma’rifatparvari, shoir va yozuvchi. Maktablar uchun yozgan «Turkiy Guliston yoxud axloq» bugun ham o‘qiladi.",
  names=dict(tr='Abdullah Avloni'))
a('ibn-tufayl', ['İbn Tufeyl', 'Ibn Tufayl'],
  "Endülüslü filozof ve hekim. Issız bir adada tek başına büyüyen bir çocuğun hakikati aramasını anlatan Hay bin Yakzan'ın yazarı.",
  "Andalusian philosopher and physician, author of Hayy ibn Yaqzan, the tale of a child who grows up alone on an island and searches for truth.",
  "Andaluslik faylasuf va tabib, kimsasiz orolda yolg‘iz o‘sgan bolaning haqiqatni izlashi haqidagi «Hayy ibn Yaqzon» muallifi.",
  names=dict(tr='İbn Tufeyl', en='Ibn Tufayl', uz='Ibn Tufayl'), years='y. 1105–1185')
a('ibn-hazm', ['İbn Hazm', 'Ibn Hazm'],
  "Kurtubalı (Córdoba) düşünür, şair ve hukukçu. Aşkı anlatan Güvercin Gerdanlığı (Tavku'l-Hamâme) Arap edebiyatının incilerindendir.",
  "Andalusian thinker, poet and jurist from Córdoba; The Ring of the Dove, his book on love, is a jewel of Arabic literature.",
  "Kordovalik mutafakkir, shoir va faqih. Muhabbat haqidagi «Kaptar marjoni» arab adabiyotining durdonalaridan.",
  names=dict(tr='İbn Hazm', en='Ibn Hazm', uz='Ibn Hazm'), years='994–1064')
a('ibn-muqaffa', ['İbnü’l-Mukaffa', "İbnü'l-Mukaffa", 'Ibn al-Muqaffa'],
  "Fars asıllı Arap yazar ve çevirmen. Hayvan masallarıyla bilgelik öğreten Kelile ve Dimne'yi Arapçaya kazandırdı.",
  "Persian-born Arabic writer and translator who brought Kalila and Dimna, the book of animal fables, into Arabic.",
  "Fors asli arab adibi va tarjimon. Hayvonlar haqidagi hikmatli ertaklar — «Kalila va Dimna»ni arab tiliga o‘girgan.",
  names=dict(tr='İbnü’l-Mukaffa', en='Ibn al-Muqaffa', uz='Ibn al-Muqaffa'), years='y. 724–759')
a('pushkin', ['Pushkin', 'Aleksandr Pushkin'],
  "Rus edebiyatının kurucusu sayılan şair. Yevgeni Onegin ve Bahçesaray Çeşmesi'nin yazarı.",
  "Considered the founder of modern Russian literature, author of Eugene Onegin and The Fountain of Bakhchisaray.",
  "Rus adabiyotining asoschisi hisoblangan shoir; «Yevgeniy Onegin» va «Boqchasaroy fontani» muallifi.",
  names=dict(tr='Aleksandr Puşkin', en='Alexander Pushkin', uz='Aleksandr Pushkin'))
a('lermontov', ['Lermontov', 'Mixail Lermontov'],
  "Puşkin'den sonra Rus şiirinin en büyük ismi. Zamanımızın Bir Kahramanı romanının ve Kafkasya şiirlerinin yazarı.",
  "The greatest Russian poet after Pushkin, author of A Hero of Our Time and poems of the Caucasus.",
  "Pushkindan keyingi eng buyuk rus shoiri; «Zamonamiz qahramoni» romani va Kavkaz haqidagi she’rlar muallifi.",
  names=dict(tr='Mihail Lermontov', en='Mikhail Lermontov', uz='Mixail Lermontov'))
a('furqat', ['Furqat'],
  "Hokandlı Özbek şair. Gurbette, Yarkent'te geçen yıllarında yazdığı özlem dolu gazelleriyle tanınır.",
  "Uzbek poet from Kokand, known for the longing ghazals he wrote in exile in Yarkand.",
  "Qo‘qonlik o‘zbek shoiri. G‘urbatda, Yorkentda yozgan sog‘inchli g‘azallari bilan mashhur.",
  names=dict(tr='Furkat', en='Furqat', uz='Zokirjon Furqat'), years='1859–1909')
a('muqimiy', ['Muqimiy'],
  "Hokandlı Özbek şair. Lirik gazellerinin yanında Tanobchilar gibi hicivleriyle de halkın sesini duyurdu.",
  "Uzbek poet from Kokand, known for lyrical ghazals and for satires such as The Land Surveyors that spoke for ordinary people.",
  "Qo‘qonlik o‘zbek shoiri. Lirik g‘azallari bilan birga «Tanobchilar» kabi hajviyalari bilan xalq dardini kuylagan.",
  names=dict(tr='Mukimi', en='Muqimi', uz='Muqimiy'))
a('ogahiy', ['Ogahiy'],
  "Hiveli şair, tarihçi ve çevirmen. Gazelleri ve Harezm tarihine dair eserleriyle tanınır.",
  "Poet, historian and translator from Khiva, known for his ghazals and his histories of Khorezm.",
  "Xivalik shoir, tarixchi va tarjimon; g‘azallari va Xorazm tarixiga oid asarlari bilan mashhur.",
  names=dict(tr='Agehî', en='Ogahiy', uz='Ogahiy'))
a('behbudiy', ['Behbudiy'],
  "Semerkantlı Cedit önderi, yayıncı ve oyun yazarı. İlk Özbek tiyatro oyunu sayılan Padarkush'un (Babasını Öldüren) yazarı.",
  "Jadid leader, publisher and playwright from Samarkand, author of The Patricide, considered the first Uzbek play.",
  "Samarqandlik jadidlar yetakchisi, noshir va dramaturg; ilk o‘zbek dramasi «Padarkush» muallifi.",
  names=dict(tr='Mahmud Hoca Behbudi', en='Mahmudkhoja Behbudiy', uz='Mahmudxo‘ja Behbudiy'))
a('sophocles', ['Sophokles', 'Sophocles'],
  "Antik Yunan'ın büyük tragedya yazarı. Kral Oidipus ve Antigone, bugün de sahnelenen klasiklerdir.",
  "One of the great tragedians of ancient Greece; Oedipus the King and Antigone are still performed today.",
  "Qadimgi Yunonistonning buyuk tragediyanavisi. «Shoh Edip» va «Antigona» bugun ham sahnalashtiriladi.",
  names=dict(tr='Sofokles', en='Sophocles', uz='Sofokl'), years='MÖ 497–406')
a('karacaoglan', ['Karacaoğlan'],
  "17. yüzyıl Türk halk şairi. Aşkı, doğayı ve ayrılığı yalın bir dille söyleyen koşmalarıyla âşık edebiyatının en sevilen sesidir.",
  "17th-century Turkish folk poet whose simple songs of love, nature and parting made him the best-loved voice of the minstrel tradition.",
  "XVII asr turk xalq shoiri. Ishq, tabiat va ayriliqni sodda tilda kuylagan qo‘shiqlari bilan oshiq adabiyotining sevimli ovozi.",
  years='y. 1606–1680')
a('pir-sultan', ['Pir Sultan Abdal'],
  "16. yüzyıl Alevi halk ozanı. Haksızlığa başkaldıran ve tasavvufu anlatan deyişleriyle bugün de söylenir.",
  "16th-century Alevi folk poet whose songs of mysticism and defiance of injustice are still sung today.",
  "XVI asr alaviy xalq shoiri. Adolatsizlikka qarshi chiqqan va tasavvufni kuylagan she’rlari hanuz aytiladi.",
  years='16. yy.')
a('lewis-carroll', ['Lewis Carroll'],
  "İngiliz yazar ve matematikçi; Alice Harikalar Diyarında'nın yaratıcısı.",
  "English writer and mathematician, creator of Alice's Adventures in Wonderland.",
  "Ingliz yozuvchisi va matematigi, «Alisa mo‘jizalar mamlakatida» asarining yaratuvchisi.")
a('becquer', ['Gustavo Adolfo Bécquer', 'Bécquer'],
  "İspanyol romantik şair. Rimas (Kafiyeler) ve Leyendas (Efsaneler) İspanyolcanın en sevilen eserlerindendir.",
  "Spanish Romantic poet; his Rhymes and Legends are among the best-loved works in Spanish.",
  "Ispan romantik shoiri; «Rimas» va «Leyendas» ispan tilining eng sevimli asarlaridan.")
a('calderon', ['Calderón de la Barca', 'Pedro Calderón de la Barca'],
  "İspanyol Altın Çağı oyun yazarı. Hayat Bir Rüyadır, dünya tiyatrosunun başyapıtlarındandır.",
  "Playwright of the Spanish Golden Age; Life Is a Dream is a masterpiece of world theatre.",
  "Ispan «Oltin asri» dramaturgi; «Hayot — tush» jahon teatrining durdonalaridan.")
a('alarcon', ['Pedro Antonio de Alarcón'],
  "İspanyol romancı. Bir değirmenci çiftin vali ile oyununu anlatan Üç Köşeli Şapka, en sevilen eseridir.",
  "Spanish novelist whose comic tale The Three-Cornered Hat is his best-loved work.",
  "Ispan yozuvchisi; eng sevimli asari — hajviy qissa «Uch burchakli shlyapa».")
a('jules-verne', ['Jules Verne'],
  "Fransız yazar; bilimkurgu ve macera romanının öncüsü. Seksen Günde Devr-i Âlem ve Denizler Altında Yirmi Bin Fersah'ın yazarı.",
  "French pioneer of science fiction and adventure, author of Around the World in Eighty Days and Twenty Thousand Leagues Under the Seas.",
  "Fransuz yozuvchisi, ilmiy fantastika va sarguzasht romanining asoschisi; «Sakson kunda dunyo bo‘ylab» muallifi.")
a('sun-tzu', ['Sun Tzu'],
  "Antik Çinli general ve strateji ustası. Savaş Sanatı, 2500 yıldır strateji kitaplarının en ünlüsüdür.",
  "Ancient Chinese general and strategist; The Art of War has been the world's most famous book on strategy for 2,500 years.",
  "Qadimgi xitoylik sarkarda va strateg; «Urush san’ati» 2500 yildan beri eng mashhur strategiya kitobi.",
  years='MÖ 6. yy.')
a('dostoevsky', ['Fyodor Dostoyevski', 'Dostoyevski', 'Fyodor Dostoevsky'],
  "Rus romancı. Suç ve Ceza, Karamazov Kardeşler ve Budala ile insan ruhunun derinliklerini anlattı.",
  "Russian novelist who explored the depths of the human soul in Crime and Punishment, The Brothers Karamazov and The Idiot.",
  "Rus yozuvchisi; «Jinoyat va jazo», «Aka-uka Karamazovlar» romanlarida inson ruhining tubini tasvirlagan.",
  names=dict(tr='Fyodor Dostoyevski', en='Fyodor Dostoevsky', uz='Fyodor Dostoyevskiy'))
a('victor-hugo', ['Victor Hugo'],
  "Fransız romantizminin büyük yazarı. Sefiller ve Notre-Dame'ın Kamburu'nun yazarı.",
  "Giant of French Romanticism, author of Les Misérables and The Hunchback of Notre-Dame.",
  "Fransuz romantizmining buyuk yozuvchisi; «Bechoralar» va «Parij Bibi Maryam ibodatxonasi» muallifi.")
a('kenneth-grahame', ['Kenneth Grahame'],
  "İskoç yazar. Köstebek, Su Faresi ve Kurbağa'nın dostluğunu anlatan Rüzgâr Söğütlerde'nin yazarı.",
  "Scottish writer, author of The Wind in the Willows, the story of Mole, Ratty and Toad.",
  "Shotlandiyalik yozuvchi, «Majnuntol shamoli» asari muallifi.")
a('hg-wells', ['H. G. Wells'],
  "İngiliz yazar; modern bilimkurgunun babası. Zaman Makinesi, Dünyalar Savaşı ve Görünmez Adam'ın yazarı.",
  "English writer, father of modern science fiction, author of The Time Machine, The War of the Worlds and The Invisible Man.",
  "Ingliz yozuvchisi, zamonaviy ilmiy fantastikaning otasi; «Vaqt mashinasi» va «Olamlar urushi» muallifi.")
a('marcus-aurelius', ['Marcus Aurelius'],
  "Roma imparatoru ve Stoacı filozof. Kendine yazdığı notlar Düşünceler (Kendime Düşünceler) adıyla bugün de okunur.",
  "Roman emperor and Stoic philosopher; the private notes he wrote to himself are still read today as the Meditations.",
  "Rim imperatori va stoik faylasuf; o‘ziga yozgan qaydlari «Mulohazalar» nomi bilan bugun ham o‘qiladi.",
  years='121–180')
a('rumi', ['Mevlânâ', 'Mevlana', 'Rumi'],
  "Konya'da yaşamış büyük tasavvuf şairi. Mesnevi'si sevgi, hoşgörü ve insanın kendini bilmesi üzerine dünyanın en çok okunan şiirlerindendir.",
  "The great Sufi poet of Konya; his Masnavi on love and self-knowledge is among the most widely read poetry in the world.",
  "Ko‘niyada yashagan buyuk tasavvuf shoiri; «Masnaviy»si dunyoda eng ko‘p o‘qiladigan she’riy asarlardan.",
  names=dict(tr='Mevlânâ', en='Rumi', uz='Jaloliddin Rumiy'))
a('poe', ['Edgar Allan Poe'],
  "Amerikalı yazar ve şair. Morg Sokağı Cinayetleri ile ilk modern dedektif öyküsünü yazdı; korku öykülerinin ustasıdır.",
  "American writer and poet who wrote the first modern detective story, The Murders in the Rue Morgue, and mastered the tale of terror.",
  "Amerikalik yozuvchi va shoir; «Morg ko‘chasidagi qotillik» bilan ilk zamonaviy detektiv hikoyani yozgan.",
  names=dict(uz='Edgar Allan Po'))
a('chesterton', ['G. K. Chesterton'],
  "İngiliz yazar ve gazeteci. Mütevazı ama keskin zekâlı rahip dedektif Peder Brown öykülerinin yaratıcısı.",
  "English writer and journalist, creator of Father Brown, the humble priest with a razor-sharp mind for crime.",
  "Ingliz yozuvchisi va jurnalisti, kamtar, ammo o‘tkir zehnli ruhoniy-detektiv Padre Braunning yaratuvchisi.",
  names=dict(uz='Gilbert Chesterton'))
a('leblanc', ['Maurice Leblanc'],
  "Fransız yazar; centilmen hırsız Arsène Lupin'in yaratıcısı.",
  "French writer, creator of the gentleman thief Arsène Lupin.",
  "Fransuz yozuvchisi, janob o‘g‘ri Arsen Lyupenning yaratuvchisi.",
  names=dict(uz='Moris Leblan'))
