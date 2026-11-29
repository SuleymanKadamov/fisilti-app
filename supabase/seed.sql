-- Otomatik üretildi: scripts/make-seed.ts
begin;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published) values ('suc-ve-ceza', 'Fyodor Dostoyevski', array['roman','klasik']::text[], '#6E2A2A', '#F6E3D3', null, '{"tr":"Yoksul bir öğrenci olan Raskolnikov''un işlediği bir cinayet ve ardından vicdanıyla verdiği savaş.","en":"A poor student, Raskolnikov, commits a murder and then battles with his own conscience.","uz":"Kambagʻal talaba Raskolnikov qotillik qiladi va soʻng oʻz vijdoni bilan kurashadi."}'::jsonb, true) on conflict (id) do nothing;
insert into public.editions (book_id, lang, title) values ('suc-ve-ceza', 'tr', 'Suç ve Ceza') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('suc-ve-ceza', 'tr', 0, 'Birinci Bölüm', 'Temmuzun bunaltıcı sıcağında, akşama doğru genç adam kiraladığı küçük odadan sokağa çıktı ve kararsız adımlarla köprüye doğru yürümeye başladı.

Merdivende ev sahibesiyle karşılaşmamayı başarmıştı. Borcu birikmişti ve verecek bir cevabı yoktu.

"Böyle bir şeye gerçekten cesaret edebilir miyim?" diye geçirdi içinden.', 20) on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('suc-ve-ceza', 'tr', 1, 'İkinci Bölüm', 'Annesinin mektubu uzundu ve sevgiyle doluydu. Kız kardeşi Dunya, ailesini kurtarmak için sevmediği bir adamla evlenmeye hazırlanıyordu.

"Sevmek için insanın önce acı çekmesi gerekir" diye düşündü. Bu sözler aklından hiç çıkmadı.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('suc-ve-ceza', 'en', 'Crime and Punishment') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('suc-ve-ceza', 'en', 0, 'Chapter One', 'On an exceptionally hot evening early in July a young man came out of the garret in which he lodged and walked slowly, as though in hesitation, towards the bridge.

He had successfully avoided meeting his landlady on the staircase. He was hopelessly in debt to her.

"Am I really capable of that?" he thought.', 22) on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('suc-ve-ceza', 'en', 1, 'Chapter Two', 'His mother''s letter was long and full of love. His sister Dunya was preparing to marry a man she did not love, to save the family.

"To love, one must first suffer," he thought. The words never left his mind.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('suc-ve-ceza', 'uz', 'Jinoyat va jazo') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('suc-ve-ceza', 'uz', 0, 'Birinchi bob', 'Iyul oyining dimiq kechlaridan birida yosh yigit ijaraga olgan kichkina xonasidan koʻchaga chiqdi va ikkilangan qadamlar bilan koʻprik tomon yura boshladi.

U zinapoyada uy egasi bilan uchrashib qolmaslikka erishdi. Qarzi koʻpayib ketgan edi.

"Nahotki men bunga jur’at eta olsam?" deb oʻyladi u.', 20) on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('suc-ve-ceza', 'uz', 1, 'Ikkinchi bob', 'Onasining maktubi uzun va mehrga toʻla edi. Singlisi Dunya oilani qutqarish uchun sevmagan odamiga turmushga chiqmoqchi edi.

"Sevish uchun inson avval azob chekishi kerak," deb oʻyladi u. Bu soʻzlar xayolidan hech ketmadi.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('suc-ve-ceza', 'ar', 'الجريمة والعقاب') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('suc-ve-ceza', 'ar', 0, 'الفصل الأول', 'في مساءٍ شديد الحرارة من أوائل تموز، خرج شابٌّ من غرفته الصغيرة التي يستأجرها، ومشى ببطءٍ وتردّدٍ نحو الجسر.

نجح في ألّا يلتقي بصاحبة البيت على الدرج، فقد تراكمت عليه الديون.

«هل أنا حقًّا قادرٌ على ذلك؟» قال في نفسه.', 20) on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('suc-ve-ceza', 'ar', 1, 'الفصل الثاني', 'كانت رسالة أمّه طويلةً ومليئةً بالحب. كانت أخته دونيا تستعدّ للزواج من رجلٍ لا تحبّه لتنقذ العائلة.

«لكي يحبّ الإنسان، عليه أن يتألّم أولًا» فكّر في نفسه. ولم تفارق هذه الكلمات ذهنه.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('suc-ve-ceza', 'es', 'Crimen y castigo') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('suc-ve-ceza', 'es', 0, 'Capítulo uno', 'Una tarde de julio extraordinariamente calurosa, un joven salió del cuartucho que tenía alquilado y caminó despacio, como indeciso, hacia el puente.

Había logrado no encontrarse con la casera en la escalera. Le debía mucho dinero.

«¿De verdad soy capaz de eso?», pensó.', 20) on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('suc-ve-ceza', 'es', 1, 'Capítulo dos', 'La carta de su madre era larga y llena de amor. Su hermana Dunia se preparaba para casarse con un hombre al que no amaba, para salvar a la familia.

«Para amar, primero hay que sufrir», pensó. Esas palabras nunca salieron de su mente.', 20) on conflict do nothing;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published) values ('pride', 'Jane Austen', array['roman','klasik']::text[], '#2F4F6F', '#EAF1F7', null, '{"tr":"Elizabeth Bennet ile gururlu Bay Darcy arasındaki ön yargılarla dolu aşk hikayesi.","en":"The love story of Elizabeth Bennet and the proud Mr. Darcy, full of misjudgements.","uz":"Elizabet Bennet va magʻrur janob Darsi oʻrtasidagi xato taassurotlarga toʻla sevgi hikoyasi."}'::jsonb, true) on conflict (id) do nothing;
insert into public.editions (book_id, lang, title) values ('pride', 'tr', 'Gurur ve Ön Yargı') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pride', 'tr', 0, 'Birinci Bölüm', 'Herkesin kabul ettiği bir gerçektir ki, iyi bir servete sahip bekâr bir adamın mutlaka bir eşe ihtiyacı vardır.

Böyle bir adam bir mahalleye ilk geldiğinde, çevredeki aileler onu hemen kızlarından birinin hakkı sayar.', 20) on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pride', 'tr', 1, 'İkinci Bölüm', 'Bay Bennet, Bay Bingley’yi ilk ziyaret edenlerden biriydi. Karısına son ana kadar gitmeyeceğini söylese de aslında hep gitmeyi düşünüyordu.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('pride', 'en', 'Pride and Prejudice') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pride', 'en', 0, 'Chapter 1', 'It is a truth universally acknowledged, that a single man in possession of a good fortune, must be in want of a wife.

However little known the feelings or views of such a man may be on his first entering a neighbourhood, he is considered the rightful property of some one or other of their daughters.', 22) on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pride', 'en', 1, 'Chapter 2', 'Mr. Bennet was among the earliest of those who waited on Mr. Bingley. He had always intended to visit him, though to the last always assuring his wife that he should not go.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('pride', 'uz', 'Gʻurur va xurofot') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pride', 'uz', 0, 'Birinchi bob', 'Hamma tan olgan haqiqat shuki, katta boylikka ega boʻlgan boʻydoq erkak albatta xotinga muhtoj boʻladi.

Bunday odam biror mahallaga kelganida, atrofdagi oilalar uni darhol oʻz qizlaridan birining haqi deb hisoblaydilar.', 20) on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pride', 'uz', 1, 'Ikkinchi bob', 'Janob Bennet janob Bingliga birinchilardan boʻlib tashrif buyurdi. U xotiniga oxirigacha bormayman desa ham, aslida doim borishni niyat qilgan edi.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('pride', 'ar', 'كبرياء وتحامل') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pride', 'ar', 0, 'الفصل الأول', 'من الحقائق التي يعترف بها الجميع أنّ الرجل الأعزب الذي يملك ثروةً طيّبة لا بدّ أن يكون بحاجةٍ إلى زوجة.

وحين يصل مثل هذا الرجل إلى حيٍّ جديد، تعدّه العائلات المجاورة من حقّ إحدى بناتها.', 20) on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pride', 'ar', 1, 'الفصل الثاني', 'كان السيد بينيت من أوائل الذين زاروا السيد بينغلي. كان ينوي زيارته دائمًا، رغم أنّه ظلّ يؤكّد لزوجته حتى النهاية أنّه لن يذهب.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('pride', 'es', 'Orgullo y prejuicio') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pride', 'es', 0, 'Capítulo 1', 'Es una verdad universalmente reconocida que un hombre soltero, poseedor de una gran fortuna, necesita una esposa.

Cuando un hombre así llega a un vecindario, las familias de alrededor lo consideran propiedad legítima de alguna de sus hijas.', 20) on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pride', 'es', 1, 'Capítulo 2', 'El señor Bennet fue de los primeros en visitar al señor Bingley. Siempre había pensado ir, aunque hasta el último momento aseguró a su esposa que no lo haría.', 20) on conflict do nothing;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published) values ('otgan-kunlar', 'Abdulla Qodiriy', array['roman','klasik','tarih']::text[], '#3E5A3A', '#EEF5EB', null, '{"tr":"Özbek edebiyatının ilk romanı. Otabek ile Kumush’un eski Taşkent ve Margilan’da geçen aşk hikayesi.","en":"The first Uzbek novel: the love story of Otabek and Kumush in old Tashkent and Margilan.","uz":"Oʻzbek adabiyotining ilk romani. Otabek va Kumushning eski Toshkent va Margʻilondagi sevgi qissasi."}'::jsonb, true) on conflict (id) do nothing;
insert into public.editions (book_id, lang, title) values ('otgan-kunlar', 'tr', 'Geçmiş Günler') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otgan-kunlar', 'tr', 0, 'Birinci Bölüm', 'Akşam olmuş, şehrin üzerinde serin bir rüzgâr esmeye başlamıştı. Kervansaray avlusunda genç bir adam, uzun yolun yorgunluğuyla çayını yudumluyordu.

Gönlünde henüz kendisinin de anlamadığı bir hayal uyanmıştı.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('otgan-kunlar', 'en', 'Days Gone By') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otgan-kunlar', 'en', 0, 'Chapter One', 'Evening had fallen and a cool wind began to blow over the city. In the courtyard of the caravanserai, a young man sipped his tea, tired from the long road.

In his heart a dream had awakened that he did not yet understand himself.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('otgan-kunlar', 'uz', 'Oʻtgan kunlar') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otgan-kunlar', 'uz', 0, 'Birinchi bob', 'Kech kirib, shahar ustiga salqin shamol esa boshladi. Karvonsaroy hovlisida yosh bir yigit, uzoq yoʻldan charchagan holda, choy ichib oʻtirardi.

Koʻnglida esa hali oʻzi ham tushunmagan bir orzu uygʻongan edi.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('otgan-kunlar', 'ar', 'الأيام الماضية') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otgan-kunlar', 'ar', 0, 'الفصل الأول', 'حلّ المساء وبدأت ريحٌ باردة تهبّ فوق المدينة. وفي فناء الخان، كان شابٌّ يرتشف شايه متعبًا من الطريق الطويل.

وفي قلبه استيقظ حلمٌ لم يفهمه هو نفسه بعد.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('otgan-kunlar', 'es', 'Días pasados') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('otgan-kunlar', 'es', 0, 'Capítulo uno', 'Había caído la tarde y un viento fresco empezó a soplar sobre la ciudad. En el patio del caravasar, un joven bebía su té, cansado del largo camino.

En su corazón había despertado un sueño que ni él mismo entendía todavía.', 20) on conflict do nothing;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published) values ('don-quijote', 'Miguel de Cervantes', array['roman','klasik']::text[], '#8A6A2A', '#FBF2DE', null, '{"tr":"Şövalye romanlarını okuya okuya kendini şövalye sanan Don Kişot’un komik ve hüzünlü maceraları.","en":"The funny and sad adventures of Don Quixote, who read so many tales of chivalry that he became a knight himself.","uz":"Ritsarlar haqidagi kitoblarni oʻqib, oʻzini ritsar deb oʻylagan Don Kixotning kulgili va gʻamgin sarguzashtlari."}'::jsonb, true) on conflict (id) do nothing;
insert into public.editions (book_id, lang, title) values ('don-quijote', 'tr', 'Don Kişot') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('don-quijote', 'tr', 0, 'Birinci Bölüm', 'La Mancha’nın, adını hatırlamak istemediğim bir köyünde, mızrağı askıda, kalkanı eski, atı sıska ve tazısı hızlı bir soylu yaşardı.

Kitaplara öyle daldı ki az uyuyup çok okumaktan aklını yitirdi.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('don-quijote', 'en', 'Don Quixote') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('don-quijote', 'en', 0, 'Chapter I', 'In a village of La Mancha, the name of which I have no desire to recall, there lived a gentleman with a lance in the rack, an old shield, a lean horse and a fast greyhound.

He read so much and slept so little that his brain dried up and he lost his wits.', 22) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('don-quijote', 'uz', 'Don Kixot') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('don-quijote', 'uz', 0, 'Birinchi bob', 'La-Manchaning nomini eslashni istamagan bir qishlogʻida nayzasi ilgʻichda, qalqoni eski, oti oriq va itining oyogʻi chaqqon bir zodagon yashardi.

U kitoblarga shunchalik berilib ketdiki, kam uxlab koʻp oʻqiganidan aqldan ozdi.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('don-quijote', 'ar', 'دون كيخوتي') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('don-quijote', 'ar', 0, 'الفصل الأول', 'في قريةٍ من قرى لامانشا، لا أريد أن أتذكّر اسمها، عاش نبيلٌ له رمحٌ معلّق، وترسٌ قديم، وفرسٌ هزيل، وكلبُ صيدٍ سريع.

وانغمس في الكتب حتى قلّ نومه وكثرت قراءته، فجفّ دماغه وفقد عقله.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('don-quijote', 'es', 'Don Quijote de la Mancha') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('don-quijote', 'es', 0, 'Capítulo I', 'En un lugar de la Mancha, de cuyo nombre no quiero acordarme, no ha mucho tiempo que vivía un hidalgo de los de lanza en astillero, adarga antigua, rocín flaco y galgo corredor.

Del poco dormir y del mucho leer se le secó el celebro, de manera que vino a perder el juicio.', 21) on conflict do nothing;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published) values ('sherlock', 'Arthur Conan Doyle', array['polisiye','klasik']::text[], '#2A3A4A', '#E6EEF6', null, '{"tr":"Sherlock Holmes’u yenmeyi başaran tek kadın: Irene Adler.","en":"The one woman who ever outwitted Sherlock Holmes: Irene Adler.","uz":"Sherlok Xolmsni yenga olgan yagona ayol: Ayrin Adler."}'::jsonb, true) on conflict (id) do nothing;
insert into public.editions (book_id, lang, title) values ('sherlock', 'tr', 'Bohemya’da Skandal') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('sherlock', 'tr', 0, 'Birinci Bölüm', 'Sherlock Holmes için o her zaman "o kadın"dı. Onu başka bir adla andığını pek az duydum.

Holmes’un gözünde o, bütün kadınları gölgede bırakıyordu.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('sherlock', 'en', 'A Scandal in Bohemia') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('sherlock', 'en', 0, 'Part I', 'To Sherlock Holmes she is always "the woman." I have seldom heard him mention her under any other name.

In his eyes she eclipses and predominates the whole of her sex.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('sherlock', 'uz', 'Bogemiyadagi janjal') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('sherlock', 'uz', 0, 'Birinchi qism', 'Sherlok Xolms uchun u doim "oʻsha ayol" edi. Uni boshqa nom bilan tilga olganini kam eshitganman.

Xolmsning nazarida u barcha ayollardan ustun edi.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('sherlock', 'ar', 'فضيحة في بوهيميا') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('sherlock', 'ar', 0, 'الجزء الأول', 'بالنسبة لشرلوك هولمز، كانت دائمًا «تلك المرأة». نادرًا ما سمعته يذكرها باسمٍ آخر.

ففي عينيه، كانت تفوق جميع النساء.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('sherlock', 'es', 'Escándalo en Bohemia') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('sherlock', 'es', 0, 'Parte I', 'Para Sherlock Holmes ella es siempre «la mujer». Rara vez le he oído mencionarla por otro nombre.

A sus ojos, ella eclipsa y domina a todas las demás.', 20) on conflict do nothing;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published) values ('zaman-makinesi', 'H. G. Wells', array['bilimkurgu','klasik']::text[], '#1F4A5A', '#DFF4F8', null, '{"tr":"Bir mucit, zamanda 800 bin yıl ileri gider ve insanlığın geleceğiyle yüzleşir.","en":"An inventor travels 800,000 years into the future and faces the fate of humanity.","uz":"Ixtirochi vaqt boʻylab 800 ming yil oldinga sayohat qiladi va insoniyat kelajagiga duch keladi."}'::jsonb, true) on conflict (id) do nothing;
insert into public.editions (book_id, lang, title) values ('zaman-makinesi', 'tr', 'Zaman Makinesi') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('zaman-makinesi', 'tr', 0, 'Birinci Bölüm', 'Zaman Gezgini bize anlaşılması güç bir konuyu anlatıyordu. Gri gözleri parlıyordu ve yüzü heyecandan kızarmıştı.

"Zaman," dedi, "aslında dördüncü bir boyuttan başka bir şey değildir."', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('zaman-makinesi', 'en', 'The Time Machine') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('zaman-makinesi', 'en', 0, 'Chapter I', 'The Time Traveller was expounding a recondite matter to us. His grey eyes shone and twinkled, and his usually pale face was flushed and animated.

"Time," he said, "is really only a fourth dimension."', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('zaman-makinesi', 'uz', 'Vaqt mashinasi') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('zaman-makinesi', 'uz', 0, 'Birinchi bob', 'Vaqt sayyohi bizga tushunish qiyin boʻlgan bir masalani tushuntirardi. Kulrang koʻzlari chaqnar, yuzi hayajondan qizargan edi.

"Vaqt," dedi u, "aslida toʻrtinchi oʻlchovdan boshqa narsa emas."', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('zaman-makinesi', 'ar', 'آلة الزمن') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('zaman-makinesi', 'ar', 0, 'الفصل الأول', 'كان مسافر الزمن يشرح لنا أمرًا غامضًا. كانت عيناه الرماديتان تلمعان، ووجهه متورّدًا من الحماس.

«الزمن»، قال، «ليس في الحقيقة إلا بُعدًا رابعًا.»', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('zaman-makinesi', 'es', 'La máquina del tiempo') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('zaman-makinesi', 'es', 0, 'Capítulo I', 'El Viajero del Tiempo nos explicaba un asunto difícil de entender. Sus ojos grises brillaban y su rostro estaba encendido.

«El tiempo», dijo, «no es más que una cuarta dimensión.»', 20) on conflict do nothing;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published) values ('alice', 'Lewis Carroll', array['fantastik','klasik']::text[], '#5A2E6E', '#F5E8FB', null, '{"tr":"Bir tavşanın peşinden deliğe düşen Alice, mantığın tersine işlediği bir dünyaya girer.","en":"Alice follows a rabbit down a hole into a world where logic runs backwards.","uz":"Quyon ortidan inga tushib ketgan Alisa mantiq teskari ishlaydigan dunyoga kiradi."}'::jsonb, true) on conflict (id) do nothing;
insert into public.editions (book_id, lang, title) values ('alice', 'tr', 'Alice Harikalar Diyarında') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('alice', 'tr', 0, 'Tavşan Deliğinden Aşağı', 'Alice, ablasının yanında oturmaktan çok sıkılmıştı. Birden pembe gözlü beyaz bir tavşan yanından koşarak geçti.

"Eyvah! Eyvah! Geç kalacağım!" diyordu tavşan, cebinden bir saat çıkararak.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('alice', 'en', 'Alice''s Adventures in Wonderland') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('alice', 'en', 0, 'Down the Rabbit-Hole', 'Alice was beginning to get very tired of sitting by her sister on the bank. Suddenly a White Rabbit with pink eyes ran close by her.

"Oh dear! Oh dear! I shall be late!" said the Rabbit, taking a watch out of its pocket.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('alice', 'uz', 'Alisa moʻjizalar mamlakatida') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('alice', 'uz', 0, 'Quyon iniga', 'Alisa opasining yonida oʻtirishdan juda zerikib qolgan edi. Birdan pushti koʻzli oq quyon uning yonidan yugurib oʻtdi.

"Voy! Voy! Kech qolaman!" derdi quyon choʻntagidan soat chiqarib.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('alice', 'ar', 'أليس في بلاد العجائب') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('alice', 'ar', 0, 'في جحر الأرنب', 'كانت أليس قد بدأت تملّ كثيرًا من الجلوس بجانب أختها. وفجأة مرّ بقربها أرنبٌ أبيض ذو عينين ورديتين.

«يا إلهي! يا إلهي! سأتأخّر!» قال الأرنب وهو يُخرج ساعةً من جيبه.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('alice', 'es', 'Alicia en el país de las maravillas') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('alice', 'es', 0, 'En la madriguera del conejo', 'Alicia empezaba a cansarse de estar sentada junto a su hermana. De pronto, un Conejo Blanco de ojos rosados pasó corriendo a su lado.

«¡Ay, ay! ¡Voy a llegar tarde!», decía el Conejo, sacando un reloj del bolsillo.', 20) on conflict do nothing;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published) values ('savas-sanati', 'Sun Tzu', array['tarih','is','felsefe']::text[], '#7A2E1E', '#FCE9DE', null, '{"tr":"2500 yıllık strateji kitabı. Bugün iş dünyasında hâlâ okunuyor.","en":"A 2,500-year-old book of strategy, still read in business today.","uz":"2500 yillik strategiya kitobi. Bugun ham biznes olamida oʻqiladi."}'::jsonb, true) on conflict (id) do nothing;
insert into public.editions (book_id, lang, title) values ('savas-sanati', 'tr', 'Savaş Sanatı') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('savas-sanati', 'tr', 0, 'Planlama', 'Düşmanını ve kendini tanırsan, yüz savaşta bile tehlikeye düşmezsin.

En büyük zafer, hiç savaşmadan kazanılandır.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('savas-sanati', 'en', 'The Art of War') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('savas-sanati', 'en', 0, 'Laying Plans', 'If you know the enemy and know yourself, you need not fear the result of a hundred battles.

The supreme art of war is to subdue the enemy without fighting.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('savas-sanati', 'uz', 'Urush sanʼati') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('savas-sanati', 'uz', 0, 'Rejalashtirish', 'Agar dushmaningni va oʻzingni bilsang, yuz jangda ham xavf ostida qolmaysan.

Eng katta gʻalaba — umuman jang qilmasdan qozonilgan gʻalabadir.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('savas-sanati', 'ar', 'فن الحرب') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('savas-sanati', 'ar', 0, 'وضع الخطط', 'إذا عرفت عدوّك وعرفت نفسك، فلن تخشى نتيجة مئة معركة.

وأعظم النصر هو أن تُخضع عدوّك دون قتال.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('savas-sanati', 'es', 'El arte de la guerra') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('savas-sanati', 'es', 0, 'La planificación', 'Si conoces al enemigo y te conoces a ti mismo, no temerás el resultado de cien batallas.

El arte supremo de la guerra es someter al enemigo sin luchar.', 20) on conflict do nothing;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published) values ('mesnevi', 'Mevlânâ Celâleddîn-i Rûmî', array['siir','felsefe','klasik']::text[], '#3A4A6E', '#E8EEFB', null, '{"tr":"Mevlânâ’nın sevgi, özlem ve insan üzerine yazdığı büyük eser.","en":"Rumi''s great work on love, longing and the human soul.","uz":"Mavlono Rumiyning sevgi, sogʻinch va inson haqidagi buyuk asari."}'::jsonb, true) on conflict (id) do nothing;
insert into public.editions (book_id, lang, title) values ('mesnevi', 'tr', 'Mesnevi') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('mesnevi', 'tr', 0, 'Neyin Şikâyeti', 'Dinle bu ney nasıl şikâyet ediyor, ayrılıkları nasıl anlatıyor.

Beni sazlıktan kestiklerinden beri, feryadımdan erkek de kadın da inledi.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('mesnevi', 'en', 'The Masnavi') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('mesnevi', 'en', 0, 'The Song of the Reed', 'Listen to the reed, how it tells a tale, complaining of separations.

Ever since I was cut from the reed bed, my lament has made men and women weep.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('mesnevi', 'uz', 'Masnaviy') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('mesnevi', 'uz', 0, 'Nay shikoyati', 'Tingla, bu nay qanday shikoyat qilmoqda, ayriliqlarni qanday hikoya qilmoqda.

Meni qamishzordan kesib olganlaridan beri, nolamdan erkagu ayol yigʻladi.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('mesnevi', 'ar', 'المثنوي') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('mesnevi', 'ar', 0, 'شكوى الناي', 'استمع إلى الناي كيف يشكو، وكيف يحكي عن الفراق.

منذ أن قطعوني من منبت القصب، بكى من نوحي الرجال والنساء.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('mesnevi', 'es', 'El Masnavi') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('mesnevi', 'es', 0, 'La canción de la flauta', 'Escucha a la flauta de caña, cómo se queja y cuenta las separaciones.

Desde que me cortaron del cañaveral, mi lamento ha hecho llorar a hombres y mujeres.', 20) on conflict do nothing;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published) values ('kelile', 'İbnü’l-Mukaffa', array['klasik','felsefe']::text[], '#2E5A5A', '#E3F3F1', null, '{"tr":"Hayvanların ağzından anlatılan, bilgelik dolu binlerce yıllık masallar.","en":"Ancient fables of wisdom, told through the mouths of animals.","uz":"Hayvonlar tilidan aytilgan, donolikka toʻla ming yillik ertaklar."}'::jsonb, true) on conflict (id) do nothing;
insert into public.editions (book_id, lang, title) values ('kelile', 'tr', 'Kelile ve Dimne') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kelile', 'tr', 0, 'Aslan ile Öküz', 'Anlatılır ki bir tüccarın arabasını iki öküz çekermiş. Çamurlu bir yerde öküzlerden biri düşmüş ve kalkamamış.

Tüccar onu bırakıp gitmiş. Öküz zamanla güçlenmiş ve öyle yüksek böğürmüş ki ormanın kralı aslan bile duymuş.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('kelile', 'en', 'Kalila and Dimna') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kelile', 'en', 0, 'The Lion and the Bull', 'It is told that a merchant''s cart was pulled by two bulls. In a muddy place one of them fell and could not rise.

The merchant left it behind. In time the bull grew strong, and bellowed so loudly that even the lion, king of the forest, heard it.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('kelile', 'uz', 'Kalila va Dimna') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kelile', 'uz', 0, 'Sher va hoʻkiz', 'Aytishlaricha, bir savdogarning aravasini ikki hoʻkiz tortar ekan. Loy joyda hoʻkizlardan biri yiqilib, tura olmabdi.

Savdogar uni tashlab ketibdi. Hoʻkiz vaqt oʻtib kuchga kiribdi va shunday baland boʻkiribdiki, oʻrmon shohi sher ham eshitibdi.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('kelile', 'ar', 'كليلة ودمنة') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kelile', 'ar', 0, 'باب الأسد والثور', 'يُحكى أنّ تاجرًا كان له ثوران يجرّان عربته. فلمّا مرّ بأرضٍ كثيرة الوحل، سقط أحدهما ولم يستطع القيام.

فتركه التاجر ومضى. وقوي الثور مع الأيام، وصار يخور بصوتٍ عالٍ سمعه الأسد ملك الغابة.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('kelile', 'es', 'Calila e Dimna') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kelile', 'es', 0, 'El león y el toro', 'Se cuenta que dos toros tiraban del carro de un mercader. En un lugar lleno de barro, uno cayó y no pudo levantarse.

El mercader lo abandonó. Con el tiempo el toro se hizo fuerte y mugía tan alto que hasta el león, rey del bosque, lo oyó.', 20) on conflict do nothing;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published) values ('zenginlik', 'Wallace D. Wattles', array['is','kisisel']::text[], '#7A5A1E', '#FFF3D6', null, '{"tr":"1910’da yazılmış, bugün hâlâ okunan kısa ve net bir başarı ve para kitabı.","en":"A short, clear book on success and money, written in 1910 and still read today.","uz":"1910-yilda yozilgan, bugun ham oʻqiladigan muvaffaqiyat va pul haqidagi qisqa kitob."}'::jsonb, true) on conflict (id) do nothing;
insert into public.editions (book_id, lang, title) values ('zenginlik', 'tr', 'Zenginliğin Bilimi') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('zenginlik', 'tr', 0, 'Zengin Olma Hakkı', 'Yoksulluk için ne söylenirse söylensin, gerçek şudur: Zengin olmadan gerçekten tam ve başarılı bir hayat yaşamak mümkün değildir.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('zenginlik', 'en', 'The Science of Getting Rich') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('zenginlik', 'en', 0, 'The Right To Be Rich', 'Whatever may be said in praise of poverty, the fact remains that it is not possible to live a really complete or successful life unless one is rich.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('zenginlik', 'uz', 'Boylik ilmi') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('zenginlik', 'uz', 0, 'Boy boʻlish huquqi', 'Kambagʻallik haqida nima deyilmasin, haqiqat shuki: boy boʻlmasdan chinakam toʻliq va muvaffaqiyatli hayot kechirish mumkin emas.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('zenginlik', 'ar', 'علم الثراء') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('zenginlik', 'ar', 0, 'الحق في الثراء', 'مهما قيل في مدح الفقر، تبقى الحقيقة أنّه لا يمكن أن يعيش المرء حياةً كاملةً وناجحةً حقًّا ما لم يكن غنيًّا.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('zenginlik', 'es', 'La ciencia de hacerse rico') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('zenginlik', 'es', 0, 'El derecho a ser rico', 'Diga lo que se diga en alabanza de la pobreza, lo cierto es que no es posible vivir una vida realmente completa o exitosa sin ser rico.', 20) on conflict do nothing;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published) values ('dusunceler', 'Marcus Aurelius', array['kisisel','felsefe']::text[], '#4A3A6A', '#EDE6FA', null, '{"tr":"Bir Roma imparatorunun kendine yazdığı notlar. Sakin kalmak ve iyi yaşamak üzerine.","en":"Notes a Roman emperor wrote to himself, on staying calm and living well.","uz":"Rim imperatorining oʻziga yozgan qaydlari. Xotirjam qolish va yaxshi yashash haqida."}'::jsonb, true) on conflict (id) do nothing;
insert into public.editions (book_id, lang, title) values ('dusunceler', 'tr', 'Kendime Düşünceler') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dusunceler', 'tr', 0, 'İkinci Kitap', 'Sabah uyandığında kendine şunu söyle: Bugün nankör, kibirli ve kıskanç insanlarla karşılaşacağım.

Ama kimse beni kötülüğe sürükleyemez; çünkü biz birlikte çalışmak için doğduk.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('dusunceler', 'en', 'Meditations') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dusunceler', 'en', 0, 'Book Two', 'Begin the morning by saying to yourself: I shall meet with the ungrateful, the arrogant and the envious.

But none of them can drag me into evil, for we are made for cooperation.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('dusunceler', 'uz', 'Oʻzimga fikrlar') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dusunceler', 'uz', 0, 'Ikkinchi kitob', 'Ertalab uygʻonganingda oʻzingga shunday de: Bugun noshukur, kibrli va hasadgoʻy odamlarga duch kelaman.

Lekin hech kim meni yomonlikka sudray olmaydi, chunki biz birga ishlash uchun tugʻilganmiz.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('dusunceler', 'ar', 'التأملات') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dusunceler', 'ar', 0, 'الكتاب الثاني', 'ابدأ صباحك بأن تقول لنفسك: سألتقي اليوم بالجاحد والمتكبّر والحسود.

لكن لا أحد منهم يستطيع أن يجرّني إلى الشر، لأنّنا خُلقنا لنتعاون.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('dusunceler', 'es', 'Meditaciones') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('dusunceler', 'es', 0, 'Libro segundo', 'Al amanecer, dite a ti mismo: hoy me encontraré con el ingrato, el arrogante y el envidioso.

Pero ninguno puede arrastrarme al mal, porque hemos nacido para colaborar.', 20) on conflict do nothing;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published) values ('pofuduk', 'Baykuş Bilge', array['cocuk']::text[], '#FF8A5B', '#FFFFFF', '3-5', '{"tr":"Pofuduk ayı uyumadan önce bütün yıldızlara iyi geceler demek ister.","en":"Fluffy the bear wants to say good night to every star before he sleeps.","uz":"Paxmoq ayiq uxlashdan oldin hamma yulduzlarga xayrli tun demoqchi."}'::jsonb, true) on conflict (id) do nothing;
insert into public.editions (book_id, lang, title) values ('pofuduk', 'tr', 'Uykucu Ayı Pofuduk') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pofuduk', 'tr', 0, 'İyi Geceler Yıldızlar', 'Pofuduk ayı çok uykuluydu. Ama önce yıldızlara iyi geceler demek istedi. Mağarasından çıktı ve gökyüzüne baktı. Bir, iki, üç yıldız göz kırptı. İyi geceler dedi Pofuduk ve kocaman esnedi.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('pofuduk', 'en', 'Sleepy Bear Fluffy') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pofuduk', 'en', 0, 'Good Night Stars', 'Fluffy the bear was very sleepy. But first he wanted to say good night to the stars. He walked out of his cave and looked at the sky. One, two, three stars winked at him. Good night, said Fluffy, and gave a big yawn.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('pofuduk', 'uz', 'Uyquchi ayiq Paxmoq') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pofuduk', 'uz', 0, 'Xayrli tun, yulduzlar', 'Paxmoq ayiqning uyqusi juda kelgan edi. Lekin avval yulduzlarga xayrli tun demoqchi boʻldi. U gʻoridan chiqib, osmonga qaradi. Bir, ikki, uch yulduz unga koʻz qisdi. Xayrli tun, dedi Paxmoq va katta esnadi.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('pofuduk', 'ar', 'الدبّ النعسان بوفي') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pofuduk', 'ar', 0, 'تصبحين على خير يا نجوم', 'كان الدبّ بوفي نعسانًا جدًّا. لكنّه أراد أولًا أن يقول للنجوم تصبحين على خير. خرج من كهفه ونظر إلى السماء. نجمة، نجمتان، ثلاث نجمات غمزت له. تصبحين على خير، قال بوفي وتثاءب تثاؤبًا كبيرًا.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('pofuduk', 'es', 'El oso dormilón Peluchín') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pofuduk', 'es', 0, 'Buenas noches, estrellas', 'El oso Peluchín tenía mucho sueño. Pero antes quería dar las buenas noches a las estrellas. Salió de su cueva y miró al cielo. Una, dos, tres estrellas le guiñaron un ojo. Buenas noches, dijo Peluchín, y bostezó muy fuerte.', 20) on conflict do nothing;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published) values ('kaplumbaga', 'Baykuş Bilge', array['cocuk']::text[], '#8B5CF6', '#FFFFFF', '6-8', '{"tr":"Yavaş ama kararlı Tosbi, Ay’a gitmeye karar verir.","en":"Slow but determined Tosbi decides to go to the Moon.","uz":"Sekin, lekin qatʼiyatli Tosbi Oyga borishga qaror qiladi."}'::jsonb, true) on conflict (id) do nothing;
insert into public.editions (book_id, lang, title) values ('kaplumbaga', 'tr', 'Ay''a Giden Kaplumbağa') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kaplumbaga', 'tr', 0, 'Tosbi Karar Veriyor', 'Tosbi küçük bir kaplumbağaydı. Her gece göldeki Ay’a bakardı. Bir gün dedi ki: Ben Ay’a gideceğim! Arkadaşları güldü. Ama Tosbi adım adım yola çıktı. Çünkü yavaş gitmek, hiç gitmemekten iyiydi.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('kaplumbaga', 'en', 'The Turtle Who Went to the Moon') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kaplumbaga', 'en', 0, 'Tosbi Decides', 'Tosbi was a little turtle. Every night he looked at the Moon on the lake. One day he said: I will go to the Moon! His friends laughed. But Tosbi set off, step by step. Because going slowly is better than not going at all.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('kaplumbaga', 'uz', 'Oyga borgan toshbaqa') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kaplumbaga', 'uz', 0, 'Tosbi qaror qiladi', 'Tosbi kichkina toshbaqa edi. Har kecha koʻldagi Oyga qarardi. Bir kuni dedi: Men Oyga boraman! Doʻstlari kulishdi. Lekin Tosbi qadamma-qadam yoʻlga chiqdi. Chunki sekin borish umuman bormaslikdan yaxshiroq edi.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('kaplumbaga', 'ar', 'السلحفاة التي ذهبت إلى القمر') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kaplumbaga', 'ar', 0, 'توسبي تقرّر', 'كانت توسبي سلحفاةً صغيرة. كلّ ليلة كانت تنظر إلى القمر في البحيرة. وذات يوم قالت: سأذهب إلى القمر! ضحك أصدقاؤها. لكنّ توسبي انطلقت خطوةً خطوة. لأنّ السير ببطء خيرٌ من عدم السير أبدًا.', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('kaplumbaga', 'es', 'La tortuga que fue a la Luna') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kaplumbaga', 'es', 0, 'Tosbi decide', 'Tosbi era una tortuguita. Cada noche miraba la Luna en el lago. Un día dijo: ¡Iré a la Luna! Sus amigos se rieron. Pero Tosbi se puso en camino, paso a paso. Porque ir despacio es mejor que no ir nunca.', 20) on conflict do nothing;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published) values ('bulutlar', 'Baykuş Bilge', array['cocuk']::text[], '#22A85A', '#FFFFFF', '3-5', '{"tr":"Gökyüzündeki bulutlar bir sabah rengârenk uyanır.","en":"One morning the clouds in the sky wake up in every colour.","uz":"Bir kuni ertalab osmondagi bulutlar rang-barang uygʻonadi."}'::jsonb, true) on conflict (id) do nothing;
insert into public.editions (book_id, lang, title) values ('bulutlar', 'tr', 'Renkli Bulutlar') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('bulutlar', 'tr', 0, 'Kırmızı Bulut', 'Bir sabah bulutlar uyandığında hepsi farklı renkteydi. Biri kırmızı, biri sarı, biri mavi. Kırmızı bulut güneşe sordu: Ben neden kırmızıyım? Güneş gülümsedi: Çünkü bugün çok mutlusun!', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('bulutlar', 'en', 'Colourful Clouds') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('bulutlar', 'en', 0, 'The Red Cloud', 'One morning, when the clouds woke up, each was a different colour. One red, one yellow, one blue. The red cloud asked the sun: Why am I red? The sun smiled: Because today you are very happy!', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('bulutlar', 'uz', 'Rangli bulutlar') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('bulutlar', 'uz', 0, 'Qizil bulut', 'Bir kuni ertalab bulutlar uygʻonganida, har biri boshqa rangda edi. Biri qizil, biri sariq, biri koʻk. Qizil bulut quyoshdan soʻradi: Men nega qizilman? Quyosh jilmaydi: Chunki bugun sen juda xursandsan!', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('bulutlar', 'ar', 'الغيوم الملوّنة') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('bulutlar', 'ar', 0, 'الغيمة الحمراء', 'في صباحٍ ما، حين استيقظت الغيوم، كانت كلّ واحدةٍ بلونٍ مختلف. واحدة حمراء، وواحدة صفراء، وواحدة زرقاء. سألت الغيمة الحمراء الشمس: لماذا أنا حمراء؟ ابتسمت الشمس: لأنّكِ سعيدةٌ جدًّا اليوم!', 20) on conflict do nothing;
insert into public.editions (book_id, lang, title) values ('bulutlar', 'es', 'Nubes de colores') on conflict do nothing;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('bulutlar', 'es', 0, 'La nube roja', 'Una mañana, cuando las nubes despertaron, cada una era de un color distinto. Una roja, una amarilla, una azul. La nube roja le preguntó al sol: ¿Por qué soy roja? El sol sonrió: ¡Porque hoy estás muy feliz!', 20) on conflict do nothing;
commit;
