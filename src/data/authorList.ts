import type { ImageSourcePropType } from 'react-native';

// OTOMATİK ÜRETİLDİ: content/yazarlar/build.py — elle düzenleme, oradaki bios.py'yi değiştirip yeniden çalıştır.
// Biyografiler bizim yazdığımız kısa metinler; fotoğraflar Wikimedia Commons'tan (lisans ve kaynak sayfasıyla).
export type Author = {
  id: string;
  /** kitapların "author" alanında bu yazarı gösteren yazımlar */
  match: string[];
  name: Record<'tr' | 'en' | 'uz', string>;
  years: string;
  bio: Record<'tr' | 'en' | 'uz', string>;
  photo: { uri: string; license: string; credit: string; page?: string } | null;
};

export const AUTHORS: Author[] = [
 {
  "id": "sabahattin-ali",
  "match": [
   "Sabahattin Ali"
  ],
  "name": {
   "tr": "Sabahattin Ali",
   "en": "Sabahattin Ali",
   "uz": "Sabahattin Ali"
  },
  "years": "1907–1948",
  "bio": {
   "tr": "Cumhuriyet dönemi Türk edebiyatının en sevilen yazarlarından. Kürk Mantolu Madonna, Kuyucaklı Yusuf ve İçimizdeki Şeytan romanlarıyla, Anadolu insanını anlatan öyküleriyle tanınır.",
   "en": "One of the best-loved writers of modern Turkish literature, known for the novels Madonna in a Fur Coat, Yusuf of Kuyucak and The Devil Within, and for his stories of ordinary Anatolian people.",
   "uz": "Turk adabiyotining eng sevimli yozuvchilaridan biri. «Mo‘ynali po‘stindagi Madonna», «Kuyujaqlik Yusuf» romanlari va Anado‘li odamlari haqidagi hikoyalari bilan mashhur."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/a/a5/Sabahattin_Ali%2C_date_and_location_unknown.jpg/500px-Sabahattin_Ali%2C_date_and_location_unknown.jpg",
   "license": "Public domain",
   "credit": "Unknown author",
   "page": "https://commons.wikimedia.org/wiki/File:Sabahattin_Ali,_date_and_location_unknown.jpg"
  }
 },
 {
  "id": "abdulla-qodiriy",
  "match": [
   "Abdulla Qodiriy",
   "Qodiriy"
  ],
  "name": {
   "tr": "Abdullah Kadiri",
   "en": "Abdulla Qodiriy",
   "uz": "Abdulla Qodiriy"
  },
  "years": "1894–1938",
  "bio": {
   "tr": "Özbek romanının kurucusu. Taşkent'te doğdu; O'tkan kunlar (Geçmiş Günler) ve Mehrobdan chayon (Mihraptan Akrep) ilk büyük Özbek romanlarıdır. 1938'de Stalin baskılarında kurşuna dizildi.",
   "en": "The founder of the Uzbek novel. Born in Tashkent, he wrote Bygone Days and The Scorpion from the Pulpit, the first great Uzbek novels. He was executed in Stalin's purges in 1938.",
   "uz": "O‘zbek romanchiligining asoschisi. Toshkentda tug‘ilgan; «O‘tkan kunlar» va «Mehrobdan chayon» — ilk yirik o‘zbek romanlari. 1938-yilda qatag‘on qurboni bo‘lgan."
  },
  "photo": {
   "uri": "https://upload.wikimedia.org/wikipedia/commons/3/3d/Stamps_of_Uzbekistan%2C_2004-07.jpg",
   "license": "Public domain",
   "credit": "O‘zbekiston pochta markasi (2004)",
   "page": "https://commons.wikimedia.org/wiki/File:Stamps_of_Uzbekistan,_2004-07.jpg"
  }
 },
 {
  "id": "cholpon",
  "match": [
   "Cho‘lpon",
   "Cho'lpon",
   "Cholpon"
  ],
  "name": {
   "tr": "Çolpan",
   "en": "Cho‘lpon",
   "uz": "Cho‘lpon"
  },
  "years": "1897–1938",
  "bio": {
   "tr": "Andijanlı şair, romancı ve çevirmen; modern Özbek şiirinin öncüsü. Kecha va kunduz (Gece ve Gündüz) romanının yazarı. 1938'de Stalin baskılarında öldürüldü.",
   "en": "Poet, novelist and translator from Andijan, a pioneer of modern Uzbek poetry and author of the novel Night and Day. He was killed in Stalin's purges in 1938.",
   "uz": "Andijonlik shoir, yozuvchi va tarjimon, yangi o‘zbek she’riyatining asoschilaridan. «Kecha va kunduz» romani muallifi. 1938-yilda qatag‘on qurboni bo‘lgan."
  },
  "photo": {
   "uri": "https://upload.wikimedia.org/wikipedia/commons/9/9c/Abdulhamid_Cholpon.jpg",
   "license": "CC BY-SA 4.0",
   "credit": "Alisher Ghulom",
   "page": "https://commons.wikimedia.org/wiki/File:Abdulhamid_Cholpon.jpg"
  }
 },
 {
  "id": "omer-seyfettin",
  "match": [
   "Ömer Seyfettin"
  ],
  "name": {
   "tr": "Ömer Seyfettin",
   "en": "Ömer Seyfettin",
   "uz": "Ömer Seyfettin"
  },
  "years": "1884–1920",
  "bio": {
   "tr": "Türk hikâyeciliğinin ustalarından. Sade Türkçeyle yazdığı Kaşağı, Forsa, Bomba gibi kısa hikâyeleri okul kitaplarından bugüne kadar okunur.",
   "en": "A master of the Turkish short story. His stories in plain Turkish, such as The Curry-Comb and The Galley Slave, are still read by every generation.",
   "uz": "Turk hikoyachiligining ustalaridan. Sodda turk tilida yozgan «Qashag‘i», «Forsa», «Bomba» kabi hikoyalari bugungacha sevib o‘qiladi."
  },
  "photo": {
   "uri": "https://upload.wikimedia.org/wikipedia/commons/f/f9/%C3%96mer_Seyfettin_Renklendirilmi%C5%9F.jpg",
   "license": "Public domain",
   "credit": "Hustle77",
   "page": "https://commons.wikimedia.org/wiki/File:%C3%96mer_Seyfettin_Renklendirilmi%C5%9F.jpg"
  }
 },
 {
  "id": "yunus-emre",
  "match": [
   "Yunus Emre"
  ],
  "name": {
   "tr": "Yunus Emre",
   "en": "Yunus Emre",
   "uz": "Yunus Emre"
  },
  "years": "y. 1240–1320",
  "bio": {
   "tr": "13. yüzyılda Anadolu'da yaşamış tasavvuf şairi. Sevgi ve hoşgörüyü anlatan ilahileri, yedi yüz yıldır Türkçenin en çok sevilen şiirleri arasındadır.",
   "en": "A 13th-century Sufi poet of Anatolia. His hymns of love and tolerance have been among the best-loved poems in Turkish for seven hundred years.",
   "uz": "XIII asrda Anado‘lida yashagan tasavvuf shoiri. Muhabbat va bag‘rikenglikni kuylagan ilohiylari yetti yuz yildirki turk tilining eng sevimli she’rlari qatorida."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/9/9e/Statue_of_Yunus_Emre%2C_Eski%C5%9Fehir_05_%28cropped%29.jpg/500px-Statue_of_Yunus_Emre%2C_Eski%C5%9Fehir_05_%28cropped%29.jpg",
   "license": "CC BY-SA 4.0",
   "credit": "Zeynel Cebeci",
   "page": "https://commons.wikimedia.org/wiki/File:Statue_of_Yunus_Emre,_Eski%C5%9Fehir_05_(cropped).jpg"
  }
 },
 {
  "id": "tevfik-fikret",
  "match": [
   "Tevfik Fikret"
  ],
  "name": {
   "tr": "Tevfik Fikret",
   "en": "Tevfik Fikret",
   "uz": "Tevfik Fikret"
  },
  "years": "1867–1915",
  "bio": {
   "tr": "Servet-i Fünun döneminin en güçlü şairi. Rübab-ı Şikeste'deki şiirleri ve çocuklar için yazdığı Şermin ile tanınır; özgürlük ve adalet temalarını işledi.",
   "en": "The leading poet of the Servet-i Fünun movement in late Ottoman literature, known for The Broken Lute and his children's poems; he wrote about freedom and justice.",
   "uz": "Usmonli adabiyotidagi «Servet-i Fünun» davrining eng kuchli shoiri. «Rubobi shikasta» to‘plami va bolalar uchun she’rlari bilan mashhur."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/9/91/Tevfik_Fikret.jpg/500px-Tevfik_Fikret.jpg",
   "license": "CC BY-SA 3.0",
   "credit": "",
   "page": "https://commons.wikimedia.org/wiki/File:Tevfik_Fikret.jpg"
  }
 },
 {
  "id": "sait-faik",
  "match": [
   "Sait Faik Abasıyanık",
   "Sait Faik"
  ],
  "name": {
   "tr": "Sait Faik Abasıyanık",
   "en": "Sait Faik Abasıyanık",
   "uz": "Sait Faik Abasıyanık"
  },
  "years": "1906–1954",
  "bio": {
   "tr": "Türk öykücülüğünün yenileyicisi. İstanbul'u, Burgazada'yı, balıkçıları ve sıradan insanları anlatan Semaver, Sarnıç, Lüzumsuz Adam gibi kitapların yazarı.",
   "en": "The renewer of the Turkish short story, author of The Samovar and A Useless Man, tender stories of Istanbul, the islands, fishermen and ordinary people.",
   "uz": "Turk hikoyachiligini yangilagan yozuvchi. Istanbul, orollar, baliqchilar va oddiy odamlar haqidagi «Samovar», «Keraksiz odam» kitoblari muallifi."
  },
  "photo": null
 },
 {
  "id": "ruben-dario",
  "match": [
   "Rubén Darío"
  ],
  "name": {
   "tr": "Rubén Darío",
   "en": "Rubén Darío",
   "uz": "Rubén Darío"
  },
  "years": "1867–1916",
  "bio": {
   "tr": "Nikaragualı şair; İspanyolca şiirde modernizmin babası. Azul (Mavi) kitabıyla Latin Amerika edebiyatını değiştirdi.",
   "en": "Nicaraguan poet, father of modernismo in Spanish-language poetry. His book Azul transformed Latin American literature.",
   "uz": "Nikaragualik shoir, ispan tilidagi she’riyatda modernizm asoschisi. «Azul» (Moviy) kitobi bilan Lotin Amerikasi adabiyotini o‘zgartirgan."
  },
  "photo": {
   "uri": "https://upload.wikimedia.org/wikipedia/commons/7/72/Rub%C3%A9n_Dar%C3%ADo.jpg",
   "license": "Public domain",
   "credit": "Unknown author",
   "page": "https://commons.wikimedia.org/wiki/File:Rub%C3%A9n_Dar%C3%ADo.jpg"
  }
 },
 {
  "id": "stevenson",
  "match": [
   "Robert Louis Stevenson"
  ],
  "name": {
   "tr": "Robert Louis Stevenson",
   "en": "Robert Louis Stevenson",
   "uz": "Robert Louis Stevenson"
  },
  "years": "1850–1894",
  "bio": {
   "tr": "İskoç romancı. Define Adası ve Dr. Jekyll ile Bay Hyde gibi macera ve gerilim klasiklerinin yazarı.",
   "en": "Scottish novelist, author of adventure and suspense classics such as Treasure Island and Strange Case of Dr Jekyll and Mr Hyde.",
   "uz": "Shotlandiyalik yozuvchi, «Xazinalar oroli» va «Doktor Jekill va janob Xayd» kabi sarguzasht klassikalarining muallifi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/7/7a/Robert_Louis_Stevenson_by_Henry_Walter_Barnett_bw.jpg/500px-Robert_Louis_Stevenson_by_Henry_Walter_Barnett_bw.jpg",
   "license": "Public domain",
   "credit": "Henry Walter Barnett",
   "page": "https://commons.wikimedia.org/wiki/File:Robert_Louis_Stevenson_by_Henry_Walter_Barnett_bw.jpg"
  }
 },
 {
  "id": "oscar-wilde",
  "match": [
   "Oscar Wilde"
  ],
  "name": {
   "tr": "Oscar Wilde",
   "en": "Oscar Wilde",
   "uz": "Oscar Wilde"
  },
  "years": "1854–1900",
  "bio": {
   "tr": "İrlandalı yazar ve oyun yazarı. Esprili oyunları ve tek romanı Dorian Gray'in Portresi ile tanınır.",
   "en": "Irish writer and playwright, famous for his witty comedies and his only novel, The Picture of Dorian Gray.",
   "uz": "Irlandiyalik yozuvchi va dramaturg, o‘tkir komediyalari va yagona romani «Dorian Grey portreti» bilan mashhur."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/4/44/Oscar_Wilde_by_Napoleon_Sarony._Three-quarter-length_photograph%2C_seated.jpg/500px-Oscar_Wilde_by_Napoleon_Sarony._Three-quarter-length_photograph%2C_seated.jpg",
   "license": "Public domain",
   "credit": "Napoleon Sarony / Adam Cuerden",
   "page": "https://commons.wikimedia.org/wiki/File:Oscar_Wilde_by_Napoleon_Sarony._Three-quarter-length_photograph,_seated.jpg"
  }
 },
 {
  "id": "orhan-veli",
  "match": [
   "Orhan Veli"
  ],
  "name": {
   "tr": "Orhan Veli",
   "en": "Orhan Veli Kanık",
   "uz": "Orhan Veli"
  },
  "years": "1914–1950",
  "bio": {
   "tr": "Garip akımının kurucusu Türk şair. Günlük konuşma diliyle yazdığı kısa, esprili şiirleriyle Türk şiirini kökten değiştirdi.",
   "en": "Turkish poet and founder of the Garip movement, who transformed Turkish poetry with short, witty poems in everyday language.",
   "uz": "«G‘arib» oqimini boshlagan turk shoiri. Kundalik so‘zlashuv tilidagi qisqa va hazilomuz she’rlari bilan turk she’riyatini o‘zgartirgan."
  },
  "photo": {
   "uri": "https://upload.wikimedia.org/wikipedia/commons/8/88/Orhan_Veli_KANIK.jpg",
   "license": "CC BY-SA 4.0",
   "credit": "Tenar80",
   "page": "https://commons.wikimedia.org/wiki/File:Orhan_Veli_KANIK.jpg"
  }
 },
 {
  "id": "unamuno",
  "match": [
   "Miguel de Unamuno"
  ],
  "name": {
   "tr": "Miguel de Unamuno",
   "en": "Miguel de Unamuno",
   "uz": "Miguel de Unamuno"
  },
  "years": "1864–1936",
  "bio": {
   "tr": "İspanyol yazar ve filozof; 98 Kuşağı'nın önde gelen ismi. Niebla (Sis) romanında karakter yazarına başkaldırır.",
   "en": "Spanish writer and philosopher of the Generation of '98. In his novel Mist, a character rebels against his own author.",
   "uz": "Ispan yozuvchisi va faylasufi. «Niebla» (Tuman) romanida qahramon o‘z muallifiga qarshi chiqadi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/2/29/Miguel_de_Unamuno_Meurisse_1925.jpg/500px-Miguel_de_Unamuno_Meurisse_1925.jpg",
   "license": "Public domain",
   "credit": "Agence de presse Meurisse",
   "page": "https://commons.wikimedia.org/wiki/File:Miguel_de_Unamuno_Meurisse_1925.jpg"
  }
 },
 {
  "id": "cervantes",
  "match": [
   "Miguel de Cervantes"
  ],
  "name": {
   "tr": "Miguel de Cervantes",
   "en": "Miguel de Cervantes",
   "uz": "Miguel de Cervantes"
  },
  "years": "1547–1616",
  "bio": {
   "tr": "İspanyol edebiyatının en büyük yazarı. Modern romanın ilk örneği sayılan Don Kişot'un yaratıcısı.",
   "en": "The greatest writer in the Spanish language, creator of Don Quixote, often called the first modern novel.",
   "uz": "Ispan adabiyotining eng buyuk yozuvchisi, ilk zamonaviy roman deb hisoblanadigan «Don Kixot»ning muallifi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/0/09/Cervantes_J%C3%A1uregui.jpg/500px-Cervantes_J%C3%A1uregui.jpg",
   "license": "Public domain",
   "credit": "Attributed to Juan de Jáuregui",
   "page": "https://commons.wikimedia.org/wiki/File:Cervantes_J%C3%A1uregui.jpg"
  }
 },
 {
  "id": "mehmet-akif",
  "match": [
   "Mehmet Âkif Ersoy",
   "Mehmet Akif Ersoy"
  ],
  "name": {
   "tr": "Mehmet Âkif Ersoy",
   "en": "Mehmet Âkif Ersoy",
   "uz": "Mehmet Âkif Ersoy"
  },
  "years": "1873–1936",
  "bio": {
   "tr": "İstiklal Marşı'nın şairi. Safahat'taki manzum hikâyeleriyle dönemin İstanbul'unu ve insanını canlı bir dille anlattı.",
   "en": "Poet of the Turkish national anthem. His verse stories in Safahat paint a vivid picture of Istanbul and its people.",
   "uz": "Turkiya madhiyasi muallifi. «Safahat» to‘plamidagi she’riy hikoyalarida o‘z davri Istanbuli va odamlarini jonli tasvirlagan."
  },
  "photo": {
   "uri": "https://upload.wikimedia.org/wikipedia/commons/1/13/Mehmet_akif.jpg",
   "license": "Public domain",
   "credit": "Unknown author",
   "page": "https://commons.wikimedia.org/wiki/File:Mehmet_akif.jpg"
  }
 },
 {
  "id": "mary-shelley",
  "match": [
   "Mary Shelley"
  ],
  "name": {
   "tr": "Mary Shelley",
   "en": "Mary Shelley",
   "uz": "Mary Shelley"
  },
  "years": "1797–1851",
  "bio": {
   "tr": "İngiliz yazar. Henüz 20 yaşındayken yazdığı Frankenstein, bilimkurgunun ilk romanı sayılır.",
   "en": "English writer. Frankenstein, which she wrote when she was just twenty, is often called the first science fiction novel.",
   "uz": "Ingliz yozuvchisi. Atigi 20 yoshida yozgan «Frankenshteyn» ilk ilmiy-fantastik roman hisoblanadi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/5/5a/Richard_Rothwell_%281800-1868%29_-_Mary_Wollstonecraft_Shelley_-_NPG_1235_-_National_Portrait_Gallery.jpg/500px-Richard_Rothwell_%281800-1868%29_-_Mary_Wollstonecraft_Shelley_-_NPG_1235_-_National_Portrait_Gallery.jpg",
   "license": "Public domain",
   "credit": "Richard Rothwell",
   "page": "https://commons.wikimedia.org/wiki/File:Richard_Rothwell_(1800-1868)_-_Mary_Wollstonecraft_Shelley_-_NPG_1235_-_National_Portrait_Gallery.jpg"
  }
 },
 {
  "id": "gorky",
  "match": [
   "Maksim Gorkiy",
   "Maxim Gorky"
  ],
  "name": {
   "tr": "Maksim Gorki",
   "en": "Maksim Gorkiy",
   "uz": "Maksim Gorkiy"
  },
  "years": "1868–1936",
  "bio": {
   "tr": "Rus yazar. Ana romanı, Çocukluğum üçlemesi ve yoksul insanları anlatan oyunlarıyla tanınır.",
   "en": "Russian writer known for the novel Mother, his autobiographical trilogy and plays about the poor.",
   "uz": "Rus yozuvchisi. «Ona» romani, avtobiografik uchligi va kambag‘allar haqidagi pyesalari bilan mashhur."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/5/5e/Maxim_Gorky_LOC_Restored_edit1.jpg/500px-Maxim_Gorky_LOC_Restored_edit1.jpg",
   "license": "Public domain",
   "credit": "Herman Mishkin",
   "page": "https://commons.wikimedia.org/wiki/File:Maxim_Gorky_LOC_Restored_edit1.jpg"
  }
 },
 {
  "id": "lope-de-vega",
  "match": [
   "Lope de Vega"
  ],
  "name": {
   "tr": "Lope de Vega",
   "en": "Lope de Vega",
   "uz": "Lope de Vega"
  },
  "years": "1562–1635",
  "bio": {
   "tr": "İspanyol Altın Çağı'nın en verimli oyun yazarı; yüzlerce oyun yazdığı söylenir. En ünlüsü köylülerin zulme başkaldırışını anlatan Fuenteovejuna'dır.",
   "en": "The most prolific playwright of the Spanish Golden Age, said to have written hundreds of plays; the best known is Fuenteovejuna.",
   "uz": "Ispan «Oltin asri»ning eng sermahsul dramaturgi. Eng mashhur asari — dehqonlarning zulmga qarshi chiqishi haqidagi «Fuenteovexuna»."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/7/79/LopedeVega.jpg/500px-LopedeVega.jpg",
   "license": "Public domain",
   "credit": "Attributed to Eugenio Caxés",
   "page": "https://commons.wikimedia.org/wiki/File:LopedeVega.jpg"
  }
 },
 {
  "id": "tolstoy",
  "match": [
   "Leo Tolstoy",
   "Lev Tolstoy",
   "Tolstoy"
  ],
  "name": {
   "tr": "Lev Tolstoy",
   "en": "Leo Tolstoy",
   "uz": "Lev Tolstoy"
  },
  "years": "1828–1910",
  "bio": {
   "tr": "Rus romancı; Savaş ve Barış ile Anna Karenina'nın yazarı. Hayatının son yıllarında halk için sade, öğretici hikâyeler yazdı.",
   "en": "Russian novelist, author of War and Peace and Anna Karenina. In later life he wrote simple moral tales for ordinary readers.",
   "uz": "Rus yozuvchisi, «Urush va tinchlik» hamda «Anna Karenina» muallifi. Umrining oxirida xalq uchun sodda, ibratli hikoyalar yozgan."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/c/c6/L.N.Tolstoy_Prokudin-Gorsky.jpg/500px-L.N.Tolstoy_Prokudin-Gorsky.jpg",
   "license": "Public domain",
   "credit": "Sergei Prokudin-Gorskii",
   "page": "https://commons.wikimedia.org/wiki/File:L.N.Tolstoy_Prokudin-Gorsky.jpg"
  }
 },
 {
  "id": "jane-austen",
  "match": [
   "Jane Austen"
  ],
  "name": {
   "tr": "Jane Austen",
   "en": "Jane Austen",
   "uz": "Jane Austen"
  },
  "years": "1775–1817",
  "bio": {
   "tr": "İngiliz romancı. Gurur ve Önyargı, Akıl ve Tutku gibi romanlarında aile, evlilik ve toplumu ince bir mizahla anlattı.",
   "en": "English novelist whose books, including Pride and Prejudice and Sense and Sensibility, observe family, marriage and society with sharp humour.",
   "uz": "Ingliz yozuvchisi. «G‘urur va xurofot» kabi romanlarida oila, nikoh va jamiyatni nozik yumor bilan tasvirlagan."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/c/cc/CassandraAusten-JaneAusten%28c.1810%29_hires.jpg/500px-CassandraAusten-JaneAusten%28c.1810%29_hires.jpg",
   "license": "Public domain",
   "credit": "Cassandra Austen",
   "page": "https://commons.wikimedia.org/wiki/File:CassandraAusten-JaneAusten(c.1810)_hires.jpg"
  }
 },
 {
  "id": "barrie",
  "match": [
   "J. M. Barrie"
  ],
  "name": {
   "tr": "J. M. Barrie",
   "en": "J. M. Barrie",
   "uz": "J. M. Barrie"
  },
  "years": "1860–1937",
  "bio": {
   "tr": "İskoç yazar ve oyun yazarı; hiç büyümeyen çocuk Peter Pan'ın yaratıcısı.",
   "en": "Scottish novelist and playwright, creator of Peter Pan, the boy who never grows up.",
   "uz": "Shotlandiyalik yozuvchi va dramaturg, hech qachon katta bo‘lmaydigan bola — Piter Penning yaratuvchisi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/9/9c/James_Matthew_Barrie00.jpg/500px-James_Matthew_Barrie00.jpg",
   "license": "Public domain",
   "credit": "Herbert Rose Barraud",
   "page": "https://commons.wikimedia.org/wiki/File:James_Matthew_Barrie00.jpg"
  }
 },
 {
  "id": "quiroga",
  "match": [
   "Horacio Quiroga"
  ],
  "name": {
   "tr": "Horacio Quiroga",
   "en": "Horacio Quiroga",
   "uz": "Horacio Quiroga"
  },
  "years": "1878–1937",
  "bio": {
   "tr": "Uruguaylı öykü yazarı; Latin Amerika kısa öyküsünün ustası. Ormanı, doğayı ve ölümü anlatan öyküleriyle tanınır.",
   "en": "Uruguayan master of the Latin American short story, known for his tales of the jungle, nature and death.",
   "uz": "Urugvaylik hikoyanavis, Lotin Amerikasi qissachiligining ustasi. O‘rmon, tabiat va o‘lim haqidagi hikoyalari bilan mashhur."
  },
  "photo": {
   "uri": "https://upload.wikimedia.org/wikipedia/commons/3/39/Horacio_Quiroga.jpg",
   "license": "Public domain",
   "credit": "Unknown author",
   "page": "https://commons.wikimedia.org/wiki/File:Horacio_Quiroga.jpg"
  }
 },
 {
  "id": "gibran",
  "match": [
   "Halil Cibran",
   "Kahlil Gibran"
  ],
  "name": {
   "tr": "Halil Cibran",
   "en": "Kahlil Gibran",
   "uz": "Xalil Jubron"
  },
  "years": "1883–1931",
  "bio": {
   "tr": "Lübnanlı şair, yazar ve ressam. Ermiş (The Prophet) dünyanın en çok çevrilen kitaplarından biridir.",
   "en": "Lebanese-American poet, writer and painter. The Prophet is one of the most translated books in the world.",
   "uz": "Livanlik shoir, yozuvchi va rassom. «Payg‘ambar» kitobi dunyoda eng ko‘p tarjima qilingan kitoblardan biri."
  },
  "photo": {
   "uri": "https://upload.wikimedia.org/wikipedia/commons/3/34/Kahlil_Gibran_1913.jpg",
   "license": "Public domain",
   "credit": "Unknown author",
   "page": "https://commons.wikimedia.org/wiki/File:Kahlil_Gibran_1913.jpg"
  }
 },
 {
  "id": "kafka",
  "match": [
   "Franz Kafka"
  ],
  "name": {
   "tr": "Franz Kafka",
   "en": "Franz Kafka",
   "uz": "Franz Kafka"
  },
  "years": "1883–1924",
  "bio": {
   "tr": "Prag doğumlu, Almanca yazan yazar. Dönüşüm, Dava ve Şato ile modern insanın yalnızlığını ve bürokrasinin absürtlüğünü anlattı.",
   "en": "Prague-born German-language writer whose works, including The Metamorphosis and The Trial, capture modern loneliness and absurd bureaucracy.",
   "uz": "Pragada tug‘ilgan, nemis tilida yozgan yozuvchi. «Evrilish» va «Jarayon» asarlarida zamonaviy inson yolg‘izligini tasvirlagan."
  },
  "photo": {
   "uri": "https://upload.wikimedia.org/wikipedia/commons/4/4c/Kafka1906_cropped.jpg",
   "license": "Public domain",
   "credit": "Atelier Jacobi: Sigismund Jacobi (1860–1935)",
   "page": "https://commons.wikimedia.org/wiki/File:Kafka1906_cropped.jpg"
  }
 },
 {
  "id": "fitzgerald",
  "match": [
   "F. Scott Fitzgerald"
  ],
  "name": {
   "tr": "F. Scott Fitzgerald",
   "en": "F. Scott Fitzgerald",
   "uz": "F. Scott Fitzgerald"
  },
  "years": "1896–1940",
  "bio": {
   "tr": "Amerikalı romancı; Caz Çağı'nın sesi. Muhteşem Gatsby, Amerikan rüyasının en ünlü romanıdır.",
   "en": "American novelist, voice of the Jazz Age; The Great Gatsby is the defining novel of the American dream.",
   "uz": "Amerikalik yozuvchi, «Jaz davri»ning ovozi. «Buyuk Getsbi» — Amerika orzusi haqidagi eng mashhur roman."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/8/87/F._Scott_Fitzgerald_%281929_photo_portrait_by_Nickolas_Muray%29_Cropped.jpg/500px-F._Scott_Fitzgerald_%281929_photo_portrait_by_Nickolas_Muray%29_Cropped.jpg",
   "license": "Public domain",
   "credit": "Nickolas Muray",
   "page": "https://commons.wikimedia.org/wiki/File:F._Scott_Fitzgerald_(1929_photo_portrait_by_Nickolas_Muray)_Cropped.jpg"
  }
 },
 {
  "id": "jahiz",
  "match": [
   "Câhiz",
   "Al-Jahiz",
   "Jahiz"
  ],
  "name": {
   "tr": "Câhiz",
   "en": "Al-Jahiz",
   "uz": "Johiz"
  },
  "years": "776–869",
  "bio": {
   "tr": "Basralı Arap edebiyatçı ve düşünür. Mizahi Cimriler Kitabı (Kitâbü'l-Buhalâ) Arap nesrinin klasiklerindendir.",
   "en": "Arab writer and thinker from Basra; his humorous Book of Misers is a classic of Arabic prose.",
   "uz": "Basralik arab adibi va mutafakkiri. Hajviy «Baxillar kitobi» arab nasrining durdonalaridan."
  },
  "photo": {
   "uri": "https://upload.wikimedia.org/wikipedia/commons/0/02/Al-Jahiz_stamp%2C_1968%2C_Syria.jpg",
   "license": "Public domain",
   "credit": "Syrian Post",
   "page": "https://commons.wikimedia.org/wiki/File:Al-Jahiz_stamp,_1968,_Syria.jpg"
  }
 },
 {
  "id": "charlotte-bronte",
  "match": [
   "Charlotte Brontë"
  ],
  "name": {
   "tr": "Charlotte Brontë",
   "en": "Charlotte Brontë",
   "uz": "Charlotte Brontë"
  },
  "years": "1816–1855",
  "bio": {
   "tr": "İngiliz romancı. Bağımsızlığı için mücadele eden bir kadını anlatan Jane Eyre, İngiliz edebiyatının en sevilen romanlarındandır.",
   "en": "English novelist whose Jane Eyre, the story of a woman fighting for her independence, is one of the best-loved English novels.",
   "uz": "Ingliz yozuvchisi. Mustaqilligi uchun kurashgan ayol haqidagi «Jeyn Eyr» romani ingliz adabiyotining sevimli asarlaridan."
  },
  "photo": {
   "uri": "https://upload.wikimedia.org/wikipedia/commons/3/3a/CBRichmond.png",
   "license": "Public domain",
   "credit": "George Richmond",
   "page": "https://commons.wikimedia.org/wiki/File:CBRichmond.png"
  }
 },
 {
  "id": "dickens",
  "match": [
   "Charles Dickens"
  ],
  "name": {
   "tr": "Charles Dickens",
   "en": "Charles Dickens",
   "uz": "Charles Dickens"
  },
  "years": "1812–1870",
  "bio": {
   "tr": "Viktorya döneminin en popüler İngiliz yazarı. Oliver Twist, Büyük Umutlar ve Bir Noel Şarkısı ile yoksulluğu ve insan iyiliğini anlattı.",
   "en": "The most popular English novelist of the Victorian era, author of Oliver Twist, Great Expectations and A Christmas Carol.",
   "uz": "Viktoriya davrining eng mashhur ingliz yozuvchisi; «Oliver Tvist», «Katta umidlar» va «Rojdestvo qo‘shig‘i» muallifi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/a/aa/Dickens_Gurney_head.jpg/500px-Dickens_Gurney_head.jpg",
   "license": "Public domain",
   "credit": "Jeremiah Gurney",
   "page": "https://commons.wikimedia.org/wiki/File:Dickens_Gurney_head.jpg"
  }
 },
 {
  "id": "bram-stoker",
  "match": [
   "Bram Stoker"
  ],
  "name": {
   "tr": "Bram Stoker",
   "en": "Bram Stoker",
   "uz": "Bram Stoker"
  },
  "years": "1847–1912",
  "bio": {
   "tr": "İrlandalı yazar. Mektuplar ve günlüklerle anlatılan Drakula, vampir edebiyatının temel taşıdır.",
   "en": "Irish author of Dracula, the novel in letters and diaries that defined the vampire story.",
   "uz": "Irlandiyalik yozuvchi. Maktublar va kundaliklar orqali hikoya qilinadigan «Drakula» vampir adabiyotining asosi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/3/34/Bram_Stoker_1906.jpg/500px-Bram_Stoker_1906.jpg",
   "license": "Public domain",
   "credit": "unidentified photographer",
   "page": "https://commons.wikimedia.org/wiki/File:Bram_Stoker_1906.jpg"
  }
 },
 {
  "id": "galdos",
  "match": [
   "Benito Pérez Galdós"
  ],
  "name": {
   "tr": "Benito Pérez Galdós",
   "en": "Benito Pérez Galdós",
   "uz": "Benito Pérez Galdós"
  },
  "years": "1843–1920",
  "bio": {
   "tr": "Cervantes'ten sonra İspanyol romanının en büyük ismi sayılır. Marianela ve Doña Perfecta gibi gerçekçi romanların yazarı.",
   "en": "Often considered the greatest Spanish novelist after Cervantes, author of realist novels such as Marianela and Doña Perfecta.",
   "uz": "Servantesdan keyingi eng buyuk ispan romannavisi hisoblanadi; «Marianela» va «Donya Perfekta» romanlari muallifi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/8/8a/Benito_Perez_Galdos_-_Kaulak_%284.3%29.jpg/500px-Benito_Perez_Galdos_-_Kaulak_%284.3%29.jpg",
   "license": "CC BY 4.0",
   "credit": "Kaulak",
   "page": "https://commons.wikimedia.org/wiki/File:Benito_Perez_Galdos_-_Kaulak_(4.3).jpg"
  }
 },
 {
  "id": "conan-doyle",
  "match": [
   "Arthur Conan Doyle"
  ],
  "name": {
   "tr": "Arthur Conan Doyle",
   "en": "Arthur Conan Doyle",
   "uz": "Artur Konan Doyl"
  },
  "years": "1859–1930",
  "bio": {
   "tr": "İskoç yazar ve doktor; dünyanın en ünlü dedektifi Sherlock Holmes'un yaratıcısı.",
   "en": "Scottish writer and physician, creator of Sherlock Holmes, the world's most famous detective.",
   "uz": "Shotlandiyalik yozuvchi va shifokor, dunyodagi eng mashhur detektiv — Sherlok Xolmsning yaratuvchisi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/b/bd/Arthur_Conan_Doyle_by_Walter_Benington%2C_1914.png/500px-Arthur_Conan_Doyle_by_Walter_Benington%2C_1914.png",
   "license": "Public domain",
   "credit": "Walter Benington",
   "page": "https://commons.wikimedia.org/wiki/File:Arthur_Conan_Doyle_by_Walter_Benington,_1914.png"
  }
 },
 {
  "id": "chekhov",
  "match": [
   "Anton Chekhov",
   "Anton Chexov",
   "Chexov"
  ],
  "name": {
   "tr": "Anton Çehov",
   "en": "Anton Chekhov",
   "uz": "Anton Chexov"
  },
  "years": "1860–1904",
  "bio": {
   "tr": "Rus öykü ve oyun yazarı; modern kısa öykünün ustası. Martı ve Vişne Bahçesi oyunlarının yazarı.",
   "en": "Russian short-story writer and playwright, a master of the modern short story and author of The Seagull and The Cherry Orchard.",
   "uz": "Rus hikoyanavisi va dramaturgi, zamonaviy hikoyaning ustasi; «Chayka» va «Olchazor» pyesalari muallifi."
  },
  "photo": {
   "uri": "https://upload.wikimedia.org/wikipedia/commons/c/c0/Anton_Chekhov_with_bow-tie_sepia_image.jpg",
   "license": "Public domain",
   "credit": "Unknown author",
   "page": "https://commons.wikimedia.org/wiki/File:Anton_Chekhov_with_bow-tie_sepia_image.jpg"
  }
 },
 {
  "id": "navoiy",
  "match": [
   "Alisher Navoiy",
   "Navoiy"
  ],
  "name": {
   "tr": "Ali Şir Nevai",
   "en": "Alisher Navoi",
   "uz": "Alisher Navoiy"
  },
  "years": "1441–1501",
  "bio": {
   "tr": "Herat'ta yaşamış büyük Türk şairi ve devlet adamı; Çağatay Türkçesinin zirvesi. Hamse'si ve gazelleriyle Özbek edebiyatının temelidir.",
   "en": "The great Turkic poet and statesman of Herat, master of the Chagatai language; his Khamsa and ghazals are the foundation of Uzbek literature.",
   "uz": "Hirotda yashagan buyuk turkiy shoir va davlat arbobi. «Xamsa» va g‘azallari o‘zbek adabiyotining poydevori."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/b/b0/Amir_Ali-Shir_Nava%27i_before_Sultan_Husayn_Bayqara_in_1486_Herat.jpg/500px-Amir_Ali-Shir_Nava%27i_before_Sultan_Husayn_Bayqara_in_1486_Herat.jpg",
   "license": "Public domain",
   "credit": "1486 artist, Herat",
   "page": "https://commons.wikimedia.org/wiki/File:Amir_Ali-Shir_Nava%27i_before_Sultan_Husayn_Bayqara_in_1486_Herat.jpg"
  }
 },
 {
  "id": "ahmet-hasim",
  "match": [
   "Ahmet Haşim"
  ],
  "name": {
   "tr": "Ahmet Haşim",
   "en": "Ahmet Haşim",
   "uz": "Ahmet Haşim"
  },
  "years": "1887–1933",
  "bio": {
   "tr": "Sembolist Türk şair. Akşam, ışık ve renk imgeleriyle dolu Göl Saatleri ve Piyale kitaplarıyla tanınır.",
   "en": "Turkish symbolist poet known for the collections Lake Hours and Piyale, full of images of dusk, light and colour.",
   "uz": "Turk simvolist shoiri. Shom, nur va rang obrazlariga boy «Ko‘l soatlari» va «Piyola» to‘plamlari bilan mashhur."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/c/cb/Ahmet_Ha%C5%9Fim.jpg/500px-Ahmet_Ha%C5%9Fim.jpg",
   "license": "Public domain",
   "credit": "Unknown author",
   "page": "https://commons.wikimedia.org/wiki/File:Ahmet_Ha%C5%9Fim.jpg"
  }
 },
 {
  "id": "fitrat",
  "match": [
   "Abdurauf Fitrat",
   "Fitrat"
  ],
  "name": {
   "tr": "Abdurrauf Fıtrat",
   "en": "Abdurauf Fitrat",
   "uz": "Abdurauf Fitrat"
  },
  "years": "1885–1938",
  "bio": {
   "tr": "Buharalı yazar, şair ve düşünür; Cedit hareketinin önderi. Özbek dilinin ve tiyatrosunun yenilenmesinde büyük rol oynadı; 1938'de öldürüldü.",
   "en": "Bukharan writer, poet and thinker, a leader of the Jadid reform movement who shaped modern Uzbek language and drama; he was killed in 1938.",
   "uz": "Buxorolik yozuvchi, shoir va mutafakkir, jadidchilik harakatining yetakchisi. O‘zbek tili va dramaturgiyasini yangilagan; 1938-yilda qatl etilgan."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/6/65/Uzbek_Abdurauf_Fitrat_stamp.jpg/500px-Uzbek_Abdurauf_Fitrat_stamp.jpg",
   "license": "Public domain",
   "credit": "Unknown author",
   "page": "https://commons.wikimedia.org/wiki/File:Uzbek_Abdurauf_Fitrat_stamp.jpg"
  }
 },
 {
  "id": "avloniy",
  "match": [
   "Abdulla Avloniy",
   "Avloniy"
  ],
  "name": {
   "tr": "Abdullah Avloni",
   "en": "Abdulla Avloniy",
   "uz": "Abdulla Avloniy"
  },
  "years": "1878–1934",
  "bio": {
   "tr": "Taşkentli Cedit eğitimci, şair ve yazar. Okullar için yazdığı Turkiy Guliston yoxud axloq (Türkçe Gülistan ya da Ahlak) bugün de okunur.",
   "en": "Jadid educator, poet and writer from Tashkent; his school book Turkiy Guliston, or Ethics is still read today.",
   "uz": "Toshkentlik jadid ma’rifatparvari, shoir va yozuvchi. Maktablar uchun yozgan «Turkiy Guliston yoxud axloq» bugun ham o‘qiladi."
  },
  "photo": {
   "uri": "https://upload.wikimedia.org/wikipedia/commons/9/91/Abdulla_Avloniy_2026_stamp_of_Uzbekistan.jpg",
   "license": "Public domain",
   "credit": "Post of Uzbekistan",
   "page": "https://commons.wikimedia.org/wiki/File:Abdulla_Avloniy_2026_stamp_of_Uzbekistan.jpg"
  }
 },
 {
  "id": "ibn-tufayl",
  "match": [
   "İbn Tufeyl",
   "Ibn Tufayl"
  ],
  "name": {
   "tr": "İbn Tufeyl",
   "en": "Ibn Tufayl",
   "uz": "Ibn Tufayl"
  },
  "years": "y. 1105–1185",
  "bio": {
   "tr": "Endülüslü filozof ve hekim. Issız bir adada tek başına büyüyen bir çocuğun hakikati aramasını anlatan Hay bin Yakzan'ın yazarı.",
   "en": "Andalusian philosopher and physician, author of Hayy ibn Yaqzan, the tale of a child who grows up alone on an island and searches for truth.",
   "uz": "Andaluslik faylasuf va tabib, kimsasiz orolda yolg‘iz o‘sgan bolaning haqiqatni izlashi haqidagi «Hayy ibn Yaqzon» muallifi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/4/46/Ibn_%E1%B9%ACufail%2C_Sayr_mulhimah_min_al-Sharq_wa-al-Gharb.png/500px-Ibn_%E1%B9%ACufail%2C_Sayr_mulhimah_min_al-Sharq_wa-al-Gharb.png",
   "license": "Public domain",
   "credit": "Unknown author",
   "page": "https://commons.wikimedia.org/wiki/File:Ibn_%E1%B9%ACufail,_Sayr_mulhimah_min_al-Sharq_wa-al-Gharb.png"
  }
 },
 {
  "id": "ibn-hazm",
  "match": [
   "İbn Hazm",
   "Ibn Hazm"
  ],
  "name": {
   "tr": "İbn Hazm",
   "en": "Ibn Hazm",
   "uz": "Ibn Hazm"
  },
  "years": "994–1064",
  "bio": {
   "tr": "Kurtubalı (Córdoba) düşünür, şair ve hukukçu. Aşkı anlatan Güvercin Gerdanlığı (Tavku'l-Hamâme) Arap edebiyatının incilerindendir.",
   "en": "Andalusian thinker, poet and jurist from Córdoba; The Ring of the Dove, his book on love, is a jewel of Arabic literature.",
   "uz": "Kordovalik mutafakkir, shoir va faqih. Muhabbat haqidagi «Kaptar marjoni» arab adabiyotining durdonalaridan."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/c/cc/Statue_of_Ab%C3%A9n_H%C3%A1zam_%28Ibn_Hazm%29_in_C%C3%B3rdoba%2C_2021.jpg/500px-Statue_of_Ab%C3%A9n_H%C3%A1zam_%28Ibn_Hazm%29_in_C%C3%B3rdoba%2C_2021.jpg",
   "license": "CC BY-SA 4.0",
   "credit": "Xosema",
   "page": "https://commons.wikimedia.org/wiki/File:Statue_of_Ab%C3%A9n_H%C3%A1zam_(Ibn_Hazm)_in_C%C3%B3rdoba,_2021.jpg"
  }
 },
 {
  "id": "ibn-muqaffa",
  "match": [
   "İbnü’l-Mukaffa",
   "İbnü'l-Mukaffa",
   "Ibn al-Muqaffa"
  ],
  "name": {
   "tr": "İbnü’l-Mukaffa",
   "en": "Ibn al-Muqaffa",
   "uz": "Ibn al-Muqaffa"
  },
  "years": "y. 724–759",
  "bio": {
   "tr": "Fars asıllı Arap yazar ve çevirmen. Hayvan masallarıyla bilgelik öğreten Kelile ve Dimne'yi Arapçaya kazandırdı.",
   "en": "Persian-born Arabic writer and translator who brought Kalila and Dimna, the book of animal fables, into Arabic.",
   "uz": "Fors asli arab adibi va tarjimon. Hayvonlar haqidagi hikmatli ertaklar — «Kalila va Dimna»ni arab tiliga o‘girgan."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/8/8d/Ibn_al-Muqaffa%27_by_Khalil_Gibran.png/500px-Ibn_al-Muqaffa%27_by_Khalil_Gibran.png",
   "license": "Public domain",
   "credit": "Kahlil Gibran",
   "page": "https://commons.wikimedia.org/wiki/File:Ibn_al-Muqaffa%27_by_Khalil_Gibran.png"
  }
 },
 {
  "id": "pushkin",
  "match": [
   "Pushkin",
   "Aleksandr Pushkin"
  ],
  "name": {
   "tr": "Aleksandr Puşkin",
   "en": "Alexander Pushkin",
   "uz": "Aleksandr Pushkin"
  },
  "years": "1799–1837",
  "bio": {
   "tr": "Rus edebiyatının kurucusu sayılan şair. Yevgeni Onegin ve Bahçesaray Çeşmesi'nin yazarı.",
   "en": "Considered the founder of modern Russian literature, author of Eugene Onegin and The Fountain of Bakhchisaray.",
   "uz": "Rus adabiyotining asoschisi hisoblangan shoir; «Yevgeniy Onegin» va «Boqchasaroy fontani» muallifi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/5/56/Kiprensky_Pushkin.jpg/500px-Kiprensky_Pushkin.jpg",
   "license": "Public domain",
   "credit": "Orest Kiprensky",
   "page": "https://commons.wikimedia.org/wiki/File:Kiprensky_Pushkin.jpg"
  }
 },
 {
  "id": "lermontov",
  "match": [
   "Lermontov",
   "Mixail Lermontov"
  ],
  "name": {
   "tr": "Mihail Lermontov",
   "en": "Mikhail Lermontov",
   "uz": "Mixail Lermontov"
  },
  "years": "1814–1841",
  "bio": {
   "tr": "Puşkin'den sonra Rus şiirinin en büyük ismi. Zamanımızın Bir Kahramanı romanının ve Kafkasya şiirlerinin yazarı.",
   "en": "The greatest Russian poet after Pushkin, author of A Hero of Our Time and poems of the Caucasus.",
   "uz": "Pushkindan keyingi eng buyuk rus shoiri; «Zamonamiz qahramoni» romani va Kavkaz haqidagi she’rlar muallifi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/2/24/Mikhail_lermontov.jpg/500px-Mikhail_lermontov.jpg",
   "license": "Public domain",
   "credit": "Petr Zabolotskiy",
   "page": "https://commons.wikimedia.org/wiki/File:Mikhail_lermontov.jpg"
  }
 },
 {
  "id": "furqat",
  "match": [
   "Furqat"
  ],
  "name": {
   "tr": "Furkat",
   "en": "Furqat",
   "uz": "Zokirjon Furqat"
  },
  "years": "1859–1909",
  "bio": {
   "tr": "Hokandlı Özbek şair. Gurbette, Yarkent'te geçen yıllarında yazdığı özlem dolu gazelleriyle tanınır.",
   "en": "Uzbek poet from Kokand, known for the longing ghazals he wrote in exile in Yarkand.",
   "uz": "Qo‘qonlik o‘zbek shoiri. G‘urbatda, Yorkentda yozgan sog‘inchli g‘azallari bilan mashhur."
  },
  "photo": null
 },
 {
  "id": "muqimiy",
  "match": [
   "Muqimiy"
  ],
  "name": {
   "tr": "Mukimi",
   "en": "Muqimi",
   "uz": "Muqimiy"
  },
  "years": "1850–1903",
  "bio": {
   "tr": "Hokandlı Özbek şair. Lirik gazellerinin yanında Tanobchilar gibi hicivleriyle de halkın sesini duyurdu.",
   "en": "Uzbek poet from Kokand, known for lyrical ghazals and for satires such as The Land Surveyors that spoke for ordinary people.",
   "uz": "Qo‘qonlik o‘zbek shoiri. Lirik g‘azallari bilan birga «Tanobchilar» kabi hajviyalari bilan xalq dardini kuylagan."
  },
  "photo": {
   "uri": "https://upload.wikimedia.org/wikipedia/commons/2/2a/%D0%9C%D1%83%D0%BA%D1%83%D0%BC%D0%B8%D0%B9.jpg",
   "license": "CC BY-SA 3.0",
   "credit": "Skylord92",
   "page": "https://commons.wikimedia.org/wiki/File:%D0%9C%D1%83%D0%BA%D1%83%D0%BC%D0%B8%D0%B9.jpg"
  }
 },
 {
  "id": "ogahiy",
  "match": [
   "Ogahiy"
  ],
  "name": {
   "tr": "Agehî",
   "en": "Ogahiy",
   "uz": "Ogahiy"
  },
  "years": "1809–1874",
  "bio": {
   "tr": "Hiveli şair, tarihçi ve çevirmen. Gazelleri ve Harezm tarihine dair eserleriyle tanınır.",
   "en": "Poet, historian and translator from Khiva, known for his ghazals and his histories of Khorezm.",
   "uz": "Xivalik shoir, tarixchi va tarjimon; g‘azallari va Xorazm tarixiga oid asarlari bilan mashhur."
  },
  "photo": null
 },
 {
  "id": "behbudiy",
  "match": [
   "Behbudiy"
  ],
  "name": {
   "tr": "Mahmud Hoca Behbudi",
   "en": "Mahmudkhoja Behbudiy",
   "uz": "Mahmudxo‘ja Behbudiy"
  },
  "years": "1875–1919",
  "bio": {
   "tr": "Semerkantlı Cedit önderi, yayıncı ve oyun yazarı. İlk Özbek tiyatro oyunu sayılan Padarkush'un (Babasını Öldüren) yazarı.",
   "en": "Jadid leader, publisher and playwright from Samarkand, author of The Patricide, considered the first Uzbek play.",
   "uz": "Samarqandlik jadidlar yetakchisi, noshir va dramaturg; ilk o‘zbek dramasi «Padarkush» muallifi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/d/db/Photograph_of_Mahmud_Khoja_Behbudiy.jpg/500px-Photograph_of_Mahmud_Khoja_Behbudiy.jpg",
   "license": "Public domain",
   "credit": "Unknown author",
   "page": "https://commons.wikimedia.org/wiki/File:Photograph_of_Mahmud_Khoja_Behbudiy.jpg"
  }
 },
 {
  "id": "sophocles",
  "match": [
   "Sophokles",
   "Sophocles"
  ],
  "name": {
   "tr": "Sofokles",
   "en": "Sophocles",
   "uz": "Sofokl"
  },
  "years": "MÖ 497–406",
  "bio": {
   "tr": "Antik Yunan'ın büyük tragedya yazarı. Kral Oidipus ve Antigone, bugün de sahnelenen klasiklerdir.",
   "en": "One of the great tragedians of ancient Greece; Oedipus the King and Antigone are still performed today.",
   "uz": "Qadimgi Yunonistonning buyuk tragediyanavisi. «Shoh Edip» va «Antigona» bugun ham sahnalashtiriladi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/1/12/Ny_Carlsberg_Glyptothek_-_Sophokles.jpg/500px-Ny_Carlsberg_Glyptothek_-_Sophokles.jpg",
   "license": "CC BY-SA 3.0",
   "credit": "Wolfgang Sauber",
   "page": "https://commons.wikimedia.org/wiki/File:Ny_Carlsberg_Glyptothek_-_Sophokles.jpg"
  }
 },
 {
  "id": "karacaoglan",
  "match": [
   "Karacaoğlan"
  ],
  "name": {
   "tr": "Karacaoğlan",
   "en": "Karacaoğlan",
   "uz": "Karacaoğlan"
  },
  "years": "y. 1606–1680",
  "bio": {
   "tr": "17. yüzyıl Türk halk şairi. Aşkı, doğayı ve ayrılığı yalın bir dille söyleyen koşmalarıyla âşık edebiyatının en sevilen sesidir.",
   "en": "17th-century Turkish folk poet whose simple songs of love, nature and parting made him the best-loved voice of the minstrel tradition.",
   "uz": "XVII asr turk xalq shoiri. Ishq, tabiat va ayriliqni sodda tilda kuylagan qo‘shiqlari bilan oshiq adabiyotining sevimli ovozi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/f/f1/Karacao%C4%9Flan.jpg/500px-Karacao%C4%9Flan.jpg",
   "license": "CC BY-SA 4.0",
   "credit": "Vikiçizer",
   "page": "https://commons.wikimedia.org/wiki/File:Karacao%C4%9Flan.jpg"
  }
 },
 {
  "id": "pir-sultan",
  "match": [
   "Pir Sultan Abdal"
  ],
  "name": {
   "tr": "Pir Sultan Abdal",
   "en": "Pir Sultan Abdal",
   "uz": "Pir Sultan Abdal"
  },
  "years": "16. yy.",
  "bio": {
   "tr": "16. yüzyıl Alevi halk ozanı. Haksızlığa başkaldıran ve tasavvufu anlatan deyişleriyle bugün de söylenir.",
   "en": "16th-century Alevi folk poet whose songs of mysticism and defiance of injustice are still sung today.",
   "uz": "XVI asr alaviy xalq shoiri. Adolatsizlikka qarshi chiqqan va tasavvufni kuylagan she’rlari hanuz aytiladi."
  },
  "photo": {
   "uri": "https://upload.wikimedia.org/wikipedia/commons/4/48/Pir_Sultan_Abdal_heykeli.jpg",
   "license": "CC BY-SA 4.0",
   "credit": "BurakOtto",
   "page": "https://commons.wikimedia.org/wiki/File:Pir_Sultan_Abdal_heykeli.jpg"
  }
 },
 {
  "id": "lewis-carroll",
  "match": [
   "Lewis Carroll"
  ],
  "name": {
   "tr": "Lewis Carroll",
   "en": "Lewis Carroll",
   "uz": "Lewis Carroll"
  },
  "years": "1832–1898",
  "bio": {
   "tr": "İngiliz yazar ve matematikçi; Alice Harikalar Diyarında'nın yaratıcısı.",
   "en": "English writer and mathematician, creator of Alice's Adventures in Wonderland.",
   "uz": "Ingliz yozuvchisi va matematigi, «Alisa mo‘jizalar mamlakatida» asarining yaratuvchisi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/f/fb/LewisCarrollSelfPhoto.jpg/500px-LewisCarrollSelfPhoto.jpg",
   "license": "Public domain",
   "credit": "Lewis Carroll",
   "page": "https://commons.wikimedia.org/wiki/File:LewisCarrollSelfPhoto.jpg"
  }
 },
 {
  "id": "becquer",
  "match": [
   "Gustavo Adolfo Bécquer",
   "Bécquer"
  ],
  "name": {
   "tr": "Gustavo Adolfo Bécquer",
   "en": "Gustavo Adolfo Bécquer",
   "uz": "Gustavo Adolfo Bécquer"
  },
  "years": "1836–1870",
  "bio": {
   "tr": "İspanyol romantik şair. Rimas (Kafiyeler) ve Leyendas (Efsaneler) İspanyolcanın en sevilen eserlerindendir.",
   "en": "Spanish Romantic poet; his Rhymes and Legends are among the best-loved works in Spanish.",
   "uz": "Ispan romantik shoiri; «Rimas» va «Leyendas» ispan tilining eng sevimli asarlaridan."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/9/99/Portrait_of_Gustavo_Adolfo_B%C3%A9cquer%2C_by_his_brother_Valeriano_%281862%29.jpg/500px-Portrait_of_Gustavo_Adolfo_B%C3%A9cquer%2C_by_his_brother_Valeriano_%281862%29.jpg",
   "license": "Public domain",
   "credit": "Valeriano Bécquer",
   "page": "https://commons.wikimedia.org/wiki/File:Portrait_of_Gustavo_Adolfo_B%C3%A9cquer,_by_his_brother_Valeriano_(1862).jpg"
  }
 },
 {
  "id": "calderon",
  "match": [
   "Calderón de la Barca",
   "Pedro Calderón de la Barca"
  ],
  "name": {
   "tr": "Calderón de la Barca",
   "en": "Calderón de la Barca",
   "uz": "Calderón de la Barca"
  },
  "years": "1600–1681",
  "bio": {
   "tr": "İspanyol Altın Çağı oyun yazarı. Hayat Bir Rüyadır, dünya tiyatrosunun başyapıtlarındandır.",
   "en": "Playwright of the Spanish Golden Age; Life Is a Dream is a masterpiece of world theatre.",
   "uz": "Ispan «Oltin asri» dramaturgi; «Hayot — tush» jahon teatrining durdonalaridan."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/c/c9/Primera_parte_de_comedias_verdaderas_portrait_detail.jpg/500px-Primera_parte_de_comedias_verdaderas_portrait_detail.jpg",
   "license": "Public domain",
   "credit": "Unknown engraver. Cropped by User:Andrew Dalby",
   "page": "https://commons.wikimedia.org/wiki/File:Primera_parte_de_comedias_verdaderas_portrait_detail.jpg"
  }
 },
 {
  "id": "alarcon",
  "match": [
   "Pedro Antonio de Alarcón"
  ],
  "name": {
   "tr": "Pedro Antonio de Alarcón",
   "en": "Pedro Antonio de Alarcón",
   "uz": "Pedro Antonio de Alarcón"
  },
  "years": "1833–1891",
  "bio": {
   "tr": "İspanyol romancı. Bir değirmenci çiftin vali ile oyununu anlatan Üç Köşeli Şapka, en sevilen eseridir.",
   "en": "Spanish novelist whose comic tale The Three-Cornered Hat is his best-loved work.",
   "uz": "Ispan yozuvchisi; eng sevimli asari — hajviy qissa «Uch burchakli shlyapa»."
  },
  "photo": {
   "uri": "https://upload.wikimedia.org/wikipedia/commons/6/64/Pedro_Antonio_de_Alarc%C3%B3n.jpg",
   "license": "Public domain",
   "credit": "Contreras, C. (Siglo XIX)",
   "page": "https://commons.wikimedia.org/wiki/File:Pedro_Antonio_de_Alarc%C3%B3n.jpg"
  }
 },
 {
  "id": "jules-verne",
  "match": [
   "Jules Verne"
  ],
  "name": {
   "tr": "Jules Verne",
   "en": "Jules Verne",
   "uz": "Jules Verne"
  },
  "years": "1828–1905",
  "bio": {
   "tr": "Fransız yazar; bilimkurgu ve macera romanının öncüsü. Seksen Günde Devr-i Âlem ve Denizler Altında Yirmi Bin Fersah'ın yazarı.",
   "en": "French pioneer of science fiction and adventure, author of Around the World in Eighty Days and Twenty Thousand Leagues Under the Seas.",
   "uz": "Fransuz yozuvchisi, ilmiy fantastika va sarguzasht romanining asoschisi; «Sakson kunda dunyo bo‘ylab» muallifi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/7/77/F%C3%A9lix_Nadar_1820-1910_portraits_Jules_Verne.jpg/500px-F%C3%A9lix_Nadar_1820-1910_portraits_Jules_Verne.jpg",
   "license": "Public domain",
   "credit": "Nadar",
   "page": "https://commons.wikimedia.org/wiki/File:F%C3%A9lix_Nadar_1820-1910_portraits_Jules_Verne.jpg"
  }
 },
 {
  "id": "sun-tzu",
  "match": [
   "Sun Tzu"
  ],
  "name": {
   "tr": "Sun Tzu",
   "en": "Sun Tzu",
   "uz": "Sun Tzu"
  },
  "years": "MÖ 6. yy.",
  "bio": {
   "tr": "Antik Çinli general ve strateji ustası. Savaş Sanatı, 2500 yıldır strateji kitaplarının en ünlüsüdür.",
   "en": "Ancient Chinese general and strategist; The Art of War has been the world's most famous book on strategy for 2,500 years.",
   "uz": "Qadimgi xitoylik sarkarda va strateg; «Urush san’ati» 2500 yildan beri eng mashhur strategiya kitobi."
  },
  "photo": {
   "uri": "https://upload.wikimedia.org/wikipedia/commons/c/cf/%E5%90%B4%E5%8F%B8%E9%A9%AC%E5%AD%99%E6%AD%A6.jpg",
   "license": "Public domain",
   "credit": "Unknown author",
   "page": "https://commons.wikimedia.org/wiki/File:%E5%90%B4%E5%8F%B8%E9%A9%AC%E5%AD%99%E6%AD%A6.jpg"
  }
 },
 {
  "id": "dostoevsky",
  "match": [
   "Fyodor Dostoyevski",
   "Dostoyevski",
   "Fyodor Dostoevsky"
  ],
  "name": {
   "tr": "Fyodor Dostoyevski",
   "en": "Fyodor Dostoevsky",
   "uz": "Fyodor Dostoyevskiy"
  },
  "years": "1821–1881",
  "bio": {
   "tr": "Rus romancı. Suç ve Ceza, Karamazov Kardeşler ve Budala ile insan ruhunun derinliklerini anlattı.",
   "en": "Russian novelist who explored the depths of the human soul in Crime and Punishment, The Brothers Karamazov and The Idiot.",
   "uz": "Rus yozuvchisi; «Jinoyat va jazo», «Aka-uka Karamazovlar» romanlarida inson ruhining tubini tasvirlagan."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/7/78/Vasily_Perov_-_%D0%9F%D0%BE%D1%80%D1%82%D1%80%D0%B5%D1%82_%D0%A4.%D0%9C.%D0%94%D0%BE%D1%81%D1%82%D0%BE%D0%B5%D0%B2%D1%81%D0%BA%D0%BE%D0%B3%D0%BE_-_Google_Art_Project.jpg/500px-Vasily_Perov_-_%D0%9F%D0%BE%D1%80%D1%82%D1%80%D0%B5%D1%82_%D0%A4.%D0%9C.%D0%94%D0%BE%D1%81%D1%82%D0%BE%D0%B5%D0%B2%D1%81%D0%BA%D0%BE%D0%B3%D0%BE_-_Google_Art_Project.jpg",
   "license": "Public domain",
   "credit": "Vasily Perov",
   "page": "https://commons.wikimedia.org/wiki/File:Vasily_Perov_-_%D0%9F%D0%BE%D1%80%D1%82%D1%80%D0%B5%D1%82_%D0%A4.%D0%9C.%D0%94%D0%BE%D1%81%D1%82%D0%BE%D0%B5%D0%B2%D1%81%D0%BA%D0%BE%D0%B3%D0%BE_-_Google_Art_Project.jpg"
  }
 },
 {
  "id": "victor-hugo",
  "match": [
   "Victor Hugo"
  ],
  "name": {
   "tr": "Victor Hugo",
   "en": "Victor Hugo",
   "uz": "Victor Hugo"
  },
  "years": "1802–1885",
  "bio": {
   "tr": "Fransız romantizminin büyük yazarı. Sefiller ve Notre-Dame'ın Kamburu'nun yazarı.",
   "en": "Giant of French Romanticism, author of Les Misérables and The Hunchback of Notre-Dame.",
   "uz": "Fransuz romantizmining buyuk yozuvchisi; «Bechoralar» va «Parij Bibi Maryam ibodatxonasi» muallifi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/e/e6/Victor_Hugo_by_%C3%89tienne_Carjat_1876_-_full.jpg/500px-Victor_Hugo_by_%C3%89tienne_Carjat_1876_-_full.jpg",
   "license": "Public domain",
   "credit": "Étienne Carjat",
   "page": "https://commons.wikimedia.org/wiki/File:Victor_Hugo_by_%C3%89tienne_Carjat_1876_-_full.jpg"
  }
 },
 {
  "id": "kenneth-grahame",
  "match": [
   "Kenneth Grahame"
  ],
  "name": {
   "tr": "Kenneth Grahame",
   "en": "Kenneth Grahame",
   "uz": "Kenneth Grahame"
  },
  "years": "1859–1932",
  "bio": {
   "tr": "İskoç yazar. Köstebek, Su Faresi ve Kurbağa'nın dostluğunu anlatan Rüzgâr Söğütlerde'nin yazarı.",
   "en": "Scottish writer, author of The Wind in the Willows, the story of Mole, Ratty and Toad.",
   "uz": "Shotlandiyalik yozuvchi, «Majnuntol shamoli» asari muallifi."
  },
  "photo": {
   "uri": "https://upload.wikimedia.org/wikipedia/commons/f/fb/KennethGrahame.jpg",
   "license": "Public domain",
   "credit": "Unknown author",
   "page": "https://commons.wikimedia.org/wiki/File:KennethGrahame.jpg"
  }
 },
 {
  "id": "hg-wells",
  "match": [
   "H. G. Wells"
  ],
  "name": {
   "tr": "H. G. Wells",
   "en": "H. G. Wells",
   "uz": "H. G. Wells"
  },
  "years": "1866–1946",
  "bio": {
   "tr": "İngiliz yazar; modern bilimkurgunun babası. Zaman Makinesi, Dünyalar Savaşı ve Görünmez Adam'ın yazarı.",
   "en": "English writer, father of modern science fiction, author of The Time Machine, The War of the Worlds and The Invisible Man.",
   "uz": "Ingliz yozuvchisi, zamonaviy ilmiy fantastikaning otasi; «Vaqt mashinasi» va «Olamlar urushi» muallifi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/4/4b/H.G._Wells_by_Beresford.jpg/500px-H.G._Wells_by_Beresford.jpg",
   "license": "Public domain",
   "credit": "George Charles Beresford",
   "page": "https://commons.wikimedia.org/wiki/File:H.G._Wells_by_Beresford.jpg"
  }
 },
 {
  "id": "marcus-aurelius",
  "match": [
   "Marcus Aurelius"
  ],
  "name": {
   "tr": "Marcus Aurelius",
   "en": "Marcus Aurelius",
   "uz": "Marcus Aurelius"
  },
  "years": "121–180",
  "bio": {
   "tr": "Roma imparatoru ve Stoacı filozof. Kendine yazdığı notlar Düşünceler (Kendime Düşünceler) adıyla bugün de okunur.",
   "en": "Roman emperor and Stoic philosopher; the private notes he wrote to himself are still read today as the Meditations.",
   "uz": "Rim imperatori va stoik faylasuf; o‘ziga yozgan qaydlari «Mulohazalar» nomi bilan bugun ham o‘qiladi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/1/1c/Marcus_Aurelius_Louvre_MR561_n02.jpg/500px-Marcus_Aurelius_Louvre_MR561_n02.jpg",
   "license": "CC BY 2.5",
   "credit": "",
   "page": "https://commons.wikimedia.org/wiki/File:Marcus_Aurelius_Louvre_MR561_n02.jpg"
  }
 },
 {
  "id": "rumi",
  "match": [
   "Mevlânâ",
   "Mevlana",
   "Rumi"
  ],
  "name": {
   "tr": "Mevlânâ",
   "en": "Rumi",
   "uz": "Jaloliddin Rumiy"
  },
  "years": "1207–1273",
  "bio": {
   "tr": "Konya'da yaşamış büyük tasavvuf şairi. Mesnevi'si sevgi, hoşgörü ve insanın kendini bilmesi üzerine dünyanın en çok okunan şiirlerindendir.",
   "en": "The great Sufi poet of Konya; his Masnavi on love and self-knowledge is among the most widely read poetry in the world.",
   "uz": "Ko‘niyada yashagan buyuk tasavvuf shoiri; «Masnaviy»si dunyoda eng ko‘p o‘qiladigan she’riy asarlardan."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/e/ea/%D9%85%D9%88%D9%84%D8%A7%D9%86%D8%A7_%D8%A7%D8%AB%D8%B1_%D8%AD%D8%B3%DB%8C%D9%86_%D8%A8%D9%87%D8%B2%D8%A7%D8%AF_%28cropped%29.jpg/500px-%D9%85%D9%88%D9%84%D8%A7%D9%86%D8%A7_%D8%A7%D8%AB%D8%B1_%D8%AD%D8%B3%DB%8C%D9%86_%D8%A8%D9%87%D8%B2%D8%A7%D8%AF_%28cropped%29.jpg",
   "license": "Public domain",
   "credit": "Hossein Behzad",
   "page": "https://commons.wikimedia.org/wiki/File:%D9%85%D9%88%D9%84%D8%A7%D9%86%D8%A7_%D8%A7%D8%AB%D8%B1_%D8%AD%D8%B3%DB%8C%D9%86_%D8%A8%D9%87%D8%B2%D8%A7%D8%AF_(cropped).jpg"
  }
 },
 {
  "id": "poe",
  "match": [
   "Edgar Allan Poe"
  ],
  "name": {
   "tr": "Edgar Allan Poe",
   "en": "Edgar Allan Poe",
   "uz": "Edgar Allan Po"
  },
  "years": "1809–1849",
  "bio": {
   "tr": "Amerikalı yazar ve şair. Morg Sokağı Cinayetleri ile ilk modern dedektif öyküsünü yazdı; korku öykülerinin ustasıdır.",
   "en": "American writer and poet who wrote the first modern detective story, The Murders in the Rue Morgue, and mastered the tale of terror.",
   "uz": "Amerikalik yozuvchi va shoir; «Morg ko‘chasidagi qotillik» bilan ilk zamonaviy detektiv hikoyani yozgan."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/9/97/Edgar_Allan_Poe%2C_circa_1849%2C_restored%2C_squared_off.jpg/500px-Edgar_Allan_Poe%2C_circa_1849%2C_restored%2C_squared_off.jpg",
   "license": "Public domain",
   "credit": "Unknown author; restored by Yann Forget and Adam Cuerden",
   "page": "https://commons.wikimedia.org/wiki/File:Edgar_Allan_Poe,_circa_1849,_restored,_squared_off.jpg"
  }
 },
 {
  "id": "chesterton",
  "match": [
   "G. K. Chesterton"
  ],
  "name": {
   "tr": "G. K. Chesterton",
   "en": "G. K. Chesterton",
   "uz": "Gilbert Chesterton"
  },
  "years": "1874–1936",
  "bio": {
   "tr": "İngiliz yazar ve gazeteci. Mütevazı ama keskin zekâlı rahip dedektif Peder Brown öykülerinin yaratıcısı.",
   "en": "English writer and journalist, creator of Father Brown, the humble priest with a razor-sharp mind for crime.",
   "uz": "Ingliz yozuvchisi va jurnalisti, kamtar, ammo o‘tkir zehnli ruhoniy-detektiv Padre Braunning yaratuvchisi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/7/75/Gilbert_Chesterton.jpg/500px-Gilbert_Chesterton.jpg",
   "license": "Public domain",
   "credit": "Ernest Herbert Mills",
   "page": "https://commons.wikimedia.org/wiki/File:Gilbert_Chesterton.jpg"
  }
 },
 {
  "id": "leblanc",
  "match": [
   "Maurice Leblanc"
  ],
  "name": {
   "tr": "Maurice Leblanc",
   "en": "Maurice Leblanc",
   "uz": "Moris Leblan"
  },
  "years": "1864–1941",
  "bio": {
   "tr": "Fransız yazar; centilmen hırsız Arsène Lupin'in yaratıcısı.",
   "en": "French writer, creator of the gentleman thief Arsène Lupin.",
   "uz": "Fransuz yozuvchisi, janob o‘g‘ri Arsen Lyupenning yaratuvchisi."
  },
  "photo": {
   "uri": "https://thumb.wikimedia.org/wikipedia/commons/thumb/e/ec/Maurice_Leblanc_%C3%A2g%C3%A9.jpg/500px-Maurice_Leblanc_%C3%A2g%C3%A9.jpg",
   "license": "Public domain",
   "credit": "Unknown author (Service international photographique)",
   "page": "https://commons.wikimedia.org/wiki/File:Maurice_Leblanc_%C3%A2g%C3%A9.jpg"
  }
 }
];

