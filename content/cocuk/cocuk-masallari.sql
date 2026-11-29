-- Fısıltı özgün çocuk masalları (8 masal, 5 dil). Tekrar çalıştırılabilir.
begin;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('pitircik', 'Baykuş Bilge', array['cocuk']::text[], '#7FD4F0', '#FFFFFF', '3-5', $kitap${"tr": "Minik bulut Pıtırcık gökkuşağı yapmak ister ama nasıl yapılacağını bilmez.", "en": "Little cloud Pitter wants to make a rainbow, but does not know how.", "uz": "Kichkina bulut Shitir kamalak yasamoqchi, lekin qanday qilishni bilmaydi."}$kitap$::jsonb, true, 10) on conflict (id) do update set categories = excluded.categories, color = excluded.color, ink = excluded.ink, kids_age_group = excluded.kids_age_group, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('pitircik', 'tr', $kitap$Minik Bulut Pıtırcık$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pitircik', 'tr', 0, $kitap$Minik Bulut Pıtırcık$kitap$, $kitap$Gökyüzünde minicik bir bulut yaşardı. Adı Pıtırcık'tı. Pıtırcık bir gün aşağıda bir çocuğun gökkuşağını gösterdiğini gördü. "Ben de yapmak istiyorum!" dedi.

Rüzgâra sordu. Rüzgâr "Ben sadece esebilirim" dedi ve vuuu diye geçip gitti. Kuşlara sordu. Kuşlar "Biz sadece şarkı söyleriz" dediler ve cik cik diye uçtular.

Sonra Güneş gülümsedi. "Pıtırcık, sen biraz yağmur ol, ben de ışığımı göndereyim. Birlikte deneyelim mi?"

Pıtırcık pıtır pıtır yağmaya başladı. Güneş de ışığını gönderdi. Ve birden gökyüzünde kırmızı, turuncu, sarı, yeşil, mavi ve mor bir yay belirdi.

Aşağıdaki çocuk el çırptı. Pıtırcık mutluluktan pembeleşti. "Demek bazı güzel şeyler birlikte yapılıyor" dedi.$kitap$, 48) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('pitircik', 'en', $kitap$Little Cloud Pitter$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pitircik', 'en', 0, $kitap$Little Cloud Pitter$kitap$, $kitap$High in the sky there lived a tiny cloud. Her name was Pitter. One day Pitter saw a child below pointing at a rainbow. "I want to make one too!" she said.

She asked the Wind. "I can only blow," said the Wind, and whoosh, away it went. She asked the birds. "We can only sing," they said, and tweet tweet, off they flew.

Then the Sun smiled. "Pitter, you make a little rain and I will send my light. Shall we try together?"

Pitter began to rain, pitter patter. The Sun sent its light. And suddenly a bow of red, orange, yellow, green, blue and purple appeared in the sky.

The child below clapped. Pitter turned pink with joy. "So some beautiful things are made together," she said.$kitap$, 64) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('pitircik', 'uz', $kitap$Kichkina bulut Shitir$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pitircik', 'uz', 0, $kitap$Kichkina bulut Shitir$kitap$, $kitap$Osmonda kichkinagina bir bulut yashardi. Uning ismi Shitir edi. Bir kuni Shitir pastda bir bolaning kamalakni koʻrsatayotganini koʻrdi. "Men ham yasamoqchiman!" dedi.

U shamoldan soʻradi. Shamol "Men faqat esa olaman" dedi va gʻuv etib oʻtib ketdi. Qushlardan soʻradi. Qushlar "Biz faqat sayraymiz" deyishdi va chiq-chiq qilib uchib ketishdi.

Shunda Quyosh jilmaydi. "Shitir, sen ozgina yomgʻir boʻl, men esa nurimni yuboraman. Birga urinib koʻramizmi?"

Shitir shitir-shitir yogʻa boshladi. Quyosh ham nurini yubordi. Toʻsatdan osmonda qizil, toʻq sariq, sariq, yashil, koʻk va binafsha rangli bir yoy paydo boʻldi.

Pastdagi bola qarsak chaldi. Shitir xursandligidan pushti rangga kirdi. "Demak, baʼzi goʻzal narsalar birga qilinar ekan" dedi.$kitap$, 52) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('pitircik', 'ar', $kitap$الغيمة الصغيرة بِتّو$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pitircik', 'ar', 0, $kitap$الغيمة الصغيرة بِتّو$kitap$, $kitap$في السماء العالية كانت تعيش غيمة صغيرة جدًّا اسمها بِتّو. وفي يوم من الأيام رأت بِتّو طفلًا في الأسفل يشير إلى قوس قزح. فقالت: "أريد أن أصنع واحدًا أنا أيضًا!"

سألت الريح، فقالت الريح: "أنا أستطيع أن أهبّ فقط"، ومضت مسرعة. سألت العصافير، فقالت: "نحن نغني فقط"، وطارت وهي تزقزق.

ثم ابتسمت الشمس وقالت: "يا بِتّو، أمطري قليلًا وأنا أرسل ضوئي. هل نجرّب معًا؟"

بدأت بِتّو تمطر رذاذًا رذاذًا، وأرسلت الشمس ضوءها. وفجأة ظهر في السماء قوس أحمر وبرتقالي وأصفر وأخضر وأزرق وبنفسجي.

صفّق الطفل في الأسفل، واحمرّت بِتّو من الفرح وقالت: "إذن بعض الأشياء الجميلة نصنعها معًا".$kitap$, 49) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('pitircik', 'es', $kitap$La nubecita Gotita$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pitircik', 'es', 0, $kitap$La nubecita Gotita$kitap$, $kitap$En lo alto del cielo vivía una nube muy pequeñita. Se llamaba Gotita. Un día Gotita vio a un niño que señalaba un arcoíris. "¡Yo también quiero hacer uno!", dijo.

Le preguntó al Viento. "Yo solo sé soplar", dijo el Viento, y fiuuu, se fue. Les preguntó a los pájaros. "Nosotros solo sabemos cantar", dijeron, y pío pío, se marcharon volando.

Entonces el Sol sonrió. "Gotita, haz un poco de lluvia y yo enviaré mi luz. ¿Probamos juntos?"

Gotita empezó a llover, plic plic. El Sol envió su luz. Y de pronto apareció en el cielo un arco rojo, naranja, amarillo, verde, azul y morado.

El niño aplaudió. Gotita se puso rosada de alegría. "Así que algunas cosas bonitas se hacen juntos", dijo.$kitap$, 62) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('findik-sincap', 'Baykuş Bilge', array['cocuk']::text[], '#C9875A', '#FFFFFF', '3-5', $kitap${"tr": "Kış gelince Fındık Sincap ormandaki arkadaşlarının aç kaldığını fark eder.", "en": "When winter comes, Hazel the squirrel notices her forest friends are hungry.", "uz": "Qish kelganda Yongʻoqcha oʻrmondagi doʻstlari och qolganini sezadi."}$kitap$::jsonb, true, 11) on conflict (id) do update set categories = excluded.categories, color = excluded.color, ink = excluded.ink, kids_age_group = excluded.kids_age_group, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('findik-sincap', 'tr', $kitap$Fındık Sincap Paylaşıyor$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('findik-sincap', 'tr', 0, $kitap$Fındık Sincap Paylaşıyor$kitap$, $kitap$Sonbaharda Fındık Sincap bütün gün çalıştı. Fındık topladı, ceviz topladı, palamut topladı. Ağaç kovuğu tıklım tıklım doldu.

Sonra kış geldi. Her yer bembeyaz oldu. Fındık sıcacık yuvasında otururken kapı tık tık çaldı.

Kapıda üşümüş bir tavşan vardı. "Yiyecek bir şey bulamadım" dedi. Fındık biraz düşündü. Sonra en güzel cevizini ona verdi.

Biraz sonra yine tık tık. Bu kez minik bir serçe. Sonra bir kirpi. Fındık her birine bir şey verdi.

Akşam olunca kovuğa baktı. Yiyecekler azalmıştı ama yuvası şimdi kahkahalarla doluydu. Hep birlikte sıcacık oturdular, kar yağışını izlediler.

"Paylaşınca azalmıyormuş" dedi Fındık. "Mutluluk çoğalıyormuş."$kitap$, 47) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('findik-sincap', 'en', $kitap$Hazel the Squirrel Shares$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('findik-sincap', 'en', 0, $kitap$Hazel the Squirrel Shares$kitap$, $kitap$All autumn long, Hazel the squirrel worked hard. She gathered hazelnuts, walnuts and acorns. Her tree hollow was full to the brim.

Then winter came. Everything turned white. As Hazel sat in her cosy nest, there was a knock at the door: tap tap.

At the door stood a shivering rabbit. "I could not find any food," he said. Hazel thought for a moment. Then she gave him her finest walnut.

A little later, tap tap again. This time a tiny sparrow. Then a hedgehog. Hazel gave each of them something.

In the evening she looked into her hollow. The food was less, but her nest was now full of laughter. They all sat together, warm and snug, watching the snow fall.

"Sharing does not make things smaller," said Hazel. "It makes happiness bigger."$kitap$, 67) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('findik-sincap', 'uz', $kitap$Olmaxon Yongʻoqcha boʻlishadi$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('findik-sincap', 'uz', 0, $kitap$Olmaxon Yongʻoqcha boʻlishadi$kitap$, $kitap$Butun kuz boʻyi Yongʻoqcha olmaxon tinmay ishladi. Findiq yigʻdi, yongʻoq yigʻdi, eman mevasi yigʻdi. Daraxt kovagi liq toʻldi.

Keyin qish keldi. Hamma yoq oppoq boʻldi. Yongʻoqcha issiq iniga oʻtirganida eshik taq-taq qildi.

Eshik oldida sovqotgan quyon turardi. "Yeyishga hech narsa topolmadim" dedi. Yongʻoqcha biroz oʻyladi. Keyin eng chiroyli yongʻogʻini unga berdi.

Biroz oʻtib yana taq-taq. Bu safar kichkina chumchuq. Keyin tipratikan. Yongʻoqcha har biriga nimadir berdi.

Kechqurun kovagiga qaradi. Ovqat kamaygan edi, lekin uyi endi kulgiga toʻla edi. Hammalari birga issiqqina oʻtirib, qor yogʻishini tomosha qilishdi.

"Boʻlishsang kamaymas ekan," dedi Yongʻoqcha. "Baxt koʻpayar ekan."$kitap$, 47) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('findik-sincap', 'ar', $kitap$السنجاب بندقة يشارك$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('findik-sincap', 'ar', 0, $kitap$السنجاب بندقة يشارك$kitap$, $kitap$طوال الخريف عملت السنجابة بندقة بجدّ. جمعت البندق والجوز والبلّوط حتى امتلأ جوف شجرتها.

ثم جاء الشتاء وصار كل شيء أبيض. وبينما كانت بندقة جالسة في عشّها الدافئ، طرق أحدهم الباب: طق طق.

كان عند الباب أرنب يرتجف من البرد. قال: "لم أجد شيئًا آكله". فكّرت بندقة قليلًا، ثم أعطته أجمل جوزة عندها.

وبعد قليل طق طق مرة أخرى. هذه المرة عصفور صغير، ثم قنفذ. وأعطت بندقة كل واحد منهم شيئًا.

في المساء نظرت إلى جوف شجرتها. لقد قلّ الطعام، لكن عشّها امتلأ بالضحك. جلسوا جميعًا في الدفء يتفرّجون على الثلج.

قالت بندقة: "المشاركة لا تُنقص الأشياء، بل تُكثّر السعادة".$kitap$, 50) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('findik-sincap', 'es', $kitap$La ardilla Avellana comparte$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('findik-sincap', 'es', 0, $kitap$La ardilla Avellana comparte$kitap$, $kitap$Durante todo el otoño, la ardilla Avellana trabajó muchísimo. Recogió avellanas, nueces y bellotas. Su agujero en el árbol quedó lleno hasta arriba.

Luego llegó el invierno y todo se volvió blanco. Mientras Avellana estaba en su nido calentito, alguien llamó a la puerta: toc toc.

Era un conejo tiritando de frío. "No he encontrado nada para comer", dijo. Avellana pensó un momento. Luego le dio su nuez más bonita.

Un poco después, toc toc otra vez. Esta vez un gorrión pequeñito. Después un erizo. Avellana le dio algo a cada uno.

Por la noche miró su agujero. Había menos comida, pero su nido estaba lleno de risas. Todos juntos, bien calentitos, miraron caer la nieve.

"Compartir no hace las cosas más pequeñas", dijo Avellana. "Hace más grande la alegría."$kitap$, 65) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('ay-dedenin-feneri', 'Baykuş Bilge', array['cocuk']::text[], '#5B4AA8', '#FFFFFF', '3-5', $kitap${"tr": "Yolunu kaybeden ateş böceği Işıl'a Ay Dede yardım eder.", "en": "The Moon helps Glimmer, a firefly who has lost her way home.", "uz": "Yoʻlini yoʻqotgan yaltiroq qoʻngʻiz Nurchaga Oy bobo yordam beradi."}$kitap$::jsonb, true, 12) on conflict (id) do update set categories = excluded.categories, color = excluded.color, ink = excluded.ink, kids_age_group = excluded.kids_age_group, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('ay-dedenin-feneri', 'tr', $kitap$Ay Dede'nin Feneri$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('ay-dedenin-feneri', 'tr', 0, $kitap$Ay Dede'nin Feneri$kitap$, $kitap$Işıl küçük bir ateş böceğiydi. Bir gece kelebekleri kovalarken çok uzaklara uçtu. Geri dönmek istediğinde yolu bulamadı.

Işığı da çok zayıftı. Ancak burnunun ucunu aydınlatıyordu. Işıl korktu ve bir yaprağın üstünde ağlamaya başladı.

Tam o sırada gökyüzünden yumuşacık bir ses geldi: "Neden ağlıyorsun küçüğüm?" Bu, Ay Dede'ydi.

"Evimi bulamıyorum" dedi Işıl. Ay Dede gülümsedi ve ışığını biraz daha parlattı. Gümüş bir yol gibi çayıra uzandı ışık.

Işıl o yolu takip etti. Derenin yanından geçti, büyük meşe ağacını gördü. İşte! Annesi ve kardeşleri oradaydı, minik ışıklarıyla onu bekliyorlardı.

Işıl gökyüzüne baktı. "Teşekkürler Ay Dede!" Ay Dede göz kırptı. O geceden sonra Işıl hiç korkmadı. Çünkü karanlıkta bile yolunu gösteren biri vardı.$kitap$, 55) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('ay-dedenin-feneri', 'en', $kitap$The Moon's Little Lantern$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('ay-dedenin-feneri', 'en', 0, $kitap$The Moon's Little Lantern$kitap$, $kitap$Glimmer was a little firefly. One night, chasing butterflies, she flew very far away. When she wanted to go back, she could not find the way.

Her light was very faint, too. It only lit up the tip of her nose. Glimmer was frightened and began to cry on a leaf.

Just then a soft voice came from the sky: "Why are you crying, little one?" It was the Moon.

"I can't find my home," said Glimmer. The Moon smiled and made her light a little brighter. The light stretched across the meadow like a silver path.

Glimmer followed the path. She passed the stream and saw the big oak tree. There! Her mother and her brothers and sisters were waiting for her with their tiny lights.

Glimmer looked up at the sky. "Thank you, Moon!" The Moon winked. After that night Glimmer was never afraid again, because even in the dark someone was there to show her the way.$kitap$, 80) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('ay-dedenin-feneri', 'uz', $kitap$Oy bobonining chirogʻi$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('ay-dedenin-feneri', 'uz', 0, $kitap$Oy bobonining chirogʻi$kitap$, $kitap$Nurcha kichkina yaltiroq qoʻngʻiz edi. Bir kecha kapalaklarni quvlab, juda uzoqqa uchib ketdi. Qaytmoqchi boʻlganida yoʻlni topolmadi.

Uning nuri ham juda xira edi. Faqat burnining uchini yoritardi. Nurcha qoʻrqib ketdi va bir barg ustida yigʻlay boshladi.

Shu payt osmondan mayin ovoz keldi: "Nega yigʻlayapsan, jajjim?" Bu Oy bobo edi.

"Uyimni topolmayapman," dedi Nurcha. Oy bobo jilmaydi va nurini biroz yorqinroq qildi. Nur kumush yoʻldek oʻtloq boʻylab choʻzildi.

Nurcha oʻsha yoʻldan bordi. Soy yonidan oʻtdi, katta eman daraxtini koʻrdi. Ana! Onasi va aka-ukalari u yerda, kichkina chiroqlari bilan uni kutib turishardi.

Nurcha osmonga qaradi. "Rahmat, Oy bobo!" Oy bobo koʻz qisdi. Oʻsha kechadan keyin Nurcha hech qachon qoʻrqmadi. Chunki qorongʻida ham unga yoʻl koʻrsatadigan kimdir bor edi.$kitap$, 58) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('ay-dedenin-feneri', 'ar', $kitap$فانوس القمر$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('ay-dedenin-feneri', 'ar', 0, $kitap$فانوس القمر$kitap$, $kitap$كانت لمعة يراعةً صغيرة. وفي إحدى الليالي طارت بعيدًا جدًّا وهي تلاحق الفراشات، وعندما أرادت أن تعود لم تجد الطريق.

وكان ضوؤها ضعيفًا جدًّا، لا يضيء إلا طرف أنفها. فخافت لمعة وبدأت تبكي فوق ورقة شجر.

وفي تلك اللحظة جاء صوت ناعم من السماء: "لماذا تبكين يا صغيرتي؟" لقد كان القمر.

قالت لمعة: "لا أجد بيتي". فابتسم القمر وجعل ضوءه أكثر لمعانًا، فامتدّ الضوء عبر المرج كطريق من فضة.

تبعت لمعة الطريق، فمرّت بجانب الجدول ورأت شجرة البلوط الكبيرة. وهناك كانت أمها وإخوتها ينتظرونها بأضوائهم الصغيرة.

نظرت لمعة إلى السماء وقالت: "شكرًا أيها القمر!" فغمز القمر. ومنذ تلك الليلة لم تخف لمعة أبدًا، لأن هناك من يدلّها على الطريق حتى في الظلام.$kitap$, 56) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('ay-dedenin-feneri', 'es', $kitap$El farolito de la Luna$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('ay-dedenin-feneri', 'es', 0, $kitap$El farolito de la Luna$kitap$, $kitap$Lucecita era una luciérnaga pequeña. Una noche, persiguiendo mariposas, voló muy, muy lejos. Cuando quiso volver, no encontró el camino.

Su luz era muy débil. Solo le iluminaba la punta de la nariz. Lucecita tuvo miedo y se puso a llorar sobre una hoja.

Justo entonces llegó una voz suave desde el cielo: "¿Por qué lloras, pequeña?" Era la Luna.

"No encuentro mi casa", dijo Lucecita. La Luna sonrió e hizo su luz un poco más brillante. La luz se extendió por el prado como un camino de plata.

Lucecita siguió el camino. Pasó junto al arroyo y vio el gran roble. ¡Allí estaban! Su mamá y sus hermanos la esperaban con sus lucecitas.

Lucecita miró al cielo. "¡Gracias, Luna!" La Luna le guiñó un ojo. Desde aquella noche Lucecita nunca volvió a tener miedo, porque incluso en la oscuridad había alguien que le mostraba el camino.$kitap$, 74) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('kayip-harf', 'Baykuş Bilge', array['cocuk']::text[], '#22A85A', '#FFFFFF', '6-8', $kitap${"tr": "Bir sabah A harfi alfabeden kaçar ve bütün kelimeler birbirine karışır.", "en": "One morning the letter A runs away from the alphabet, and every word gets muddled.", "uz": "Bir kuni ertalab A harfi alifbodan qochib ketadi va barcha soʻzlar aralashib ketadi."}$kitap$::jsonb, true, 13) on conflict (id) do update set categories = excluded.categories, color = excluded.color, ink = excluded.ink, kids_age_group = excluded.kids_age_group, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('kayip-harf', 'tr', $kitap$Kayıp Harf$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kayip-harf', 'tr', 0, $kitap$Kayıp Harf$kitap$, $kitap$Bir sabah Ela uyandığında kahvaltı masasında tuhaf bir şey fark etti. Reçel kavanozunun üstünde "reçel" değil, "reçl" yazıyordu. Annesi "Günydn" dedi. Ela güldü: "Anne, sana ne oldu?"

Sonra okul kitabını açtı. "Bir varmış bir yokmuş" yazması gereken yerde "Bir vrmış bir yokmuş" yazıyordu. Bütün A harfleri kaybolmuştu!

Ela alfabe kartlarına baktı. B, C, Ç, D hepsi yerindeydi ama en baştaki yer bomboştu. Kartın arkasına küçük bir not yapışmıştı: "Herkes beni hep en başta görüyor ama kimse benimle oynamıyor. Biraz dinlenmeye gittim. A."

Ela hemen işe koyuldu. Bahçede, ağaçta ve kumda A şekilleri aradı. Sonunda salıncakta sallanan küçük bir A buldu. "Lütfen geri dön" dedi Ela. "Sen olmadan ANNE diyemiyorum, ARKADAŞ diyemiyorum, hatta ADIMI bile söyleyemiyorum."

A harfi utangaç utangaç gülümsedi. "Gerçekten bu kadar önemli miyim?"

"Hem de nasıl!" dedi Ela. "Ama söz, artık seninle de oynayacağız." Birlikte salıncakta sallandılar, sonra el ele eve döndüler.

A harfi yerine oturur oturmaz bütün kelimeler düzeldi. Annesi "Günaydın kızım" dedi. Ela o gün defterine kocaman, süslü bir A çizdi. Altına da şunu yazdı: "Her harf önemlidir."$kitap$, 86) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('kayip-harf', 'en', $kitap$The Missing Letter$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kayip-harf', 'en', 0, $kitap$The Missing Letter$kitap$, $kitap$One morning, when Ella woke up, she noticed something strange at breakfast. The jam jar did not say "jam"; it said "jm". Her mother said "Good mornng" and Ella laughed: "Mum, what's wrong with you?"

Then she opened her schoolbook. Where it should have said "Once upon a time", it said "Once upon  time". Every letter A had disappeared!

Ella looked at her alphabet cards. B, C, D were all in place, but the very first spot was empty. A tiny note was stuck to the back of the card: "Everyone always sees me at the front, but nobody ever plays with me. I've gone for a little rest. A."

Ella got to work at once. She looked for A shapes in the garden, in the trees and in the sand. At last she found a little A swinging on the swing. "Please come back," said Ella. "Without you I can't say MAMA, I can't say PAL, I can't even say my own NAME."

The letter A smiled shyly. "Am I really that important?"

"You certainly are!" said Ella. "And I promise we'll play with you too." They swung together on the swing, then walked home hand in hand.

As soon as A was back in its place, all the words were fixed. Her mother said "Good morning, darling." That day Ella drew a big, fancy A in her notebook, and underneath she wrote: "Every letter matters."$kitap$, 118) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('kayip-harf', 'uz', $kitap$Yoʻqolgan harf$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kayip-harf', 'uz', 0, $kitap$Yoʻqolgan harf$kitap$, $kitap$Bir kuni ertalab Laylo uygʻonganida nonushta stolida gʻalati narsani sezdi. Murabbo bankasida "murabbo" emas, "murbbo" deb yozilgan edi. Onasi "Xyrli tong" dedi. Laylo kuldi: "Ona, sizga nima boʻldi?"

Keyin maktab kitobini ochdi. "Bor ekan, yoʻq ekan" deyilishi kerak boʻlgan joyda "Bor ekn, yoʻq ekn" deb yozilgan edi. Barcha A harflari yoʻqolib qolgan edi!

Laylo alifbo kartochkalariga qaradi. B, D, E hammasi joyida edi, lekin eng boshidagi joy boʻm-boʻsh edi. Kartochkaning orqasiga kichkina xat yopishtirilgan edi: "Hamma meni doim eng boshda koʻradi, lekin hech kim men bilan oʻynamaydi. Biroz dam olgani ketdim. A."

Laylo darhol ishga kirishdi. Bogʻdan, daraxtdan, qumdan A shakllarini qidirdi. Nihoyat arg‘imchoqda uchayotgan kichkina A ni topdi. "Iltimos, qayt," dedi Laylo. "Sensiz ONA deya olmayman, ODAM deya olmayman, hatto ISMIMNI ham ayta olmayman."

A harfi uyalib jilmaydi. "Rostdan ham shunchalik muhimmanmi?"

"Albatta!" dedi Laylo. "Vaʼda beraman, endi sen bilan ham oʻynaymiz." Ular birga argʻimchoq uchishdi, keyin qoʻl ushlashib uyga qaytishdi.

A harfi joyiga oʻtirishi bilan barcha soʻzlar toʻgʻrilandi. Onasi "Xayrli tong, qizim" dedi. Laylo oʻsha kuni daftariga katta, bezakli A chizdi. Ostiga esa shunday deb yozdi: "Har bir harf muhim."$kitap$, 91) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('kayip-harf', 'ar', $kitap$الحرف المفقود$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kayip-harf', 'ar', 0, $kitap$الحرف المفقود$kitap$, $kitap$في صباح أحد الأيام، عندما استيقظت ليلى، لاحظت شيئًا غريبًا على مائدة الفطور. فعلى برطمان المربى لم يكن مكتوبًا "مربى" بل "مربـ". وقالت أمها: "صباح الخير" لكن بلا ألف: "صبح الخير". فضحكت ليلى: "ماذا جرى لكِ يا أمي؟"

ثم فتحت كتاب المدرسة، فوجدت مكان "كان يا ما كان": "كن ي م كن". لقد اختفت كل حروف الألف!

نظرت ليلى إلى بطاقات الحروف. الباء والتاء والثاء كلها في مكانها، لكن أول مكان كان فارغًا. وعلى ظهر البطاقة ورقة صغيرة: "الجميع يرونني دائمًا في البداية، لكن لا أحد يلعب معي. ذهبت لأرتاح قليلًا. الألف".

بدأت ليلى البحث فورًا، في الحديقة وعلى الأشجار وفي الرمل. وأخيرًا وجدت ألفًا صغيرة تتأرجح على الأرجوحة. قالت ليلى: "أرجوكِ عودي. بدونكِ لا أستطيع أن أقول ماما، ولا صديقتي، ولا حتى اسمي".

ابتسمت الألف بخجل: "هل أنا مهمّة إلى هذا الحد؟"

قالت ليلى: "طبعًا! وأعدكِ أننا سنلعب معكِ أيضًا". تأرجحتا معًا، ثم عادتا إلى البيت يدًا بيد.

وما إن عادت الألف إلى مكانها حتى عادت الكلمات كلها سليمة. قالت الأم: "صباح الخير يا ابنتي". ورسمت ليلى في دفترها ألفًا كبيرة مزيّنة، وكتبت تحتها: "كل حرف مهم".$kitap$, 89) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('kayip-harf', 'es', $kitap$La letra perdida$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kayip-harf', 'es', 0, $kitap$La letra perdida$kitap$, $kitap$Una mañana, cuando Ana se despertó, notó algo raro en el desayuno. En el tarro de mermelada no ponía "mermelada", sino "mermeld". Su mamá dijo "Buenos dís". Ana se rió: "Mamá, ¿qué te pasa?"

Luego abrió su libro del colegio. Donde debía decir "Había una vez", decía "Hbí un vez". ¡Todas las letras A habían desaparecido!

Ana miró sus tarjetas del abecedario. La B, la C, la D estaban en su sitio, pero el primer lugar estaba vacío. En la parte de atrás había una notita: "Todos me ven siempre la primera, pero nadie juega conmigo. Me he ido a descansar un poco. A."

Ana se puso manos a la obra. Buscó formas de A en el jardín, en los árboles y en la arena. Por fin encontró una A pequeñita columpiándose. "Por favor, vuelve", dijo Ana. "Sin ti no puedo decir MAMÁ, no puedo decir AMIGA, ni siquiera puedo decir mi nombre: ANA."

La letra A sonrió con timidez. "¿De verdad soy tan importante?"

"¡Muchísimo!", dijo Ana. "Y te prometo que también jugaremos contigo." Se columpiaron juntas y luego volvieron a casa de la mano.

En cuanto la A volvió a su sitio, todas las palabras se arreglaron. Su mamá dijo: "Buenos días, cariño." Ese día Ana dibujó en su cuaderno una A grande y adornada, y debajo escribió: "Todas las letras importan."$kitap$, 112) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('fener-bekcisi', 'Baykuş Bilge', array['cocuk']::text[], '#FF8A5B', '#FFFFFF', '6-8', $kitap${"tr": "Fırtınalı bir gecede dedesi hastalanınca feneri yakmak küçük Nur'a kalır.", "en": "When her grandfather falls ill on a stormy night, it is up to little Nora to light the lighthouse.", "uz": "Boʻronli kechada bobosi kasal boʻlib qolganda mayoqni yoqish kichkina Nurga qoladi."}$kitap$::jsonb, true, 14) on conflict (id) do update set categories = excluded.categories, color = excluded.color, ink = excluded.ink, kids_age_group = excluded.kids_age_group, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('fener-bekcisi', 'tr', $kitap$Deniz Feneri Bekçisi Nur$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('fener-bekcisi', 'tr', 0, $kitap$Deniz Feneri Bekçisi Nur$kitap$, $kitap$Nur, dedesiyle birlikte küçük bir adadaki deniz fenerinde yaşardı. Dedesi her akşam yüz on iki basamağı çıkar, büyük lambayı yakardı. Böylece gece denizdeki gemiler kayalara çarpmazdı.

Bir akşam gökyüzü kapkara oldu. Rüzgâr uğulduyor, dalgalar kayalara vuruyordu. Tam o gece dedesi ateşlendi ve yataktan kalkamadı. "Lamba..." dedi zayıf bir sesle. "Bu gece yanmalı."

Nur korkuyordu. Basamaklar karanlıktı ve fener sallanıyor gibiydi. Ama uzakta, dalgaların arasında küçük bir ışık gördü: bir balıkçı teknesi limana dönmeye çalışıyordu.

Nur derin bir nefes aldı. Dedesinin el fenerini aldı ve basamakları saymaya başladı. Bir, iki, üç... Elli... Yüz... Yüz on iki! Tepeye vardığında dizleri titriyordu.

Dedesinin ona gösterdiği gibi önce camı sildi, sonra fitili kontrol etti ve kibriti çaktı. Büyük lamba parladı ve dönmeye başladı. Işık, denizin üstünde kocaman bir kol gibi uzandı.

Teknenin ışığı yavaş yavaş kayalardan uzaklaştı ve güvenle limana girdi. Sabah olduğunda balıkçı adaya geldi, elinde taze ekmek ve bir kavanoz bal vardı. "Dün gece bizi sen kurtardın" dedi.

Dedesi yatağından gülümsedi. "Biliyordum," dedi. "Cesaret korkmamak değil, korksan da yapmaktır."$kitap$, 84) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('fener-bekcisi', 'en', $kitap$Nora and the Lighthouse$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('fener-bekcisi', 'en', 0, $kitap$Nora and the Lighthouse$kitap$, $kitap$Nora lived with her grandfather in a lighthouse on a small island. Every evening her grandfather climbed the one hundred and twelve steps and lit the great lamp, so that the ships at sea would not hit the rocks in the night.

One evening the sky turned pitch black. The wind howled and the waves crashed against the rocks. That very night her grandfather had a fever and could not get out of bed. "The lamp..." he said in a weak voice. "It must be lit tonight."

Nora was afraid. The steps were dark, and the tower seemed to sway. But far away, between the waves, she saw a small light: a fishing boat was trying to get back to the harbour.

Nora took a deep breath. She took her grandfather's torch and began to count the steps. One, two, three... Fifty... One hundred... One hundred and twelve! When she reached the top, her knees were shaking.

Just as her grandfather had shown her, she wiped the glass, checked the wick and struck a match. The great lamp blazed and began to turn. Its light reached across the sea like a giant arm.

Slowly, the boat's light moved away from the rocks and safely into the harbour. In the morning the fisherman came to the island with fresh bread and a jar of honey. "You saved us last night," he said.

Her grandfather smiled from his bed. "I knew you could," he said. "Courage isn't not being afraid. It's doing it even when you are."$kitap$, 128) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('fener-bekcisi', 'uz', $kitap$Mayoqchi qiz Nur$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('fener-bekcisi', 'uz', 0, $kitap$Mayoqchi qiz Nur$kitap$, $kitap$Nur bobosi bilan kichkina oroldagi mayoqda yashardi. Bobosi har kech bir yuz oʻn ikki zinadan chiqib, katta chiroqni yoqardi. Shunda kechasi dengizdagi kemalar qoyalarga urilmasdi.

Bir kech osmon qop-qora boʻldi. Shamol guvillab, toʻlqinlar qoyalarga urilardi. Aynan oʻsha kechasi bobosining isitmasi koʻtarilib, toʻshakdan turolmay qoldi. "Chiroq..." dedi u zaif ovozda. "Bu kecha yonishi kerak."

Nur qoʻrqardi. Zinalar qorongʻi, mayoq esa tebranayotgandek edi. Lekin uzoqda, toʻlqinlar orasida kichkina chiroqni koʻrdi: bir baliqchi qayigʻi bandargohga qaytishga urinardi.

Nur chuqur nafas oldi. Bobosining fonarini oldi va zinalarni sanay boshladi. Bir, ikki, uch... Ellik... Yuz... Bir yuz oʻn ikki! Tepaga yetganida tizzalari qaltirardi.

Bobosi oʻrgatgandek avval oynani artdi, keyin pilikni tekshirdi va gugurt chaqdi. Katta chiroq yarqirab, aylana boshladi. Nur dengiz ustida ulkan qoʻl kabi choʻzildi.

Qayiqning chirogʻi asta-sekin qoyalardan uzoqlashib, eson-omon bandargohga kirdi. Ertalab baliqchi orolga keldi, qoʻlida issiq non va bir banka asal bor edi. "Kecha bizni sen qutqarding," dedi.

Bobosi toʻshagidan jilmaydi. "Bilardim," dedi. "Jasorat qoʻrqmaslik emas, qoʻrqsang ham qilishdir."$kitap$, 79) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('fener-bekcisi', 'ar', $kitap$نور حارسة المنارة$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('fener-bekcisi', 'ar', 0, $kitap$نور حارسة المنارة$kitap$, $kitap$كانت نور تعيش مع جدّها في منارة على جزيرة صغيرة. وفي كل مساء كان جدّها يصعد مئة واثنتي عشرة درجة ويُشعل المصباح الكبير، حتى لا تصطدم السفن بالصخور في الليل.

وفي أحد الأمساء صارت السماء سوداء حالكة، وأخذت الريح تعوي والأمواج ترتطم بالصخور. وفي تلك الليلة بالذات أصيب الجدّ بالحمّى ولم يستطع النهوض من السرير. قال بصوت ضعيف: "المصباح... يجب أن يُضاء الليلة".

كانت نور خائفة. فالدرجات مظلمة والمنارة تبدو وكأنها تتمايل. لكنها رأت بعيدًا بين الأمواج ضوءًا صغيرًا: قارب صيد يحاول العودة إلى الميناء.

أخذت نور نفسًا عميقًا، وحملت مصباح جدّها اليدوي، وبدأت تعدّ الدرجات: واحد، اثنان، ثلاثة... خمسون... مئة... مئة واثنتا عشرة! وعندما وصلت إلى القمة كانت ركبتاها ترتجفان.

وكما علّمها جدّها، مسحت الزجاج أولًا، ثم تفقّدت الفتيل، وأشعلت عود الثقاب. فتوهّج المصباح الكبير وأخذ يدور، وامتدّ ضوؤه فوق البحر كذراع عملاقة.

ابتعد ضوء القارب ببطء عن الصخور ودخل الميناء بأمان. وفي الصباح جاء الصياد إلى الجزيرة ومعه خبز طازج وجرّة عسل وقال: "لقد أنقذتِنا البارحة".

ابتسم الجدّ من سريره وقال: "كنت أعرف ذلك. الشجاعة ليست ألّا تخاف، بل أن تفعل الشيء حتى وأنت خائف".$kitap$, 88) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('fener-bekcisi', 'es', $kitap$Nora y el faro$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('fener-bekcisi', 'es', 0, $kitap$Nora y el faro$kitap$, $kitap$Nora vivía con su abuelo en un faro, en una isla pequeña. Cada tarde su abuelo subía los ciento doce escalones y encendía la gran lámpara, para que por la noche los barcos no chocaran contra las rocas.

Una tarde el cielo se puso negro como el carbón. El viento aullaba y las olas golpeaban las rocas. Justo esa noche al abuelo le dio fiebre y no pudo levantarse de la cama. "La lámpara...", dijo con voz débil. "Esta noche tiene que encenderse."

Nora tenía miedo. Los escalones estaban oscuros y el faro parecía balancearse. Pero a lo lejos, entre las olas, vio una lucecita: una barca de pescadores intentaba volver al puerto.

Nora respiró hondo. Cogió la linterna de su abuelo y empezó a contar los escalones. Uno, dos, tres... Cincuenta... Cien... ¡Ciento doce! Cuando llegó arriba, le temblaban las rodillas.

Como le había enseñado su abuelo, primero limpió el cristal, luego revisó la mecha y encendió una cerilla. La gran lámpara brilló y empezó a girar. Su luz se estiró sobre el mar como un brazo gigante.

Poco a poco, la luz de la barca se alejó de las rocas y entró a salvo en el puerto. Por la mañana el pescador llegó a la isla con pan recién hecho y un tarro de miel. "Anoche nos salvaste", dijo.

El abuelo sonrió desde la cama. "Lo sabía", dijo. "Ser valiente no es no tener miedo. Es hacerlo aunque lo tengas."$kitap$, 121) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('balina-sarkisi', 'Baykuş Bilge', array['cocuk']::text[], '#2F6B9A', '#FFFFFF', '6-8', $kitap${"tr": "Sesini kaybeden balina Mavi'ye okyanustaki arkadaşları yardım eder.", "en": "Blue the whale loses her voice, and her ocean friends help her find it again.", "uz": "Ovozini yoʻqotgan kit Moviyaga okeandagi doʻstlari yordam beradi."}$kitap$::jsonb, true, 15) on conflict (id) do update set categories = excluded.categories, color = excluded.color, ink = excluded.ink, kids_age_group = excluded.kids_age_group, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('balina-sarkisi', 'tr', $kitap$Mavi Balina'nın Şarkısı$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('balina-sarkisi', 'tr', 0, $kitap$Mavi Balina'nın Şarkısı$kitap$, $kitap$Okyanusun derinliklerinde Mavi adında kocaman bir balina yaşardı. Mavi'nin şarkısı o kadar güzeldi ki, yunuslar dans eder, balıklar sürü sürü toplanır, deniz kaplumbağaları bile yavaşlayıp dinlerdi.

Bir sabah Mavi şarkı söylemek için ağzını açtı ama hiçbir ses çıkmadı. Tekrar denedi. Yine sessizlik. Okyanus birden çok sessiz ve hüzünlü oldu.

İlk önce Ahtapot geldi. "Belki boğazın kurumuştur" dedi ve ona serin bir yosun çayı yaptı. Ama ses gelmedi. Sonra Yunus geldi. "Belki üzgünsündür" dedi ve onu güldürmek için takla attı. Mavi güldü ama yine şarkı söyleyemedi.

En sonunda yaşlı Kaplumbağa yanına yüzdü. "Mavi, en son ne zaman başkalarının şarkısını dinledin?" diye sordu.

Mavi düşündü. Hep kendisi söylemiş, hiç durup dinlememişti. O gün sessizce dinlemeye başladı. Dalgaların hışırtısını, karidesin çıtırtısını, martıların uzaktan gelen çığlıklarını duydu. Okyanus aslında şarkılarla doluydu!

Mavi'nin içi coştu. Ve birden, en derinlerden yumuşak bir nota yükseldi. Sonra bir tane daha. Mavi yeniden şarkı söylüyordu, ama bu sefer şarkısında bütün okyanusun sesleri vardı.

O günden sonra Mavi her sabah önce dinledi, sonra söyledi. Ve onun şarkısı eskisinden de güzel oldu.$kitap$, 86) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('balina-sarkisi', 'en', $kitap$The Blue Whale's Song$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('balina-sarkisi', 'en', 0, $kitap$The Blue Whale's Song$kitap$, $kitap$Deep in the ocean lived an enormous whale called Blue. Blue's song was so beautiful that dolphins danced, fish gathered in shoals, and even sea turtles slowed down to listen.

One morning Blue opened her mouth to sing, but no sound came out. She tried again. Silence again. All at once the ocean became very quiet and sad.

First Octopus came. "Maybe your throat is dry," she said, and made her a cool seaweed tea. But no voice came. Then Dolphin came. "Maybe you are sad," he said, and turned somersaults to make her laugh. Blue laughed, but she still could not sing.

At last old Turtle swam over. "Blue, when did you last listen to someone else's song?" he asked.

Blue thought. She had always been the one singing; she had never stopped to listen. That day she began to listen quietly. She heard the hush of the waves, the click of the shrimp, the faraway cries of the gulls. The ocean was full of songs!

Blue's heart filled with joy. And suddenly a soft note rose from deep inside her. Then another. Blue was singing again, but this time her song held all the voices of the ocean.

From that day on, every morning Blue listened first and sang afterwards. And her song was even more beautiful than before.$kitap$, 110) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('balina-sarkisi', 'uz', $kitap$Koʻk kitning qoʻshigʻi$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('balina-sarkisi', 'uz', 0, $kitap$Koʻk kitning qoʻshigʻi$kitap$, $kitap$Okeanning tubida Moviya ismli ulkan kit yashardi. Moviyaning qoʻshigʻi shunchalik goʻzal ediki, delfinlar raqsga tushar, baliqlar toʻda-toʻda yigʻilar, hatto dengiz toshbaqalari ham sekinlab tinglardi.

Bir kuni ertalab Moviya qoʻshiq aytish uchun ogʻzini ochdi, lekin hech qanday ovoz chiqmadi. Yana urinib koʻrdi. Yana jimlik. Okean birdan juda jim va gʻamgin boʻlib qoldi.

Avval Sakkizoyoq keldi. "Balki tomogʻing qurigandir," dedi va unga salqin suvoʻt choyi damladi. Lekin ovoz chiqmadi. Keyin Delfin keldi. "Balki xafadirsan," dedi va uni kuldirish uchun umbaloq oshdi. Moviya kuldi, ammo baribir qoʻshiq ayta olmadi.

Nihoyat keksa Toshbaqa suzib keldi. "Moviya, oxirgi marta qachon birovning qoʻshigʻini tinglagansan?" deb soʻradi.

Moviya oʻyladi. U doim oʻzi kuylagan, hech toʻxtab tinglamagan edi. Oʻsha kuni jimgina tinglay boshladi. Toʻlqinlarning shivirini, krevetkalarning chirsillashini, uzoqdan kelayotgan chagʻalaylarning qichqirigʻini eshitdi. Okean aslida qoʻshiqlarga toʻla ekan!

Moviyaning qalbi quvonchga toʻldi. Va birdan ichidan mayin bir nota koʻtarildi. Keyin yana biri. Moviya yana kuylayotgan edi, lekin bu safar uning qoʻshigʻida butun okeanning ovozlari bor edi.

Oʻsha kundan boshlab Moviya har tong avval tingladi, keyin kuyladi. Va uning qoʻshigʻi avvalgisidan ham goʻzalroq boʻldi.$kitap$, 87) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('balina-sarkisi', 'ar', $kitap$أغنية الحوت الأزرق$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('balina-sarkisi', 'ar', 0, $kitap$أغنية الحوت الأزرق$kitap$, $kitap$في أعماق المحيط كان يعيش حوت ضخم اسمه أزرق. وكانت أغنية أزرق جميلة جدًّا، حتى إن الدلافين كانت ترقص، والأسماك تجتمع أسرابًا، وحتى السلاحف البحرية كانت تبطئ لتستمع.

وفي صباح أحد الأيام فتح أزرق فمه ليغني، لكن لم يخرج أي صوت. حاول مرة أخرى، فكان الصمت مرة أخرى. وفجأة صار المحيط هادئًا وحزينًا جدًّا.

جاء الأخطبوط أولًا وقال: "ربما جفّ حلقك"، وأعدّ له شاي طحالب باردًا. لكن الصوت لم يعد. ثم جاء الدلفين وقال: "ربما أنت حزين"، وأخذ يتشقلب ليضحكه. فضحك أزرق، لكنه ظلّ عاجزًا عن الغناء.

وأخيرًا سبحت السلحفاة العجوز نحوه وسألت: "يا أزرق، متى استمعتَ آخر مرة إلى أغنية غيرك؟"

فكّر أزرق. لقد كان دائمًا هو من يغني، ولم يتوقف يومًا ليستمع. وفي ذلك اليوم بدأ يستمع بهدوء. فسمع همس الأمواج، وطقطقة الروبيان، وصيحات النوارس البعيدة. لقد كان المحيط مليئًا بالأغاني!

امتلأ قلب أزرق بالفرح. وفجأة ارتفعت من أعماقه نغمة ناعمة، ثم نغمة أخرى. لقد عاد أزرق يغني، لكن أغنيته هذه المرة كانت تحمل أصوات المحيط كله.

ومنذ ذلك اليوم صار أزرق كل صباح يستمع أولًا ثم يغني. وصارت أغنيته أجمل من قبل.$kitap$, 88) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('balina-sarkisi', 'es', $kitap$La canción de la ballena azul$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('balina-sarkisi', 'es', 0, $kitap$La canción de la ballena azul$kitap$, $kitap$En lo más profundo del océano vivía una ballena enorme llamada Azul. La canción de Azul era tan bonita que los delfines bailaban, los peces se reunían en bancos y hasta las tortugas marinas nadaban más despacio para escucharla.

Una mañana Azul abrió la boca para cantar, pero no salió ningún sonido. Lo intentó otra vez. Otra vez silencio. De repente el océano se quedó muy callado y triste.

Primero llegó el Pulpo. "Quizá tienes la garganta seca", dijo, y le preparó un té fresquito de algas. Pero la voz no volvió. Luego llegó el Delfín. "Quizá estás triste", dijo, y dio volteretas para hacerla reír. Azul se rió, pero seguía sin poder cantar.

Por fin se acercó nadando la vieja Tortuga. "Azul, ¿cuándo fue la última vez que escuchaste la canción de otro?", preguntó.

Azul pensó. Ella siempre había cantado, pero nunca se había parado a escuchar. Ese día empezó a escuchar en silencio. Oyó el susurro de las olas, el chasquido de las gambas, los gritos lejanos de las gaviotas. ¡El océano estaba lleno de canciones!

El corazón de Azul se llenó de alegría. Y de pronto, desde lo más hondo, subió una nota suave. Luego otra. Azul volvía a cantar, pero esta vez su canción tenía todas las voces del océano.

Desde aquel día, cada mañana Azul primero escuchaba y después cantaba. Y su canción fue aún más bonita que antes.$kitap$, 117) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('saat-kulesi', 'Baykuş Bilge', array['cocuk']::text[], '#8B5CF6', '#FFFFFF', '9-12', $kitap${"tr": "Kasabanın saati durunca Kerem ile Defne kulenin içindeki gizli dünyayı keşfeder.", "en": "When the town clock stops, Kerem and Daphne discover a hidden world inside the tower.", "uz": "Shahar soati toʻxtab qolganda Karim va Dilnoza minora ichidagi yashirin dunyoni kashf etadi."}$kitap$::jsonb, true, 16) on conflict (id) do update set categories = excluded.categories, color = excluded.color, ink = excluded.ink, kids_age_group = excluded.kids_age_group, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('saat-kulesi', 'tr', $kitap$Saat Kulesindeki Sır$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('saat-kulesi', 'tr', 0, $kitap$Saat Kulesindeki Sır$kitap$, $kitap$Kasabanın meydanındaki saat kulesi yüz yıldır hiç durmamıştı. Ta ki bir salı sabahı, tam sekizi beş geçe, yelkovan kıpırdamayı bırakana kadar.

İlk başta kimse fark etmedi. Sonra fırıncı ekmekleri yaktı, otobüs şoförü yolcuları bekletti, okulun zili hiç çalmadı. Kasabada herkes birbirine "Saat kaç?" diye soruyordu ve kimse emin değildi.

Kerem ile Defne o öğleden sonra kulenin önünde durdular. Kapı her zaman kilitliydi, ama bugün aralıktı. Birbirlerine baktılar. "Sadece bir bakalım" dedi Defne.

İçerisi loş ve serindi. Dönen merdivenler yukarıya, tik-taklarla dolu bir odaya çıkıyordu. Ama tik-taklar susmuştu. Yüzlerce dişli, yay ve çark hareketsiz duruyordu. Ortada, tozlu bir masanın üstünde, eski bir defter vardı.

Defterin ilk sayfasında şu yazıyordu: "Bu saat tek başına çalışmaz. Her dişli bir başkasını döndürür. Biri durursa hepsi durur. Saatçi Ahmet, 1926."

Kerem el fenerini dişlilerin arasına tuttu. Sonunda buldu: küçük, pirinç bir dişlinin arasına bir serçe yuvasından düşmüş kuru bir dal sıkışmıştı. Defne parmaklarını dikkatle soktu ve dalı çıkardı. Ama saat yine çalışmadı.

Defteri yeniden okudular. "Her sabah kolu yedi kez çevir" yazıyordu. Saatçi Ahmet yıllar önce ölmüş, kulenin bekçisi de geçen ay emekli olmuştu. Kimse saati kurmamıştı!

Kol çok ağırdı. Kerem tek başına çeviremedi. Defne de çeviremedi. Ama ikisi birlikte asıldıklarında kol gıcırdayarak döndü. Bir, iki, üç... yedi. Odanın içinde önce bir çıt, sonra bir tık, sonra bir tak duyuldu. Dişliler birbirini döndürmeye başladı.

Dışarıda kasaba halkı başını kaldırdı. Yelkovan kıpırdadı ve saat, yüz yıllık sesiyle dört kez çaldı.

O günden sonra Kerem ile Defne her sabah okula gitmeden önce kuleye uğradılar. Belediye başkanı onlara "Kasabanın Zaman Bekçileri" yazan küçük bir rozet verdi. Defne rozetin arkasına defterdeki o cümleyi kazıdı: "Her dişli bir başkasını döndürür."$kitap$, 135) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('saat-kulesi', 'en', $kitap$The Secret in the Clock Tower$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('saat-kulesi', 'en', 0, $kitap$The Secret in the Clock Tower$kitap$, $kitap$The clock tower in the town square had not stopped once in a hundred years. Not until one Tuesday morning, at exactly five past eight, when the minute hand stopped moving.

At first nobody noticed. Then the baker burnt the bread, the bus driver kept the passengers waiting, and the school bell never rang. Everyone in town was asking each other "What time is it?" and nobody was sure.

That afternoon Kerem and Daphne stood in front of the tower. The door was always locked, but today it was ajar. They looked at each other. "Just a quick look," said Daphne.

Inside it was dim and cool. A spiral staircase led up to a room that was usually full of ticking. But the ticking had stopped. Hundreds of gears, springs and wheels stood perfectly still. In the middle, on a dusty table, lay an old notebook.

On its first page was written: "This clock does not work alone. Every gear turns another. If one stops, they all stop. Ahmet the Clockmaker, 1926."

Kerem shone his torch between the gears. At last he found it: a dry twig, fallen from a sparrow's nest, was stuck in a small brass gear. Daphne carefully reached in and pulled it out. But still the clock did not work.

They read the notebook again. "Turn the handle seven times every morning," it said. Ahmet the Clockmaker had died many years ago, and the tower's keeper had retired last month. Nobody had wound the clock!

The handle was very heavy. Kerem could not turn it on his own. Neither could Daphne. But when they pulled together, the handle creaked and turned. One, two, three... seven. Inside the room came first a click, then a tick, then a tock. The gears began to turn each other.

Outside, the townspeople looked up. The minute hand moved, and the clock struck four times in its hundred-year-old voice.

From that day on, Kerem and Daphne stopped at the tower every morning before school. The mayor gave them a little badge that said "Timekeepers of the Town". Daphne engraved the sentence from the notebook on the back: "Every gear turns another."$kitap$, 180) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('saat-kulesi', 'uz', $kitap$Soat minorasidagi sir$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('saat-kulesi', 'uz', 0, $kitap$Soat minorasidagi sir$kitap$, $kitap$Shahar maydonidagi soat minorasi yuz yildan beri bir marta ham toʻxtamagan edi. Toki bir seshanba kuni ertalab, roppa-rosa sakkizdan besh daqiqa oʻtganda, minut mili qimirlamay qolguncha.

Avvaliga hech kim sezmadi. Keyin novvoy nonlarni kuydirdi, avtobus haydovchisi yoʻlovchilarni kuttirdi, maktab qoʻngʻirogʻi umuman chalinmadi. Shaharda hamma bir-biridan "Soat necha boʻldi?" deb soʻrar, lekin hech kim aniq bilmasdi.

Oʻsha kuni tushdan keyin Karim bilan Dilnoza minora oldida toʻxtashdi. Eshik doim qulflangan boʻlardi, lekin bugun qiya ochiq edi. Ular bir-biriga qarashdi. "Faqat bir qarab chiqamiz," dedi Dilnoza.

Ichkari yarim qorongʻi va salqin edi. Aylanma zina tepaga, odatda chiqillashga toʻla xonaga olib chiqardi. Lekin chiqillash tingan edi. Yuzlab tishli gʻildiraklar, prujinalar va charxlar qimir etmay turardi. Oʻrtada, changli stol ustida eski bir daftar yotardi.

Daftarning birinchi sahifasida shunday yozilgan edi: "Bu soat yolgʻiz ishlamaydi. Har bir tishli gʻildirak boshqasini aylantiradi. Biri toʻxtasa, hammasi toʻxtaydi. Soatsoz Ahmad, 1926."

Karim fonarini gʻildiraklar orasiga tutdi. Nihoyat topdi: kichkina mis gʻildirak orasiga chumchuq inidan tushgan quruq novda tiqilib qolgan edi. Dilnoza ehtiyotkorlik bilan barmoqlarini tiqib, novdani chiqarib oldi. Lekin soat baribir ishlamadi.

Ular daftarni qaytadan oʻqishdi. "Har kuni ertalab dastani yetti marta bura," deb yozilgan edi. Soatsoz Ahmad koʻp yillar oldin vafot etgan, minora qorovuli esa oʻtgan oy nafaqaga chiqqan edi. Soatni hech kim burmagan edi!

Dasta juda ogʻir edi. Karim yolgʻiz bura olmadi. Dilnoza ham bura olmadi. Lekin ikkalasi birga tortganda dasta gʻichirlab aylandi. Bir, ikki, uch... yetti. Xona ichida avval chirt, keyin chiq, keyin chaq degan ovoz keldi. Gʻildiraklar bir-birini aylantira boshladi.

Tashqarida shahar ahli boshini koʻtardi. Minut mili qimirladi va soat yuz yillik ovozi bilan toʻrt marta zang urdi.

Oʻsha kundan boshlab Karim bilan Dilnoza har kuni ertalab maktabga borishdan oldin minoraga kirib oʻtishdi. Shahar hokimi ularga "Shaharning vaqt posbonlari" degan kichkina nishon berdi. Dilnoza nishonning orqasiga daftardagi oʻsha jumlani oʻyib yozdi: "Har bir gʻildirak boshqasini aylantiradi."$kitap$, 150) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('saat-kulesi', 'ar', $kitap$سرّ برج الساعة$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('saat-kulesi', 'ar', 0, $kitap$سرّ برج الساعة$kitap$, $kitap$لم تتوقف ساعة البرج في ساحة البلدة مرة واحدة منذ مئة عام، إلى أن جاء صباح يوم ثلاثاء، في الساعة الثامنة وخمس دقائق تمامًا، حين توقف عقرب الدقائق عن الحركة.

في البداية لم يلاحظ أحد. ثم أحرق الخبّاز الخبز، وجعل سائق الحافلة الركاب ينتظرون، ولم يرنّ جرس المدرسة أبدًا. وصار كل من في البلدة يسأل الآخر: "كم الساعة؟" ولا أحد متأكد.

وفي ذلك المساء وقف كريم ودفنة أمام البرج. كان الباب مقفلًا دائمًا، لكنه اليوم كان مواربًا. نظر أحدهما إلى الآخر، فقالت دفنة: "نلقي نظرة فقط".

كان الداخل خافت الضوء وباردًا. وكان درج حلزوني يصعد إلى غرفة تمتلئ عادةً بالتكتكة، لكن التكتكة توقفت. مئات التروس والنوابض والعجلات كانت ساكنة تمامًا. وفي الوسط، على طاولة مغبرّة، كان هناك دفتر قديم.

وعلى صفحته الأولى كُتب: "هذه الساعة لا تعمل وحدها. كل ترس يُدير ترسًا آخر. إذا توقف واحد توقف الجميع. الساعاتي أحمد، 1926".

سلّط كريم مصباحه بين التروس، وأخيرًا وجد السبب: غصن جاف سقط من عشّ عصفور وعلق في ترس نحاسي صغير. مدّت دفنة أصابعها بحذر وأخرجت الغصن، لكن الساعة لم تعمل.

قرآ الدفتر من جديد، فوجدا: "أدِر المقبض سبع مرات كل صباح". لقد مات الساعاتي أحمد منذ سنوات طويلة، وتقاعد حارس البرج في الشهر الماضي. لم يملأ أحد الساعة!

كان المقبض ثقيلًا جدًّا. لم يستطع كريم أن يديره وحده، ولا دفنة. لكن عندما شدّاه معًا صرّ المقبض ودار: واحد، اثنان، ثلاثة... سبعة. فسُمعت في الغرفة طقّة، ثم تك، ثم تاك، وبدأت التروس تُدير بعضها بعضًا.

في الخارج رفع أهل البلدة رؤوسهم. تحرّك عقرب الدقائق، ودقّت الساعة أربع مرات بصوتها الذي عمره مئة عام.

ومنذ ذلك اليوم صار كريم ودفنة يمرّان بالبرج كل صباح قبل المدرسة. وأعطاهما رئيس البلدية شارة صغيرة كُتب عليها: "حرّاس وقت البلدة". فنقشت دفنة على ظهرها جملة الدفتر: "كل ترس يُدير ترسًا آخر".$kitap$, 142) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('saat-kulesi', 'es', $kitap$El secreto de la torre del reloj$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('saat-kulesi', 'es', 0, $kitap$El secreto de la torre del reloj$kitap$, $kitap$El reloj de la torre de la plaza no se había parado ni una sola vez en cien años. Hasta que un martes por la mañana, justo a las ocho y cinco, el minutero dejó de moverse.

Al principio nadie se dio cuenta. Luego el panadero quemó el pan, el conductor del autobús hizo esperar a los pasajeros y el timbre del colegio no sonó. En el pueblo todos se preguntaban "¿Qué hora es?" y nadie estaba seguro.

Esa tarde Kerem y Dafne se pararon delante de la torre. La puerta siempre estaba cerrada con llave, pero hoy estaba entreabierta. Se miraron. "Solo echamos un vistazo", dijo Dafne.

Dentro estaba oscuro y fresco. Una escalera de caracol subía hasta una sala que normalmente estaba llena de tic-tacs. Pero los tic-tacs se habían callado. Cientos de engranajes, muelles y ruedas estaban completamente quietos. En el centro, sobre una mesa polvorienta, había un cuaderno viejo.

En la primera página ponía: "Este reloj no funciona solo. Cada engranaje hace girar a otro. Si uno se para, se paran todos. Ahmet el relojero, 1926."

Kerem iluminó con su linterna entre los engranajes. Por fin lo encontró: una ramita seca, caída de un nido de gorrión, se había atascado en un engranaje pequeño de latón. Dafne metió los dedos con cuidado y la sacó. Pero el reloj seguía sin funcionar.

Volvieron a leer el cuaderno. "Gira la manivela siete veces cada mañana", decía. Ahmet el relojero había muerto hacía muchos años y el guarda de la torre se había jubilado el mes anterior. ¡Nadie había dado cuerda al reloj!

La manivela pesaba muchísimo. Kerem no pudo girarla solo. Dafne tampoco. Pero cuando tiraron los dos juntos, la manivela chirrió y giró. Uno, dos, tres... siete. En la sala se oyó primero un clic, luego un tic y después un tac. Los engranajes empezaron a moverse unos a otros.

Fuera, la gente del pueblo levantó la cabeza. El minutero se movió y el reloj dio cuatro campanadas con su voz de cien años.

Desde ese día, Kerem y Dafne pasaban por la torre cada mañana antes del colegio. La alcaldesa les dio una pequeña insignia que decía "Guardianes del Tiempo del Pueblo". Dafne grabó en la parte de atrás la frase del cuaderno: "Cada engranaje hace girar a otro."$kitap$, 192) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, sort) values ('pusula-kusu', 'Baykuş Bilge', array['cocuk']::text[], '#E07B3C', '#FFFFFF', '9-12', $kitap${"tr": "Göç yolunu bulamayan genç leylek Lale, yıldızları okumayı öğrenir.", "en": "Lale, a young stork who cannot find her migration route, learns to read the stars.", "uz": "Koʻch yoʻlini topa olmagan yosh laylak Lola yulduzlarni oʻqishni oʻrganadi."}$kitap$::jsonb, true, 17) on conflict (id) do update set categories = excluded.categories, color = excluded.color, ink = excluded.ink, kids_age_group = excluded.kids_age_group, description = excluded.description, published = true;
insert into public.editions (book_id, lang, title) values ('pusula-kusu', 'tr', $kitap$Pusulasını Kaybeden Kuş$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pusula-kusu', 'tr', 0, $kitap$Pusulasını Kaybeden Kuş$kitap$, $kitap$Lale bu yıl ilk kez göç edecek genç bir leylekti. Bütün yaz bacanın üstündeki yuvalarında kanatlarını çalıştırmış, annesinin anlattıklarını dinlemişti: "Güneye uçarız. Dağları geçeriz, denizi geçeriz, sıcak göllere varırız. Yolu içimizdeki pusula gösterir."

Ama yola çıktıkları ilk gece büyük bir fırtına koptu. Rüzgâr Lale'yi sürüden ayırdı. Sabah olduğunda kendini bilmediği bir tepenin üstünde, yapayalnız buldu. İçindeki pusulayı dinlemeye çalıştı ama hiçbir şey duymadı. Korkuyla gökyüzüne baktı: Her yön aynı görünüyordu.

Tepede yaşlı bir baykuş oturuyordu. "Kaybolmuş gibisin" dedi.

"İçimdeki pusula bozuldu" dedi Lale. "Güneyin nerede olduğunu bilmiyorum."

Baykuş güldü. "Pusulalar bazen fırtınada susar. Ama gökyüzü hiç susmaz. Akşama kadar bekle, sana bir şey göstereceğim."

Akşam olduğunda gökyüzü yıldızlarla doldu. Baykuş kanadıyla işaret etti. "Şu yedi yıldızı görüyor musun? Kepçeye benzerler. Kepçenin ucundaki iki yıldızı birleştir, beş katı kadar uzat. İşte orada, tek başına parlayan yıldız Kutup Yıldızı. O her zaman kuzeyi gösterir. Sen ona sırtını dönersen..."

"...yüzüm güneye bakar!" dedi Lale heyecanla.

Bütün gece baykuştan öğrendi. Güneşin sabah doğuda doğduğunu, öğlen güneyde en yüksekte olduğunu, rüzgârın mevsime göre nasıl döndüğünü, nehirlerin denize nasıl aktığını. Sabah olduğunda Lale kanatlarını açtı.

Gündüz güneşe, gece yıldızlara bakarak uçtu. Dağları geçti, denizin üstünde yorulunca bir geminin direğinde dinlendi. Günler sonra, uzaktan tanıdık bir ses duydu: Annesinin takırtısı! Sürüsü sıcak bir gölün kıyısındaydı.

Annesi onu kanatlarıyla sardı. "Seni nasıl buldun?" diye sordu.

Lale gökyüzünü gösterdi. "İçimdeki pusula sustuğunda, dışarıdakileri okumayı öğrendim."

O yıldan sonra her göçte sürünün en önünde Lale uçtu. Ve fırtına çıktığında, genç leyleklere yıldızları göstermeyi hiç unutmadı.$kitap$, 122) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('pusula-kusu', 'en', $kitap$The Bird Who Lost Her Compass$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pusula-kusu', 'en', 0, $kitap$The Bird Who Lost Her Compass$kitap$, $kitap$Lale was a young stork about to migrate for the very first time. All summer long, in their nest on top of the chimney, she had practised with her wings and listened to her mother: "We fly south. We cross the mountains and the sea and arrive at the warm lakes. The compass inside us shows the way."

But on the very first night of the journey, a great storm broke out. The wind tore Lale away from the flock. When morning came, she found herself alone on a hill she did not know. She tried to listen to the compass inside her, but heard nothing. Frightened, she looked at the sky: every direction looked the same.

An old owl was sitting on the hill. "You look lost," he said.

"The compass inside me is broken," said Lale. "I don't know where south is."

The owl laughed. "Compasses sometimes fall silent in a storm. But the sky never does. Wait until evening and I'll show you something."

When evening came, the sky filled with stars. The owl pointed with his wing. "Do you see those seven stars? They look like a ladle. Join the two stars at the end of the ladle and follow them five times as far. There, the star shining on its own is the Pole Star. It always shows north. If you turn your back to it..."

"...I'll be facing south!" said Lale excitedly.

All night long she learnt from the owl: how the sun rises in the east in the morning and stands highest in the south at noon, how the winds turn with the seasons, how rivers flow down to the sea. When morning came, Lale spread her wings.

She flew by the sun in the day and by the stars at night. She crossed the mountains, and when she grew tired over the sea she rested on the mast of a ship. Days later she heard a familiar sound from far away: her mother's bill clattering! Her flock was on the shore of a warm lake.

Her mother wrapped her in her wings. "How did you find us?" she asked.

Lale pointed at the sky. "When the compass inside me went quiet, I learnt to read the one outside."

From that year on, Lale flew at the front of the flock on every migration. And whenever a storm blew up, she never forgot to show the young storks the stars.$kitap$, 204) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('pusula-kusu', 'uz', $kitap$Kompasini yoʻqotgan qush$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pusula-kusu', 'uz', 0, $kitap$Kompasini yoʻqotgan qush$kitap$, $kitap$Lola bu yil birinchi marta koʻchib uchadigan yosh laylak edi. Butun yoz moʻrining tepasidagi inlarida qanotlarini mashq qilib, onasining gaplarini tinglagan edi: "Biz janubga uchamiz. Togʻlarni, dengizni oshib, iliq koʻllarga yetamiz. Yoʻlni ichimizdagi kompas koʻrsatadi."

Lekin yoʻlga chiqqan birinchi kechasi katta boʻron koʻtarildi. Shamol Lolani toʻdadan ajratib yubordi. Tong otganda u oʻzini notanish tepalikda, yolgʻiz holda topdi. Ichidagi kompasni tinglashga urindi, lekin hech narsa eshitmadi. Qoʻrqib osmonga qaradi: hamma tomon bir xil koʻrinardi.

Tepalikda keksa boyoʻgʻli oʻtirardi. "Adashib qolganga oʻxshaysan," dedi u.

"Ichimdagi kompas buzildi," dedi Lola. "Janub qayerdaligini bilmayman."

Boyoʻgʻli kuldi. "Kompaslar baʼzan boʻronda jim boʻlib qoladi. Lekin osmon hech qachon jim boʻlmaydi. Kechgacha kut, senga bir narsa koʻrsataman."

Kech kirganda osmon yulduzlarga toʻldi. Boyoʻgʻli qanoti bilan koʻrsatdi. "Anavi yetti yulduzni koʻryapsanmi? Ular choʻmichga oʻxshaydi. Choʻmichning uchidagi ikki yulduzni birlashtir va besh barobar uzaytir. Ana u yerda yolgʻiz porlayotgan yulduz Qutb yulduzi. U doim shimolni koʻrsatadi. Agar unga orqangni oʻgirsang..."

"...yuzim janubga qaraydi!" dedi Lola hayajon bilan.

Butun tun boyoʻgʻlidan oʻrgandi. Quyosh ertalab sharqdan chiqishini, peshinda janubda eng baland turishini, shamollar fasllarga qarab qanday aylanishini, daryolar dengizga qanday oqishini. Tong otganda Lola qanotlarini yoydi.

Kunduzi quyoshga, kechasi yulduzlarga qarab uchdi. Togʻlarni oshdi, dengiz ustida charchaganda bir kemaning machtasida dam oldi. Kunlar oʻtib, uzoqdan tanish ovoz eshitdi: onasining tumshugʻi taqillashi! Uning toʻdasi iliq koʻl boʻyida edi.

Onasi uni qanotlari bilan quchoqladi. "Bizni qanday topding?" deb soʻradi.

Lola osmonni koʻrsatdi. "Ichimdagi kompas jim boʻlganda, tashqaridagisini oʻqishni oʻrgandim."

Oʻsha yildan keyin har bir koʻchishda toʻdaning eng oldida Lola uchdi. Boʻron koʻtarilganda esa yosh laylaklarga yulduzlarni koʻrsatishni hech qachon unutmadi.$kitap$, 128) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('pusula-kusu', 'ar', $kitap$الطائر الذي أضاع بوصلته$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pusula-kusu', 'ar', 0, $kitap$الطائر الذي أضاع بوصلته$kitap$, $kitap$كانت لالة لقلقةً صغيرة ستهاجر هذا العام لأول مرة. وطوال الصيف، في عشّهم فوق المدخنة، كانت تتمرّن بجناحيها وتستمع إلى أمها: "نطير جنوبًا، نعبر الجبال والبحر حتى نصل إلى البحيرات الدافئة. والبوصلة التي في داخلنا تدلّنا على الطريق".

لكن في الليلة الأولى من الرحلة هبّت عاصفة كبيرة، ففصلت الريح لالة عن السرب. وعندما طلع الصباح وجدت نفسها وحيدة فوق تلة لا تعرفها. حاولت أن تُصغي إلى البوصلة التي في داخلها، لكنها لم تسمع شيئًا. نظرت إلى السماء خائفة، فبدت كل الجهات متشابهة.

كانت على التلة بومة عجوز، فقالت: "تبدين تائهة".

قالت لالة: "البوصلة التي في داخلي تعطّلت. لا أعرف أين الجنوب".

ضحكت البومة وقالت: "البوصلات تصمت أحيانًا في العاصفة، لكن السماء لا تصمت أبدًا. انتظري حتى المساء وسأريكِ شيئًا".

وعندما حلّ المساء امتلأت السماء بالنجوم. أشارت البومة بجناحها: "هل ترين هذه النجوم السبع؟ إنها تشبه المغرفة. صِلي النجمتين في طرف المغرفة ومُدّي الخط خمس مرات. هناك، النجم الذي يلمع وحده هو النجم القطبي، وهو يدلّ دائمًا على الشمال. فإذا أدرتِ ظهركِ له..."

قالت لالة بحماس: "...سيكون وجهي نحو الجنوب!"

وطوال الليل تعلّمت من البومة كيف تشرق الشمس من الشرق صباحًا، وكيف تكون في أعلى السماء جنوبًا عند الظهر، وكيف تتغيّر الرياح مع الفصول، وكيف تجري الأنهار نحو البحر. وعندما طلع الصباح فردت لالة جناحيها.

طارت نهارًا وهي تنظر إلى الشمس، وليلًا وهي تنظر إلى النجوم. عبرت الجبال، وحين تعبت فوق البحر استراحت على صاري سفينة. وبعد أيام سمعت من بعيد صوتًا تعرفه: طقطقة منقار أمها! كان سربها على شاطئ بحيرة دافئة.

ضمّتها أمها بجناحيها وسألت: "كيف وجدتِنا؟"

أشارت لالة إلى السماء وقالت: "عندما صمتت البوصلة التي في داخلي، تعلّمت أن أقرأ البوصلة التي في الخارج".

ومنذ ذلك العام صارت لالة تطير في مقدّمة السرب في كل هجرة. وكلما هبّت عاصفة، لم تنسَ أبدًا أن تُري اللقالق الصغيرة النجوم.$kitap$, 144) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.editions (book_id, lang, title) values ('pusula-kusu', 'es', $kitap$El pájaro que perdió su brújula$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('pusula-kusu', 'es', 0, $kitap$El pájaro que perdió su brújula$kitap$, $kitap$Lale era una cigüeña joven que iba a migrar por primera vez. Durante todo el verano, en su nido encima de la chimenea, había practicado con las alas y había escuchado a su madre: "Volamos hacia el sur. Cruzamos las montañas y el mar y llegamos a los lagos cálidos. La brújula que llevamos dentro nos enseña el camino."

Pero la primera noche del viaje estalló una gran tormenta. El viento separó a Lale de la bandada. Cuando amaneció, estaba sola sobre una colina que no conocía. Intentó escuchar la brújula de su interior, pero no oyó nada. Asustada, miró al cielo: todas las direcciones parecían iguales.

En la colina estaba sentado un búho viejo. "Pareces perdida", dijo.

"Mi brújula de dentro se ha roto", dijo Lale. "No sé dónde está el sur."

El búho se rió. "Las brújulas a veces se callan en la tormenta. Pero el cielo nunca se calla. Espera hasta la noche y te enseñaré una cosa."

Cuando llegó la noche, el cielo se llenó de estrellas. El búho señaló con el ala. "¿Ves esas siete estrellas? Parecen un cazo. Une las dos estrellas del extremo del cazo y sigue la línea cinco veces más. Allí, la estrella que brilla sola es la Estrella Polar. Siempre señala el norte. Si le das la espalda..."

"...¡estaré mirando al sur!", dijo Lale emocionada.

Toda la noche aprendió del búho: que el sol sale por el este por la mañana y está más alto hacia el sur al mediodía, cómo giran los vientos con las estaciones, cómo los ríos bajan hasta el mar. Cuando amaneció, Lale abrió las alas.

De día voló guiándose por el sol, y de noche por las estrellas. Cruzó las montañas y, cuando se cansó sobre el mar, descansó en el mástil de un barco. Días después oyó a lo lejos un sonido conocido: ¡el castañeteo del pico de su madre! Su bandada estaba a la orilla de un lago cálido.

Su madre la envolvió con las alas. "¿Cómo nos has encontrado?", le preguntó.

Lale señaló el cielo. "Cuando la brújula de dentro se calló, aprendí a leer la de fuera."

Desde aquel año, en cada migración Lale volaba la primera de la bandada. Y cuando estallaba una tormenta, nunca se olvidaba de enseñar las estrellas a las cigüeñas jóvenes.$kitap$, 192) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
commit;