/** Uygulamayla gelen yazar fotoğrafları (assets/authors) */
export const AUTHOR_PHOTOS: Record<string, ImageSourcePropType> = {
  'abdulla-qodiriy': require('../../assets/authors/abdulla-qodiriy.jpg'),
  'ahmet-hasim': require('../../assets/authors/ahmet-hasim.jpg'),
  'alarcon': require('../../assets/authors/alarcon.jpg'),
  'avloniy': require('../../assets/authors/avloniy.jpg'),
  'barrie': require('../../assets/authors/barrie.jpg'),
  'becquer': require('../../assets/authors/becquer.jpg'),
  'behbudiy': require('../../assets/authors/behbudiy.jpg'),
  'bram-stoker': require('../../assets/authors/bram-stoker.jpg'),
  'calderon': require('../../assets/authors/calderon.jpg'),
  'cervantes': require('../../assets/authors/cervantes.jpg'),
  'charlotte-bronte': require('../../assets/authors/charlotte-bronte.jpg'),
  'chekhov': require('../../assets/authors/chekhov.jpg'),
  'chesterton': require('../../assets/authors/chesterton.jpg'),
  'cholpon': require('../../assets/authors/cholpon.jpg'),
  'conan-doyle': require('../../assets/authors/conan-doyle.jpg'),
  'dickens': require('../../assets/authors/dickens.jpg'),
  'dostoevsky': require('../../assets/authors/dostoevsky.jpg'),
  'fitrat': require('../../assets/authors/fitrat.jpg'),
  'fitzgerald': require('../../assets/authors/fitzgerald.jpg'),
  'galdos': require('../../assets/authors/galdos.jpg'),
  'gibran': require('../../assets/authors/gibran.jpg'),
  'gorky': require('../../assets/authors/gorky.jpg'),
  'hg-wells': require('../../assets/authors/hg-wells.jpg'),
  'ibn-hazm': require('../../assets/authors/ibn-hazm.jpg'),
  'ibn-muqaffa': require('../../assets/authors/ibn-muqaffa.jpg'),
  'ibn-tufayl': require('../../assets/authors/ibn-tufayl.jpg'),
  'jahiz': require('../../assets/authors/jahiz.jpg'),
  'jane-austen': require('../../assets/authors/jane-austen.jpg'),
  'jules-verne': require('../../assets/authors/jules-verne.jpg'),
  'kafka': require('../../assets/authors/kafka.jpg'),
  'karacaoglan': require('../../assets/authors/karacaoglan.jpg'),
  'kenneth-grahame': require('../../assets/authors/kenneth-grahame.jpg'),
  'leblanc': require('../../assets/authors/leblanc.jpg'),
  'lermontov': require('../../assets/authors/lermontov.jpg'),
  'lewis-carroll': require('../../assets/authors/lewis-carroll.jpg'),
  'lope-de-vega': require('../../assets/authors/lope-de-vega.jpg'),
  'marcus-aurelius': require('../../assets/authors/marcus-aurelius.jpg'),
  'mary-shelley': require('../../assets/authors/mary-shelley.jpg'),
  'mehmet-akif': require('../../assets/authors/mehmet-akif.jpg'),
  'muqimiy': require('../../assets/authors/muqimiy.jpg'),
  'navoiy': require('../../assets/authors/navoiy.jpg'),
  'omer-seyfettin': require('../../assets/authors/omer-seyfettin.jpg'),
  'orhan-veli': require('../../assets/authors/orhan-veli.jpg'),
  'oscar-wilde': require('../../assets/authors/oscar-wilde.jpg'),
  'pir-sultan': require('../../assets/authors/pir-sultan.jpg'),
  'poe': require('../../assets/authors/poe.jpg'),
  'pushkin': require('../../assets/authors/pushkin.jpg'),
  'quiroga': require('../../assets/authors/quiroga.jpg'),
  'ruben-dario': require('../../assets/authors/ruben-dario.jpg'),
  'rumi': require('../../assets/authors/rumi.jpg'),
  'sabahattin-ali': require('../../assets/authors/sabahattin-ali.jpg'),
  'sophocles': require('../../assets/authors/sophocles.jpg'),
  'stevenson': require('../../assets/authors/stevenson.jpg'),
  'sun-tzu': require('../../assets/authors/sun-tzu.jpg'),
  'tevfik-fikret': require('../../assets/authors/tevfik-fikret.jpg'),
  'tolstoy': require('../../assets/authors/tolstoy.jpg'),
  'unamuno': require('../../assets/authors/unamuno.jpg'),
  'victor-hugo': require('../../assets/authors/victor-hugo.jpg'),
  'yunus-emre': require('../../assets/authors/yunus-emre.jpg'),
};
