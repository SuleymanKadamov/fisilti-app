-- Ömer Seyfettin — Kaşağı ve Diğer Hikâyeler: İngilizce, Özbekçe, Arapça, İspanyolca çeviriler
-- Tekrar çalıştırılabilir. Önce Türkçe dosyası (kasagi-ve-diger-hikayeler.sql) çalıştırılmış olmalı.
begin;
insert into public.editions (book_id, lang, title) values ('kasagi-ve-diger-hikayeler', 'es', $kitap$La almohaza y otros cuentos$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
delete from public.chapters where book_id = 'kasagi-ve-diger-hikayeler' and lang = 'es' and idx >= 16;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'es', 0, $kitap$La almohaza$kitap$, $kitap$Mientras jugábamos en el patio del establo, oíamos abajo el murmullo melancólico del arroyo que corría escondido bajo los sauces plateados. Nuestra casa parecía perdida detrás de los grandes castaños de la cerca interior. Como mi madre se había ido a Estambul, mi hermano Hasan, un año menor que yo, y yo ya no nos separábamos de Dadaruh. Era el mozo de cuadra de mi padre, un hombre viejo. Por la mañana temprano corríamos al establo. Lo que más queríamos eran los caballos. Llevarlos al agua con Dadaruh, montar en sus lomos desnudos, ¡qué placer inagotable! Hasan tenía miedo y no podía montar solo. Dadaruh lo sentaba delante de él. Echar cebada en los morrales, llenar los pesebres de heno, sacar el estiércol nos gustaba más que cualquier juego divertido. Y sobre todo la almohaza... Eso era lo mejor. En cuanto Dadaruh tomaba la almohaza en la mano y se ponía a trabajar, igualito que... tic... tic... tic... igualito que un reloj... yo no podía quedarme quieto:

—¡Yo también lo haré! —me empeñaba.

Entonces Dadaruh me subía al lomo de Tosun, me ponía la almohaza en la mano,

—¡Vamos, hazlo! —decía.

Yo frotaba aquella herramienta de hierro sobre el animal, pero no conseguía sacar aquel tictac armonioso.

—¿Mueve la cola?

—La mueve.

—¿A ver?..

Me inclinaba, me estiraba. Pero desde la grupa del caballo no se veía la cola.

Cada mañana, nada más llegar al establo,

—Dadaruh, yo voy a cepillar a los caballos —decía.

—No puedes.

—¿Por qué?

—Porque todavía eres pequeño...

—Lo haré.

—Primero crece.

—¿Cuándo?

—Cuando seas tan alto como un caballo.

—.....

De todas las tareas del establo y de los caballos, lo único que no lograba hacer era pasar la almohaza. Mi estatura no llegaba ni a la barriga del caballo. Y sin embargo era lo más agradable, lo más divertido. Era como si el tictac regular de la almohaza le gustara a Tosun; echaba las orejas hacia atrás y sacudía la cola como una enorme borla. Justo cuando el cepillado estaba por terminar, se ponía inquieto, y entonces Dadaruh le daba una palmada en la grupa con un «¡Hoyt..!» y empezaba a cepillar a los otros caballos. Un día me quedé solo. Hasan y Dadaruh habían bajado a la orilla del arroyo. Se despertó en mí un ansia de cepillar. Busqué la almohaza, no la encontré. En un rincón del establo Dadaruh tenía un cuartito sin ventanas. Entré allí. Busqué en los estantes. Miré entre las sillas de montar y demás. ¡Nada, nada! Debajo de la cama había un baúl de madera verde. Lo abrí. Por poco grito de alegría. La almohaza de alpaca que había venido entre los regalos que mi madre mandó de Estambul una semana antes relucía brillantísima. La agarré enseguida. Corrí junto a Tosun. Quise pasársela por la barriga. No se estaba quieto.

—¿Será que le duele? —dije.

Miré los dientes de aquella hermosa almohaza que brillaba como la plata. Eran muy afilados, muy puntiagudos. Para despuntarlos un poco empecé a frotarlos contra las piedras de la pared. Cuando los dientes quedaron estropeados, volví a probar. Tampoco ningún caballo se estaba quieto. Me enfadé. Fue como si quisiera desquitarme con la almohaza. Corrí a la fuente que estaba a diez pasos. Puse la almohaza sobre la piedra del abrevadero. Busqué la piedra más pesada que podía levantar del suelo y empecé a dejarla caer sobre ella una y otra vez. Aquella hermosa almohaza llegada de Estambul, que quizás Dadaruh ni se atrevía a usar, la aplasté, la hice pedazos. Después la tiré dentro del abrevadero.
Mi padre, cada mañana al salir, pasaba una vez por el establo y miraba por aquí y por allá. Ese día yo estaba otra vez solo en el establo. Hasan se había quedado en casa con nuestra criada Pervin. Mientras mi padre miraba la fuente, vio la almohaza rota dentro del abrevadero; le gritó a Dadaruh:

—¡Ven aquí!

Se me cortaba la respiración; no sé por qué, tenía muchísimo miedo. Dadaruh se quedó desconcertado; cuando apareció la almohaza rota, mi padre preguntó quién lo había hecho. Dadaruh:

—No lo sé —dijo.

Los ojos de mi padre se volvieron hacia mí, y antes de que preguntara nada:

—Hasan —dije.

—¿Hasan?

—Sí, ayer, mientras Dadaruh dormía, entró en el cuarto. La sacó del baúl. Luego la aplastó en la piedra del abrevadero.

—¿Por qué no se lo dijiste a Dadaruh?

—Estaba durmiendo.

—Llámalo, a ver.

—.....

Crucé la puerta de la cerca. Corrí por el camino sombreado hacia la casa. Llamé a Hasan. El pobre no sabía nada. Vino corriendo detrás de mí. Mi padre era muy severo. Una mirada suya bastaba para matarnos de miedo. Le dijo a Hasan:
—¡Si mientes, te pegaré!
—No mentiré.
—Muy bien, ¿por qué rompiste esta almohaza?
¡Hasan miró atónito la herramienta que tenía Dadaruh en la mano! Luego, sacudiendo su cabeza de pelo rubio:
—Yo no la rompí —dijo.
—No mientas, te digo.
—Yo no la rompí.
Mi padre otra vez:
—Di la verdad, no me enfadaré. Mentir es muy malo —dijo.
Hasan se obstinó en negarlo. Mi padre se enfureció. Fue hacia él y le dio una bofetada gritando «¡Mentiroso desvergonzado!».
—¡Llévatelo a casa; que no vuelva a pisar este lugar nunca más. Que se quede siempre con Pervin! —gritó.
Dadaruh tomó en brazos a mi hermano, que lloraba. Caminó hacia la puerta de la cerca. Desde entonces yo jugaba siempre solo en el establo. Hasan estaba preso en casa. Ni siquiera cuando volvió mi madre lo perdonaron. Siempre que tenía ocasión, mi padre decía «Ese mentiroso». Cada vez que Hasan recordaba la bofetada se echaba a llorar y apenas podía calmarse. Mi pobre madrecita jamás imaginó que yo pudiera haberlo calumniado. «¿No la habrá dejado ese tonto de Dadaruh bajo las patas de los caballos?», decía.

Al año siguiente, en verano, mi madre volvió a irse a Estambul. Nos quedamos solos. El establo seguía prohibido para Hasan. Por las noches, en la cama, me preguntaba qué hacían los caballos, si los potros habían crecido o no. Un día cayó enfermo de repente. Mandaron un caballo al pueblo. Vino el médico. «Crup», dijo. Las campesinas de la granja invadieron la casa. Traían unos pájaros, los degollaban y se los envolvían a mi hermano alrededor del cuello. Mi padre no se apartaba nunca de la cabecera de la cama.
Dadaruh estaba muy callado. Pervin lloraba a lágrima viva.

—¿Por qué lloras? —le pregunté.

—Tu hermano está enfermo.

—Se pondrá bien.

—No se pondrá bien.

—¿Entonces qué pasará?

—¡Tu hermano se va a morir! —dijo.

—¿Se va a morir?

Yo también me eché a llorar. Desde que él enfermó, yo dormía al lado de Pervin. Esa noche no pude dormir nada. En cuanto me adormecía, la imagen de Hasan aparecía ante mis ojos y lloraba frente a mí: «¡Calumniador! ¡Calumniador!».
Desperté a Pervin.

—Voy a ir con Hasan —dije.

—¿Por qué?

—Le voy a decir algo a mi padre.

—¿Qué le vas a decir?

—Que fui yo quien rompió la almohaza, eso le voy a decir.

—¿Qué almohaza?

—La del año pasado. ¿Te acuerdas, cuando mi padre se enfadó con Hasan...?

No pude terminar. Me ahogaba en hondos sollozos. Llorando, se lo conté todo a Pervin. Si se lo decía ahora a mi padre, Hasan también lo oiría y quizás me perdonaría.

—Se lo dirás mañana —dijo.

—No, iré ahora.

—Ahora tu padre duerme; díselo mañana por la mañana. Hasan también duerme. Le darás un beso, llorarás, y te perdonará.

—¡Está bien!

—¡Venga, ahora duérmete!

—.....

Tampoco pude cerrar los ojos hasta la mañana. Cuando apenas clareaba, desperté a Pervin. Me levanté. Tenía prisa por vaciar el veneno que llevaba dentro, el remordimiento. Por desgracia, mi pobre hermano inocente había muerto esa noche. En el vestíbulo vimos llorando al imán de la granja y a Dadaruh. Esperaban a que saliera mi padre.$kitap$, 524) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'es', 1, $kitap$El caftán de perlas rosadas$kitap$, $kitap$El fresco Diván de gran cúpula estaba hoy más tranquilo, más sombrío. Las luces primaverales azules, violetas y grisáceas que se filtraban por las ventanas se acumulaban y se espesaban en las verdes profundidades de sus azulejos. Los visires cansados, arrodillados sobre altos cojines de seda, miraban los bordados de colores de la alfombra que tenían delante, y los ojos apagados del viejo gran visir, que sujetaba su larga barba blanca con su mano delgada, se hundían en puntos inexistentes, como si pensara en cosas muy lejanas, muy oscuras.

—Hace falta un hombre valiente, pachás... —dijo—. Al enviado que él nos mandó, ahogado en hilos de oro, oro y diamantes, no le dejamos besar la mano de nuestro padishá; solo le permitimos besarle la rodilla. Sin duda él también intentará pagarnos con la misma moneda.

—Sin duda.

—Sin ninguna duda.

—Seguramente...

El gran visir, al comprender que los visires de la Cúpula eran por completo de su opinión, dijo más claramente lo que pensaba:

—¡Entonces el hombre que vaya como nuestro enviado tiene que ser muy valiente! Un hombre que no tema a la muerte. Que se oponga a cualquier acto que toque el honor del Estado. Que, por miedo a la muerte, no incline la cabeza ante los insultos que pueda sufrir...

—¡Sí!

—Desde luego, desde luego.

—Muy cierto...

El gran visir apoyó en la rodilla la mano con que se acariciaba la barba. Se enderezó. Levantó la cabeza. Miró uno por uno a los visires, cuyos brillantes penachos temblaban:

—Vamos, pues... Encontrad un hombre valiente —dijo—. Entre los secretarios, la escuela de palacio y el Diván no se me ocurre un hombre tan intrépido. Pensad vosotros también.

—..... Estoy perdido...

—.....

—.....

—.....

El Diván, pequeño y silencioso cerebro del inmenso Estado de un padishá devoto, amante de la paz y sereno, se puso a pensar.

¡Aquel enviado iba a ser mandado a Ismail el Safaví, que siete años después pagaría de un solo golpe todo su orgullo y todos sus crímenes bajo la terrible bofetada del destino llamada «Yavuz»! Bayezid el Santo, que había pasado sus años de príncipe más con los libros que montando a caballo, jugando al yerid o manejando armas, era de carácter sumamente apacible. Solo amaba la poesía, la sabiduría y la mística; odiaba la guerra y la lucha. Los visires creían que su mayor deber era no perturbar la calma de su amado padishá. Aun así, en las fronteras la pelea nunca cesaba. Las campañas de Bosnia, Valaquia, Karamán, Belgrado, Transilvania, Croacia y Venecia se sucedían; se conquistaban Modón, Corón, Zonchio y Santa Maura. Era como si la voluntad y el genio del Conquistador de Estambul no se apagaran ni siquiera en tiempos de su asceta sucesor —el que, nada más subir al trono, hizo romper la estatua de su padre porque «su sombra cae sobre el suelo», buscando ganar méritos—, sino que siguieran vivos como una llama inextinguible, como un espíritu eterno. Cuanto más se buscaba la paz, más problemas se amontonaban. Y sobre todo el Oriente... Se retorcía en sangre, en fuego, en tiranía. Sobre las ruinas de la derrumbada y extinta dinastía Akkoyunlu, el sah Ismail había fundado un reino vagabundo. Este sah rabioso, que no dejaba árbol en pie por donde pasaba y que, presa de un orgullo demente por haber vengado a su padre y a su abuelo Cüneyd, atacaba a diestro y siniestro con salvajadas inconcebibles. Este cruel sah, que en un banquete al que había invitado incluso a quienes se habían refugiado en él los arrojó como si fueran comida a grandes calderos hirviendo y los convirtió en fiambre, que bebía vino en el cráneo del soberano uzbeko al que había vencido, era de verdad un tirano sin igual en el mundo. Los visires cultos, serenos, bondadosos y piadosos del Diván de Bayezid no soportaban ni recordar sus salvajadas. Este tirano algún día violaría sin duda nuestra frontera e intentaría apoderarse de las provincias orientales. Todos lo sabían. El año anterior había pedido en matrimonio a la hija de Alaüddevle, señor de Dulkadir. Alaüddevle no le dio a su hija. Ismail, furioso por la afrenta de aquel rechazo, cruzó las tierras del padishá para vengarse. Entró en las indefensas tierras de Dulkadir y tomó las fortalezas de Diyarbekir y Harput. El hijo y los dos nietos de Alaüddevle, que habían huido a una montaña escarpada, cayeron prisioneros en sus manos. El sah Ismail hizo asar a aquellos desdichados al fuego como si fueran kebab. Se comió su carne como la de un cordero. Una salvajada así era algo nunca oído en Oriente. El padishá, que no quería la guerra, no hizo más que enviar un ejército a Ankara al mando de Yahya Pachá. Este sah era tan astuto como cruel. Pedía disculpas por haber pasado a tierra otomana y enviaba un embajador tras otro. El príncipe Yavuz, entonces gobernador de Trebisonda, no había podido tener paciencia como su padre: había cruzado la frontera de Tabriz, había saqueado todo hasta Bayburt y Erzincan, e incluso había capturado a Ibrahim, el hermano del sah. El embajador de Ismail se quejaba ahora también de esta agresión y repetía que su última incursión en tierra otomana no había sido contra el Estado del padishá, sino únicamente contra Alaüddevle. Y así, en el Diván no se encontraba un enviado adecuado para mandar a aquel advenedizo astuto, cruel y despiadado; porque aquel vagabundo, que se consideraba igual al sultán otomano e incluso se había erigido en conquistador de todo el Oriente, cometería sin duda muchas insolencias contra el hombre que representara al Estado ante él; y a quien respondiera a sus insolencias quizá lo empalaría, lo desollaría, lo mataría con una salvajada grosera inimaginable. El turbante de penacho rojo que estaba a la derecha del gran visir, inmóvil hasta entonces como una lápida, se movió. Se volvió lentamente hacia la izquierda:

—Yo conozco un hombre justo para esta embajada —dijo—. Su padre fue mi compañero, pero él no acepta cargos del Estado.

—¿Quién?

—Muhsin Çelebi.

El gran visir no conocía a aquel hombre. Preguntó:

—¿Vive aquí?

—Sí.

—¿A qué se dedica?

—Es algo rico. Pasa el tiempo leyendo. No lo conocéis, señor. Nunca trata con los grandes. No busca favores.

—¿Por qué?

—No lo sé, quizá porque «tiene su ocaso».

—Qué raro...

—Pero es muy valiente. No se aparta de lo justo. No le teme a la muerte. Ha combatido muchas veces en la guerra santa. Tiene cicatrices de espada en la cara.

—¿No nos serviría de enviado?

—No lo sé.

—Si pudiéramos verlo una vez...

—No sé si vendrá a vuestra presencia si lo llamáis.

—¿Cómo no va a venir?

—Pues no vendrá... No le debe nada al mundo. A sus ojos el sah y el mendigo son iguales.

—¿No ama a su Estado?

—Creo que sí.

—Entonces nosotros también lo llamaremos no para nosotros, sino para servir a su Estado.

—Probadlo, señor.

Aquella tarde el gran visir envió a su mayordomo a la casa de Muhsin Çelebi en Üsküdar. Le escribía que quería hablar con él de un asunto referente al Estado y a la nación, y que viniera al día siguiente sin falta y sin vacilar.

Después de la oración del alba, mientras el gran visir leía los papeles que le había dejado su secretario en una salita pequeña y en penumbra, de pesadas cortinas de tela india, en el selamlik de su palacio, le anunciaron que había llegado Muhsin Çelebi.

—Traedlo aquí —dijo.

No habían pasado dos minutos cuando por la puerta de nogal con incrustaciones de nácar entró un hombre corpulento, gallardo y alegre, de bigote poblado. Bajo sus finas cejas negras brillaban unos ojos grandes. La canana de su cintura estaba vacía. El gran visir, acostumbrado a las reverencias y postraciones de todos sus servidores, esperó un instante a que se arrojara a besarle el borde del manto. La borla del pesado fleco dorado del diván forrado de paño morado en que estaba sentado, que siempre se besaba, colgaba allí desconcertada como una pequeña cabeza hueca de oro. El gran visir no encontró nada que decir. Por primera vez en su vida veía a un hombre así, con el pecho hinchado hacia delante y la cabeza erguida. Hasta los visires de la Cúpula estaban doblados en dos en su presencia. Muhsin Çelebi preguntó con una voz de lo más natural:

—Habéis mandado llamarme, ¿qué tenéis que decirme, señor?

—Pues...

—Os escucho, señor.

—Anda, hijo mío, siéntate aquí...

Muhsin Çelebi, sin titubear, sin apuro, sin encogerse, se sentó con un movimiento de lo más natural en el cojín que le indicaron. El gran visir, que seguía mirando los papeles enrollados que tenía en las manos, se decía por dentro: «¿Qué clase de hombre es este? ¿Estará loco?». Y sin embargo... No. ¡Aquel çelebi era un hombre muy inteligente! Tenía fortuna suficiente para no necesitar de nadie, ni noble ni vil. Explotaba la gran lechería y la gran granja que había detrás del bosque de Çamlıca, vivía honradamente y no se inclinaba ante nadie. Cuidaba de los pobres, de los débiles, de los forasteros; en su mesa nunca faltaban invitados. Era piadoso, pero no fanático. Era de los que sentían en el corazón el amor a la fe, a la nación y al padishá. Comprendía la grandeza y la santidad de su Estado. Su único ideal era: «No postrarse ante nadie más que ante Dios, no ser siervo de un siervo»... Su saber y su perfección eran conocidos por todos. Ibn Kemal, al hablar de él, decía: «¡Él podría darme lecciones!». Era poeta. Pero aún no había escrito en su vida ni una sola casida laudatoria. Ni siquiera leía tales panegíricos... Había pasado de los cuarenta. Todavía no había tomado ninguno de los caminos de la fortuna que se abrían ante él. Sabía que al final de aquellos caminos luminosos, empedrados de oro, floridos de esmalte, semejantes al paraíso, había siempre «un mihrab de faldón sucio». La humanidad, a sus ojos, era muy alta, muy grande. El hombre era el vicario de Dios sobre la tierra. Dios había querido dar al hombre su propio carácter. El hombre estaba por encima de toda criatura. La adulación le sentaba muy bien al perro que lame los zapatos de su amo meneando la cola; pero al hombre... Muhsin Çelebi detestaba a los ambiciosos bufones que, tragándose toda humillación, trepaban doblados en dos a las cumbres de la fortuna, a los esclavos sin amor propio, a los cautivos inmundos que se arrastraban por el suelo como reptiles. Incluso se había vuelto huraño para no verlos. Solo en tiempos de guerra salía a la palestra para mandar las compañías de los Guraba. Su manera libre y natural de sentarse en su presencia sorprendió mucho al gran visir. Pero no lo enfadó:

—Queremos enviar un embajador a Tabriz. ¿Irías tú en nuestro nombre, hijo mío?

—¿Yo?

—Sí.

—¿A cuento de qué?

—Es que no encontramos un hombre como el que buscamos...

—Yo hasta ahora nunca he entrado en un cargo del Estado.

—¿Por qué no has entrado?

Muhsin Çelebi se detuvo un poco. Tragó saliva. Sonrió:

—Porque yo no inclino la cabeza, no beso manos ni faldones —dijo—; en cambio, los poderosos de nuestro tiempo, como todos han subido a sus puestos inclinando la cabeza, besando manos, faldones y hasta pies, con mil clases de adulación, hipocresía y servilismo, siempre reúnen a su alrededor a quienes repiten los actos feos de su pasado abyecto. Sus favoritos, sus compañeros, sus protegidos son todos hipócritas viles, aduladores inmorales, bufones sin honra, lisonjeros sin dignidad. En cuanto ven a un hombre valiente, recto, con amor propio, libre, que escucha la voz de su conciencia, enseguida le guardan rencor y trabajan para su ruina. ¿Por qué apuñalaron a Gedik Ahmed Pachá, mi pachá?

—....

El gran visir apretó lentamente los dientes. Entornó los ojos. Arrugó el papel que tenía en la mano. No conseguía enfadarse. Pero le vino a las mejillas un temblor, como cuando se enfadaba. Ni cuando era visir, ni siquiera cuando aún era beylerbey, ninguno de sus iguales había podido decirle algo tan directo a la cara. Volvió a pensar: «¿Estará loco?». Si no estaba loco... ¡Qué insolencia era aquella! ¿No era una insolencia de tal grado contraria al «orden del mundo»? Entornó aún más los ojos. Por dentro dijo: «Si mandara cortarle la cabeza...». Iba a abrir la boca para llamar a gritos a los porteros. De pronto oyó la voz profunda de su conciencia, que venía de un lugar que no se sabe dónde está: «¡Ahí lo tienes, tú también, como los que subieron por los caminos de la adulación, la hipocresía y el servilismo, no soportas una palabra libre y recta! ¡Tú también quieres tener delante no a un hombre valiente, sino a un perro que te lama los pies, a un bufón doblado bajo su vileza, a un miserable!». Abrió los ojos entornados. Dejó a su lado el papel que apretaba en el puño. Volvió a mirar a Muhsin Çelebi. La alta frente en cuyo centro brillaba la huella de una ancha herida de espada... las mejillas encendidas... el cuello blanco y grueso, recién afeitado... la nariz algo grande y aguileña... el fino turbante... se parecía exactamente a los retratos de los antiguos héroes que se ven en las páginas del Shahnameh. Sí, era un héroe vivo al que la espada, cuya herida se veía en su frente, no había logrado derribar. El justo gran visir no ahogó con la oscuridad de su orgullo la voz que resonaba en su alma. «He aquí exactamente el hombre que buscamos...», dijo. Un hombre tan intrépido tampoco podría soportar la afrenta hecha a su Estado y a su nación, ni podría decir «así sea» a los insultos que recibiera por miedo a la muerte. Movió levemente el turbante:

—Te enviaremos como embajador a Tabriz.

Muhsin Çelebi preguntó:

—Tenéis a vuestro lado tantos cancilleres, secretarios y maestros. ¿Por qué no elegís a uno de ellos?

—¿Sabes tú quién es ese malvado llamado sah Ismail?

—Lo sé.

—¿Amas a tu Estado?

—Lo amo.

El sabio gran visir se enderezó. Se recostó:

—Muy bien, entonces —dijo—: ese malvado no acepta la regla de que «al embajador no se le hace daño». Pretende rivalizar con nosotros. Lo que no pudo hacernos en el campo de batalla quiere hacérselo al embajador que enviemos. Quizá lo ejecute con tormentos. Porque no teme a Dios. Y sin embargo, la afrenta hecha a nuestro embajador es una afrenta a nuestro Estado. Necesitamos un hombre que, ante el insulto, no tema por su cabeza... que devuelva ese mismo insulto a ese malvado... ¡Si amas a tu Estado, aceptarás este sacrificio!

Muhsin Çelebi no lo pensó en absoluto:

—Acepto, señor, pero con una condición —dijo.

—¿Cuál?

—Puesto que esto es un sacrificio, un sacrificio no se hace por paga. Se hace desinteresadamente. Un sacrificio hecho por el Estado a cambio de paga, sea lo que sea, no es en realidad más que una ganancia personal. Yo no quiero sueldo, ni cargo, ni paga ni nada parecido. Prestaré este servicio a título honorario. ¡Esa es mi condición!

—Pero, hijo mío, ¿cómo va a ser eso? Su embajador iba vestido con gran riqueza. Sus caballos y sus criados eran perfectos. Los caballos, los criados y la ropa de nuestro embajador deben ser aún más magníficos, aún más ricos. Para eso tenemos que darte sin falta unos cuantos miles de monedas de oro del tesoro.

Muhsin Çelebi se volvió. Miró hacia el suelo. Luego levantó la cabeza:

—No —dijo—, no tomaré del tesoro ni una moneda. Los caballos con magníficos arreos y los criados engalanados que hagan falta los costearé con mi propio dinero. Incluso...

—.....

El gran visir abrió los ojos.

—... Incluso llevaré sobre la espalda algo valiosísimo como el sah Ismail no ha visto en su vida.

—¿Qué llevarás?

—Compraré el «Caftán de perlas rosadas» de la tienda de Toroğlu el bordador en oro, cuyo brocado viene de la India y cuyos adornos vienen de Venecia.

—¿Qué...? ¿Dónde vas a encontrar tanto dinero, hijo mío?

El gran visir tenía todo el derecho a asombrarse. No había nadie en Estambul que no hubiera oído hablar de aquel caftán terminado un mes antes y bordado entero con las más raras perlas rosadas. Cada vez que visires y embajadores acudían a Toroğlu para comprarlo como regalo para el padishá, él subía el precio. Muhsin Çelebi explicó cómo compraría el famoso caftán:

—Empeñaré mi granja, mi lechería y mi casa; reuniré de los mercaderes un préstamo de diez mil monedas de oro. Dos mil las gastaré en caballos y criados. Con las ocho mil restantes compraré ese caftán.

Al gran visir no le pareció sensato:

—Cuando vuelvas, ese caftán no te servirá de nada. Es solo un instrumento de pompa. Perderás tus bienes. Caerás en la pobreza.

—No. Seis meses después, Toroğlu me volverá a comprar por siete mil el caftán que yo compre por ocho mil. Con siete mil rescataré mi granja. Si no puedo pagar el resto de mis deudas, que la lechería que me dejó mi padre sea sacrificada por el Estado... No siempre se ha de tomar del Estado... ¡También hay que darle un poco!

—......

Cuanto más hablaba con Muhsin Çelebi, más crecía el asombro del gran visir. Se le alivió el corazón. He aquí que se había encontrado al hombre justo para enviar a poner en su sitio a un soberano advenedizo e insolente. Reía y movía su pesado turbante. Los señores refinados, cobardes y calculadores del Diván amaban mucho su vida y sus bienes. Si se hubiera enviado como embajador a uno de ellos, habría aceptado cualquier afrenta que se le hiciera, pensando más en la recompensa que recibiría que en la dignidad de su Estado. El gran visir quiso retener también a Muhsin Çelebi a comer. No lo consiguió; cuando se marchaba, lo acompañó hasta el vestíbulo.

......En seis meses Muhsin Çelebi empeñó su gran granja, su lechería, su casa, su tienda, su jardín y su huerto. Reunió dinero de los mercaderes. Equipó a sus caballos y a sus criados. Todo ello era de verdad magnífico como nunca se había visto. Compró también a Toroğlu el famoso Caftán de perlas rosadas, con la condición de devolverlo por siete mil al regresar. Dejó a su joven esposa y a sus dos hijos pequeños en casa de un pariente. Les dio la manutención de seis meses. Luego, guardando en el pecho la carta del padishá, se puso en camino. A medida que avanzaba de posta en posta, la pompa y el esplendor de este nuevo embajador, y sobre todo la fama de su caftán de perlas, atravesaban toda Anatolia y se desbordaban hasta las tierras del sah Ismail. Un día Muhsin Çelebi entró con gran magnificencia en la fortaleza de Tabriz. La gente de aquella pequeña capital, prendada de los adornos, el lujo, los colores y las joyas, se quedó asombrada al ver el caftán del embajador de Estambul. La ciudad, el palacio, todos los consejos se llenaron con la historia del caftán. El sah Ismail solo había oído hablar de la «Perla rosada» en los cuentos y todavía no había visto cómo era. Sintió en su alma un profundo rencor contra aquel embajador rico que poseía algo que él aún no había visto. Decidió aplastarlo bajo la humillación. Antes de recibirlo, hizo apostar a sus verdugos detrás del trono. Mandó retirar los cojines de brocado y las alfombras de oración de seda que había delante del trono. A su derecha estaban sus visires; a su izquierda, sus guerreros.

...Muhsin Çelebi entró con paso libre por la puerta abierta de ancho arco de pórfido. Avanzó. Llevaba la cabeza alta como siempre, el pecho adelantado como siempre. Besó la carta imperial que sacó del pecho. Se la llevó a la cabeza. Luego se la tendió al sah, que estaba posado sobre el trono de oro con la calma extraña de un ave de presa, como envuelto en montones de seda roja, verde, azul y morada, atado con hilos de oro, penachos y estandartes. El sah, a quien no le habían besado el pie, se puso lívido de furia. Desapareció el blanco de sus ojos. Tomó la carta. Muhsin Çelebi, al apartarse de delante del trono, miró a su alrededor. No había dónde sentarse. Sonrió. Se dijo por dentro: «Parece que quieren tenerme de pie a la fuerza, en actitud de reverencia...». Pensó un instante. ¿Cómo debía responder a este insulto? En el acto se quitó de la espalda el Caftán de perlas rosadas. Lo extendió en el suelo, delante del trono. El sah Ismail, sus visires y sus comandantes se quedaron pasmados, mirando asombrados. Luego se sentó con las piernas cruzadas sobre aquel caftán preciosísimo. Con una voz potente que hizo resonar la cúpula puntiaguda, pintada con finos gigantes y dragones, y los arcos dorados, gritó:

—¡El gran padishá cuya carta he entregado es del linaje de Oğuz Kara Han! —clamó—. Desde que el mundo fue creado, ninguno de sus antepasados ha sido siervo. Todos fueron padishás, todos fueron janes. El embajador de un padishá cuyos antepasados son soberanos desde la creación no se queda de pie, sumiso, ante ningún padishá extranjero. Porque no hay en el mundo padishá tan noble como el suyo.

Porque...
A medida que Muhsin Çelebi gritaba su rudo discurso en turco, el sah, que no sabía persa, se ponía rojo, amarillo, morado, y la carta que tenía en la mano, que no conseguía abrir de la emoción, temblaba sin parar. Los verdugos detrás de su trono habían desenvainado las espadas. Muhsin Çelebi gritó y clamó. Los cortesanos, los visires, los verdugos y los guerreros se asombraban de la paciencia y el aguante de su soberano. Incluso algunos de ellos empezaron a murmurar. Cuando Muhsin Çelebi terminó de hablar, no pidió permiso ni nada; se levantó. Caminó hacia la puerta. El sah Ismail se había quedado helado, convertido en piedra. Su orgullo, que se rompería en Chaldirán, se había derretido hoy bajo la mirada ardiente de aquel único turco. Al salir, Muhsin Çelebi les dijo a los cortesanos, que estaban helados de asombro como su señor:

—Dadle a ese su caftán —dijo.

Uno de los guerreros corrió. Recogió el caftán extendido delante del trono. Alcanzó al embajador turco:

—Tened. Olvidáis vuestro caftán.

Muhsin Çelebi se detuvo y rio. Volviéndose hacia la puerta por la que había salido, dijo en voz alta para que lo oyera el sah:

—No, no lo olvido. Os lo dejo. En vuestro palacio no tenéis alfombra ni cojín donde sentar al embajador de un gran padishá... Además, un turco no vuelve a echarse a la espalda lo que ha extendido en el suelo... ¿No lo sabéis? —dijo.

...Regresó al galope, día y noche, por los caminos por los que había ido. Cuando entró en Üsküdar, a Muhsin Çelebi no le quedaba en el bolsillo ni una sola moneda. Les dijo a sus criados engalanados:

—¡Hijos míos! Los caballos que montáis, sus gualdrapas, sus arreos, la ropa que lleváis puesta, los puñales enjoyados de vuestra cintura, os los regalo. ¿Me dais por saldado lo que os debo?

—Os lo damos.

—Os lo damos.

—Como la blanca leche de nuestra madre.

Cuando obtuvo su respuesta, los despidió. Respiró hondo. Sin pasar por su casa, corrió a la orilla del mar. Saltó a una barca. Fue a la mansión del gran visir. Le dijo que había entregado la carta al sah, que no había sufrido ninguna afrenta, que sin dignarse a pedir permiso al sah se había levantado sin avisar y había vuelto a Estambul. El gran visir, por lo demás, estaba completamente seguro de que cumpliría su deber como era debido. Le preguntó algunas cosas sobre los caminos, los señores feudales y las tribus. Cuando el çelebi se levantó para retirarse:

—Quiero comprarlo, hijo mío, ¿está aquí tu caftán? —dijo.

—No, no lo he traído.

—¿Lo vendiste en Persia?

—No, no lo vendí.

—¿Te lo robaron?

—No.

—¿Entonces qué hiciste con él?

—¡Nada!

El gran visir insistió, preguntó una y otra vez. No hubo manera de que entendiera qué había sido del caftán. Muhsin Çelebi no tenía el alma tan pequeña como para enorgullecerse de lo que había hecho. Aquella tarde volvió a Üsküdar. Al día siguiente tampoco le dijo a Toroğlu el bordador, que fue a buscarlo para recomprar el caftán por siete mil monedas de oro, qué había hecho con él. En la curiosa Estambul nadie pudo saber nunca «cómo, dónde y por qué» se había dejado el famoso Caftán de perlas rosadas. La aventura del palacio de Tabriz se mezcló con la oscuridad de la historia y se volvió un secreto. Pero el antes rico Muhsin Çelebi no pudo pagar las deudas que había contraído por aquel caftán ni rescatar su granja, su lechería y sus rentas. Vendiendo el caballo y los arreos enjoyados que le quedaban de la embajada, compró un huertecito diminuto en Kuzguncuk. Lo sembró y lo cosechó. Ganó el pan de su mujer y de sus hijos. Hasta su muerte vendió verduras en el mercado de Üsküdar. Llevó una vida muy pobre, muy amarga, muy llena de privaciones. ¡Pero aun así ni se inclinó ante nadie ni se dejó halagar en vano charlando sobre el sacrificio que había demostrado al tirar al suelo toda su fortuna en un solo instante!$kitap$, 1692) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'es', 2, $kitap$El precio de sangre$kitap$, $kitap$Koca Ali, que trabajaba solo día y noche echando chispas en su taller, sin otra entrada de luz que su estrecha puerta, se parecía exactamente a un león amaestrado metido en una jaula. Era un luchador alto, de garras enormes, brazos gruesos y hombros anchos. Desde hacía diez años, las hojas de espada que forjaba con hierro bruto en aquella guarida oscura habían ganado gran fama en toda Anatolia, en toda Rumelia y a lo largo de las fronteras. Incluso en Estambul los jenízaros buscaban el sello «Obra del maestro Ali» en los puñales, las dagas y los yataganes que iban a comprar. Él sabía darle al acero un «doble temple». No ya sus espadas largas, sino hasta los cuchillos cortísimos que hacía, se doblaban en dos y aun así no se rompían. «Dar el doble temple» era un secreto de su oficio que solo le pertenecía a él. No tomaba aprendiz, no hablaba mucho con nadie, no salía de su taller, trabajaba sin parar. Era soltero. No tenía parientes ni familia. Era forastero en la ciudad. No sabía hablar de otra cosa que de espadas, hierro, acero y fuego; no regateaba, tomaba lo que le dieran los clientes. Solo en tiempos de guerra apagaba la fragua, cerraba con llave la puerta del taller y desaparecía; después de la guerra volvía a aparecer. En la ciudad se contaban muchas historias sobre él. Unos decían «un señor que escapó de las manos del verdugo», otros «un pobre extraño que dejó el mundo antes de tiempo porque murió su amada». Por la mirada altiva de sus magníficos ojos negros, sus modales finos, su calma orgullosa y sus palabras bien medidas, estaba claro que no era un hombre cualquiera... Pero ¿quién era? ¿De dónde era? ¿De dónde había venido? Nadie lo sabía. La gente lo quería. Que hubiera en la ciudad un maestro tan famoso era para todos un orgullo especial.

—Nuestro Ali...

—Nuestro gran maestro...

—No hay otro igual en el mundo...

—¡Él guarda el secreto de Zulfiqar!.. —decían.

Koca Ali no había aprendido de nadie el arte con que adelgazaba como una hoja de maíz y ablandaba como el papel los hierros más gruesos y más duros; lo había descubierto él solo. Cuando tenía apenas doce años, a su padre, un severo beylerbey, le cortaron la cabeza, y él quedó huérfano. Su tío era muy rico. Era un visir lleno de pompa. Lo acogió. Quiso que estudiara. Tal vez lo criaría en la corte del Estado y lo elevaría a altos cargos. Pero en el carácter de Ali la posibilidad de «quedar en deuda con otro» le provocaba un dolor profundo. «Yo no me inclinaré ante nadie», dijo. Una noche huyó de la mansión de su tío. Como un vagabundo sin nombre cruzó montes, colinas y valles. Recorrió tierras cuyo nombre no conocía. Por fin, en Erzurum, entró a trabajar con un viejo herrero. Hasta los treinta años no quedó ciudad de Anatolia por la que no pasara. No se inclinó ante nadie. No quedó en deuda con nadie. Sacó su pan de la piedra. Lo ganó con el sudor de su frente. Trabajó mucho. Creó obras sin igual. Se conformó con muy poca ganancia. Como todo inventor que lleva dentro una llama del «fuego sagrado», no trabajaba por dinero, sino por su arte, por el gusto de su arte. «Darle al acero el doble temple» era su pasión. Cuando iba a las guerras como voluntario y oía entre los jenízaros, los sipahis y los sekbanes alabar la obra del «maestro Ali», sentía un placer espiritual indescriptible. Si trabajaba así sin descanso hasta morir, haría para varios miles más de guerreros de la fe espadas irrompibles, yataganes de acero que despedazaban escudos, dagas pesadas que cortaban corazas. Cada vez que lo pensaba sonreía, el corazón le latía dulcemente y, con un impulso que le brotaba del alma, encendía millones de chispas sobre el yunque.

—¡Tac!

—¡Tac, tac!...

—¡Tac, tac!

Y hoy también había trabajado diez horas sin parar desde la oración del alba. Sumergió la hoja curva que había forjado en el barril de agua que estaba junto al yunque. Miró el fuego de la fragua, que empezaba a apagarse. Con la mano que había soltado el martillo se secó el sudor. Se volvió hacia la puerta. En la pequeña mezquita de enfrente se cantaba tristemente la llamada a la oración del atardecer; en el nido de lo alto de su chimenea las cigüeñas castañeteaban sin fin. Aún conservaba la ablución de la tarde. Solo se lavó las manos. Se las secó. Se bajó las mangas. Se echó la chaqueta al hombro. Salió. Tiró bien de la puerta. No veía necesidad de cerrarla con llave. Caminó por la larga plaza hacia la mezquita... A aquel modesto templo a las afueras de la ciudad acudían siempre los pobres. Su minarete era una ventanita que daba a la calle. El almuédano sacaba por allí la cabeza y lanzaba su llamada.

Al entrar en la mezquita, Koca Ali vio más gente que nunca. Aunque siempre se encendían tres candiles, esa noche ardían todos, como en Ramadán. Aún no se habían formado las filas de la oración. Se agachó junto a la puerta. Prestó oído de mala gana a las palabras de los que hablaban en voz baja a su lado. Oyó que habían llegado de Konya dos derviches errantes y que recitarían el Masnavi hasta la oración de la noche.

Terminada la oración del atardecer, parte de los fieles salió.

Koca Ali no se movió de su sitio. De todos modos le dolía un poco la cabeza. «Escucharé el Masnavi y me despejaré», se dijo. En una gran paz de corazón quedó arrobado por las melodías estremecedoras de los dos derviches errantes. Como todo enamorado, también su corazón tenía una capacidad infinita de éxtasis, emoción y arrebato. Se desbordaba con el menor motivo. La armonía de otro mundo de aquella lengua cuyo sentido no entendía le hizo hervir la sangre serena como un hondo remolino oculto bajo las aguas. Todo él temblaba con una sacudida sin causa, y era como si un sollozo imposible de arrancar se le atascara en la garganta. Cuando salió de la mezquita tras la oración de la noche, no pudo entrar directamente en su taller. Caminó. No tenía sueño. Era una noche de verano tibia y estrellada. La Vía Láctea se extendía de un extremo a otro del cielo como una nube infinita de polvo de oro amarillo. Caminó y caminó. Se detuvo en el puente de madera por donde pasaba el camino que iba de la ciudad a las lecherías. Se apoyó en la baranda. Las estrellas reflejadas en el fondo del ancho arroyo brillaban y murmuraban como guijarros de luz. En los oscuros sauces redondos de las orillas cantaban los ruiseñores. Se abstrajo y se fue. Durante horas no se movió. Oía las armonías que las melodías escuchadas habían dejado en su alma y quedaba arrobado como en la mezquita. De pronto, a su espalda, una voz:

—¿Quién va?...

gritó.

—....

Despertó del dulce mundo en que se había sumido. Se volvió. Dos o tres bultos oscuros avanzaban desde el otro extremo del puente. Sin querer respondió:

—¡No es ningún extraño!

—¿Quién eres?

—Ali...

—¿Qué Ali?

—.....

Las sombras se acercaron. Cuando estaban a un paso, lo reconocieron por la ropa:

—¡Koca Ali... Si es Koca Ali, hombre!

—....

—¿Eres tú, maestro Ali?

—¡Soy yo!

—¿Qué buscas por aquí a estas horas?

—Nada...

—¿Cómo que nada? ¡¿Se te ha caído el martillo al agua o qué?!...

—¡!....

Eran los hombres del subaşı de la ciudad, los guardias. Hacían la ronda. No supo qué responder. A ojos de la gente honrada, aquellos vagabundos que tragaban opio por las noches daban más miedo que los ladrones y los maleantes. Si pillaban a alguien que no fuera de los suyos paseando fuera, lo molían a palos. Pero a él no lo trataron mal. El jefe de los guardias:

—Maestro Ali, ¿te has vuelto loco? —dijo.

—No...

—¿No sabes que nuestro agá no consiente que nadie ande por la calle, no ya cerca de medianoche, sino incluso después de la oración de la noche, y menos aún así, en las afueras?

—Lo sé.

—Pues ¿qué buscas por aquí?

—Nada...

—¿Cómo que nada?..

—.....

Koca Ali volvió a no responder. Los guardias sabían que era un hombre honrado. No lo maltrataron. Solo le dijeron:

—Anda, vete a tu sitio, no andes paseando...

Koca Ali, que volvía deprisa por donde había venido, repetía en su alma la armonía que había escuchado poco antes.
Los ruiseñores cantaban agudamente; a lo lejos ladraban los perros de las lecherías. No se cruzó con nadie en la calle. Al llegar delante de su taller se detuvo. La cigüeña de la chimenea no se había dormido; estaba de pie como un fantasma amortajado. La puerta estaba entornada. Recordó que la había cerrado bien al salir:

—Qué raro, la habrá abierto el viento...

dijo. En su taller no tenía nada de valor aparte del yunque y el martillo. Y tampoco valía la pena robarlos. A nadie le servían como para que un ladrón se tomara la molestia de llevárselos...

Echó el cerrojo por dentro. La intromisión de los guardias lo había fastidiado. Vivir en la ciudad también era una especie de cautiverio. Y sin embargo, en lo alto de un monte, en una aldea, su oficio no tendría salida. De pronto sintió un gran cansancio. Le dio pereza encender el candil. A tientas subió a la tarima baja que quedaba a la izquierda de la fragua. Se tendió en su camita, que no era más que una gran piel de oso.

Se despertó sobresaltado. Llamaban a su puerta. Aturdido de sueño:

—¿Quién es? —gritó.

—Abre, rápido.

Ya era de día. Por las rendijas de la puerta brillaban líneas de luz blanquísima. Él nunca se quedaba dormido así; se despertaba antes de que saliera el sol. Se incorporó. Saltó de la tarima. Caminó sin encontrar los zapatos. Descorrió el cerrojo de un tirón. En la luz que llenó el taller al abrirse de golpe la puerta, vio al jefe de los guardias, de bigote poblado y alto turbante. Detrás estaban sus jóvenes ayudantes, con gorros de fieltro y un par de puñales cada uno. Los miró a la cara como diciendo «¿Qué pasa?». El jefe de los guardias:

—¡Maestro Ali, vamos a registrar el taller! —dijo.

Koca Ali preguntó, desconcertado:

—¿Por qué?...

—Esta noche ha habido un robo en la lechería de Budak Bey.

—¿Y a mí qué?...

—Precisamente por eso vamos a registrar el taller.

—¿Qué tengo yo que ver con ese robo?

—Los ladrones degollaron bajo el puente un cordero que robaron. Se llevaron el dinero de las bolsas de cuero y dejaron una allí.

—¿Y a mí qué?...

—Y esta mañana encontramos una de esas bolsas delante de tu taller. Y además... Mira este umbral. ¡Hay manchas de sangre!

Koca Ali, con los ojos deslumbrados, miró el umbral limpio de su puerta. En efecto, había restregada una mancha de sangre del tamaño de una mano. Mientras él miraba absorto aquella mancha roja, el guardia del bigote poblado:

—Además, anoche, muy tarde, te vi en el puente. ¿Qué buscabas allí? —dijo.

—...

Koca Ali volvió a no encontrar respuesta que dar. Bajó la vista:

—Registrad...

dijo, y se echó hacia atrás. El guardia y sus ayudantes entraron en el taller. Uno de los ayudantes, al pasar junto al yunque, gritó:

—¡Ay! ¡Aquí está, aquí...!

—¡!..

Koca Ali volvió sin querer los ojos hacia donde miraba el guardia. Vio una piel recién desollada. Se quedó atónito. Los ayudantes levantaron enseguida la piel del suelo. La extendieron. Aún estaba húmeda. Miraban ya a su agá, ya a la cara del culpable. El jefe de los guardias, enfurecido, preguntó:

—¿Dónde has escondido el dinero que robaste?

—Yo no he robado dinero.

—No lo niegues: aquí está la piel del cordero, aparecida en tu taller.

—Yo no puse esa piel aquí.

—¿Entonces quién la puso?

—No lo sé.

Koca Ali, de todos modos, no sabía decir muchas palabras. Cuando lo llevaron ante el subaşı tampoco supo explicar qué buscaba en el puente tan tarde por la noche. Todas las pruebas que encontraron los guardias resultaban en su contra. El dinero de quinientas ovejas que Budak Bey acababa de vender también había sido robado de la lechería. Dos ladrones fornidos habían atado bien fuerte al pastor que hacía guardia. Luego lo habían apaleado hasta casi matarlo, e incluso le habían roto un brazo para torturarlo. Al día siguiente, ante el juez, aquel pastor dijo que uno de los ladrones se parecía a Koca Ali. Que no hubiera vuelto a su taller hasta tarde por la noche, que la piel apareciera en el taller y una de las bolsas de dinero delante de su puerta bastó para acusar a Koca Ali. Por mucho que lo negara, el robo no admitía otra explicación. Además, las autoridades ni siquiera sabían de dónde había venido ni de dónde era.

Se decidió que le cortaran el brazo izquierdo.

Al oír la sentencia, Koca Ali palideció por primera vez en su vida. Se mordió los labios. No había más remedio que aceptarla... Tambaleándose, se puso en pie. Con voz firme le dijo al juez:

—¡Dejadme el brazo, cortadme la cabeza!

Así suplicó. Era el primer ruego de su vida. Pero el viejo juez era muy justo:

—No, hijo mío —dijo—, tú no has matado a nadie. Si hubieras matado al pastor, entonces perderías la cabeza. El castigo es según la culpa. Tú solo has robado. Se te cortará el brazo. Así lo exige el derecho. Donde corta la ley sagrada, no duele...

—...

El brazo de Koca Ali valía mucho más que su cabeza. Gracias a esos dos brazos daba al acero el «doble temple»; gracias a esas dos manos hacía, para los miles de guerreros que combatían en las fronteras, espadas ligeras como plumas que rompían escudos de acero, rasgaban corazas pesadas y partían en dos los yelmos de hierro; trabajaba casi a cambio de nada, por amor de Dios.

Lo encerraron bajo el cuarto de los guardias, en la Puerta del Agá. Allí esperaba el día del castigo sin decir palabra, pensando que, manco, ya no podría golpear con el martillo sobre el yunque, sintiendo el duelo de un creyente cuyo dios ha muerto. No tenía ni un céntimo para pagar el precio de sangre de su brazo... Hasta entonces nunca había trabajado por dinero.

...Toda la gente de la ciudad se compadeció de que le cortaran el brazo a un maestro tan hábil como Koca Ali. Ni las conciencias más insensibles soportaban que un hombre tan apuesto, valiente, trabajador, fuerte y hermoso se arrastrara lisiado hasta su muerte.

Así de querido era por todos.

Los sipahis se pusieron de acuerdo para salvar a aquel hombre que les forjaba espadas tan baratas. Acudieron a Hacı Mehmed, el hombre más rico de la ciudad; aunque poseía tantas riquezas como Creso, era tacaño en extremo. Todavía trabajaba de carnicero en una tiendecita del mercado de la ciudad. Lo pensó y lo repensó; se hizo de rogar. Torció el gesto. Sacudió la cabeza. Pero había que llevarse bien con los sipahis.

—Ya que vosotros lo queréis —dijo—, yo también pagaré el precio de sangre por su brazo. Pero con una condición...

—¿Cuál? —preguntaron.

—Id a decírselo. Si acepta servirme gratis como criado y aprendiz hasta que yo muera...

—Muy bien, muy bien...

...Los sipahis corrieron a la Puerta del Agá. Le contaron a Koca Ali la propuesta de Hacı el Carnicero. Él alegó primero que «no sabía nada de carnicería». No quería aceptar. Los sipahis insistieron: «¡Anda ya, hombre! ¿Es la carnicería un oficio? Has visto tantas guerras. Has blandido la espada. ¿No vas a poder tumbar en el suelo un cordero atado y degollarlo?». «Ser siervo de un siervo», «quedar en deuda con alguien» en este mundo pasajero, era el más pesado de los tormentos.

Cuando aún era muy joven, ni siquiera había podido soportar la bondad de su tío el visir; había huido del hogar familiar para no quedar en deuda y se había lanzado a tierras extrañas. ¡Y ahora, mira de quién iba a hacerlo esclavo su ciega fortuna!

Los sipahis decían: «Hacı ya pasa de los setenta... ¿Cuánto más va a vivir, al fin y al cabo?... Cuando muera, volverás a ser libre y nos harás espadas. ¡Venga, no lo pienses, maestro, no lo pienses!».

El día en que Hacı el Carnicero contó al juez el precio de sangre del brazo que iban a cortar, se llevó a Koca Ali tras de sí. Lo llevó a su tienda. Aquel hombre era un viejo de lo más quisquilloso, de lo más avinagrado, de lo más asqueroso. Refunfuñaba sin parar. Por tacaño nunca había podido conservar un criado ni un aprendiz. En cuanto tuvo a Koca Ali en sus manos, instaló un banco en un rincón de la tienda. Le puso encima un cojín. Se sentó allí. Empezó a hacerle hacer todo. Pero todo... Cinco horas antes de la oración del alba lo mandaba traer de su lechería, a dos horas de la ciudad, las ovejas que se iban a vender ese día, se las hacía degollar, desollar, despiezar, vender... Hasta la oración del atardecer daba órdenes sin parar. Lo único que le daba al pobre era sopa de bulgur. A veces le arrojaba sus propias sobras como quien se las echa a un perro. Por las noches le hacía lavar la tienda de arriba abajo y, sin dejarlo dormir, lo mandaba a la lechería a traer ovejas para la mañana siguiente. Hasta la leña se la hacía cortar en el bosque, el agua se la hacía acarrear, todo trabajo, todo lo suyo se lo hacía hacer a él. Incluso le hizo limpiar el pozo negro del jardín de su casa.

Koca Ali habría podido aguantar años tantas fatigas con una sopa de bulgur hecha con agua sola. Pero no soportaba que Hacı el Carnicero le repitiera a cada momento el favor que le había hecho:

—¡Eh, Ali!... Yo pagué el precio de sangre de tu brazo. ¡Si no, te habrías quedado manco!...

Un día, dos días, tres días apretó los dientes. Trabajó sin parar. No durmió de noche. Corrió de día. Se mantuvo ante su amo con las manos cruzadas. Y otra vez:

—Yo pagué el precio de sangre de tu brazo.

—...

—Ahora estarías manco, ¿eh?...

—...

—Gracias a mí tienes brazo.

—...

Hacı el Carnicero había convertido aquellas palabras en su muletilla, casi como un «bien hecho». Tras cumplirse cada una de sus órdenes, torciendo su cara fea y escuálida de barba entrecana, lo miraba de arriba abajo con sus ojos azules y hundidos y le recordaba el precio que había pagado, como diciendo «¡No lo olvides, eres mi esclavo!». Koca Ali callaba, y sentía que se le desgarraba el corazón, que algo caliente se le extendía por el pecho, que le crujían las mandíbulas apretadas, que le latían las sienes. De noche no podía dormir; de día, mientras trabajaba, mientras iba y venía de la lechería, mientras desollaba ovejas en el matadero, mientras cortaba carne para los clientes, pensaba «¿Qué haré, qué haré?» y no se decidía por nada. ¿Qué era aquella desgracia que le había caído encima cuando él solo quería vivir contento, sin inclinarse ante nadie en el mundo, por la dicha de su orgullo?

Su honor no le permitía huir.

Entonces sí que habría cometido un robo de verdad.

Pero soportar que aquel tipo le echara en cara a cada rato lo que había hecho... era mucho más difícil que la muerte, mucho más amargo que la muerte, mucho más pesado que la muerte...

Se cumplía justo una semana desde que era esclavo de Hacı el Carnicero. Era viernes. Otra vez había ido temprano a la lechería, había traído las ovejas, las había desollado en el matadero y las había colgado en los ganchos de la tienda. Afilaba las cuchillas en la gran piedra negra y grasienta a la izquierda del mostrador, pensando una vez más «¿Qué haré, qué haré?» y mordiéndose los labios. Su amo aún no había llegado. Al terminar las cuchillas, empezó a afilar los cuchillos grandes. Estaba tan sumido en la ensoñación de «¿Qué haré, qué haré?»... que no oyó llegar al carnicero. De pronto la voz ronca del desgraciado le puso el corazón en la boca:

—¿Qué haces, tú?...

Se volvió. El amo estaba sentado en su rincón, fumando su pipa:

—Afilo los cuchillos —dijo.

—¡Ay, holgazán miserable!... ¿Qué has hecho desde la mañana?

No respondió. Miró y miró sin pestañear aquellos ojos pequeños, traidores, de serpiente, de párpados podridos. El viejo se enfadó ante aquella mirada amarga que no esperaba. Preguntó:

—¿Qué miras?

—...

Koca Ali no podía soltar palabra; miraba con una mirada aplastante a aquel hombre malvado que, aunque en una semana él le había hecho quizá cinco años de servicio sin descanso, no se avergonzaba de seguir insultándolo como «holgazán, miserable». Otra vez sentía como si el corazón se le desgarrara, algo caliente se le extendía por el pecho, las mandíbulas se le trababan, las sienes le palpitaban. En un instante aquel temblor cesó. Koca Ali abrió los ojos. ¿Cómo había aguantado aquello una semana? Se asombró. Hacı el Carnicero dejó la pipa a un lado. Como si se hubiera librado de pronto de la mirada pesada de su criado, refunfuñó:

—Parece que olvidas que fui yo quien pagó el precio de sangre de tu brazo —dijo—; si no fuera por mí, ahora estarías manco...

Koca Ali volvió a no responder. Sonrió amargamente. Se sonrojó. Luego, de golpe, palideció. Se volvió rápidamente. Agarró la mayor de las cuchillas que había afilado. Puso el brazo remangado sobre el alto tajo de picar. Dejó caer la pesada cuchilla que había levantado de tal manera que... En ese mismo instante sujetó el brazo cortado. Delante de Hacı el Carnicero, a quien los ojos se le salían de las órbitas por el horror de lo que veía:

—¡Toma, aquí tienes eso por lo que pagaste el precio de sangre! —gritó, y se lo arrojó con fuerza. Luego hizo un nudo apretado en la manga de su ropa que había quedado sin brazo. Salió de la tienda.

Igual que nadie en la ciudad supo nunca de dónde había venido, nadie supo tampoco adónde se fue.$kitap$, 1495) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'es', 3, $kitap$La falaka$kitap$, $kitap$De los recuerdos de la infancia

Cada mañana pasábamos, piando como una bandada de gorriones, por delante de las ruinosas cuadras de la gendarmería que había detrás de la Mezquita del Mercado. La escuela estaba un poco más allá, en medio de un patio bastante amplio de muros bajos. Era de una sola planta, y las sombras oscuras y entrelazadas de los grandes castaños que se alzaban a su alrededor cubrían todo su tejado. Antes incluso de cruzar la puerta del patio, echábamos un vistazo y sabíamos si el Maestro Efendi estaba o no:

«¿Ha venido Abdurrahman Çelebi, oye?»

«Ha venido, ha venido...»

Abdurrahman Çelebi era el viejo burro del Maestro Efendi. Un animal negro, malhumorado, terco... Cada mañana llegaba temprano a la escuela, como nosotros, y se quedaba hasta la tarde; comía despacito, en verano bajo los árboles y en invierno bajo el cobertizo de las abluciones de la izquierda, las brazadas de hierba que le traíamos de casa por turnos. Darle agua y cepillarlo era un privilegio en la escuela. Quien complacía al Maestro Efendi ganaba esa recompensa. A la puerta de la escuela se subía por una estrecha escalera de piedra. Al entrar, justo enfrente, estaba el atril del Maestro Efendi. Delante del atril colgaba la pesada falaka de correa negra, como un cañoncito, como un fusil terrible y extraño. Éramos cuarenta niños. Unos meses antes habían separado a las niñas de nosotros y se las habían llevado a otro sitio. No había división en clases ni nada. Leíamos el alfabeto, el Amme y todo a una sola voz, contábamos los números a una sola voz, cantábamos himnos a una sola voz. Todas nuestras lecciones eran la letra de una melodía común y monótona cuyo sentido nunca entendíamos.

El Maestro Efendi era un viejo alto, gritón y de barba blanca. En verano y en invierno se sentaba siempre en su sitio sin la túnica, con las mangas y las perneras remangadas, como si se dispusiera a hacer las abluciones. El ayudante, que por las tardes iba a barrer la Mezquita del Mercado y ya no volvía, era más joven. También hacía de almuédano. Nos vendía caramelos, garbanzos tostados, algarrobas, azufaifas, oleastros y demás.

Iba a esa escuela desde el día en que llegamos de Gönen. Pero de lecciones y cosas así no tenía ni idea. En cuanto empezábamos a leer a una sola voz, fuera lo que fuera, yo me sumaba y me ponía a gritar. ¡Mi mayor placer era sujetar la falaka!.. Pero un día vino el señor Juez con un hombre de cara seria, con levita y pantalón.

«¡El señor Gobernador! ¡El señor Gobernador!», dijeron.

Un hombre lampiño, moreno, alto y desabrido. En cuanto cruzó la puerta, a una señal del Maestro Efendi, todos nos pusimos de pie. Agitando la mano y la cabeza como si llamara a alguien, nos hizo sentar. Nos examinó uno por uno. Quiso que leyeran algunos de nosotros. Pero nosotros no sabíamos leer solos, sin el coro. Torció el gesto. Mirando al suelo, sacudió la cabeza. Luego clavó los ojos en la falaka que colgaba junto a la cabeza del Maestro Efendi. Miró y miró... Miró con atención, como si viera una falaka por primera vez en su vida. Se dio la vuelta y, al salir sin despedirse:

«¿Puede salir un momento, Maestro Efendi?», dijo.

El Maestro Efendi salió temblando, con los brazos cruzados por delante como quien está ante el tribunal. Salió al jardín detrás del señor Juez y del Gobernador. No sabíamos de qué hablaron fuera. Pero al día siguiente la falaka ya no estaba en su sitio.

«Han prohibido la falaka...», decían. ¡Al parecer el señor Gobernador la había prohibido!..

En cuanto desapareció el miedo a los palos, nosotros, los cuarenta niños, nos desmandamos y enloquecimos de tal manera que... No sabíamos lo que hacíamos; ya no escuchábamos en absoluto al maestro; le tirábamos garbanzos a la cara, le poníamos alfileres en el cojín, le escondíamos los zapatos y lo hacíamos buscarlos durante horas, rogarnos. Comprendiendo que sin palos no podría enseñarnos,
el Maestro Efendi sacó por fin un día otra vez la falaka. Pero no la colgó junto a su cabeza; la escondió detrás del cojín en que se sentaba. Eso sí, ahora al que hacía alguna falta le pegaba peor que antes.

Lo recuerdo bien: cuarenta niños, todos aliados. Entre nosotros no había chivatos; actuábamos contra el Maestro Efendi como un solo cuerpo. Un día, en el jardín, nos pusimos de acuerdo. Dentro, todos empezamos a bostezar a la vez. El Maestro Efendi también empezó a bostezar. El pobre viejo se quedó dormido. Entonces nos levantamos, cogimos la cajita de rapé que había sobre el atril y todos tomamos un pellizco. En toda la escuela se armó un estornudar que no paraba... Cuando el Maestro Efendi se despertó con el ruido, comprendió lo ocurrido. Preguntó quién le había robado el rapé. A una sola voz, con tonadilla, dijimos:

«¡No lo sabemos, no lo sabemos!»

«Os voy a poner a todos en la falaka.»

«¡No lo sabemos, no lo sabemos!»

«¿Nadie va a decirlo?»

«Pero si no lo sabemos, no lo sabemos...»

«¿No lo sabéis? ¡Muy bien! Necip, ve a la mezquita y llama al ayudante, rápido.»

Cinco minutos después llegó el ayudante. Empezó una escena terrible. Uno soltaba el palo y el otro lo cogía. Nos turnábamos para sujetar la falaka. Nos dieron palos a todos, uno tras otro. Desde ese día, el Maestro Efendi consideraba el bostezo y el estornudo las faltas más graves. Sobre todo el estornudo... A quien estornudaba sin querer, por sí solo, lo tiraba al suelo gritando «¿Os estáis burlando de mí?» y le pegaba hasta que se desmayaba. Como si fuera adrede, a mí me entraban sin parar ganas de bostezar y de estornudar. Me pegaron varias veces por eso. Cuando el Maestro Efendi terminaba de pegar, golpeaba el atril con todas sus fuerzas:

«¡Al que estornude, por mi matrimonio, lo moleré a palos hasta matarlo!», gritaba.

«Por mi matrimonio, al que estornude...»

«¡Por mi matrimonio!» ¿Qué clase de juramento era ese? En casa le pregunté a mi madre. Sacudió la cabeza. Abrió mucho los ojos:

«¡Es un juramento muy grande!», dijo.

«¿Al que lo jura en falso lo fulmina un rayo?»

«No.»

«¿Entonces qué le pasa?»

«Algo peor.»

«¿Cómo?»

«Su mujer queda divorciada de él.»

No lo entendí bien. Pero en la escuela les conté a los niños con todo detalle el horror de aquel juramento. Desde entonces, como hombres casados, en verdad o en mentira, nosotros también empezamos a jurar «¡Por mi matrimonio!». El «¡Por Dios, por Dios!» quedó olvidado. Y el Maestro Efendi, cada mañana al arrodillarse ante su atril, no se olvidaba nunca:
«¡Al que estornude, por mi matrimonio, lo mato!», repetía.

Un día, después del recreo del mediodía, entramos. El zumbido profundo de siempre... Miré: ¡el Maestro Efendi se había quedado dormido! Me levanté enseguida. Llevándome el índice a los labios, les hice a los niños la señal de «¡Silencio!». Cesó todo ruido. Todos miraban qué iba a hacer yo. Me había llamado la atención la cajita de rapé, grande como una petaca, que estaba abierta sobre el atril. Me acerqué de puntillas y la cogí. Vacié el rapé que había dentro entre las hojas de mi cuaderno de Corán. Dejé la cajita otra vez en su sitio, abierta. Los niños se arremolinaron a mi alrededor para tomar un pellizco.

«No, no vamos a tomar», dije. «Luego estornudaremos. Se despertará.»

«¿Y tú qué vas a hacer?»

«Ya lo veréis...»

«¿Qué vas a hacer, qué vas a hacer?»

«He dicho que no lo cuento. Nos vamos a reír mucho.»

Había tramado tal diablura que, sin haberla hecho aún, ya me retorcía de risa. Los niños también se reían mirándome. Con el alboroto de las risas, el Maestro Efendi se despertó. Enseguida miró la cajita. No había rapé... Se enfureció:

«El que lo haya cogido, que lo diga; por mi matrimonio que lo reviento.»

Todos a una sola voz, con tonadilla:

«¡Por nuestro matrimonio, no sabemos nada!», dijimos.

«¿Quién lo ha cogido? Decidlo.»

«¡No lo sabemos, no lo sabemos!»

«Muy bien, ya os enseñaré yo. Cuando estornude, saldrá a la luz quién lo cogió. Por mi matrimonio que lo pondré en la falaka. Le pegaré hasta reventarlo.»

A todos se nos encogía el corazón de miedo a estornudar por accidente.

«Por mi matrimonio... Ay, si hoy estornuda uno de vosotros... Por mi matrimonio que lo reviento...»

«Ay, por mi matrimonio, si uno de vosotros estornuda...»

La ira del Maestro Efendi no había manera de que se le pasara. Yo, debajo del atril, enrollaba como tubitos dos hojas que había arrancado de mi cuaderno y las llenaba de rapé.

Se acercó la tarde. El Maestro Efendi se bajó las mangas. Se puso los calcetines y las babuchas. Se echó la túnica al hombro. Después de cantar a una sola voz la tabla de multiplicar, empezamos el himno. Hacia el final di un codazo al niño que tenía al lado y me levanté. Él también se levantó. Alzamos la mano. El Maestro Efendi gritó:

«¿Qué pasa?»

«¿Preparamos a Abdurrahman Çelebi?»

«¡Venga, está bien, rápido!»

Salimos por la puerta. Cada tarde, dos niños a quienes el Maestro Efendi daba permiso salían antes y le ponían al burro el cabestro y la albarda. Bajamos corriendo la escalera de piedra. Abdurrahman Çelebi estaba tumbado sobre la hierba que no había podido terminarse. Lo levantamos a patadas. Le pusimos el cabestro y la albarda. Ya habían cesado las voces del himno. Saqué de la cartera los tubitos de papel llenos de rapé. Me agaché despacio. Abdurrahman Çelebi todavía no entendía nada. Le soplé uno de los tubitos en la nariz con todas mis fuerzas. Se encabritó como si le hubieran disparado una pistola en el hocico, y no pude soplarle el segundo tubo. Lo sujeté por el cabestro. Lo llevé, a saltos y corcovos, hasta el pie de la escalera de piedra. El otro niño venía a mi lado tapándose la boca con la mano para no reírse. El Maestro Efendi se había puesto la túnica y bajaba la escalera despacio, con solemnidad. Todos los niños bajaban detrás de él como una fila de grullas. El burro se encabritaba.

«¿Qué le pasa a este animal?»

«No lo sé, señor, estaba dormido...»

«Le habéis puesto mal el bocado.»

«No.»

«Traedlo, a ver.»

Todos los niños miraban también. Acerqué el burro al escalón de piedra. Justo en ese momento, Abdurrahman Çelebi, como una persona resfriada, sacudió la cabeza haciendo «¡Pishih, pishih...!», y todos los niños se echaron a reír.

El Maestro Efendi se quedó desconcertado. Abdurrahman Çelebi, que empezaba a sentir el efecto del rapé, estornudaba sin parar. Yo, como si no supiera nada de nada, dije:

«Se está burlando de usted, señor.»

«Habrase visto...»

Me volví aún más descarado:

«A este también tiene que ponerlo en la falaka.»

«Es un animal, es...»

Los niños, muertos de risa, gritaban:

«¡Falaka, falaka...!». Yo me envalentoné con ellos. Dije:

«Maestro Efendi, hoy en la escuela dijo usted: "Al que estornude, por mi matrimonio que lo pondré en la falaka". Si perdona a Abdurrahman Çelebi, su mujer quedará divorciada.»

Los niños, a una sola voz y con tonadilla, como si fuera una lección, gritaban:

«¡Su mujer quedará divorciada! ¡Su mujer quedará divorciada!..»

Por un momento el Maestro Efendi se quedó perplejo. Miró con horror a su burro, al que acariciaba con cariño cada vez que lo montaba diciendo «¡Ay, mi Abdurrahman Çelebi, ay, mi Abdurrahman Çelebi!». Un niño había entrado corriendo desde la puerta y había sacado la falaka y el palo. El pobre Abdurrahman Çelebi estornudaba a intervalos irregulares e intentaba restregar el hocico contra el suelo.

La falaka y el palo pasaron de mano en mano hasta llegar delante del Maestro Efendi. Los niños se partían de risa y repetían a una sola voz:

«¡Su mujer quedará divorciada! ¡Su mujer quedará divorciada!..». El Maestro Efendi, que no sabía si estaba enfadado con los niños, con el burro o con qué, sin querer

dio la orden: «¡Tumbadlo!»

Quizá veinte niños se abalanzaron sobre Abdurrahman Çelebi. Tras un largo forcejeo lo tumbamos en el suelo. Le metimos las patas traseras en la falaka. El Maestro Efendi tomó el palo en la mano. Empezó a golpear, «tac, tac», como quien clava herraduras. El burro pataleaba, los niños gritaban, reían, lanzaban alaridos. Un estruendo tremendo... De pronto, desde atrás, un niño

gritó: «¡El señor Gobernador!»

Todos nos callamos. Volvimos la cara hacia la puerta del patio: un hombre de cara agria, con levita negra, pantalón y fez rojo... A derecha e izquierda, un gendarme firme como un palo.

«¿Qué ocurre, Maestro Efendi?», preguntó.

El Maestro Efendi se aturdió terriblemente. Bajó la vista. El palo se le cayó de la mano. Los que sujetaban la falaka la soltaron. El burro, asustado y libre, huía bajo los castaños dando coces con las dos patas y rebuznando a pleno pulmón. El Gobernador entró en el patio. Caminó despacio. Se acercó a la entrada de la escuela. Tenía el ceño fruncido. Volvió a preguntar con ira:

«¿Qué estaban haciendo?»

«Pues... Señor...»

El Maestro Efendi tartamudeaba.

«¿Qué?»

«Había jurado por mi matrimonio.»

«¿Qué quiere decir?»

«Por el que estornudara...»

«¿Qué estornudo?»

«Estornudó el burro.»

«¿Que estornudó el burro?»

«! ! !»

Los niños estornudaban y se reían a la vez. El Gobernador se enfureció ante aquella insolencia que tocaba su dignidad. Enseñando los dientes como si fuera a morder:

«¡Largaos de ahí, maleducados!», dijo.

Nos asustamos y nos callamos al instante. Luego se volvió hacia el Maestro Efendi, que estaba desconcertado, deshecho, mirando al suelo:

«Venga usted conmigo.»

El Gobernador delante, los gendarmes y el Maestro Efendi detrás, salieron y se fueron.

Después de aquello no volvimos a ver en la escuela ni la falaka ni... ¡al Maestro Efendi!..

Ahora, cada vez que veo estornudar a alguien, recuerdo aquella extraña travesura que hice de muy pequeño. Sonrío. En el corazón me escuece un dolor difuso. Se alza ante mí la imagen lastimosa de aquel viejo pobre de barba blanca, expulsado de su puesto de maestro por mi culpa, quizá condenado al hambre. En lugar de aliviarse con el tiempo, siento un remordimiento que pesa cada vez más.

Pero...

Pero, como en este caso, ¿no hay bajo cada cosa graciosa de la vida una tragedia invisible?$kitap$, 956) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'es', 4, $kitap$El galeote$kitap$, $kitap$La pequeña colina que miraba a los horizontes infinitos del Mediterráneo, cuna de leyendas, era como un diminuto bosque de flores. Las sombras moteadas de los almendros de ramas largas y finas caían sobre el sendero de cabras que bajaba a la orilla, y las gaviotas, ebrias de los dulces vientos de la primavera, hacían resonar el aire con sus gritos enloquecidos. Junto al almendral había una amplia viña. Más allá de un muro bajo de piedras blancas, el olivar bajaba hasta el valle. Por la entrada sin puerta de la choza en ruinas que había en medio de la viña salió un anciano. Tenía el pelo y la barba blanquísimos. Se estiró como si quisiera enderezar su joroba. Le temblaban las manos y los pies. Miró y miró el mar, que estaba vacío como el cielo, sereno como el cielo.

—¡Que sea para bien, si Dios quiere! —dijo.

Se dejó caer sobre los montones de piedras al pie del muro. Se tomó la cabeza entre las manos. Llevaba a la espalda un saco roto. Sus pies descalzos parecían amasados con tierra. Sus brazos flacos eran del color del bronce sucio. Volvió a levantar la cabeza. Miró con atención la línea humeante donde se unían el cielo y el mar. Pero no se veía nada.

Era un pobre viejo galeote turco que cada noche, en sueños, veía muchos barcos que venían a toda vela a rescatarlo. Hacía más de cuarenta años que lo habían hecho cautivo. A los treinta, cuando era un héroe vigoroso, gallardo y fuerte, había caído en manos de los corsarios de Malta. Durante veinte años remó en sus galeras. Durante veinte años vivió atado por los dos pies con dos cadenas al fondo de un barco húmedo. Los veranos, los inviernos, los vientos, las tormentas y los soles de veinte años no lograron derretir su cuerpo de granito. Sus cadenas se oxidaron, se pudrieron, se rompieron. En aquellos veinte años le cambiaron varias veces las argollas y los clavos. Pero a sus piernas, de músculos más duros que el acero, no les pasó nada. Solo le apenaba no poder hacer las abluciones. Siempre dejaba el lado por donde salía el sol un poco adelante a su izquierda, volvía los ojos hacia La Meca y cumplía sus cinco oraciones a escondidas, por señas. Al llegar a los cincuenta, los corsarios lo sacaron diciendo «¡Ya no rema bien!» y lo vendieron en una isla. Su amo era un campesino. Durante diez años trabajó para él a pan seco. Daba muchas gracias a Dios. Porque sus piernas ya no estaban clavadas. Podía hacer las abluciones, ponerse exactamente frente a La Meca, rezar con los versículos que no había olvidado, hacer sus súplicas. Toda su esperanza era volver a su tierra, a Edremit. En treinta años no perdió la esperanza ni un instante. «¡Igual que creo que resucitaré después de la muerte, creo que volveré a mi tierra después de cincuenta años de cautiverio!», decía. Había sido uno de los marinos turcos más gloriosos, más famosos. Con apenas veinte años había cruzado el estrecho de Gibraltar, había navegado hacia el norte semanas y meses sin ver costa ni orilla, había cobrado tributo a las islas remotas que encontraba y había destrozado él solo, con su ligero navío, flotas grandes y pequeñas. En aquellos tiempos su nombre era leyenda en todas las bocas de la tierra de los turcos. Hasta el padishá lo había hecho llamar a palacio y había escuchado sus aventuras. Porque había recorrido las tierras adonde había ido Hızır, la paz sea con él. Había ido a mares sobre los que flotaban trozos de hielo más grandes que montañas e islas. Aquellos lugares eran un mundo completamente distinto. ¡Allí había seis meses de día y seis meses de noche! De ese otro mundo, cuyo año se componía de un gran día y una gran noche, había traído a su mujer. Mientras su barco volvía a la patria lleno de oro, plata, perlas, diamantes y cautivos, se había casado en medio del mar sin orillas, y su hijo Turgut había nacido al cruzar los Dardanelos. Ahora tendría cuarenta y cinco años. ¿Seguiría vivo? ¿Seguiría viva su mujer, más blanca que las nieves, cuyo rostro había olvidado? Desde hacía cuarenta años, solo el horizonte de minaretes de la ciudad del trono, Estambul, no se le había borrado nunca de la imaginación. «Si tuviera un barco, cerraría los ojos y echaría el ancla frente a Kabataş», pensaba. Pasados los sesenta, su amo lo liberó, por así decirlo. Aquello no era liberarlo; era arrojarlo a la calle, al hambre, a la miseria. El viejo cautivo encontró aquella choza en ruinas dentro de la viña abandonada. Entró. Nadie dijo nada. De vez en cuando bajaba al pueblo y volvía con los mendrugos que le daban quienes se compadecían de su vejez. Pasaron otros diez años. Ya no le quedaban fuerzas. Además, el dueño de la viña ya no lo quería allí. ¿Adónde iría?

Pero he aquí que había vuelto a ver los sueños que veía desde siempre. Un sueño de cuarenta años... La llegada de los turcos, de los barcos turcos...

Se frotó bien los ojos con sus manos huesudas. Volvió a mirar el lugar donde el mar se unía con el cielo. Sí, vendrían sin falta. Estaba tan seguro que...

—¡Un sueño que se ve durante cuarenta años no puede ser mentira!

decía. Se tumbó al pie del muro de la choza. Poco a poco cerró los ojos. La primavera lo hacía brillar todo como un diluvio de esperanza. Escuchando y escuchando las dulces voces de las gaviotas, que él oía como si dijeran:

—¡Vienen, vienen, vienen a salvarte!

se quedó traspuesto. Las lagartijas que salían de entre las piedras del muro le corrían por encima, se le metían dentro de su ropa de saco, jugueteaban sobre su espesa barba blanca. El viejo cautivo veía en sueños una pesada flota turca entrando en el puerto. Habían desembarcado varias compañías de soldados en el camino que iba al pueblo. Reconoció de lejos la bandera roja. Los yataganes y los escudos brillaban con el reflejo del sol.

—¡Los nuestros! ¡Los nuestros!

se despertó gritando. Se incorporó. Las lagartijas que tenía encima huyeron. Miró al puerto. De verdad había llegado una flota frente a la fortaleza. Se fijó en la forma de las galeras, de las velas, de los remos. Palideció. Abrió mucho los ojos. El corazón empezó a latirle deprisa. Se llevó las manos al pecho. Aquellos eran barcos turcos. Se acercaban a la orilla. No podía creer lo que veía. Le asaltó la duda: «¿Seguirá mi sueño?». Pero ¿se puede soñar despierto? Para convencerse se mordió la mano. Cogió del suelo un trozo de piedra puntiagudo. Se golpeó la frente con él. Sí, ahí estaba, lo sentía. Estaba despierto. Lo que veía no era un sueño. Mientras él dormía, la flota habría aparecido de pronto por detrás del cabo. De alegría y de asombro se le aflojaron las rodillas. Se desplomó enseguida. Las compañías desembarcadas avanzaban hacia los alrededores de la fortaleza con la bandera roja en la mano. Se movió con la última resolución de una espera de cuarenta años. De pronto le crujieron los huesos. Bajó por el camino cubierto de las sombras floridas de los almendros. Corrió hacia la orilla. Corrió. Corrió. Los soldados desembarcados, al ver a un anciano de barba blanca que corría hacia ellos:

—¡Alto!

gritaron. El anciano no se detuvo; gritó:

—¡Soy turco, hijos míos, soy turco!

—...

Los soldados esperaron a que se acercara. Cuando el anciano llegó junto a los turcos, agarró al primero que tenía delante y empezó a besarlo. Las lágrimas le corrían por los ojos. Todos los que lo veían se conmovieron. Cuando su emoción se calmó un poco, le preguntaron:

—¿Cuántos años llevas cautivo?

—¡Cuarenta!

—¿De dónde eres?

—De Edremit.

—¿Cómo te llamas?

—Kara Memiş.

—¿Eras capitán?

—Sí...

Los soldados que rodeaban al anciano se alborotaron. Se alzó un griterío. «¡Avisad al Bey!... ¡Avisad al Bey!», gritaban. Tomaron al anciano por los brazos. Lo llevaron volando como a un pájaro hasta la orilla del mar. Lo subieron a una barca. Lo llevaron a una gran galera. No había entre los soldados nadie que no conociera sus hazañas, que no hubiera oído hablar de su fama. Se quedó un rato en cubierta. De alegría, de ver a los compatriotas que había añorado cuarenta años, estaba aturdido, atontado. Le pusieron unos calzones. Le echaron un caftán a la espalda. Le pusieron un turbante en la cabeza.

—¡Vamos, ante el Bey!

le dijeron. Junto con los soldados que lo habían llevado a la galera, caminó hacia la popa del gran barco. Se detuvo ante un hombre corpulento de bigote negro y poblado, que llevaba sobre la ropa bordada en oro una armadura de hierro y acero.

—¿Eres tú el capitán Kara Memiş?

—¡Sí! —dijo.

—¿Eres tú el que pasó por los lugares por donde pasó Hızır, la paz sea con él?

—Soy yo.

—¿Dices la verdad?

—¿Por qué iba a mentir?

—¡Descúbrete el brazo derecho, a ver!

El anciano sacó el brazo de debajo del caftán. Se remangó. Se lo tendió al Bey. En el brazo tenía la cicatriz profunda de una herida en forma de cruz. Esa herida la había recibido al raptar a su mujer de una isla cuya noche duraba seis meses. El Bey se aferró a sus manos. Empezó a besarlas.

—¡Soy tu hijo! —dijo.

—¿Eres Turgut?

—Sí.

—...

El viejo cautivo se había desmayado de alegría. Cuando volvió en sí, su hijo le dijo:

—Voy a desembarcar para combatir. Tú quédate descansando en el barco —dijo.

El viejo héroe no lo aceptó:

—No. Yo también saldré a combatir contigo.

—Eres muy viejo, padre.

—Pero mi corazón es fuerte.

—¡Descansa! ¡Míranos!

—Hace cuarenta años que añoro el combate.

Su hijo:

—¡Te herirán! ¡Morirás añorando la patria!

le dijo, queriendo dejarlo en el barco. Entonces Kara Memiş se irguió como un tigre de pronto rejuvenecido. No podía estarse quieto. Pidió escudo y espada. Luego, señalando el estandarte que ondeaba en la popa del barco:

—¡Si caigo mártir, cubridme con esto! ¿No es la patria el lugar donde ondea la bandera roja? —dijo.$kitap$, 681) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'es', 5, $kitap$El mártir que no entregó su cabeza$kitap$, $kitap$«...La verdad es que, si no hubiera
entre aquellos guerreros de la fe guerreros así,
¿cómo habría sido posible detenerse y descansar
tan cerca de Szigetvár, rodeados por los cuatro
costados de fortalezas infieles, y menos aún
lanzarse a semejante batalla...?»

Peçevi, p. 355

Mañana era la víspera de la fiesta. Las blancas ovejas del sacrificio, preparadas para la fiesta del día siguiente, pastaban alrededor de la pequeña empalizada de Grijgal. Enfrente... A media milla, la fortaleza de Szigetvár, que se había salvado del último asedio de Toygun Pachá gracias a la furia de un invierno loco, se alzaba negrísima como un volcán apagado. El tiempo estaba revuelto. Pesadas masas de nubes color de hierro enmohecido aplastaban el horizonte... Las bandadas de cuervos que pasaban justo por encima de la fortaleza graznaban amargamente, como si llevaran alguna negra noticia secreta. El Cadí Seco, que estaba en el parapeto a la derecha de la puerta de la empalizada tan quieto como una sombra sin dueño, se movió despacio; desde media tarde pensaba bajo el viento húmedo, mirando las torres plomizas que se deslizaban a lo lejos entre brumas imprecisas. Todas estaban en manos de los turcos. Solo aquella Szigetvár...

Como un dique de muerte indestructible, cerraba el camino de la «Manzana Roja». Era como si aquellos cuervos de mal agüero rebosaran todos de sus troneras, ahogándolo todo en estruendo con voces parecidas a las feas maldiciones de una lengua incomprensible. El Cadí Seco suspiró. Luego dijo: «Ay...». Sacudió su cabeza grande de frente prominente, que descansaba sobre su cuello fino y nervioso como una maza de piedra. Se echó hacia atrás el turbante verde. Se frotó los ojos húmedos. Hasta entonces, aunque no era soldado, había participado en todas las batallas. Si tuviera unos cuantos miles de jenízaros y cuatro o cinco cañones... ¡tomar aquella fortaleza en una sola noche no sería nada! Ahora, en efecto, era independiente. Podía hacer lo que quisiera. El comandante de la empalizada, Ahmed Bey, junto con los demás señores de la frontera, se había unido al ejército de Toygun Pachá y había ido a conquistar Kaposvár. Después de Kaposvár, cuando el ejército que sitiaba Szigetvár, forzado por el invierno implacable, dejó la conquista para el verano y volvió a Buda, tampoco él había vuelto con sus soldados a su empalizada, sino que se había quedado junto a Toygun Pachá. Hoy estaba a seis millas de Grijgal. De la empalizada solo se ocupaba el Cadí Seco; arrugó su cara morena y flaca: «Empalizada, empalizada... Pero ¿cuántos hombres con cañón y fusil?», dijo. Ahmed Bey se había llevado consigo a todos los combatientes jóvenes. Los que quedaban en la fortaleza no eran más que débiles, vigías, enfermos y sipahis viejos. ¡¡¡En total eran ciento trece hombres!!! El enemigo, al parecer, recelaba de las otras empalizadas. Si no, no dejaría en paz aquel lugar; intentaría tomarlo sin falta. Se inclinó un poco. Apoyó los codos en el parapeto frío, cubierto de un musgo fino. Miró hacia abajo. Dos o tres soldados andaban entre las ovejas blancas. Uno de ellos provocaba a un carnero enorme que tenía delante, tocándole la cabeza y haciéndolo embestir. Los otros, con las manos en las armas, miraban el juego. Gritó:

—No juguéis con ese animal...

Los soldados alzaron la cabeza hacia la voz que venía de lo alto. Todos le tenían respeto al Cadí Seco. Era un hombre severísimo, quisquillosísimo, nerviosísimo. Era casi algo así como un loco. De la mañana a la noche rezaba y recitaba los nombres de Dios, y por las noches no dormía nunca. Nadie en la fortaleza lo había visto todavía acostarse y dormir. El gobernador Ahmed Bey lo llamaba «nuestro murciélago». Hasta había quien atribuía a santidad la enfermedad del pobre, llamada «mal del insomnio». Volvió a gritar:

—Vamos, que ya anochece, metedlas dentro.

Los soldados empezaron a reunir las ovejas. Al Cadí Seco le dolieron los codos. Se enderezó. Volvió a mirar Szigetvár. El lago que había más arriba cubría el suelo como una sucia plancha de cobre. Los cuervos pasaban revueltos, como un saco de carbones vivos vaciado en el aire, graznando con voces agudas y afiladas que hacían añicos el silencio. Sintió en el corazón una pena pesada. «Que sea para bien, si Dios quiere...», dijo. Estaba tan angustiado que... Con las manos a la espalda, la cabeza gacha, mirando con una atención que no veía las losas negras que pisaba, caminó lentamente. Desapareció por los estrechos peldaños de la escalera, que parecía un hondo pozo de oscuridad.

... La mañana de la víspera, mientras todos dormían, él, como siempre, ¡estaba despierto! En el abrevadero de piedra que había delante del cuarto de oración, doblado en dos, renovaba sus abluciones. La noche que se marchaba aún no había recogido sus faldones de las sombras. El candil que colgaba del arco de la puerta que daba al jardín hacía temblar los muros con su luz mortecina.

—¡Eh, sargento mayor!... ¡Eh!...

Dejó el aguamanil. Aguzó el oído. Era la voz del centinela de la torre. Con las mangas remangadas, descalzo, con un casquete en la cabeza, subió corriendo al instante. En la escalera se cruzó con el sargento. Lo apartó de un empujón. Siguió. Se lanzó junto al centinela:

—¿Qué pasa?

—El enemigo sale de la fortaleza.

Miró Szigetvár, que estaba como una roca negra en una penumbra purpúrea. De aquella roca se escurría una sombra larga, aún más oscura, que fluía hacia la empalizada.

—¡Vienen a por nosotros!..

dijo. Se volvió hacia el sargento:

—Venga, despierta a los guerreros. Celebraremos la Fiesta del Sacrificio desde hoy. Corre. Y mándame enseguida al artillero.

El sargento, sujetándose el casco de cobre con una mano, corrió. Se zambulló en la escalera. El Cadí Seco miró con atención el regimiento enemigo que avanzaba lentamente a lo lejos como una mancha más negra sobre la tierra negra. Entornó los ojos, los abrió mucho. Delante arrastraban también varios cañones. Eran más de mil. ¿Y los guerreros de la fortaleza? Con él, ciento catorce hombres... «¡Pero aun así podremos con ellos!», dijo. Los que se despertaban subían corriendo. Ordenó atrancar bien la puerta de la fortaleza. Hizo que le trajeran el turbante, la túnica, la espada y el fusil. Cuando llegó el viejo artillero, le dijo que disparara enseguida los «cañones de aviso». Era una costumbre. Una empalizada atacada disparaba al instante un «cañonazo de señal» para pedir auxilio a las torres de alrededor.

Poco después el enemigo estaba formado en orden de batalla delante de la fortaleza. Los cañones, como cachorros de dragón gruesos y sin cabeza, habían vuelto sus bocas negras hacia los muros. Gritaron en turco:

—Tenemos una propuesta para vosotros. ¿Dejaréis entrar a nuestro enviado?

El Cadí Seco:

—Lo dejaremos. ¡Enviadlo, que venga!

respondió. Los muros se habían llenado de guerreros con escudos, fusiles y flechas. Dos compañeros que eran el alma, la alegría y el buen humor de la empalizada decían en ese momento cosas raras y hacían reír a todos, como siempre. A los dos los llamaban «el Loco»:

Mehmed el Loco, Hüsrev el Loco... Aquellos dos locos, que en las batallas de la frontera habían ganado, con hazañas inconcebibles, una fama increíble como de héroes de cuento, eran derviches de Anatolia que no se sometían a ningún orden, a ninguna regla, a ninguna disciplina, y no tenían ojos para el honor del mundo. Después de cada victoria, cuando sus comandantes intentaban darles rangos, ropajes de honor, espadas enjoyadas y cosas así, se reían: «No las queremos; el cuerpo mortal necesita una mortaja. Los ropajes de honor alegran a los ignorantes...», decían, y no aceptaban paga, recompensa ni alabanza por su celo en la causa de la Verdad. La guerra era su fiesta. En cuanto los fusiles y las flechas empezaban a dispararse, los cañones a tronar, las espadas y los escudos a entrechocar, se exaltaban enseguida, perdían el sentido; lanzando alaridos de guerra se arrojaban contra las filas enemigas y ardían convertidos en rayos vivos que los ojos llameantes no podían seguir.

Mientras el Cadí Seco escuchaba sonriente sus discusiones y sus disparates, que hacían reír a todos, le trajeron al enviado, y los dos locos se callaron. Todos aguzaron el oído. Uno de los enviados sabía turco. Expuso su insolente propuesta.

El comandante de Szigetvár que rodeaba la empalizada era Kıraçin. Tenía consigo casi dos mil combatientes. Quería que Grijgal se rindiera «a cambio del perdón». Juraba por el fuego, por la luz, por la cruz, por el Evangelio, por los Salmos; prometía que a los defensores no les ocurriría ningún daño al salir y marcharse.
El Cadí Seco:

—¡Muy bien!... Anda, vete. Nos pondremos de acuerdo entre nosotros; ¡os comunicaremos nuestra decisión por la tarde!

dijo, e hizo bajar al enviado y echarlo por la puerta. Luego se volvió hacia los que lo rodeaban. Les pasó la vista por encima. La leve joroba de su espalda se encogió:

—¡Ya lo habéis oído, guerreros! —dijo—. El traidor Kıraçin se ha dado cuenta de que no somos más que ciento catorce hombres... Ha venido contra nosotros con dos mil. ¡Si hay alguien que quiera aceptar el «perdón» que ofrece, que levante la mano!

—.......

No se levantó la mano de nadie.

—Entonces preparémonos. Vamos...

Estalló un griterío:

—Estamos preparados....

—Todos, todos...

—Todos, todos estamos preparados.

—Nuestras espadas y escudos están engrasados.

—Nuestras flechas están atadas.

—Nuestros yataganes están afilados...

—Hoy la victoria es nuestra.

—Amén, amén...

El Cadí Seco:

—Oh Señor de los mundos...

dijo, alzando las manos. Iba a empezar una oración. Mehmed el Loco se plantó delante de él con la espada desnuda. Su cara ancha y blanca, de bigote poblado y ojos azules, brillaba como una luna recién nacida:

—Deja la oración, efendi —dijo—, la guerra santa vale más que la oración. Ven... Haznos el favor. Ábrenos esa puerta. Echa el miedo de tu corazón. Aquí estamos todos preparados. No dejemos escapar esta ocasión de guerra santa que nos ha venido a los pies.

Las manos del Cadí Seco cayeron. Hüsrev el Loco también se había arrimado junto a su compañero. Todos los guerreros se apiñaron detrás de los dos locos. Era como si todos se hubieran vuelto locos de golpe... Todos a una sola voz:

—Ábrenos la puerta, ábrela...

empezaron a gritar. Los ojos grandes y saltones del Cadí Seco se llenaron de lágrimas. Su cara se puso amarillísima. Su larga barba negra se estremeció. Con una voz tan conmovedora como la armonía de una elegía divina, que hizo temblar incluso a los dos locos y erizó el cabello de todos los guerreros, clamó:

—¡Hombres del campo de batalla! ¡Oh valientes! Por amor a nuestro padishá Solimán el Guerrero, escuchad estas palabras mías. Mi deseo no es apartaros de la guerra santa. Que hoy se ofrezcan la vida y la cabeza... Sobre todo, que mañana es la Fiesta del Sacrificio... Pero mirad cuál es mi intención. Hoy es viernes, y además la víspera... Hoy nuestros peregrinos están en el monte Arafat, y los demás creyentes, en las mezquitas, rezan por la victoria de guerreros como nosotros... ¿Duda alguien de esto?

—No.

—No, en absoluto...

—No.

—Entonces lo conveniente es esto: que también nosotros cumplamos nuestras oraciones. Que derramemos las lágrimas de nuestros ojos. Que recemos. Que nos perdonemos unos a otros. Después, lancémonos a la guerra santa. ¡Que los que queden de nosotros sean ghazis y los que mueran, mártires! Que se nos recuerde en el mundo con buen nombre. Que nos reunamos en el más allá bajo el estandarte de nuestro Profeta... ¿Qué decís?

—Sí, sí.

—De acuerdo...

—¡Muy bien!

Todos los guerreros consintieron. Esperaron hasta el mediodía. Hicieron las abluciones, rezaron, alabaron a Dios, se perdonaron unos a otros. Los soldados de Kıraçin creían que el hondo rumor que subía de la empalizada sitiada era el alboroto de la discusión sobre el «perdón» que habían ofrecido.

De pronto se oyeron los «cañonazos de señal» disparados desde las lejanas torres turcas. Aquello significaba: «¡Llegamos al galope!». El Cadí Seco abrió con su propia mano la puerta de la fortaleza. Los guerreros de Grijgal brotaron con gritos de «¡Alá, Alá!» como una terrible tormenta del desierto. El ataque venía por dos columnas. Al frente de una iba Hüsrev el Loco; al frente de la otra, Mehmed el Loco.

En la llanura, por los caminos que llevaban a Grijgal, se levantaba una nube de polvo y humo. Parecía que miles de jinetes corrían en su auxilio. El enemigo, al ver aquello, se desconcertó. Comprendió que había quedado entre dos fuegos. Y sin embargo los que se acercaban entre el polvo y el humo no eran más que cinco o diez guerreros.

... Empezó la desbandada.

Las cuadrillas de Mehmed el Loco y Hüsrev el Loco rodeaban bien al enemigo para que no escapara. El Cadí Seco se había quitado la túnica. Espada en mano, caminaba detrás de los guerreros a los que alentaba. Hüsrev el Loco se había metido como un borracho en el regimiento de Kıraçin y cortaba, cortaba... Con una rapidez increíble alcanzaba a los que huían y los partía en dos.

Los ojos del Cadí Seco buscaron a Mehmed el Loco.

Miró y miró.

No lo vio.

¿Sería aquel? El corazón se le subió a la boca. Detrás de la columna que se había mezclado y bullía en la fila enemiga, un cuerpo enorme yacía tendido en el suelo. Estaba a unos cincuenta o sesenta hombres de distancia de él. Un caballero de alto caballo negro clavaba una lanza larga en aquel cuerpo tendido. No se detuvo. Avanzó. Mientras corría, el pie se le enganchó en una piedra. Rodaba. La espada salió despedida hacia delante. Se recompuso enseguida. Se levantó. Recogió la espada caída. Se enderezó. Miró hacia donde iba a correr. El caballero había bajado del caballo y había separado del cuerpo la cabeza del mártir al que había alanceado. En un instante, con la cabeza cortada en la mano, saltó de nuevo a su caballo, que se encabritaba como un demonio negro. Iba a huir... Mientras el Cadí Seco corría con todas sus fuerzas para alcanzarlo, vio que delante, a su izquierda, Hüsrev el Loco agitaba el escudo gritando a pleno pulmón:

—¡Mehmed, Mehmed!.. ¡Has dado tu vida!.. ¡No entregues tu cabeza, Mehmed!..

Aquel grito era tan terrible, tan conmovedor, tan ardiente que... El Cadí Seco, diciendo «¡Ay, si es Mehmed el Loco!», se quedó clavado en el sitio. En cuanto se detuvo, en ese mismo instante, vio que el mártir decapitado, al que se había acercado unos cuarenta pasos, se levantaba de un salto del suelo. Se le cortó la respiración. Se quedó atónito. Aquel cuerpo sin cabeza corría como si volara. Alcanzó al caballero acorazado que se llevaba su propia cabeza. Le dio con la mano tal golpe que... El maldito rodó al instante de cabeza desde su alto caballo. La cabeza que quería llevarse se le cayó de la mano al suelo. El cuerpo sin cabeza de Mehmed el Loco se inclinó como si estuviera vivo. Recogió del suelo su propia cabeza cortada. Y al instante se tendió allí mismo, como un héroe cansado. ¡Nadie más que el Cadí Seco lo había visto! Todos perseguían al enemigo que huía. Solo Hüsrev el Loco:

—¡Bendito seas, oh valiente! —gritó. Luego, corriendo hacia el Cadí Seco, preguntó:

—¿Qué tal, has visto a este mozo?

—.....

—¿No lo has visto?

—.....

El Cadí Seco no pudo soltar palabra. El prodigio que había visto lo dejó helado. Se quedó así, tieso en su sitio. Como si hubiera muerto. Hüsrev el Loco lo sacudió con fuerza.

—¡Qué haces ahí parado, hombre, alma mía! ¿Qué te pasa? Vamos, a la guerra santa... El enemigo huye. La sacudida de Hüsrev el Loco le devolvió la vida al Cadí Seco. Gritando «¡Alá, Alá!», se lanzó hacia delante. Se mezcló con los combatientes de la fe.

La batalla duró hasta la noche.

Mientras «la noche esparcía sus cabellos negros» sobre la cara ensangrentada del campo de batalla, se oyó la voz del pregonero:

—¡Guerreros, a la fortaleza!...

así sonó el pregón. El Cadí Seco, con la espada chorreando sangre entre los guerreros que volvían, se quedó fuera con unos cuantos sipahis. Hizo transportar a los heridos. Hizo contar a los mártires. Eran exactamente diecinueve héroes... El enemigo había dejado sesenta y cuatro cadáveres y se había llevado a todos sus demás muertos. El Cadí Seco no había comido desde la mañana, no había bebido agua, no se había parado a descansar... Mandó amontonar a los mártires que había reunido en la explanada delante de la fortaleza. El cuerpo del mártir Mehmed el Loco lo encontró él mismo. Yacía tranquilo, como dormido, con la cabeza cortada bajo el brazo. Lo hizo enterrar allí mismo. Luego despidió a los que lo acompañaban. Se arrodilló a la cabecera de aquella tumba reciente. Empezó a recitar de memoria la sura «Yasín». Fuera no había nadie; solo, a lo lejos, el centinela de la puerta de la empalizada iba y venía. Mientras el Cadí Seco recitaba, vio que la tumba que tenía delante se encendía de pronto con luces verdes. Se le quebró la voz. No pudo mover los labios. Se le trabaron las mandíbulas. Dentro de aquella luz verde, un ángel de alas blancas, abrazado al cuello ensangrentado de Mehmed el Loco, lo acariciaba con manos de luz y le besaba la frente despejada. Aquella luz cálida y verde creció. Se desbordó. El mundo entero quedó dentro de aquella luz. Al Cadí Seco se le deslumbraron los ojos. El alma le ardió. Perdió el sentido.

Sus compañeros, que lo veían por primera vez sumido en un sueño tan profundo, lo levantaron a la fuerza. Lo tomaron por los brazos:

—Vamos, que van a cerrar la puerta —dijeron—; entra.

Al Cadí Seco se le había trabado la lengua. No pudo responder. Tambaleándose como un borracho, entró en la fortaleza. Aún temblaba. Dentro de la empalizada, al pasar por el alojamiento de Hüsrev el Loco, se detuvo. Escuchó por si lloraba o gemía... No: el Loco cepillaba a su caballo con brío, clic, clic, cantando una canción alegre. Lo llamó:

—¡Hüsrev!..

—¿Señor?

Se abrió la puerta. Almohaza en mano, mangas y perneras remangadas, la cabeza rapada: Hüsrev el Loco... Antes de que el Cadí Seco preguntara nada:

—¿Has visto la dicha de Mehmed el Loco? —dijo.

—¿Usted también lo vio desde aquí, como yo?

—«¡Para el que tiene ojos no hay nada oculto!»

Cerró la puerta de un golpe. Volvió a su canción.

En la empalizada, al Cadí Seco la mañana se le hizo eterna. Antes de que saliera el sol corrió a la tumba de Mehmed el Loco. Desde entonces pasaba todos sus días a la cabecera de aquella tumba. Se convirtió en su visitante constante. Hizo labrar una gran piedra. Hizo grabarla. La hizo plantar a su cabecera. Hasta quería dirigir a su congregación en las cinco oraciones junto a aquella tumba. Desde entonces, cualquier necesidad que pidiera, cualquier deseo que tuviera, lo obtenía.

En Grijgal y en las empalizadas vecinas decían del Cadí Seco: «Se ha vuelto loco». Vivía a cada instante, como un borracho eterno que hubiera bebido el vino de la «permanencia», en un éxtasis sin fin, un anhelo sin límite, una exaltación que no se calmaba. Pero así como «el mar no cabe en un cuenco», tampoco su gran secreto cupo en su alma. Se desbordó. Empezó a contarle a todo el mundo el prodigio que había visto el día de la salida. Hasta fue más lejos: con la lengua del «Mevlid-i Şerif», que recitaba muy bien, escribió lo que había visto aquel día. Compuso una epopeya de cientos de dísticos.

Pero entonces su antiguo arrobo se desvaneció de golpe. Una oscuridad espesa le llenó el alma. Un peso amargo se le asentó en el corazón. Ya no podía ver la dicha divina de la que gozaba Mehmed el Loco en su tumba de luz verde. Aquella privación lo enloqueció. Dejó de comer y de beber. Un día, mientras vagaba otra vez por los campos, deshecho, se encontró con Hüsrev el Loco. Resultó que también él andaba paseando. Con el arco que llevaba en la mano tocó suavemente la espalda del Cadí Seco.

—Necio —dijo—, ¿por qué contaste a la gente lo que viste? Si un hombre pone en palabras lo que ha visto, pierde el estado que ha alcanzado. Si hubieras callado, habrías sido testigo del prodigio que viste hasta tu muerte...

El Cadí Seco cayó de rodillas y empezó a llorar:

—Estoy muy deshecho —gimió—, ten piedad. Ven, despiértame del sueño de la indiferencia. ¿Qué sabiduría encierran aquellas cosas que vi? ¿Qué es esta majestad, este pavor en el que perdí el juicio? ¿Lo vio alguien más que tú y yo?

—Hay uno más que lo vio. Esa «alma» no se aparece a todos.

—¿Quién es?

—No puedes saberlo...

—¿Por qué lo vimos nosotros dos si los demás no lo vieron?

—¡Es la buena nueva del martirio! ¡Los dos caeremos mártires sin falta!..

El Cadí Seco se volvió cada vez más vagabundo, más deshecho, más arruinado, hasta tal punto que... Incluso el gobernador Ahmed Bey, que tanto lo quería, no pudo soportar su estado cuando volvió de Buda. Al final se vio obligado a mandarlo de vuelta, diciendo: «Es un poseso. Su servicio en la empalizada no sirve de nada». Pasó bastante tiempo. No ya en la frontera, sino incluso en la fortaleza de Grijgal, todos olvidaron al Cadí Seco. Solo se leía la epopeya que había escrito, y esa nunca se olvidaba.

Doce años después...

La tarde de la conquista de Szigetvár, mientras se recogía a los heridos, junto al cuerpo del famoso héroe Hüsrev el Loco —destrozado por una bala de cañón— encontraron a un mártir alto, de pelo blanco, barba blanca y túnica verde. El gran turbante verde de aquel mártir, que yacía boca abajo de cara a La Meca, aún no se había deshecho. No llevaba ningún arma encima. No se sabía por dónde tenía la herida. Durante el asedio, que había durado días, nadie había visto a semejante hombre. Se hizo una investigación minuciosa. No hubo forma de saber quién era.
Aquel mártir, al que muchos guerreros tomaron entonces por «un santo venido en su auxilio desde el ejército de lo invisible», ¿sería acaso aquel viejo cadí poseso de la fortaleza de Grijgal?$kitap$, 1491) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'es', 6, $kitap$La maza$kitap$, $kitap$Primero las ovejas de Karamán,
luego viene la jugada...
Refrán

Las enmarañadas calles de la pequeña capital estaban hoy abarrotadas. Igual que en una fiesta de primavera... Todas las mujeres se habían puesto la ropa de domingo, de amplias mangas blancas y chalecos bordados en oro, y se exaltaban bebiendo el vino que los hombres vigorosos de calzones blancos les ofrecían en jarras llenas. Jóvenes, viejos, mujeres, niños... Una interminable cadena de «¡Hurra!» atravesaba la multitud gritando y balanceándose y, como una ola de torbellino viva, dando vueltas y vueltas, se acumulaba en la plaza del palacio. Las campanas de las iglesias retumbaban. Delante de la puerta del palacio, los valientes jinetes boyardos esperaban en filas. El famoso comandante, a quien el vino que llevaba bebiendo desde la mañana le daba bastantes vueltas a la cabeza, se echó atrás la visera del casco. Se alzó un poco sobre los pesados estribos de su caballo. Miró adelante. A su primer oficial, que estaba a su lado:

—Todavía no se les ve —dijo.

—Llegan tarde.

—Sí.

—¿Por qué será?

—Pues porque los turcos son unos cabezotas... ¿Qué van a entender ellos de protocolo y ceremonias?

—Y encima dicen «somos dignos de Bizancio».

—¿Dónde está esa finura?

—¿Dónde?..

—.....

Un denso corro de «hurras» que se ensanchó de pronto delante de ellos los hizo callar a los dos. Tiraron de los bocados. Frenaron un poco los caballos. El comandante miraba la alegría loca y ebria del pueblo que había conquistado su independencia, y disfrutaba. Muchachas medio desmayadas en brazos de alegres mozos llevaban el paso al compás de las gaitas, gritaban el estribillo «¡Viva el príncipe! ¡Viva el príncipe!», empinaban las jarras en honor de su nuevo soberano, bailaban, saltaban... Mehmed Bey, que había derrotado en Târgoviște al sacerdote que había ceñido la última corona de Valaquia, llevaba un año proclamado bey del sanjak. Pero los valacos no se habían sometido a aquel gobernante y habían pedido auxilio a Zápolya, conde de Zips. Y así, asustado por aquella peligrosa alianza, Mehmed Bey les había concedido a toda prisa sus derechos, sus privilegios y su independencia. La luz del sol que se alzaba en el horizonte azul claro y sin nubes doraba las largas lanzas de los heroicos jinetes boyardos. El comandante, con una dulce emoción que le hinchaba el pecho acorazado, miraba ya al pueblo, ya a sus soldados, y hacía encabritarse al caballo tocándolo con las espuelas. El primer oficial no era corpulento y apuesto como él. Una cosa flaca y renegrida... Tenía el pelo largo canoso. Su cara lampiña era a la vez flaca y arrugada. El alegre comandante, cuando pasaron los que bailaban la hora, volvió a adelantar el caballo.

—¡Hemos conseguido una victoria sin sangre!

dijo. El oficial, acariciando la crin de su caballo negro:

—¡No existe victoria sin sangre!

dijo, sacudiendo la cabeza.

—¿Por qué no?

—Yo no me fío de los turcos...

—¡Tampoco hace falta desconfiar! Antes de que nos sublevásemos oficialmente, ya mandaron recado: «Id y nombrad un jefe», dijeron. Nosotros ya habíamos subido a nuestro príncipe a su trono. Y ahora, mira, encima nos hacen una «cortesía».

—¿Mandar una patente, un estandarte, un tambor y una maza es una «cortesía»?

—¿Qué va a ser si no?

—Señales de vasallaje...

El exaltado comandante levantó la mano como si fuera a abofetear una cara invisible. Con airada vehemencia:

—¡Jamás! —gritó—. ¡Ahora somos independientes! La patente confirma nuestra independencia. El estandarte, el tambor y la maza son regalos del padishá a nuestro príncipe...

—......

El oficial no respondió. Como no había bebido tanto como el comandante, aún podía recordar la verdad de los turcos. Apoyó la mano en la cadera. Se quedó absorto mirando la crin negra de su caballo. Las campanas de las iglesias le sonaban en el cerebro. El estruendo del pueblo se había desbordado y, como un diluvio, golpeaba los aleros del palacio, inquietaba a los altos caballos de los guardias y los hacía patear. Un jinete que se abría paso a duras penas entre los bailarines saludó al comandante:

—El embajador ha salido de su alojamiento con su séquito —dijo.

—Muy bien... ¿Cuántos son en su séquito?

—¡Trescientos jinetes!

El oficial que estaba a la izquierda del comandante, al oír las palabras del soldado:

—¿Trescientos jinetes?

dijo, poniéndose lívido.

—Sí...

El comandante encargado del protocolo de hoy se echó a reír:

—Estos turcos... Qué pequeños se vuelven cuando se ven apurados. ¿Dónde está su antiguo orgullo? Ahora el mundo ha cambiado. En Rumelia no tienen fuerza. ¡Mira, tratan a nuestro príncipe como a un gran emperador!

El primer oficial, más lívido aún, preguntó:

—¿De dónde lo deduce?

—El rango de los embajadores corresponde al número de su séquito. ¡Mira, un embajador trae los regalos y la patente del padishá con trescientos jinetes!

—Habría sido mejor que el embajador los trajera solo.

—¿Por qué?

—Porque sí...

—Pero entonces no lo habríamos aceptado.

—¿Por qué no?

—Porque no estaría a la altura de nuestra gloria. Como una orden, un favor, una limosna... En cambio, un embajador con trescientos jinetes en su séquito así... ¿Qué significa? ¿Lo sabes?

—¿Qué significa?

—Que el padishá quiere decirle a nuestro príncipe: «¡Eres mi igual!».

—¡Ojalá no fuera su igual y esos trescientos jinetes no hubieran entrado en Valaquia!

—Chocheas, Dimko...

El primer oficial sonrió amargamente. Torció su cara lampiña. Con los ojos mortecinos y ausentes que levantó de la crin de su caballo miró a su comandante:

—¿Que chocheo, eh?

dijo.

—En toda la inmensa Valaquia desconfías de trescientos jinetes. Son el séquito de un embajador... No te dejes engañar por sus lanzas bordadas, sus ropas engalanadas, sus gualdrapas de oro, sus sillas bordadas en oro... Deslumbran la vista con su brillo, pero no pueden hacer nada.

—¿No son turcos?

—Turcos... ¿Y qué?

—Por muy adornadas que estén sus espadas, siguen cortando...

—¡Eres un cobarde! ¿Qué pueden hacer un puñado de jinetes, trescientos hombres, dentro de todo un gran Estado?

—.......

El comandante echó una ojeada a sus jinetes delante del palacio y a la infantería con las espadas desenvainadas que formaba en orden cerrado a su alrededor. Luego, haciendo corvetear al caballo, se volvió hacia el oficial:

—¡Solo en esta plaza tenemos más de cuatro mil soldados! Si los turcos cometen alguna grosería en el protocolo, los ahogaremos a todos a escupitajos.

Las gaitas callaron. El ruido de la plaza cesó de golpe. Las cadenas de bailarines de la hora se deshicieron. En el centro se abrió un camino amplio. El turco enviado por el padishá llegaba en un caballo blanco con su alto turbante; los faldones de su largo caftán aleteaban a ambos lados. Su séquito, que lo seguía al trote con arreos bordados en oro y espadas enjoyadas, miraba riendo a aquel pueblo que veía por primera vez. Cuando faltaban cincuenta o sesenta pasos para el palacio, el famoso comandante de la guardia volvió a encabritar su caballo rojo y avanzó. Llegó justo delante del embajador. Saludó. Se quedó así. Hizo decir al intérprete de a pie que corrió a su lado:

—Aquí desmontará usted. Irá a pie al palacio de nuestro príncipe.

El modesto turco:

—Muy bien... —dijo.

Bajó del caballo. Era un hombre moreno, ancho de hombros, de estatura mediana y bigote caído. El esplendor de su ropa verde oscura con ribetes dorados y de su cinturón enjoyado, que asomaban bajo su reluciente caftán de seda, no le sentaba muy bien a su cuerpo grueso. En sus maneras no había una fina elegancia de caballero, sino una sosegada marcialidad. La plaza abarrotada parecía llena hasta los bordes de trescientos turcos. El comandante del protocolo, hinchándose, hizo por medio del intérprete otra exigencia:

—Su séquito se quedará aquí. Entrará usted solo a la presencia.

El turco le preguntó al intérprete:

—¿Y cómo voy a llevar yo solo las cosas que traigo del padishá?

El intérprete se lo explicó al comandante. Repitió en turco la respuesta que recibió:

—Tomará tres soldados de su séquito. Ellos también entrarán a pie detrás de usted con los regalos.

—Muy bien...

—Vamos.

El comandante, encabritando el caballo, se hinchaba inclinando la cabeza ante el pueblo alegre que lo aplaudía gritando «¡Hurra, hurra!..». ¡Qué victoria era aquella! ¡Ahí venía un gran embajador turco a pie detrás de él! Al llegar a la puerta del palacio saltó del caballo. Por medio del intérprete les explicó al embajador y a los tres soldados que llevaban «un tambor en funda de cuero, un estandarte metido en una bolsa roja y una pesada maza» cómo debían entrar detrás de él a la presencia, cómo debían saludar, cómo debían permanecer en actitud de respeto. Desenvainó la espada. Subió de un salto los escalones de piedra. Cruzó el gran corredor. Los hombres de la nueva corte se agolpaban en las puertas para ver al embajador turco. ¡El embajador caminaba bamboleando su gran turbante! Sus pasos eran a la vez espaciados y pesados. Sonreía a los que lo miraban alrededor y devolvía los saludos. Sus grandes ojos negros eran muy alegres, muy brillantes. Tenía la ceja derecha levantada. Le rozaba el borde del turbante. Al llegar a la sala del trono, el comandante se detuvo y se volvió. Los examinó a todos con atención, como para ver si había en la vestimenta de los turcos algo contrario al protocolo. Luego, con la mano, enderezó el turbante del embajador, que estaba muy inclinado hacia delante. Se lo echó un poco hacia atrás. Les explicó por señas cómo debían inclinarse en presencia del príncipe. Luego abrió la cortina de la alta puerta, a cuyos lados había centinelas con la espada desenvainada. Entró delante. Avanzó hacia el príncipe sentado en el trono. Se inclinó hasta el suelo. Retrocedió. Salió. El embajador y los tres turcos quedaron en el centro... Todos los jefes boyardos, los guerreros famosos, los voivodas, estaban alineados alrededor del alto trono. Todos estaban de pie. Una luz cruda que entraba por las ventanas abiertas se mezclaba con aquel pesado silencio palaciego y daba a la sala atestada el aire de un templo desierto. El embajador besó la patente que sacó del pecho. Se la llevó a la cabeza. Luego, mirando al suelo, avanzó. Se la tendió al príncipe, que permanecía inmóvil en el trono como una estatua enjoyada. En la mano derecha el príncipe tenía un cetro de oro. Miró aquel papel, que tomó con la izquierda, como si fuera algo sin la menor importancia. Luego se lo dio a su joven chambelán de penacho azul, que estaba a su izquierda. El embajador, con los ojos aún en el suelo, retrocedió de espaldas. Tomó la maza del hombro del soldado del centro. Era un instrumento pesadísimo, dorado, de empuñadura amarilla y reluciente. Caminaba mirando al suelo, sonriendo. Todas las miradas seguían su movimiento. Llegó delante del trono. De pronto... con una rapidez que el ojo no podía ver, levantó aquella terrible maza en el aire y la descargó sobre la corona de diamantes del príncipe con tal fuerza que...

...Nadie en la sala pudo moverse. Todos se quedaron helados donde estaban. Se volvieron de piedra. Acto seguido, el embajador, sacando una gran espada de debajo del caftán, gritó en valaco:

—¡Ahí lo tenéis... El rebelde que se dejó llevar por la pasión de la independencia ha recibido su castigo!

Sus ojos se habían encendido, su estatura había crecido de pronto como la de un gigante, su turbante se había vuelto puntiagudo, su bigote caído se había erizado. Los jefes boyardos, los guerreros acorazados, los heroicos voivodas no se movían, como sin vida, y temblaban mirando a su soberano muerto, con la cabeza aplastada sobre el trono. El embajador se volvió hacia sus soldados, en el centro de la sala:

—Hasan —dijo—, ve a tocar el tambor en la puerta. ¡Mustafá! Tú lanza un grito en valaco. Que los soldados de la plaza depongan las armas enseguida y se rindan.

Luego, al que sostenía el estandarte:

—¡Venga, corre deprisa, planta el estandarte en la plaza!

le ordenó.

—A sus órdenes...

—A sus órdenes...

dijeron, y salieron los tres corriendo.

La gente del palacio estaba silenciosa, quieta, sin vida, como pinturas brillantes, magníficas y doradas en muros oscuros. Todavía ninguno de ellos podía moverse.

Ante los ojos atónitos de aquellas caras color de cera, aquel único turco se echó a los hombros los largos faldones del caftán. Envainó la espada. Alargó la mano y cogió la maza ensangrentada que había quedado sobre la cabeza que había aplastado. La dejó en el suelo. Luego bajó al muerto del trono de un tirón. Se sentó en su lugar.

En un valaco muy fluido:

—¡Vamos, obedecedme en nombre del padishá!

dijo...

Los ricos jefes boyardos con pieles de lobo, los valientes guerreros de grandes espadas, los voivodas de armadura de acero, con la lengua trabada por la turbadora agitación de un miedo cuya causa no conocían, pisoteando el cadáver todavía caliente del que dos minutos antes había sido su soberano, besaban la mano de aquel terrible turco que se había apoderado de toda Valaquia en un instante, de un solo golpe, y no se atrevían a mirarlo a la cara.

Los guardias de fuera del palacio quedaron tan desconcertados como los de dentro. No pudieron moverse de miedo. Tiraron las armas al suelo y se rindieron. Solo dos... ¡al comandante borracho, que alzó la espada contra el que tocaba el tambor gritando «¡Estáis rompiendo el protocolo!», y al primer oficial, que quiso huir a galope tendido, les cortaron la cabeza! Eso es todo...$kitap$, 900) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'es', 7, $kitap$El bigote cortado$kitap$, $kitap$Hay que creer en las palabras de ese hombre llamado Darwin. Sí. ¡Los seres humanos descienden sin duda del mono! Porque, mira, cualquier cosa que vemos la imitamos al instante: sentarnos, levantarnos, beber, caminar; en fin, en fin, todo…

Cuántos hombres hay que, sin ninguna necesidad, se ponen ese anteojo de un solo cristal que llamamos «monóculo». Porque los figurines de los álbumes de moda que hojean en la sastrería llevan monóculo.

En fin… No alarguemos el cuento. Yo también soy uno de esos imitadores. Sigo todas las modas. Hace seis o siete años vi que todo el mundo se cortaba el bigote a la americana; naturalmente, ya imaginarán que yo me lo hice cortar enseguida. Ah, sí, yo también me lo corté; de verdad, tal como quería Darwin, me parecí a mis antepasados.

Pero al principio me dio tanta vergüenza que no se lo puedo describir. Sobre todo el primer día, para no cruzarme con ningún amigo, volví a casa por las calles traseras. La muchacha acogida que me abrió la puerta, al verme así, soltó un alarido espantoso. Con la agitación de una yegua que ha visto un lobo, salió huyendo a grito pelado. Empujé la puerta y subí. Quién sabe qué le contaría a mi madre la muy bribona. Mi madre vino a mi cuarto. Yo me tapaba la boca como si me dolieran las muelas, sin enseñar el bigote.

–¡Ay, traidor, canalla! ¡Ya no eres mi hijo! —dijo.

Lloraba a lágrima viva. Sus pobres manos sin sangre temblaban, y por el violento latir de su corazón unos hipidos hondos le sacudían el pecho y la cabeza.

–¿Por qué, madre querida? —dije.

–¿Que por qué? —gimió—, ¿dónde está tu bigote?

–¿Por qué voy a ser un canalla, un traidor, por cortarme el bigote? Mi madre se echó a llorar todavía más, a hipar todavía más:

–¿Crees que no lo entiendo? —dijo—. Dicen que los que se cortan el bigote son los masones. ¡Así que tú también eres masón! ¡Que la leche que te di te sea ilícita! ¡Ay, así que tú también eras masón y nosotros sin enterarnos!..

Por más que intenté explicarle que había cometido aquel escándalo por pura imitación, y casi sin darme cuenta, no sirvió de nada. Mi madre lloró aún más. No creía mis palabras. Golpeándose las rodillas:

–¡Ojalá hubiera parido piedras en vez de parirte a ti!.. —se lamentaba.

Y justo en ese momento, ¿no va y llega mi padre?.. La muchacha acogida le había ido con el cuento del estado de mi bigote. Cuando lo vi subir por la puerta entornada con su grueso bastón, temblé. Mentiría si dijera que no tuve miedo. Comprendí que estaba perdido. Mi padre entró de golpe. Yo seguía tapándome el bigote con las manos. Blandiendo el bastón en el aire:

–¡Quita las manos, a ver!..

gritó. Ya la cosa se había complicado. Me inventé enseguida una mentira:

–Padre querido, hoy, al encender el cigarrillo, sin querer me prendí fuego en un lado del bigote… Por eso me lo hice cortar. Pero a nuestro viejo no se le escapaba una:

–A mí no me la das con queso —dijo—. ¿O sea que a todos los petimetres que llenan las calles se les quemó el bigote con una cerilla?

Me callé. No respondí.

Mi padre abrió la boca y no se mordió la lengua…

Ante la furia de mi padre no sabía qué hacer y suspiraba por dentro: «¡Más me valdría haberme cortado la cabeza que el bigote!». Mi padre dijo su última palabra: renegó de mí y me echó de casa.

–¡Fuera ahora mismo! Y ni se te ocurra decir que volverás… Porque aunque te vuelva a crecer el bigote, tu honra no volverá…

¿Qué íbamos a hacer? No tuve más remedio que salir. No tenía adónde ir. Me acordé de un amigo que vivía en Topkapı. «Por lo menos iré a quedarme en su casa», me dije.

Caminé hacia la línea del tranvía. En la esquina vi a nuestros amigos deportistas. En cuanto me echaron la vista encima:

–¡Bonjour, bonjour! —gritaron todos—. Ahora sí que pareces una persona… ¿Qué era ese bigotazo?.. ¡Parecías un agá de los jenízaros salido de la tumba!..

No di ni respuesta ni saludo. Seguí andando. Aquellos señores encontraban muy oportuna, muy simpática, mi desgracia, a la que mi madre y mi padre habían dado cada uno su propio sentido.

Me subí al tranvía de Topkapı. Iba casi vacío. Me senté en un rincón como un culpable. Vino a sentarse a mi lado un hoca efendi de barba entrecana con turbante a rayas. Compré mi billete. De vez en cuando miraba afuera. Se me fue la vista hacia el hoca efendi. Me fijé. Me estaba mirando fijamente… Me dio un vuelco el corazón. «A ver si este también va a declararme infiel por el bigote», me decía. El corazón me latía cada vez más fuerte. Quise levantarme y bajarme. Me estaba preparando. El hoca efendi sonrió:

–¡Bendito seas, hijo mío! ¡Que Dios te acompañe! —dijo. A mi agitación se sumó ahora el asombro:

–¿Por qué, señor? —le pregunté.

–Ver a jóvenes elegantes como usted siguiendo la tradición del Profeta es un gran orgullo para nosotros —dijo.

El hoca se echó a reír:

–Pues mire, hijo mío, se ha cortado usted el bigote —dijo—, ¿no es esa la noble tradición del Profeta?$kitap$, 356) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'es', 8, $kitap$Consuelo$kitap$, $kitap$La mansión de piedra que estaba justo a la entrada del gran camino recto que venía del oeste estaba tan quieta como un mausoleo sin visitantes. Un mayordomo de barba blanca, extraño y abatido, apoyado en el hueco de su portón de hierro pintado de verde, pensaba mirando el suelo, las huellas vagabundas y revueltas. Tras las ventanas desiertas, de postigos cerrados, parecía esconderse un grito de duelo hondo e inaudible. Los heridos de la derrota de cinco semanas atrás que llenaban la ciudad, los caballos sin baticola, las mulas hambrientas, los carros rotos, los soldados cojeando, los jinetes sin escudo, los jenízaros sin casco, los sipahis sin lanza, arrastraban un instante sus tristes reflejos sobre los altos muros blancos como una pesadilla pasajera de sombras y luego, temblando, se borraban.

El muerto que yacía en aquel mausoleo era İskender Pachá, comandante de Erzurum. Desde hacía semanas estaba sentado, solo del todo, en su cuarto oscuro como el interior de un ataúd polvoriento, postrado sobre la alfombra de oración que le hacía daño en las rodillas. Aquel a quien esperaba con una calma mecánica, recitando bendiciones sobre el Profeta, era el Ángel de la Muerte, que se retrasaba. Ya iban treinta días justos... Siempre le parecía oír unos pasos en el oído, y llamaba a su joven mayordomo:

—¡Fazıl!

—Señor.

—¿Ha venido alguien?

—No, señor.

—....

Cuando el fiel muchacho cerraba la puerta que había entreabierto, İskender Pachá retomaba su adoración sin fervor en el silencio de ataúd que de pronto volvía a oscurecerse. Ya no le quedaba ninguna esperanza en el mundo. Lo único que quería era salvar su fe. Es verdad que no era un hombre cobarde. Pero esperar una muerte segura cada día, cada hora, cada minuto, incluso cada segundo... le había roto el valor y le había debilitado los nervios. ¡Sí, o le cortarían la cabeza o lo estrangularían! Cada vez que lo pensaba, le parecía sentir en la nuca el contacto nítido de una cuchilla fría. Al borrarse aquel contacto nítido, se le aparecía delante su propia imagen estrangulada: los ojos reventados, el turbante rodando a un lado, el cuello apretado por una soga engrasada, los zapatos salidos de los pies, la faja de seda desatada, la lengua negra colgando de la boca oscura y espumosa, un cadáver... ¡El cadáver de İskender Pachá arrastrado por el suelo!

Temblaba, se frotaba los ojos y volvía a recitar sus bendiciones. Aquella imagen corporal de su próximo fin era tan nítida, tan fuerte que... ahora ni siquiera podía pensar en los jardines del paraíso, en los cortejos de huríes y efebos, en el árbol de Tuba, en el puente del Sirat que habían adornado la pura imaginación de su infancia... Se le había parado la mente. Tenía los nervios y el cerebro muy cansados. No podía comer. Tenía un puño de plomo atascado en la garganta. Solo de vez en cuando bebía agua. Cuando se levantaba a renovar las abluciones, se le doblaban las rodillas y en los ojos le revoloteaban manchas rojas y oscuras. A veces, cuando se tumbaba en el diván y se adormecía, se despertaba con sueños terribles y burlones. Lo que venía después de la muerte no le cabía en el entendimiento; se oscurecía de pronto como la idea misma de la nada. ¡La verdad más grande era aquella: su propia imagen estrangulada que no se le apartaba de los ojos! Sí, no había ninguna esperanza, ninguna esperanza de salvación. Su culpa era muy grande. Mientras el Solimán de la época hacía ondear la bandera turca hacia las murallas de Viena... mientras muchos de sus compañeros con quienes había ganado gloria en los campos de batalla, afortunados beylerbeys, ponían de rodillas ante sí a los enemigos más nobles, él había caído en la emboscada de un advenedizo sin valor y había quedado deshecho; el hijo del sah, İsmail Mirza, había entrado con engaños en Erciş, había arrasado la fortaleza, había hecho cortar la cabeza al guardián de la fortaleza, İbrahim, el campeón famoso en el mundo al que tanto quería el padishá, y luego había engañado con mil artimañas a la gente de Ahlat y la había invitado a abandonar la ciudad «a cambio del perdón». Supuestamente aquellos desdichados se retirarían y se irían libremente. Pero el traidor İsmail Mirza, en cuanto salieron por las puertas de la fortaleza, los había despedazado a todos —niños, mujeres, viejos... A todos, sin perdonar ni una sola vida. En lugar de castigar a aquel asesino monstruoso, él, con el despiste de un soldado novato, había rodado a la emboscada tendida contra él. Junto a él habían caído mártires los héroes más renombrados: los beyes de Trebisonda, Malatya, Bozok y Karahisar. Los agás de las alas derecha e izquierda, junto con un hombre tan fino, tan valioso y poeta como Mahmud Bey, bey del sanjak de Biga, habían sido hechos prisioneros y quizá degollados... ¡Él, de algún modo, se había salvado! Era un milagro. Pero ojalá no se hubiera salvado. ¿Qué podía haber tan insignificante como una muerte inesperada? ¡Pero qué terrible era aquella muerte cuando se la esperaba!

İskender Pachá volvió a oír pasos:

—¡Fazıl!

—Señor.

—¿Ha venido alguien?

El mayordomo respondió por el hueco de la puerta:

—Han venido unos oficiales, señor.

—Mándalos al tesorero, que hablen con él.

—A sus órdenes, señor.

Desde hacía un mes lo había dejado todo en manos de su tesorero, diciendo: «Ya no tenemos tiempo para ocuparnos de las cuitas del mundo. Es nuestro tiempo de arrepentimiento». Sin embargo, el tesorero, que no lograba asegurar los víveres, el orden y la disciplina del ejército desbaratado, se veía aún obligado de vez en cuando a enviar oficiales al comandante. La gente de la casa, que esperaba el destino de su amo con una desesperanza tan clara como la suya, ya no lo molestaba. Cada uno se había puesto a buscar remedio para su propia cabeza. Ningún ruido turbaba el aire de tumba de aquella mansión vacía en la que se esperaba al Ángel de la Muerte. Un viento fresco y airado que soplaba de vez en cuando golpeaba los muros y se deslizaba por los tejados, y en los salones desiertos los genios jugaban a la pelota.

Pero un día, sobre su alfombra de oración, doblado en dos con la resignación de un derviche que ha alcanzado el camino místico, İskender Pachá quiso olvidar su muerte segura. En ese momento recordó su pasado. Le pasaron por la imaginación su servicio como escudero de Hüsrev Pachá cuando era muy joven, luego como jefe de porteros, más tarde como sargento. Se había casado cuando era «tesorero medio». Su mujer, sus hijos... Sus hijos aún eran muy pequeños. ¿Dónde estarían ahora? ¡Qué sería de ellos! ¡Cómo se había ganado en su día el favor del padishá con las hazañas que mostró en la conquista de la fortaleza de Van! Ninguno de los comandantes se atrevía a quedarse en aquella fortaleza peligrosa. Él se había quedado por su propia voluntad y había derrotado al enemigo muchas veces. Y luego, en la región de Erzurum, donde era comandante, ¿no hacía temblar su nombre a sus enemigos? Pero, de algún modo, había cometido una imprudencia. A los jenízaros y a los séquitos de los comandantes que el padishá había enviado a aquella frontera les había dado licencia diciendo: «En invierno no caben muchos hombres en la fortaleza de Erzurum». No había pensado en absoluto en la aparición de Mirza İsmail. Los soldados que tenía a mano eran muy pocos. Aparte de los comandantes y la gente de la casa, había muy pocos soldados. Y luego, aquel sueño que había tenido la noche antes de encontrarse con el Mirza... Ahí estaba, lo recordaba: mientras iba en un caballo negro por un camino estrecho y lleno de matorrales, le había salido al paso una serpiente. La serpiente le sacaba su lengua bífida y huía entre los matorrales. Él saltaba del caballo, corría, la agarraba. Pero en cuanto la agarraba, se le quedaban las manos bañadas en sangre. Ya no había serpiente ni nada. Por la mañana se lo había contado a los comandantes y a los ulemas que fueron a verlo, y uno

había dicho: «Agarrar una serpiente es agarrar veneno. Es la imagen de la pena y el pesar».

Y un viejo hoca:

«Parece que el hijo del sah viene contra usted. Si Dios quiere, lo atrapará...»

así lo había interpretado.

Y él había creído aquella interpretación auspiciosa y, al ver los dos regimientos que el Mirza había adelantado para engañarlo, había perdido la paciencia, el juicio, la razón y el discernimiento, y se había lanzado sobre ellos. Es verdad que después se puso de espaldas a la fortaleza. Combatió durante horas. Le mataron doce caballos debajo. Luchó en el campo de batalla hasta que cayó la noche, hasta quedarse solo. Pero ¿es la guerra solo valor? Lo que hacía falta de verdad era previsión. Mientras el gran padishá, previsor, había destinado tantos soldados a la frontera, él no había comprendido la sabiduría de aquella medida, había dado licencia a muchos y los había mandado a sus casas. ¡Su culpa era grande!.. ¡Imperdonablemente grande! Solo la muerte podía lavar aquella culpa...

Volvió a pensar en su muerte. Sí, el verdugo y los guardias de palacio salidos de Estambul ya debían de estar muy cerca. ¿Qué remedio había sino resignarse al destino? Poco a poco se incorporó. Sus ojos estaban acostumbrados a la oscuridad de su cuarto, que nunca iluminaba. Veía el amplio diván, la jofaina y el aguamanil de las abluciones que estaban en el rincón. Alrededor de los postigos de la ventana brillaban finas líneas de luz. Se levantó. Y, temblando, bebió unos sorbos de agua del cantarito que había en el estante del armario... Luego se tumbó en el diván. Llamó a su mayordomo:

—¡Fazıl!

—Señor.

—Entra.

Entró el muchacho, de túnica larga y estrecha y gorro corto de fieltro:

—¿Qué manda, señor?

—Sé que los que traen nuestro decreto ya están muy cerca de aquí. Tú no dejes de vigilar el camino. Espera. En cuanto veas a los jinetes en el camino, ven enseguida y avísame. Si estoy dormido, despiértame, para que haga las abluciones. Para que me ponga a rezar. Mientras esté sentado en el tahiyyat, que el verdugo cumpla la orden que ha recibido. Díselo a los guardias. Esta es mi última voluntad. Que no vea a ninguno de ellos. ¿Has entendido, hijo mío?

—He entendido, señor.

El muchacho sollozaba. İskender Pachá cerró los ojos. Cuando salió el mayordomo, el viejo silencio de ataúd del cuarto volvió a oscurecerse como una noche de calamidad sin mañana.

Un día, hacia el atardecer, en aquella oscuridad lúgubre, mientras İskender Pachá se arrepentía y pedía perdón, el mayordomo entró por la puerta. No podía abrir la boca:

—......

—¿Qué pasa, hijo mío?

—......

—Dilo...

—... ¡Ya vienen!

No hacía falta preguntar quiénes venían. Lo sabía.

—Muy bien —dijo—, cumple mi última voluntad tal cual... Que no interrumpan demasiado mi oración. Que hagan lo que les hayan ordenado. Yo estoy con Dios.

El muchacho tomó las manos de su benefactor. Llorando, empezó a besarlas:

—Perdóneme lo que le deba, señor.

—Te lo perdono, hijo mío; si Dios quiere, alcanzarás lo que deseas. No me hagas hablar ahora... Anda, abre los postigos de estas ventanas.

El mayordomo, llorando, abrió los postigos cerrados desde hacía semanas. Entró a raudales una luz cruda. A lo lejos, por delante del polvo y el humo que levantaban, corrían unos jinetes. El pachá ya tenía hechas las abluciones. Se puso de pie sobre su alfombra extendida hacia La Meca. Volvió la cabeza a la derecha. Miró las ventanas abiertas. Veía por última vez aquel cielo azul, aquellas nubes blancas. Se llevó las manos débiles a las orejas; se obligó una vez más a olvidar todo lo que tenía en la mente sobre el mundo y lo que no es Dios. Por dentro dijo: «¡Que esté con Dios!». Recitaba las suras, se inclinaba, se postraba. Después de rezar dos rakats, volvió a ponerse a rezar. Mientras recitaba, oía sin querer el ruido de los cascos, el tintineo de las espadas.

—... ¡Estaban subiendo!

El más leve repiqueteo crecía en su cerebro con ecos ruidosos. Oyó la voz susurrante de su mayordomo como un alarido. Les estaba diciendo su última voluntad:

—No le interrumpáis la oración.

—Está bien, está bien.

—Lo que os hayan ordenado, hacedlo enseguida.

—¡Bien, bien!

—¡Aquí está! Venid...

Se abrió la puerta que tenía detrás. Sintió que toda su sangre, quemándole el cuerpo al retirarse rápidamente de las venas, se le acumulaba en el pecho ahogado. Iba a asfixiarse. No podía respirar. Estaba sentado en el tahiyyat. Al decir «Atestiguo que no hay...», quiso levantar el índice de la mano derecha, que se le había vuelto de piedra sobre la rodilla. Gastó el último esfuerzo de su conciencia. No pudo levantarlo. No tenía fuerzas. No pudo recitar el resto del tahiyyat. Se le trabaron las mandíbulas. Se le oscurecían los ojos. El corazón se le paró. Ni siquiera pudo temblar. Pero... ¿y eso? Con el corazón que volvía a latir, un fuego venenoso se le extendió por todo el cuerpo. Le ardía todo. Iba a caerse. Antes de caer, con un último esfuerzo, dio el saludo:

—La paz sea con vosotros y la misericordia de Dios...

Se volvió también hacia la izquierda. Luego, sin mirar a ningún lado, cerró los ojos:

—¿Qué esperáis? ¡Vamos!

dijo, exhalando su último aliento.

—. . . . . . . . .

—¡Hay mercedes para usted de nuestro padishá, con un rescripto imperial, mi pachá!

—. . . . . . . .

¡Una voz que no conocía!... Al volver la cabeza, en lugar de ver a un demonio renegrido con la espada desnuda o una soga en la mano, vio a cuatro sargentos con ropas rojas, fajas de chal y gorros bordados en oro. Uno sostenía en brazos un gran fardo bordado en oro, como un niño en pañales. En la mano del segundo, una espada de oro... Echó un vistazo al tercero: una maza enjoyada... El cuarto sargento avanzó. Se le acercó. Se arrodilló. Besó la bolsa roja que tenía en la mano. Se la llevó a la cabeza. Luego se la tendió. El pachá, que no veía espada ni soga, estaba desconcertado. Agarró la bolsa que le tendían con una prisa aturdida. La besó deprisa. Se la llevó a la cabeza, rompió el lacre, la abrió. Reconoció la letra de su padishá:

«... Que tu rostro brille en ambos mundos. El hijo del sah y su ejército no estaban a tu altura. Has demostrado tu valía. Y no te has quedado corto en valentía. La victoria y la derrota dependen de la voluntad de Dios. Ten el corazón en paz...»

No podía creer lo que veía. Se iba a morir de alegría. El padishá recordaba sus antiguas hazañas, lo consolaba por la desgracia de la derrota que había sufrido y le escribía que, para que no se afligiera, le concedía un ropaje de honor, una espada de oro y una maza enjoyada. Al terminar aquella sublime carta de consuelo, aquel justo, grande y sagrado rescripto imperial, İskender Pachá se sintió tan ligero que... se puso de pie como una pluma. Su alta figura estaba tan derecha como una columna de acero. Sus mejillas amarillentas se encendieron al instante. En sus grandes ojos azules prendió una llama de vida. El sargento traía también cartas de los demás visires. Las tomó también. Las abrió una por una. Les pasó la vista. Todos, por orden del padishá, lo consolaban. Hizo dejar sobre el diván el fardo bordado en oro, la espada de oro y la maza enjoyada.

A su mayordomo:

—Fazıl, aloja a los agás en una habitación. Que descansen; mañana hablaremos con ellos —dijo.

Tras los engalanados sargentos, que lo saludaron inclinándose hasta el suelo, salió también su mayordomo. El İskender Pachá sin vida de dos minutos antes había resucitado de repente. Al quedarse solo, sonrió. Se desperezó. Bostezó. Caminó despacio hacia el diván. Abrió el fardo. Un ropaje de honor color púrpura, pesado, bordado en oro, con botones de diamante... Alargó la mano y tomó la espada. La empuñadura y la vaina eran de oro macizo. La desenvainó y tanteó el hierro de la hoja con el pulgar de la mano izquierda. Luego volvió la cabeza hacia la ventana luminosa. En el horizonte, al final mismo del camino, el sol, medio puesto, estaba como la puerta del paraíso que se hubiera acercado. Miró y miró: dentro de aquella puerta sublime le pareció ver, con sus finas lanzas y sus banderas, el gran ejército de cuya marcha hablaba el rescripto imperial. Aquel ejército derramaría las luces de la justicia sobre el consentido Irán en medio del valiente Turán. Se le erizó todo el vello. Los ojos se le llenaron de lágrimas de alegría y emoción. Sí, mañana, sin duda, él también... ¡él también, junto con ellos, blandiría por la causa del derecho, por la causa de la verdad, aquella espada afilada de empuñadura de oro que ahora tenía en la mano!$kitap$, 1143) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'es', 9, $kitap$La mansión encantada$kitap$, $kitap$Sermet Bey se volvió hacia el guarda que iba detrás de él:

—Mira, otra mansión vacía...

dijo.

Un edificio blanco y elegante delante de un pequeño pinar. Brillaba hasta deslumbrar la vista, como si fuera de mármol. Las malas hierbas habían invadido sus parterres. En la verja de hierro de su jardín colgaba un gran letrero de «Se alquila». El guarda sacudió la cabeza:

—¡Siga, señor, siga!... Ese sitio no le conviene.

—¿Por qué, hombre?

—Alquile la casa que le enseñé hace un momento. Es pequeña, pero da muy buena suerte. A quien vive en ella le nace un hijo varón.

—¡Cómo vamos a caber doce personas en cinco habitaciones! Veamos esta, esta... Es justo lo que necesitamos...

El guarda, otra vez, con un gesto tajante:

—Aquí no pueden vivir, señor...

dijo.

Sermet Bey no podía apartar los ojos de la mansión. Tenía amplios balcones por todos lados. Parecía apoyada sobre sus cimientos. Era chata y ancha como una gallina austríaca blanca echada sobre los huevos. Desde hacía veinte años, desde que tenía mujer e hijos, siempre había soñado con un nido así. Con una impaciencia nerviosa:

—¿Por qué no podemos vivir aquí? —preguntó.

—Señor, en esta mansión hay un hada.

—¿Qué hada?

—¡Un hada normal y corriente! Sale de noche. No deja en paz a los de la casa.

Sermet Bey no era de los que creen lo que ven con los ojos y oyen con los oídos. Mientras no agarraba algo bien con la mano y lo sentía, no juzgaba que existiera. A su juicio, el ojo y el oído eran cada uno una madriguera de mentiras. La mentira siempre nos entraba por esas cuatro puertas. Pero la mano... Pero el tacto no se tragaba ningún cuento. Todas las supersticiones y las falsas creencias corrían al ojo y al oído para atacarnos el cerebro. Se echó a reír.

—¡El hada no puede hacernos ningún daño!

dijo. El guarda miró a Sermet Bey a la cara como si hubiera oído una blasfemia.

—Todos los que entran dicen eso al principio, pero no aguantan ni un mes.

—¿Y a ti qué te importa? Venga, vamos a ver este sitio.

—La llave la tiene el dueño.

—¿Quién es el dueño?

—El dueño es Hacı Niyazi Efendi. El que vive en esa mansión de al lado...

—Venga, vamos a por la llave.

—Bueno, pero...

Se dieron la vuelta. Caminaron hacia una casa vieja pintada de almagre, de la que entre los árboles espesos solo se veía el tejado del piso de arriba.

Por el camino, el viejo guarda les contó brevemente la historia de la mansión blanca. Desde hacía diez años, los que entraban en ella no habían podido quedarse más de un mes. Primero aparecía el hada, luego tiraba piedras grandes, grandes, y por fin venía a romper los cristales y no dejaba en paz a los de dentro por las noches. A dos de los inquilinos les había dado un ataque al corazón, a las muchachas acogidas de tres las había poseído un mal, y la mujer de uno había abortado del susto un niño de seis meses. Pasaron bajo los almendros en flor a cuya sombra pastaban unas ovejas. Llamaron a la puerta verde de la mansión roja.

Hacı Niyazi Efendi era un antiguo funcionario de las fundaciones pías. Con la Constitución se había retirado de la oficina con una indemnización y había empezado a ganarse la vida comprando y vendiendo casas. Pero era un hombre muy honrado. Aunque vendía quizá cien casas al año, no le colaba su propia mansión encantada a ningún cliente bobo venido de fuera que no supiera distinguir Chania de Konya: «Temo a Dios, ¿qué necesidad tengo?», decía. Nunca ocultaba que su mansión estaba encantada. Abrió él mismo la puerta. El guarda le dijo que Sermet Bey quería ver la casa:

—¡Muy bien, adelante! —dijo.

Fue delante. Cruzaron el jardín. En la calle, Hacı Niyazi Efendi sacó una llave de latón del bolsillo de su túnica de paño amarillo. Abrió la verja del jardín. A Sermet Bey:

—Esta llave abre también la mansión.

le dijo. Avanzaron; el jardín era de verdad algo salvaje. Por el abandono se había convertido en un barranco sin pisar. En el pequeño pinar de detrás de la mansión había también un silencio salvaje. El guarda no entró en la mansión. Se quedó en la puerta. Sermet Bey la recorrió con el dueño. No había nada que objetar a la decoración. La planta baja era toda de mármol. Aljibe, baño, pozo, gallinero, establo... Todo completo.

—¿Cuánto es el alquiler?

—No pido mucho. Ciento ochenta liras. Pero quiero tres años por adelantado.

—¿Por qué?

—Mire, señor, por esto: mis enemigos han hecho correr el cuento del hada para que la mansión se quede sin inquilinos. En cuanto entra alguien, todo el mundo empieza gratis la propaganda del hada. Al final los inquilinos creen haber visto las mentiras que han oído. Por ejemplo, en pleno invierno me dejan la mansión encima y se largan. Peor aún: los que se van se suman a los propagandistas. Si esto sigue así dos años más, no podré ni vender mi propiedad ni encontrar inquilino.

Sermet Bey preguntó:

—¿Cuánto tiempo ha estado vacía su mansión?

—La verdad es que hasta ahora casi nada... Pero el que entra se deja llevar por lo que dicen los vecinos. No dura mucho. Se asusta y se va.

—Yo no me asusto.

—Si Dios quiere.

—Pero tres años por adelantado es un poco fuerte...

—Qué quiere que haga, señor. Me he quemado. Si usted quiere...

A Sermet Bey le había gustado mucho la mansión. Y además el alquiler era barato. Por entonces pedían ciento cincuenta liras al año por cuchitriles de tres habitaciones.

Ese mismo día hicieron el contrato. Se pagarían por adelantado quinientas cuarenta liras, el alquiler de tres años. Al salir de casa de Hacı Niyazi Efendi, Sermet Bey sacó al guarda y le dio de propina un billete de veinticinco piastras. El guarda:

—Ha tirado usted el dinero, efendi —dijo—; no aguantará tres años, ni siquiera tres meses.

—Ya lo verás.

—Ya lo veremos. Hacı Efendi les cobra así tres años por adelantado a todos los que entran, pero ninguno aguanta ni un verano. Y el dinero que pagaron también se pierde.

Una semana después, Sermet Bey se mudó a la mansión con su numerosa familia. Era un auténtico vividor. Cada noche había música y jolgorio, comida, bebida, placer y diversión a mansalva. Siempre tenía cuatro o cinco invitados de entre sus parientes, hombres y mujeres. Sermet Bey era de Turquía. Pero había adoptado la máxima de los europeos: «De día, fatiga; de noche, placer». Sus hijos iban a la escuela. A sus hijas las había colocado de secretarias en grandes casas de comercio. Su mujer daba clases de piano en escuelas de niñas. La única que no trabajaba en casa era su madre, de setenta y cinco años. Ella se ocupaba de la cocina, de las criadas y demás. Cenaban cerca de la medianoche, nunca se quedaban de sobremesa y se acostaban enseguida. No habían pasado quince días. Una noche se oyó un grito en la planta baja. La criada Artemisia subió corriendo, chillando a pleno pulmón. Avisó de que algo blanco andaba entre los pinos de atrás.

—¡Os lo habrá parecido a vosotros!

dijo. Tampoco creyeron a las demás criadas que lo habían visto. Todos, grandes y chicos, salieron al balcón de la habitación de atrás. Vieron el fantasma blanco que Artemisia señalaba con el dedo. Estaba bajo los árboles, como si mirara la mansión. Sermet Bey se frotó los ojos:

—¡Caramba! —dijo—. ¡Mira qué fuerza tiene la sugestión!

Su mujer, sus hijas y sus hijos se pusieron amarillos de miedo. Su hija mayor:

—¡Qué sugestión ni qué niño muerto, papá! Ahí está delante de nosotros, ¿no lo ves?

dijo.

—Lo veo.

—Pues entonces, ¿qué es eso de la sugestión?

—Desde que entramos aquí, ¿hemos oído algo que no sea el cuento del hada? Todo el que venía decía algo. Ahora, bajo esa influencia, todos a la vez estamos viendo algo que no existe.

—Eso es imposible.

—¿Cómo que es imposible?

Sermet Bey les contó cómo el prestidigitador Casanova había hecho que todo el público de un teatro viera mal la hora en los relojes de sus bolsillos, y cosas así. «Nuestros ojos ven las mentiras que nos entran por los oídos», dijo, «pero no tocamos con la mano eso que vemos. En cuanto lo tocamos, desaparece». Luego se levantó. No hizo caso de las prohibiciones de su mujer ni de nada. Salió disparado al jardín para tocar con la mano la aparición. Fue hacia los pinos. Pero la aparición huyó. Desapareció. Aquella noche nadie en la casa, aparte de Sermet Bey, pudo dormir.

... Ya veían aquella aparición todas las noches. Cuando Sermet Bey salía a tocarla, la aparición huía. Parecieron acostumbrarse un poco. Pero una noche, mientras todos dormían, una sacudida terrible hizo temblar la mansión. Corrieron a los balcones. No vieron nada. Por la mañana encontraron una piedra enorme al pie del comedor. La madre de Sermet Bey empezó a decirle: «Si no nos sacas de esta mansión, no te perdonaré lo que me debes». Vivir dos meses por quinientas cuarenta liras... Aquello no le convenía a Sermet Bey. Pero noche sí, noche no, unas piedras grandes, grandes, no dejaban dormir a los de la casa y los tenían a todos en vilo. Sermet Bey iba cada vez hacia la aparición y no había forma de que la tocara. Los vecinos que se enteraron de que habían empezado las piedras decían: «Si no os vais pronto, también os romperá los cristales». Sermet Bey, al recordar la cláusula del contrato que decía «Al salir, todas las reparaciones corren por cuenta del inquilino», se fastidiaba aún más y pensaba hacer algo antes de que llegara la época de los cristales rotos. Poco a poco empezó a tambalearse también su propia convicción. Por fin decidieron marcharse. Pero no encontraban otra casa. Empezaron a oír mil historias más sobre la mansión. Al parecer aquello había sido antes un cementerio. Donde estaba la cocina yacía un santo de quinientos años... Sermet Bey, a pesar de las piedras arrojadas y los cristales rotos, seguía sin creer en el hada. Aquella hada siempre huía al interior del pinar y allí se esfumaba. Un día, Sermet Bey pensó esconderse en el pinar y aparecer de golpe ante el hada, o acercarse por detrás sin hacer ruido y tocarla. Nadie en la casa estuvo de acuerdo: «¡Te dejará fulminado allí mismo!», decían. Pero Sermet Bey, a pesar de la inquietud de su corazón, no había manera de que creyera en hadas, genios y cosas por el estilo. A la tarde siguiente fue a la arboleda. Se subió a una de las ramas bajas de un pino grande. Esperó y esperó. Llegó la medianoche. Los de la mansión tampoco podían dormir de la curiosidad. Veía a los pobres paseando por los balcones. De pronto le dio un vuelco el corazón. La aparición había salido.

Aunque sabía con toda certeza que, al tocarla con la mano, se esfumaría volando como una sombra, a Sermet Bey empezaron a temblarle las rodillas. Por dentro se dijo: «¡Yo no tengo miedo, pero mi cuerpo sí!». Saltó al suelo sin hacer ruido. Caminó detrás de la aparición. Las líneas de su silueta se veían muy claras. El fantasma no lo oyó acercarse en absoluto. Alargó despacio la mano. Tocó el cuerpo blanco. La aparición se sobresaltó terriblemente de golpe. Pero no desapareció. Se volvió y, al ver a Sermet Bey, echó a correr todo lo que pudo.

Sermet Bey había comprendido al instante que, como no desaparecía al tocarla, aquella aparición no era ningún hada ni nada parecido. No la dejó escapar. La persiguió. La atrapó cuando trepaba por una tabla apoyada en el muro bajo del final del pinar. Era muy fuerte. La aparición, viendo que no había resistencia posible, dejó de forcejear. Sermet Bey:

—¡Ya te enseñaré yo a burlarte de la gente!

dijo, echándose a la espalda a la pobre aparición. La arrastró hacia la mansión. Gritó:

—Traed una lámpara, vamos a verle la cara.

—...

La gente de la mansión había bajado hasta la verja del jardín.

—¡Era un hombre, el muy bribón! ¿No decía yo que en el mundo no hay genios ni nada?

La aparición no quería soltar por nada del mundo la sábana blanca de la cabeza. Sermet Bey se la arrancó a la fuerza. Se quedaron atónitos al ver a Hacı Niyazi Efendi, con la barba enredada en el bigote. El pobre se tapaba la cara con las manos para no enseñarla. El camisón de tela de Damasco que llevaba debajo estaba roto por detrás.

Sermet Bey soltó una carcajada.

Las muchachas, los niños y las criadas se quedaron pasmados.

La señora mayor

—¿Por qué asusta usted a los fieles de Mahoma hasta volverlos locos, efendi?...

dijo. Sermet Bey:

—¡Eso sé yo por qué es!

respondió. Luego le dijo a su hija mayor que trajera enseguida el tintero y la pluma y el papel del contrato que estaba en el escritorio. Hacı Niyazi Efendi, como helado, no respondía a nada de lo que le preguntaban y mantenía la cara vuelta hacia la oscuridad. Cuando llegaron el papel del contrato, el tintero y la pluma, Sermet Bey:

—¡Venga, coge la pluma!... Si no quieres pagar por los ataques al corazón que provocaste y los niños que hiciste abortar, ¡escribe lo que te digo y firma!

dijo. Hacı Niyazi Efendi agarró la pluma con un movimiento mecánico. Escribió sin vacilar lo que Sermet Bey le dictaba palabra por palabra:

«He recibido por adelantado de mi inquilino Sermet Bey mil ochenta liras, el alquiler de la mansión por seis años».

—¡Así me gusta!

—...

Firmó. Envuelto esta vez a medias en su sábana blanca, se marchó hacia el lado por donde se esfumaba cada noche.

Todos se quedaron asombrados de que Sermet Bey llevara dos años viviendo en la mansión. Cada vez que los vecinos le decían a Hacı Niyazi Efendi:

—Parece que los genios de tu casa se han mudado a otra. ¡Tu nuevo inquilino no tiene pinta de irse nunca!, él primero se ponía amarillo, luego colorado, y refunfuñaba esta respuesta:

—Ni abluciones, ni ayuno, ni oración, ni súplica... Mujeres y hombres, grandes y chicos, ¡todos borrachos de la noche a la mañana! ¡Válgame Dios, a esos no se les aparecería ni el diablo, cuanto menos los genios!$kitap$, 967) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'es', 10, $kitap$Primavera y mariposas$kitap$, $kitap$Por la ventana del saloncito, de cortinas gruesas y pesadas color fez, el exterior parecía una magnífica y luminosa acuarela. Un cielo azul puro. Árboles en flor... Pájaros que gorjeaban... El mar quieto, como dormido... En la orilla de enfrente, bajo brumas moradas y apenas perceptibles, los montes, las arboledas, las blancas mansiones junto al agua... ¡Y sobre todo ello, bandadas de gaviotas que volaban como la verdad aérea de un sueño mitológico! En el mullido sillón delante de la ventana estaba sentada una mujer delgadísima, amarillísima, viejísima. Había vuelto la espalda al exterior, como si estuviera enfadada con la primavera y con la vida. Sus ojos apagados se confundían con las sombras de los rincones. Frente a ella, tendida en una chaise longue, una hermosa muchacha morena leía un libro encuadernado en tafilete negro; por la ventana entraba una dulce brisa de abril que traía olores de flores y de campo, susurros del mar y de las olas. Desde hacía una hora las dos callaban y seguían así. Aquella bisabuela anciana tenía noventa y siete años cumplidos. De vez en cuando dirigía sus ojos, que a ratos se apartaban de la leve penumbra de los rincones como si despertaran, hacia la joven que leía frente a ella, hacia aquella nieta de su nieta... De pronto abrió su boca arrugada, en la que le quedaban tres dientes. Bostezó. Se llevó a la cabeza una mano amarillenta y rígida como el miembro de una momia. Se tocó el pelo, que parecía más blanco bajo su pañuelo color café. Pensó un momento. Volvió a bostezar. Al parecer iba a despertarse. La brisa excitante que entraba por la ventana abierta a su espalda la agitaba; los gorjeos soleados de los pájaros, los olores de flores y de hierba despertaban en su imaginación un alba lejana y eterna, una mañana infinita y multicolor. Poco a poco apoyó la joroba en el respaldo. Puso las manos sobre las rodillas y levantó la cabeza. Se enderezó un poco. A la nieta de su nieta:

—Hija mía, ¿por qué estás tan callada? —dijo—. Charlemos un poco.

La joven morena, sin apartar del libro sus ojos negros, nublados por ese eterno dolor de ausencia que nunca podrá saciarse en las últimas mujeres turcas de la nueva generación:

—Estoy leyendo, abuelita.

dijo. No tenía más que dieciocho años. Su manera descuidada de estar tendida en la chaise longue le daba una gracia excepcional; sus caderas, dibujadas con una nitidez artística bajo la fina enagua, parecían más llenas y más anchas; sus rodillas, más delicadas y mejor proporcionadas; sus piernas, tan vivas y despiertas entre las sombras rosas y blancas de sus faldas, más torneadas y deliciosas; sus pies, más pequeños. Sus manos brillantes, elegantes y finas, que resplandecían con una blancura luminosa sobre la encuadernación de tafilete negro que sostenían, descansaban sobre sus pechos, que se alzaban como si quisieran saltar de su seno con una prisa rebelde, como si los contuvieran. Su abundante cabello negro parecía dar a su rostro triste y melancólico un encanto dichoso que hacía pensar. La bisabuela preguntó:

—¿Qué lees, hija?

—Una novela.

—¿De qué trata?

—De nada.

La bisabuela volvió a ensimismarse. Miraba a aquella hermosa, aquella lozana nieta de la nieta que había envejecido y muerto hacía años. Aquel cuerpo era la primavera misma de la vida. ¿Por qué se mantenía tan ajeno a la primavera ruidosa y perfumada de fuera de aquella ventana que tenía a su espalda y que ella no quería ver? Aquella brisa de abril que a ella la agitaba, que le daba un irresistible anhelo de juventud, que era tan deliciosa y excitante como el beso de un enamorado de diecisiete años, ¿por qué no cubría los lutos desconocidos de la muchacha, por qué no despertaba en sus labios un poco de sonrisa, en sus ojos un poco de llama? Volvió a preguntar:

—Dímelo, hija mía. ¿Qué dice esa novela?

La joven alzó sus grandes ojos. Bajó el libro a las rodillas. Con un tono delicado:

—Abuelita, es una novela francesa, nada más...

dijo. Pero la bisabuela tenía curiosidad; quería entenderlo a toda costa:

—¿Cómo se llama?

—Désenchantées...

—¿Qué quiere decir?

—Quiere decir «Mujeres privadas de alegría y de felicidad».

—¿Y quiénes son esas?

—Nosotras... Las mujeres turcas...

La bisabuela pensó. Ahora miraba con mucha pena a la nieta de su nieta, que se alisaba con la mano izquierda el pelo negro y brillante; aquella muchacha era igual que una pobre desdichada que hubiera pasado por grandes lutos y visto desgracias.
No reía nunca, siempre estaba melancólica. Ah, eran esos libros los que las envenenaban, los que las marchitaban. Los que las dejaban ajenas a la primavera y a la felicidad. De pronto sintió una punzada en el corazón. Le daba lástima aquella joven, aquella hermosa muchacha. Apoyó las manos temblorosas y descarnadas en los brazos del sillón. Se incorporó un poco, como si se hubiera enfadado:

—¿Mujeres privadas de alegría y de felicidad, las mujeres turcas? —dijo—. ¡No, no! Las mujeres turcas nunca estuvieron privadas de alegría ni de felicidad. Las privadas de alegría y de felicidad sois vosotras. Las mujeres de ahora... Os habéis echado a perder. No os habéis parecido a vuestras abuelas. ¡Ay, nosotras!... Qué felices éramos de jóvenes. La primavera, esta primavera que tengo a la espalda, nos volvía locas de alegría. Ahora vosotras no veis estas cosas; os echáis sobre esos libros venenosos, os ensombrecéis, os marchitáis, os marchitáis y os volvéis criaturas ariscas, desastrosas, insoportables.

La joven sonrió. Siempre escuchaba así los reproches airados de su bisabuela, y a veces discutía con ella.

—¿Ustedes no leían nunca, abuelita? —preguntó.

—Leíamos. Los señores nobles y ricos enseñaban persa a sus hijas y les daban lecciones de Yamí. Les hacían leer la «Tuhfe-i Vehbí». Nos aprendíamos de memoria los gazales de Fuzulí y de Bakí. Entendíamos el Masnaví. Hacíamos prosa rimada y rimas perfectas, competíamos en versos con nuestros maridos y los dejábamos maravillados con nuestra memoria, nuestro ingenio, nuestras agudezas. Entonces el mayor elogio para una mujer era: «Docta, letrada, poetisa, sensata....». Ahora vosotras crecéis en manos de institutrices europeas, no conocéis las bellezas de vuestra propia lengua, aprendéis otras cosas de otros países. Cuanto más queréis pareceros a ellas, más os alejáis de vosotras mismas, odiáis todo lo que os rodea y os quedáis de verdad privadas de alegría y de felicidad. Ay... ¡Tira ese libro!

La hermosa muchacha morena volvió a sonreír:

—Está bien, abuelita —dijo—; tiraré este libro. No leeré. ¿Y luego me volveré loca dentro de esta casa aburrida, que para nosotras es una cárcel perpetua e indestructible, en la soledad de este encierro? Leo, me distraigo, encuentro un poco de consuelo.

—No, hija, lees, pero no consigues distraerte. Si vieras tus ojos... ¡Como dentro de una nube, de una niebla! Estás cada vez peor. Esos libros son todo veneno, todo pena...

—Bueno, dígame entonces: si no leo, ¿qué hago?

La bisabuela se puso a pensar; sí, ¿qué iba a hacer? Ahora todo se había convertido de verdad en una cárcel. De pronto recordó su vida de ochenta años atrás; entonces había un mundo de mujeres aparte del de los hombres, que ahora se había deshecho por completo. Ese mundo era muy amplio. Miles de mujeres hablaban entre sí, se visitaban, se divertían. Tenían diversiones y placeres propios. No había moda. Las hijas se ponían los vestidos de sus madres; las nietas, las joyas de sus bisabuelas. Babuchas bordadas en oro, mantos rojos... ay, sobre todo los mantos rojos... Sobre la hierba verde de la primavera, en los paseos, las mujeres brillaban igual que amapolas. No había entre ellas ninguna fea, es decir, ninguna flaca ni enfermiza. Los hombres solo conocían a sus mujeres; después del trabajo volvían temprano a casa. Creaban para sus esposas escenas inagotables de amor y de cariño. No existían los gabinetes de lectura, los casinos, las cervecerías, los clubes, los teatros, los cafés cantantes, las casas de solteros, ninguno de esos lugares de calamidad que separan a todos estos hombres turcos de sus esposas y dejan a las pobres mujeres turcas en casas solitarias como a un guardián olvidado. Las mujeres vivían con sus hombres sin pesares, y luego se reunían en los grandes salones de las grandes casas pintadas de almagre de entonces, en sus jardines con estanques y glorietas, en las huertas, a la orilla del mar, en mansiones junto al agua vastas y singulares; se divertían y eran felices. Qué juegos, qué costumbres, qué placeres había, que hoy están todos completamente olvidados.

Hoy no había más que la locura y la frialdad de leer en francés, de cambiarse de ropa sin cesar, de seguir la moda, una vana altanería, una pretensión de superioridad sin sentido ni razón. Lo europeo había entrado en nosotros como una peste, había borrado el rubor de nuestras mejillas, la sonrisa de nuestros labios, había desgarrado nuestros mantos, tirado nuestras babuchas, suprimido incluso nuestra alheña, que embellecía nuestros dedos haciéndolos brillar como un coral delicado. Al cambiar nuestras cosas y nuestros vestidos, había cambiado también nuestras almas; todo se volvió mentira, todo falso, todo imitación. Murieron nuestras tradiciones. La felicidad se transformó en una fantasía lejana, en una ilusión inalcanzable. Con nuestras costumbres se apagaron también nuestras alegrías. ¡Ahora, una generación desconcertada y doliente!... Una generación que lo odia todo, que lo ve todo mal, lo ve oscuro, desastroso, enfermo, sin cura posible... Ay, el ambiente enfermizo y tísico de hoy...

A la bisabuela se le cerraban los ojos. La rápida y repentina comparación de las dichas de hacía ochenta años con los sufrimientos de hoy le producía en la mente un cansancio intenso y le hacía lamentar seguir viva. La joven morena, mirando distraída a aquella madre de la madre de la madre de su madre, a la que le faltaban unos pocos pasos para cumplir cien años, a aquella tatarabuela de varias generaciones, trataba de imaginar cuál podía ser la felicidad de las mujeres de su tiempo. Pero no lograba encontrarla:

—Se ha quedado callada, abuelita... —dijo.

La anciana abrió sus ojos arrugados:

—¡Ay!... Estoy pensando en los viejos tiempos, en las viejas dichas.

—En los viejos tiempos, en su época, ¿qué había más que hoy, abuelita?

—Mucho... muchas, muchas cosas...

La bisabuela se enderezó del todo. Pensó un momento, como si reuniera en la mente lo que iba a decir. Luego empezó de nuevo. La joven miraba la oscuridad profunda y puntiaguda de dentro de su boca de dientes rotos, como si contemplara aún más las palabras que salían de ella.

—Sí, hija mía, había muchas cosas. Todo era para nosotras placer y diversión. ¡Todo! La infancia, empezar la escuela, ponerse el manto, casarse, dar a luz, incluso envejecer... Todo eso tenía sus ceremonias. Cada una de esas etapas en la vida de una mujer se convertía en ocasión de placer y de diversión para muchas otras mujeres. Toda nuestra vida transcurría en la diversión. No pasaba una semana sin que viéramos una entrada en la escuela, una circuncisión, una boda, una reunión de recién paridas. Hasta nuestros vestidos y nuestra alheña eran motivo de fiesta. Teníamos nuestras coplas, nuestras canciones. Nos reuníamos, competíamos en versos entre nosotras, y en las noches de invierno nos echábamos la suerte con los diwanes de los poetas; hasta las estaciones eran una fiesta. Cada estación tenía su costumbre, su diversión, su tradición propia. Por la tarde poníamos tarros blancos al pie de rosales de un año que aún no habían florecido nunca, echábamos dentro nuestros anillos y dedales, y a la mañana siguiente, al salir el sol, los sacábamos cantando coplas. Había mujeres que sabían mil coplas, ninguna igual a otra, que todo el invierno encontraban miles de rimas para lo que dijera cualquiera, sin repetir jamás una que ya hubieran dicho.

La bisabuela seguía con esa actividad incansable propia solo de las mandíbulas de los viejos que chochean un poco, alargando su charla. En ese momento una bandada de pájaros se había posado en las ramas de un árbol cerca de la ventana. Gorjeaban con fuerza, mezclando sus chillidos agudos con la voz débil y temblorosa de la anciana:

—Sí, hija mía, nosotras no pensábamos como vosotras: «¿Qué hacemos?». No hacía falta. No sabíamos lo que era el aburrimiento. En resumen, todo era motivo para reír y divertirse. La primavera, por ejemplo... Ay, vosotras os quedáis encerradas en las habitaciones. Cuando llegaba la primavera, todas nos echábamos a los jardines. La primavera tenía diversiones y tradiciones propias.

—¿Como cuáles, abuelita?

—¿Como cuáles? La primavera, como cada estación, era motivo de fiesta. En primavera nos echábamos la suerte de todo el año, reíamos, nos divertíamos, jugábamos. Ay, esa adivinación... Era tan poética, tan encantadora, tan delicada. Siempre se cumplía. Todas creíamos en ella.

—¿Cómo?

—Cuando llegaba la primavera y los árboles empezaban a florecer, las hojas a reverdecer, la hierba a asomar la cabeza, nuestros ojos ya no podían quedarse en las habitaciones. Corríamos al jardín y paseábamos en medio de la primavera. La primera mariposa que viéramos era nuestra suerte para el año. La buscábamos, la esperábamos. Cantábamos coplas para que la primera mariposa fuera blanca o rosa, y echábamos sobre las ramas retales de tela blanca y rosa. Teníamos miedo de ver una mariposa amarilla o negra, ¡y cuántos nervios pasábamos!

—¿Por qué?

—Porque cada mariposa tenía un significado. Ay, vosotras no sabéis estas cosas, no creéis en ellas. La mariposa blanca: felicidad, buena suerte... La mariposa rosa: salud y bienestar... La mariposa amarilla: pena, enfermedad... La mariposa negra anunciaba desgracia, luto y muerte. Cuando veíamos una mariposa blanca nos convencíamos de que aquel año nuestra suerte estaba abierta, de que seríamos felices... Bajo las flores de la primavera cantábamos canciones en honor de la mariposa blanca...

La bisabuela seguía; explicaba también los significados generales de las mariposas vistas por primera vez en bandadas: decía que las bandadas de mariposas blancas anunciaban riqueza; las de mariposas rosas, abundancia; las de mariposas amarillas, hambruna; que las bandadas aciagas formadas por mariposas rojas, que se veían rarísima vez, eran señal segura de una guerra sangrienta, y las de mariposas negras, de un interregno, de la muerte del sultán; se alargaba, contaba que antes de los grandes acontecimientos las mujeres de entonces siempre observaban esas bandadas y avisaban a sus hombres. La joven morena ya no escuchaba; había clavado sus grandes ojos negros en la claridad azul y blanca del cielo de abril que se veía por la ventana a espaldas de su bisabuela, y soñaba. Era verdad que hacía ochenta años las mujeres debían de ser felices. Ellas, la nueva generación, cuanto más leían, más comprendían y más se acercaban a los hombres, más se alejaban de su feminidad primitiva, de la hembra; en las almas se encendía una rebelión, una revolución, y las ataduras de la condición de hembra que la antigua feminidad tenía por motivos de placer y de felicidad les parecían una cadena de fuego y de hierro. Miraban sus casas, silenciosas y desconocidas como un templo privado, con ojos de cárcel, y consideraban los gruesos velos de sus çarşaf negros como mortajas de esclavitud aplastantes, marchitadoras, salvajes y despiadadas. Pero ¿no tenían razón? Puesto que no había forma de evitar el «progreso», y el progreso significaba necesariamente cambiar, necesariamente no parecerse a lo antiguo, tampoco la feminidad turca de hacía siglos podía quedarse en su estado primitivo y rudimentario. Dejaría de ser una marioneta, una muñeca, saldría de la inocencia, en suma, de la mera condición de hembra; llegaría a ser una mujer verdadera, sería, si no superior a los hombres, al menos igual, se haría humana, humana en todo el sentido de la palabra... Ya no oía las palabras de su bisabuela, que se alargaban entre extrañas fantasías como los relatos de la «historia sagrada». Por su imaginación pasaba la proclamación de la Constitución de hacía un año, con sus ruidos, sus alegrías, sus discursos, sus teatros, sus conferencias; le parecía oír todavía los interminables aplausos, la pesadilla de las ovaciones. Qué felices habían sido aquellos días para ellas. Por un momento habían esperado verse libres de aquella esclavitud negra y asfixiante y alcanzar el derecho de ser humanas. Ay, qué pronto se había apagado aquella esperanza, o la habían apagado; cómo, de qué manera tan trágica se había roto aquel sueño... Pensaba, quería llorar, temblaba. Pero... ¿pero no podían esperar algo del porvenir? ¿No llegaría un día en que la feminidad turca, con su alta comprensión, con su belleza convertida en maravilla gracias a una selección natural y fortuita de seis siglos, con su inteligencia, saliera al escenario de la humanidad como una mujer europea y se elevara ante el respeto y la adoración?... ¿Cuánto tiempo más podía durar la resignación de hoy? La bisabuela continuaba su relato interminable; la joven morena soñaba sin poder responder a las preguntas sombrías que se mezclaban en su mente con vagas fantasías. De pronto sonrió. Echar la suerte con las mariposas... Sería muy divertido. ¿Qué veredicto darían las creencias de la antigua feminidad turca sobre la suerte de la nueva feminidad turca? Tenía curiosidad. Se incorporó en la chaise longue donde estaba tendida. Se puso de pie. La bisabuela se había callado. Miraba con asombro aquel levantarse repentino de su nieta. Preguntó:

—¿Qué pasa, hija, por qué te has levantado?

La hermosa muchacha morena, riendo:

—Yo tampoco he visto ninguna mariposa esta primavera. Voy a mirar, no por mí, sino por las que son como yo, por las muchachas turcas, por la suerte de todas las muchachas turcas.

dijo, y se acercó a la ventana. La bisabuela se levantó temblando de su sillón.

—Mis ojos no ven tanto —decía—, pero déjame mirar a mí también, por vosotras...

Las dos estaban junto a la ventana. A la derecha se alzaba la joven con su figura magnífica y esbelta; a la izquierda, la diminuta y jorobada bisabuela estaba callada e inerte como un trozo de cera podrida. Miraban afuera. Toda la naturaleza brillaba con una luz dulce y cálida que deslumbraba los ojos. El sol se reflejaba en el mar y lo hacía parecer un río de plata eterno e infinito que corría hacia otros mundos. Las hojas pequeñas, de un verde oscuro, de los árboles temblaban de gozo, de vida, y caían flores blancas sobre los caminos. La orilla de enfrente, con sus montes verde pálido, sus arboledas moradas, sus blancas mansiones junto al agua, recordaba un país de espejismo, una capital de hadas. Callaban, miraban. Aún no habían visto ninguna mariposa. Sobre los parterres aparecían pequeños enjambres de mosquitos que de pronto se desvanecían. Una sola gaviota pasó veloz, chillando, como si huyera de un peligro cercano, de un mal agüero desconocido. Unos pájaros a los que no se veía cantaban sin cesar; sus gorjeos parecían caer del cielo como una lluvia de luz viva y sonora. De pronto la joven se llevó la mano al corazón y, en voz baja:

—Ay, ahí está...

dijo. Cerca de la ventana, bajo las ramas floridas del árbol, revoloteaba una mariposa negra. La señaló. La bisabuela, con su dedo espantoso de esqueleto:

—Pero yo he visto antes que tú aquella blanca.

dijo, señalando una mariposa que revoloteaba sobre el estanque de mármol. La joven, con un último esfuerzo, miró también aquella:

—Ay, abuelita, no ve usted bien —dijo—; esa no es blanca, es una mariposa amarilla...

...De pronto un dolor desconocido asaltó su alma; se le oscurecieron los ojos. Aquella naturaleza brillante y lozana le parecía ahora desesperada; el estanque de mármol se parecía a la tumba de una reina joven y cautiva; los parterres del jardín, a las tumbas floridas y abandonadas de muchachas tísicas y prisioneras. Se retiró. Volvió a tenderse en la chaise longue. También la bisabuela, asustada por aquella primavera de mariposas amarillas y negras que le anunciaba la muerte, había vuelto a darle la espalda. Estaba sentada en su sillón hecha un ovillo, con la joroba bien salida. La joven abrió el libro encuadernado en tafilete negro que no había soltado; ahora aquel libro le cubría por completo la cara como una mariposa negra, enorme y muerta. No leía; con una superstición heredada y contagiosa casi llegaba a convencerse de que las mariposas no mentían; de que la suerte de la pobre nueva generación, de la feminidad turca de hoy, no era más que desgracia, pena y muerte; de que nunca podría rasgar su negra mortaja, nunca se libraría del velo; de que entre las paredes vacías y solitarias de las casas se marchitaría sin abrirse, como flores desconocidas, moriría antes de nacer... El pasado, las falsas creencias, eran tan fuertes, tan terribles, que vencían a toda comprensión, a toda ciencia, a toda técnica, a toda verdad, y quebraban desde la raíz aquella fuerza teórica imaginada de la ley del cambio. Pensaba; pero aquellas falsas creencias, aquella violenta tiranía del pasado áspero, obstinado y asesino, no eran exclusivas de los turcos, de Turquía sola. Hacía unas semanas, su hermano, que estudiaba en París, le había escrito que en la mesa común de la casa donde vivía no había carne ni mantequilla por la abstinencia, y que sería imposible encontrar algo igual a la locura católica, al fanatismo religioso de las familias de París, ni siquiera en el Sudán, en los desiertos, en el país arenoso y sin límites de los caníbales... De pronto recordó que la novelista de las mujeres privadas, que como ella soñaban con otros horizontes, otras dichas, otras vidas, después de hablar de que todo tiene un límite, le había dicho a la discípula de un gran escritor occidental: «...¡Pero la bestialidad humana no tiene fin!».

Por la ventana entraba una brisa tan triste y delicada como el último beso de despedida de un joven enamorado tísico que muere sin reunirse con su amada; traía olores de coronas frescas depositadas sobre tumbas frescas, y en las sombras de la habitación ondeaban fantasmas invisibles y enlutados...

A la bisabuela se le cerraban los ojos. El cansancio que aquella aciaga adivinación había producido en su viejo cerebro le había hecho el efecto de un somnífero. La joven... La joven morena tenía los ojos clavados en el libro; no leía; apretando las manos de lirio que sostenían el libro contra su pecho rebelde, anarquista, trataba de contener la revolución del corazón que le subía de dentro a los labios, aquel sollozo violento y sin motivo. En la quietud adormecedora y sombría de la habitación, aquellos dos cuerpos parecían dos símbolos desesperados e inconsolables de la feminidad turca antigua y nueva. Una, el último ejemplar de la generación de hacía un siglo, un recuerdo que pertenecía más a la muerte y al olvido que a la vida... La otra, una flor delicada e insaciable del progreso obligado y aciago, del cambio, de este siglo hasta hoy. Al fin y al cabo, la suerte de ambas era aquella habitación cerrada y solitaria, aquella tumba magnífica y adornada. La bandada de pájaros que se acercaba a la ventana a veces estallaba en un gorjeo violento, en un estrépito luminoso, y luego callaba. La bisabuela se durmió. Ahora roncaba con un estertor de agonía débil y sin fuerza. La nieta de su nieta, la joven, la hermosa, la morena, seguía conteniendo el sollozo, tendida en su chaise longue como helada. La corriente de la brisa primaveral, perfumada y florida, que entraba a intervalos irregulares por la amplia ventana, ¡trajo de pronto la mariposa negra que habían visto hacía un rato! Aquella mariposa negra, en el paraíso de la naturaleza brillante y magnífica, de la primavera florida y tierna, recordaba el alma negra del infierno, el agente de las tinieblas y de la ignorancia. Ahora aquella alma negra había llegado con los olores de la hierba y de las flores y aleteaba ante aquella amplia ventana. Contemplando a aquellas muertas vivientes de dentro, a las que el ambiente despótico, el pasado traidor, las creencias crueles habían matado antes de nacer, contemplando su quietud perpetua, parecía gozar y deleitarse; y los pájaros, que no se sabía dónde estaban, como si hubieran sufrido un ataque despiadado y abrasador, empezaron de pronto a gorjear con todas sus fuerzas, gritando amargamente con gorjeos violentos y trágicos que invadían toda la naturaleza.$kitap$, 1617) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'es', 11, $kitap$La primera oración$kitap$, $kitap$¡Ay, qué frío hacía esta mañana! Cuando dejé el calor de mi cama, mientras las tormentas enloquecidas aullaban y los vientos amenazadores golpeaban los cristales, y metí los pies descalzos en las zapatillas frías que habían absorbido todo el frío de la noche anterior, sentí temblar dentro de mí un escalofrío, un resto de la noche. Mi criado dormía, naturalmente; me daba lástima sacarlo de su cama caliente con aquel frío que quemaba. Abrí la puerta de mi cuarto. Fuera, los fríos voraces del invierno cortante y desgarrador me abofetearon la cara y las manos. Bajo aquellas bofetadas despiadadas me remangué. Hice las abluciones. Al volver a mi cuarto, un calor engañoso, como un aliento de consuelo, me rozaba desde debajo de la toalla los brazos, la cara, el pelo mojado. Aún no había despertado el alba verdadera. La quietud roja y apagada del alba falsa crecía y se ensanchaba, desgarrando la tienda fría de tinieblas de la noche. Me apoyé en la ventana. Ante mí, todas las casas que había a mis pies estaban inmóviles y sin vida, como si estuvieran terminando las pesadillas sin despertar de un sueño eterno. El mar dormía en una rigidez azul marino sin límites y, con sus olas blancas, trazaba una línea divisoria interminable a lo largo de las costas lejanas y brumosas que temblaban en las sombras fugaces del alba.

Entre las casas, el pequeño y viejo alminar de la Mezquita Vieja, pobre e insignificante, pero que se alzaba hacia el cielo con una majestad espiritual, estaba aún vacío. Luego... En aquel instante eterno, mientras todas aquellas tinieblas grisáceas del final de la noche goteaban como una transparencia azul y rojiza, en el balcón del alminar se movió la débil sombra del joven almuédano. Me envolví por completo en mi bata. Encogido de frío y pensativo, mientras escuchaba la llamada a la oración, que resonaba desde lo hondo frente a aquel universo triste y oscuro como el recuerdo de una alocución divina inolvidable y hacía estremecerse mi alma de temor, pensaba en la primera de aquellas grandes mañanas, llenas de espiritualidad, en que he podido levantarme desde hace quince años. Ay, hace quince años...

Mi madre, de cuyo ámbito de consuelo estoy ahora tan lejos, a quien más quiero en el mundo, aquel ser venerado, el único al que he adorado en el mundo, sí, lo recuerdo, hace quince años me había despertado para mi primera oración del alba. Creo que también era un invierno como este. Mientras yo dormía en mi camita, en mi cuartito contiguo al suyo, acariciándome la frente con su mano delicada como un beso cautivo y cálido, peinándome el pelo con sus dedos delicados y finos:

—Vamos, Ömer mío, levántate —me había dicho—, levántate, vamos, pequeño.

Yo había abierto los ojos. La lamparilla de noche que ardía sobre mi pequeño escritorio del rincón —ay, no puedo olvidarlo, era una cabeza de gato— iluminaba la penumbra de las cortinas blancas de hule de mi cuarto de dos ventanas y miraba con sus ojos de cristal verde.

—Pero, mamá —le había dicho—, todavía es de noche...

Besándome otra vez en la punta de la ceja izquierda, el sitio donde siempre me besaba:

—No, pequeño, son las doce; luego se pasa la hora...

dijo, y me levantó cogiéndome por las axilas. Me puse mis zapatillas forradas de franela y, frotándome los ojos con los puños, la seguí. Cruzando en un instante el vestíbulo oscuro, entramos en su cuarto. La estufa negra y baja, que parecía un africano sentado con las piernas cruzadas, ardía rugiendo.

—Anda... Pervin también se ha levantado...

Pervin —era nuestra criada— estaba bajando de la estufa el aguamanil amarillo que tenía en la mano. Nunca habría imaginado que se levantara. Mi madre había dicho:

—Pervin se levanta todas las mañanas.

Aunque yo nunca me levantaba, me asombró que ella se levantara todas las mañanas. Me quitaron la bata, me remangaron, y me puse en cuclillas junto a la palangana de las abluciones. Mi mamá:

—Así te vas a cansar.

dijo, y me puso debajo un taburetito; me senté en él:

—¡Vamos, di la basmala!..

Pervin me echa el agua tibia en las manos; mi madre, a mi cabecera.

—La cara... Los brazos, otra vez tres veces...

susurra, y cuando me olvido:

—Anda, ¿y pasarte la mano por la cabeza?

con advertencias así me hacía repetir mis errores. Al terminar la ablución, mi madre y yo, recitando en voz baja las oraciones, me secamos los brazos y la cara, y Pervin me secó los pies. Y me puso los calcetines. Yo había ido delante de la estufa para calentarme. Al volverme, vi a mi madre extendiendo la alfombrilla de oración... Luego, cubriéndose la cabeza con su pañuelo verde, me había llamado:

—Ven...

Fui. Pequeñito como era, me quedé de pie con ella en una misma alfombrilla, junto a aquel cuerpo de madre querido y delicado, con la sinceridad y la felicidad de un niño. En dos palabras me repitió lo que tenía que hacer, lo que me había enseñado antes:

—Dos rakats de sunna... Añade lo que aprendiste anoche; no lo habrás olvidado, ¿verdad?

—No...

—Vamos...

Mientras ella hacía el takbir de apertura como las mujeres, levantando las manos hasta los hombros, yo también la había imitado sin querer. Después de terminar la sunna, mirándome riendo con una sonrisa dulce y penetrante en los ojos:

—Pequeño mío —me había dicho—, ¿eres tú una mujer? Las mujeres empiezan así; tú eres un hombre, tienes que llevarte las manos a las orejas.

Y levantándome las manitas hasta las orejas con sus manos cálidas:

—Así...

dijo, y me enseñó la apertura de los hombres. Yo también hice el takbir así y terminé la oración pensando en qué me diferenciaba de mi madre, por qué era yo un hombre, qué era ser hombre, y que ser hombre tendría que suponer otras diferencias además de pegar a las niñas pequeñas y mandar sobre ellas.

Mientras rezaba, pregunté:

—¿Cómo tengo que pedir, mamá?

Ella estaba rezando, y al moverse sus labios también el pañuelo parecía temblar. Asintió con la cabeza; después de terminar su plegaria, todavía lo recuerdo:

—Primero di: Oh, Señor, cuya existencia es necesaria, te alabo porque soy musulmán... Luego di: te suplico que desbarates a los enemigos de nuestra patria... Luego di: te pido la salvación y la salud de todos los musulmanes que sufren, que están enfermos, que están en desgracia, que son pobres... ¡Y por ti mismo, pide ser bueno y no dejarte engañar por las mentiras de Satanás!

me había dicho. Yo recé por dentro aquella plegaria sencilla, en turco, acordándome de los libros árabes gastados, con sus signos vocálicos, que estaban apilados unos sobre otros en el armario de mi madre y que siempre me prohibían revolver con la advertencia «¡Son libros de oraciones, ni se te ocurra tocarlos!», y la Fátiha...

Mi madre, recogiendo la alfombrilla, me preguntó si iba a dormir o no; ¿tenía sueño? No lo sabía... No respondí.

—Pues entonces, anda, ve a traer tu libro, vamos a oír tu lección.

—Bueno.

Crucé deprisa el vestíbulo, ahora alumbrado por una claridad oscura y como de humo. Las cortinas de mi cuarto se habían blanqueado un poco; los ojos verdes de la lamparilla se habían apagado y habían quedado como dos puntos negros; como si aquella cabeza de gato, que yo miraba por las noches al dormirme, hubiera muerto, hubiera abandonado la vida. Cogí al vuelo mi libro, que estaba abierto sobre el escritorio, corrí junto a mi madre y no cometí ni un solo error. Por las noches mi madre decía:

—Lee la lección tres veces antes de acostarte, pequeño; mientras duermes, los ángeles te la enseñan.

Aquellos ángeles me habían enseñado la lección en sueños también aquella noche. Mi madre me acarició el pelo con tiernos elogios. Y:

—Todavía falta mucho para la escuela.

dijo, y me acostó en su propia cama. No tenía sueño; miraba a mi madre. Con su pañuelo verde en la cabeza, moviéndose como una visión en aquella oscuridad luminosa, tomó su Corán, se sentó en el amplio diván junto a la ventana y empezó a recitar con su voz trémula y delicada. Escuchando aquella hermosa voz, que dejaba en mi alma un eco poético de gemido... Viendo su rostro hermoso y casto bajo el gran pañuelo verde, tan parecido al de una hermana mía que había muerto... Y contemplando la leve armonía de súplica de su cabeza, que se mecía despacio, me iba quedando adormecido. El cielo brumoso que se veía bajo las cortinas se iba aclarando; unas cuantas estrellas rezagadas brillaban como raros diamantes azules caídos sobre un raso azul marino oscuro, brillando mientras despedían sus últimos destellos azules. Comparaba a mi madre con un ángel. Con esa fantasía, pensando en los ángeles... Creyendo contemplar a los ángeles que ahora debían de estar reuniéndose alrededor de mi madre mientras leía el Corán, me iba quedando adormecido. Sentía en la cara, en la punta de la ceja izquierda, donde en el más allá brotarían rosas y que nunca se quemaría si yo entraba en el infierno, un dulce escalofrío; luego, mirando moverse los labios de mi madre, que brillaban con la claridad luminosa de un lirio.... Me parecía sentir que las alas de aquellos ángeles invisibles rozaban mi pelo, mi pelo rubio y abundante, que mi madre acariciaba con los dedos finos que ahora sostenían el Corán, y me iba quedando adormecido.

Ay, la niñez de hace quince años y el yo de ahora... Una vida fatigosa en este mundo, que pasa sin sabor, sin alegría, sin cariño, sin amor y sin emoción, sin nada, más vacía que una nada vacía... Ahora mi alma, mi corazón y mi espíritu, heridos por ambiciones sucias, por codicias, por deseos lejanos que en verdad no valen nada, en suma, por esas inquietudes sin motivo e insoportables que son un resumen atónito de todo ello... Ahora, en esta vida perecedera, que es en sí misma un sueño tumultuoso y lleno de pérdidas, la niñez y sus recuerdos, lo único que no es pesadilla, cuyas dichas no puedo olvidar, como un sueño espiritual y precioso visto como si fuera esta misma noche, hace quince segundos... Ahora pienso: ¡qué extraña nada, qué inutilidad amante de lo efímero y llena de fantasía, qué rapidez tan vaga, tan misteriosa hay en la vida, nacida del paso a la inexistencia de estos pasados angustiosos y sin piedad!...$kitap$, 696) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'es', 12, $kitap$La oración de las ranas$kitap$, $kitap$La provincia... Es decir, la vida que se pasa fuera de Estambul, ¡qué agradable es! Solo lo sabe quien la ha vivido. De un lado, los notables, los ulemas y demás. Del otro, los funcionarios, los oficiales, los maestros... Luego la gente del pueblo, dueña de campos y ganado... Cada clase, cada grupo, tiene su propio café, su propia diversión, sus propios gustos. El único hombre al que se podría llamar «entre clases» es el médico municipal del distrito. Él siempre habla con todos, se trata con todos. Entra en los cafés donde se sientan los maestros, los funcionarios y los oficiales. La farmacia, en cambio, es el club de los notables. También pasan por allí los funcionarios de alto rango. Los despachos de los abogados se parecen hasta cierto punto a la farmacia.

En resumen, la provincia es un mundo muy agradable de por sí. Hace siete, ocho, quizá nueve años, yo era profesor de un liceo en un pueblo no muy lejos de Estambul. En la provincia, que es un mundo de por sí, la escuela es otro mundo. ¡Casi un mundo dentro de otro mundo! Veinte hombres distintos, viejos, jóvenes, listos, tontos, charlatanes, callados, salidos de cuatro o cinco escuelas de programas y fines opuestos: el director, el subdirector, los profesores, los ayudantes... El personal de administración... Alumnos internos venidos de los rincones más remotos de nuestro viejo y enorme imperio, que quedaba de otros tiempos, aquel en el que, mientras el sol se ponía por un lado, salía por el otro... Un montón de chicos de todas las razas, de todas las clases, en quienes no se había vuelto turco nada más que la lengua... ¡Pero qué armonía tan sincera había entre contrastes tan evidentes! Fanáticos, reaccionarios, liberales, y luego los que no tenían ninguna profesión ni inclinación definida se llevaban unos con otros como hermanos. Había un profesor de matemáticas extremadamente abierto de mente. El profesor de ciencias naturales era un joven serio que nos miraba a todos como a unos ignorantes de remate y nos compadecía por dentro. Yo era el profesor de literatura. El profesor de francés era judío. Cuando le tocaba guardia, en el estudio de la noche, apuntaba en caracteres latinos en su libretita de bolsillo las palabras que le preguntaban los chicos, y al día siguiente se enteraba por mí de lo que significaban. Una vez le preguntaron al pobre qué quería decir «cezbe-i Rahman», el éxtasis del Misericordioso. No lo entendió bien y apuntó en su libreta «cezve-i Rahman», la cafetera del Misericordioso. Me atrapó en la sala de profesores:

—¿Qué quiere decir «la cafetera del Misericordioso»?

dijo.

—¡Eso no existe!

me reí; él insistió. Hizo buscar al alumno que se lo había preguntado. Abrimos el libro. Cuando salió a la luz que lo había entendido mal, se convirtió en motivo de burla entre nosotros. Al pobre se le quedó para siempre el nombre de «la Cafetera del Misericordioso».

Y el director... Nunca he visto en el mundo un hombre tan amante del orden, de las leyes, de los procedimientos. Para empezar, no tenía trato personal con ninguno de sus subordinados; fuera del claustro vivía aparte, igual que un dios de la mitología. Entre nosotros su apodo era «a propósito de». Los días de consejo, a los que daba la máxima importancia, cuando nos reuníamos en su despacho, no dejaba hablar a ninguno; nos hacía escribir a cada uno escritos separados, «a propósito de, a propósito de, a propósito de», y fuera cual fuera el asunto, en cuanto hacía redactar algo con las mismas palabras, colgándole al final de las mismas frases el consabido «a propósito de», creía haberlo resuelto.

De mis colegas, el que más quería era Bahir Efendi, el profesor de ciencias religiosas. Después de la madrasa había terminado también la universidad. Rondaba los cincuenta. Era un hombre aferrado a sus ideas, elocuente, espabilado, gracioso y alegre. La razón de su amistad conmigo era que nuestras ideas sobre la educación eran las mismas. Porque, aunque yo sea un liberal nacionalista, estoy convencido de que la «educación» debe ser siempre «conservadora». El lugar de la revolución social no es la escuela, sino la vida. El deber de los maestros es afianzar en los niños la educación de la vida antigua. Como él pensaba igual que yo, en los consejos los dos, con nuestros partidarios, formábamos una fuerza y no dejábamos abrir la boca a los liberales, partidarios de la nueva educación moderna. Lo que más me cautivaba de Bahir Hoca eran su vivacidad y expresiones como «aquello sobre lo que se construye, aquello con lo que se construye, aquello para lo que se construye». Hablaba como si estuviera riñendo y agitaba el brazo derecho —con la agilidad de un Karagöz— como si quisiera dar a sus palabras cuerpos en forma de puño. Su único defecto era el narguile. Era tan adicto que no podía pasar sin fumarse diez al día, en el café, en la escuela. Un narguile, al fin y al cabo... No es una cosa como un cigarrillo. Es aparatoso... Hay que esconderlo del director, de los inspectores... Un día estábamos sentados en nuestro café ideando la forma de un narguile portátil. Por ejemplo, que después de fumarlo, al quitarle la parte de arriba, pareciera una garrafa, que la cazoleta cupiera en el bolsillo... Bahir Hoca:

—¿Y el tubo?

decía.

—Te lo enrollas a la cintura, debajo de la túnica.

—Se rompe.

—Enróscalo dentro del fez...

—No cabe...

Mientras hablábamos así, vimos entrar al médico municipal. Vino hacia nosotros y nos saludamos. Se sentó. El viernes iban a ir al convento bektashí. Habría cordero, música y también un poco de vino. Nos invitó a nosotros también.

Yo:

—¡No podemos ir!...

dije. Éramos maestros. No podíamos ir a reuniones así, con música, cantos y bebida. El médico insistió: «Ustedes no beban. Tápense los oídos. Véndense los ojos», decía. Además, varios de los colegas ya habían aceptado... Bahir Hoca:

—Si os lleváis mi narguile, voy.

dijo. El médico:

—Lo llevamos. ¡Y por Dios que lo llevo yo mismo, hoca!

juró.

Qué muchacho tan alegre, tan campechano. Era casi la alegría viva del pueblo. Los enfermos se curaban más con sus palabras que con sus medicinas.

El viernes fuimos todos en tropel al convento bektashí. Aquello parecía la visión de un paraíso que se hubiera conservado intacto desde los viejos tiempos felices. Era como si los vientos de la tormenta llamada historia nunca hubieran pasado entre aquellos plátanos centenarios, sobre el tejado tranquilo del edificio blanco y solitario. El estanque, tan grande que sin sus terraplenes se habría tomado por un lago natural, dormía entre sombras de esmeralda, con sus sueños de nenúfar abiertos. Nos recostamos en las esteras que habían extendido los derviches. El telegrafista cogió su laúd; el funcionario del catastro, su kanun. Había venido también Aleko el violinista. Empezó la música. El médico, gritando «¡El copero soy yo!», servía a todos, y se plantaba delante de Bahir Hoca:

—Yo tengo aquí mi narguile, ¿no?

—¿Un sorbo?

—En mi vida me he metido una gota en la boca.

—Toma un sorbo, haz gárgaras y luego escúpelo.

—¿Y de qué sirve?

—Por Dios que es antiséptico.

Bahir Hoca no quería parecer un fanático cerrado en reuniones así. Se metió en la boca un vaso de rakı. Pero el médico le hizo cosquillas al hoca. Le hizo tragar unas gotas. Aunque él negaba haberlas tragado, aquellas pocas gotas le dieron alegría para unas cuantas tinajas. Nos reíamos. Nos divertíamos. ¡Pero teníamos la cabeza como un caldero! En aquel paraíso verde había un estrépito infernal que no cesaba: en el enorme estanque, quizá un millón de ranas... Chillaban a voz en grito. Tanto que casi no oíamos lo que nos decíamos.

El médico:

—¡Caramba!... —dijo—. ¿Cómo hacemos callar a estas? Nos van a reventar los oídos.

Los derviches:

—Hagan lo que hagan, no conseguirán que se callen.

decían. Nos levantamos todos menos Bahir Hoca. Porque no era un ruido que se pudiera aguantar. Empezamos a tirar al estanque piedras, tierra, lo que nos cayera en las manos. Las ranas, como si se hubieran enfadado por nuestro ataque, se pusieron a gritar aún peor. El médico prendió fuego a unos periódicos. Se los echó encima para que se asustaran y huyeran. No, no... Hiciéramos lo que hiciéramos no se callaban; se desmandaban todavía más. Era imposible oír la música. Uno de nosotros:

—¡No hay más remedio que huir de aquí!

dijo.

—¿Adónde vamos?

—A algún sitio lejos del estanque...

Mientras deliberábamos así sobre nuestra emigración, a Bahir Hoca, al que habíamos olvidado junto a su narguile:

—Si quiero, las hago callar en un instante.

le oímos decir.

—¿Cómo?

—Les echo un soplo de oración.

—¿Y?..

—Se callan enseguida.

Aunque el ruido nos había quitado el buen humor, todos nos reímos otra vez. El médico decía: «¡Estas ranas no son una jaqueca para que se paren con un soplo de oración; son una plaga!». Pero Bahir Hoca, otra vez con el arrebato de un Karagöz enfadado, agitaba el puño y nos insultaba a todos por nuestra falta de fe. Sus gritos por un lado, el juicio final que armaban el millón de ranas por otro... En fin, era un guirigay. La reunión había perdido la alegría. Bahir Hoca:

—Que cada uno se siente en su sitio —dijo—; yo voy a la orilla del estanque a echarles el soplo. Si no se callan, escupidme en la cara...

—¡Venga, venga, entonces, hoca!...

—......

No lo creíamos, pero con la esperanza de que «saldría algo divertido» nos sentamos en nuestros sitios. El hoca se levantó. Cogió el narguile. Fue a la orilla del estanque. Nos había dado la espalda. Vimos que soplaba hacia el agua. No pasó ni un minuto. Las ranas se habían callado de golpe. Del enorme estanque no salía ni un ruidito. Nos quedamos pasmados. Él, apretando el puño, volvió triunfante y se acercó.

—¡Pero qué has hecho, por Dios!

A los que decían esto:

—¿No lo habéis visto? ¿Ni de vuestros ojos os fiais? Les he echado el soplo.

respondió.

Pasada media hora, las ranas empezaron de nuevo a croar. Ya no nos preocupaba. Bahir Hoca se levantaba, iba a la orilla del estanque y con un soplo las hacía callar otra vez a todas. Cuando iba, nunca dejaba con nosotros su querido narguile, diciendo: «Estáis borrachos, lo vais a romper». Nos divertimos hasta la noche. Hasta Aleko el violinista creyó en el soplo de Bahir Hoca. El médico no podía creerlo, pero tampoco se atrevía a negar el resultado que había visto con sus propios ojos. Los funcionarios del lugar, del asombro, ni siquiera pudieron seguir con el rakı. Los derviches bektashíes miraban pensativos al dueño del soplo, y quién sabe qué se les pasaba por la cabeza.

A la tarde siguiente estábamos sentados uno junto al otro con Bahir Hoca en el café, leyendo los periódicos de Estambul. Yo no entendía lo que leía; pensaba en cómo había hecho callar a las ranas en el convento bektashí como quien da una orden. Si se lo preguntaba directamente, estaba seguro de que me diría otra vez: «¡Ni de tus ojos te fías! Les eché el soplo, ¿estabas ciego?», y me haría callar a mí también, como a las ranas. Pero yo no era tonto. Le tendí mentalmente una emboscada científica. Primero le hice dejar los periódicos. Saqué una conversación muy agradable sobre psicología. Le encantaban esas cosas. Le explicaba que los animales no tienen alma, que las criaturas viven fuera del mundo espiritual, igual que las plantas.

—Yo también soy de esa opinión.

dijo.

—No, estás mintiendo.

dije.

—Por Dios...

—No, es mentira...

—¿Y tú qué sabes?

—Porque les echaste el soplo a las ranas. O sea, que no sabes que los animales viven fuera del mundo espiritual.

Retiró los brazos de la mesa. Se echó hacia atrás y se quedó quieto. Me miró fijamente a los ojos. Estaba entre la espada y la pared. Le había puesto en tal situación... Frunció sus cejas espesas:

—¡Yo no les eché ningún soplo a las ranas!

dijo.

—¿Entonces cómo las hiciste callar?

—....

No podía abrir la boca. Estaba en un buen aprieto. A su juicio, o reconocía su ignorancia o decía la verdad.

—Dímelo, entonces: ¿qué hiciste para que se callaran las ranas?

—Pues, hombre... ¿Eres tonto? ¿Cómo va a existir eso del soplo?.. Hice... esto...

—¿Qué hiciste?

—Dejé colgando el tubo del narguile...

—¿Y?..

—Las ranas lo tomaron por una serpiente. Huyeron enseguida al fondo.

...Pero una de las cualidades de la vida de provincias es también guardar secretos.

Bahir Hoca dijo: «No hay que estropear las creencias de la gente sencilla. No necesitan verdades científicas. ¡Ni se te ocurra contarle a nadie que les enseñé el tubo a las ranas! Que piensen que les eché el soplo».

Nunca dejé escapar ese secreto. Todo el pueblo oyó hablar del milagro del soplo del hoca. Hasta los bektashíes fueron testigos. Incluso las dudas del médico se fueron aflojando y derritiendo poco a poco. Cuando se hablaba de que Bahir Hoca había hecho callar a las ranas de un soplido, el pobre agachaba la cabeza:

—Cuántas cosas desconocidas hay en el mundo. ¡Nuestra ciencia no es ni la cienmillonésima parte de lo desconocido!..

decía, y no conseguía soltar su habitual carcajada alegre...$kitap$, 888) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'es', 13, $kitap$El efe solitario$kitap$, $kitap$Caminábamos desde la mañana. Los empinados senderos de cabras que recorríamos a trompicones a veces se perdían en las grietas abiertas por las riadas, a veces dejaban los espesos matorrales y se desviaban hacia hondonadas oscuras en cuyo fondo se veían las copas puntiagudas de los pinos. Íbamos a cazar osos. Mi guía era uno de los tiradores más famosos de la aldea de Kumdere. Aún estábamos muy lejos de los altos montes boscosos que íbamos a subir juntos. De vez en cuando caía una lluvia fina. No había sol. Desde el cielo brumoso, que parecía una cúpula morada sin fin, resonaban los tristes cantos del cuco, que recordaban las horas pasadas de la eternidad. Ya estaba muy cansado. El Martini que llevaba al hombro pesaba cada vez más.

—Si descansáramos un poco... —dije.

Mi guía se rio. Su cara alegre, de barba canosa y redonda, se sonrosó:

—¿Ya no puedes más? —preguntó.

No le confesé mi cansancio a aquel campesino robusto que, además de su escopeta de dos cañones y de la comida para tres días, cargaba también a la espalda con mi capote de fieltro.

—¡Venga, un poco de esfuerzo! Subamos a lo alto del barranco; de allí hasta Akkovuk el camino es bueno —dijo.

—...

Subimos media hora más. Bajo nuestros pies se desprendían piedrecitas y tierra caliza.

Al llegar junto a un pino enorme, mi guía:

—¡Aquí está lo alto del barranco! —dijo.

El suelo era barro. Las gotas de la llovizna que chocaban contra las ramas producían un susurro profundo. Me senté enseguida. Apoyé la espalda en el grueso tronco del pino. Saqué el paquete del bolsillo. Se lo tendí al viejo cazador, que había bajado la carga de la espalda:

—¡A ver, enciéndete un cigarrillo!

Con aire grave:

—Aquí no se fuma tabaco —dijo.

Pregunté:

—¿Por qué? ¿Es esto un oratorio?

—¡No!

—¿Entonces qué?...

Sacudió la cabeza. Despacio, como si dijera un secreto:

—Este es el lugar donde el Efe Solitario «se volvió misterio» —dijo.

Soplaba un viento fresco que aumentaba el susurro de la lluvia y hacía temblar las ramas de los pinos abiertas sobre nosotros como una tienda negra. Aquella parte de Anatolia, de horizontes escarpados, tan vacía, tan rocosa, tan temible, aquel camino solitario que iba al Bozdağ, había sido desde siempre guarida de bandoleros; yo no lo sabía. Nací en una aldea pequeña que dormía en un rincón escondido de un paso solitario. Crecí entre las leyendas de Ger Ali, de Köroğlu, de Develi, de Cellav. No sé si será por eso, pero me encanta escuchar historias de bandoleros.
Me metí el paquete en el bolsillo.

—Cuéntame, padre, ¿quién es ese Efe Solitario? ¿Cómo se volvió misterio? —dije.

El viejo cazador se sentó con las piernas cruzadas junto a su morral, se puso la escopeta atravesada sobre el regazo y, con sus grandes ojos color avellana, miró y miró el borde afilado del barranco cortado a pico, los profundos precipicios de granito de enfrente, que, mojados por la lluvia, habían tomado un color de sangre oscura. Luego se volvió hacia mí:

—Te lo contaré. Yo ya paso de los cincuenta. Entonces era muy pequeño. Se lo oí a las mujeres que la vieron. Ella nunca se dejaba ver por un hombre.

—¿Por qué no se dejaba ver?

—Porque era una muchacha.

—¿Una muchacha?

—Sí.

Mi asombro no sirvió de nada. Como todo campesino viejo que ama el pasado, que cree que todas las maravillas están en el pasado, que tiene el pasado por sagrado, siguió su relato con un entusiasmo inocente:

«Cuando se echó al monte tenía solo dieciséis años. Su padre se había mudado a nuestra aldea de joven; no tenía a nadie más que a su hija.

»Este hombre pasa un día, no se sabe cómo, por la granja de Eseoğlu. Uno de los guardas forasteros de allí le debía dinero; se lo reclama. No se lo dan. Él, al parecer, suelta alguna palabra fea. Enseguida matan al pobre. Cuando su hija se entera, va junto al cadáver de su padre. No llora ni se lamenta. Averigua quién disparó. Luego viene a la cabeza del distrito y corre al gobierno. "¡El que mató a mi padre es fulano, detenedlo!", dice. Nadie le hace caso. La muchacha no vuelve a la aldea. Había entonces un teniente de gendarmes borracho, que nadie sabía de dónde había venido ni de dónde era, amigo de Eseoğlu. Todos los días la muchacha lo para y le pregunta: "¿Todavía no vas a detener al que mató a mi padre?". Un día ese borracho se enfada con la pobre muchacha, la insulta y le dice: "¡Ramera, si vuelves por aquí te rompo la cabeza!". La muchacha no tiene miedo; delante de los gendarmes le dice: "¡Que estos sean testigos: si hoy no detienes al que mató a mi padre, te mataré!". El teniente de gendarmes monta en cólera del todo al oír estas palabras, se levanta de un salto, le da una buena paliza a la hija del yörük y hace que los gendarmes la echen a la calle.
Durante un tiempo, la muchacha desaparece...

»Un día, cuando el teniente borracho va a un banquete que daba Eseoğlu, recibe un balazo en la cabeza y muere allí mismo. Buscan al que disparó y no lo encuentran. Corre el rumor de que "la hija del yörük disparó". Pero nadie se lo cree. Todos piensan que se ha ido a Esmirna, recogida en casa de alguien. Pero antes de que pase una semana, matan también al guarda que mató al yörük. Poco después encuentran, degollado en su cama de la viña, el cadáver del dueño de la granja, Eseoğlu, que había hecho que el gobierno enterrara la causa del yörük. Todos los forasteros que habían venido a las granjas de los agás del pueblo como guardas, yegüerizos, pastores y demás, y que andaban con fusiles entre la gente desarmada, empiezan a caer uno a uno. La cosa llega a tal punto que los forasteros ya no pueden salir solos al campo. Al final dejan estas tierras en grupos y se vuelven a sus tierras. Durante un tiempo no se sabe quién es ese efe que mata, sin dejarse ver nunca, a los gendarmes crueles, a los funcionarios que roban al campesino, a los estafadores que engañan a los jornaleros.

»Ese efe va solo. No lleva consigo criados ni nada. A los que acuden a unirse los despide. Por eso los campesinos lo llaman el "Efe Solitario". Durante quince años enteros nadie salvo las mujeres pudo ver la cara del Efe Solitario. Cuando se encontraba con un hombre en el monte, le gritaba de lejos: "¡Cierra los ojos!", y luego se acercaba. Al que abría los ojos lo mataba enseguida; al hombre que no los abría le preguntaba: "¿Quién os oprime? ¿Tenéis algún funcionario que acepte sobornos?". Por miedo a ella, nadie en el distrito se atrevía a hacer el mal. Mandaba recado a los ricos, a las mujeres, y daba órdenes como: "Ayudad a tal pobre. Casad a tal huérfano. Construid tal puente. Abrid una escuela en tal aldea". Y era muy devota. Mi tía la vio un día cuando volvía de recoger leña. Lo contaba. Llevaba enrollado en la cabeza un paño de oración verde. Vestía ropa de hombre, estaba rezando en la ladera, era hermosa como un hada...

»Sí, durante un tiempo, por miedo a ella, nadie podía cometer una injusticia con nadie. El que sufría una injusticia asustaba a su enemigo diciendo: "¡Voy a contárselo al Efe Solitario!". Durante quince años no vinieron forasteros ni saqueadores ni a nuestra aldea ni a nuestro distrito. Los recaudadores del diezmo, los del impuesto sobre el ganado, los cobradores, los gendarmes andaban por las aldeas honrados como corderos. No ya sobornos: nadie se atrevía a aceptar ni la fruta que le ofrecían.

»Nadie tenía queja del Efe Solitario. Nunca se llevó a nadie al monte ni pidió rescate. Todo lo que pedía era para los pobres, los desamparados, las viudas, los huérfanos. A la aldea que no cuidaba su mezquita le mandaba recado: "Si no reparan las mezquitas antes del próximo Ramadán, les quemaré los pajares". Gracias a ella las mezquitas se llenaron de vida, el campesino se libró de la opresión, los huérfanos y los pobres volvieron a sonreír. En el bosquecillo de cada aldea colgaba una alforja de un árbol secreto. Cada vez que la alforja se vaciaba, la gente de la aldea le metía embutido y azúcar. El Efe Solitario tenía alforjas en quizá cincuenta ramas del distrito. No era una carga para nadie, no apretaba a nadie, vivía de lo que salía del corazón de cada uno.

»No lo alarguemos... Justo entonces, por la parte de Söke, surge una banda de bandoleros griegos muy feroz. El Estado saca contra esos forajidos un batallón regular. Dando vueltas y vueltas, el batallón llega también a nuestra zona y no hay forma de dar con el rastro de los griegos. En el pueblo oyen el nombre del Efe Solitario. Para no quedarse de brazos cruzados, se ponen a perseguirla. Los gendarmes del lugar se niegan a hacer de guías. El Efe Solitario se entera. Quiere pasar al Bozdağ. Una compañía de soldados se le adelanta, da la vuelta por detrás y toma Akkovuk. Otra compañía empieza a subir desde abajo. Acorralan al Efe Solitario justo aquí. "¡Ríndete!", le dicen. El Efe Solitario dice: "Sois soldados, sois mis hermanos, no quiero haceros daño. ¡Apartaos, dejadme seguir mi camino!". No le hacen caso. Le disparan. El Efe Solitario hiere levemente a unos cuantos soldados en la mano, en el brazo, en la oreja. Vuelve a gritar: "¡Hermanos soldados, dejadme, no quiero haceros daño!". Tampoco le hacen caso. La compañía que vino de Akkovuk y cercó el paso también empieza a disparar. Cuando queda entre dos fuegos, grita: "¡Hermanos soldados, por mi culpa os vais a disparar unos a otros; me voy, ya no estoy, dejad de disparar, avanzad y reuníos!". Siguen disparando descargas un rato más. Por fin, cuando la voz del Efe Solitario calla, creen que la han alcanzado. Avanzan despacio. Registran paso a paso delante y detrás del camino empinado. Aquí, al pie de este pino, no encuentran más que el Martini del Efe Solitario, su alfombrilla de oración de piel de ciervo y su paño de oración verde.
»Desde entonces nadie se ha topado con el Efe Solitario. Los yörüks que llevan sus animales por estas laderas en verano juran que ven bajar luz aquí todas las noches».

Había que ponerse en marcha para llegar a Akkovuk un poco temprano. La lluvia había parado. Me levanté y me colgué al hombro la correa del Martini. El viejo se cargaba a la espalda el morral de la comida y el capote. Eché a andar. Llegué al borde del barranco. Abajo había un precipicio tan hondo que daba vértigo. Jirones de niebla, como los sueños espantosos que deja una noche de pesadilla recién pasada, cubrían los pinos y las rocas enmarañados. Al guía, que se me acercó:

—El Efe Solitario debió de tirarse desde aquí para no caer en manos de los soldados... —dije.

—¡Dios nos libre! ¡Válgame Dios! Ella temía a Dios. Tenía una fe entera —replicó.

—¡Bueno, no echaría a volar!

—¡Se volvió misterio!

Riendo, pregunté:

—¿Y tú qué sabes?

Parpadeó con sus grandes ojos color avellana. Con la fe pura de la gente sencilla, segura de sus pruebas:

—¿Cómo no voy a saberlo? Si no se hubiera vuelto misterio, ¿bajaría luz aquí todas las noches? —dijo.$kitap$, 769) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'es', 14, $kitap$El topetazo$kitap$, $kitap$Fatma Hanım, que llevaba dos horas recitando «Salat y salam» sobre su vieja alfombrilla de oración de piel de ciervo, se puso de pie con el aire de una gallina clueca que baja de su percha y de pronto montó en cólera. Se le había ido la vista, quién sabe cómo, por la ventana al jardín.

—No hay poder ni fuerza sino en Dios... —dijo.

Sacudió la cabeza. Eructó: «Dios me perdone, Dios me perdone». Ahí estaba otra vez su marido, enredando con su carnero del sacrificio, enfureciendo a aquel animal bendito, haciendo topar al pobre.

Los siete abuelos de Fatma Hanım habían sido peregrinos y hocas. Había nacido entre hombres con turbante y crecido entre hombres con turbante. Era muy devota. Era muy rica. De su madre, hija de un juez de herencias, y de su padre, hijo de un jeque del islam, le había quedado una herencia que la gente de Erenköy llamaba «incalculable...». En su pequeña mansión, parecida a un mausoleo blanco y adornado en medio de un enorme jardín de diez dönüms, vivía sin hacer ruido, rezaba día y noche y repartía su dinero entre los conventos, los derviches, los pobres, los mulás, los huérfanos. Nunca salía:

—Tengo miedo de ver costumbres de infieles y caer en pecado —decía.

A sus ojos, toda mujer que se descubría la cara, que llevaba gabardina, que iba al cine, al mercado, al teatro, era una infiel.

A su casa solo iban sus amigas devotas y las ancianas que habían sido amigas de su madre; asistían a los banquetes que daba por el alma de sus difuntos en las noches de Ramadán, de Kandil y del Destino, y escuchaban los mevlids que hacía recitar a la famosa Hafız Saime, la de la voz hermosa, a cinco liras cada uno. Aunque se acercaba a los cuarenta, Dios aún no le había concedido un hijo. Siempre se acordaba de su marido:

—¡Algún designio habrá en esto!

decía, y nunca se desanimaba. En sus oraciones siempre pedía un hijo bueno y piadoso. Pero, pero su marido... Ay, esa era su única pena. Aquel hombre, que era además hijo de su tío materno, no era cosa que se pudiera aguantar. Pero «obedecer al cónyuge es la mayor de las devociones». ¿Qué iba a hacer?.. Soportaba todas sus impertinencias. Ya hacía casi veinte años que se había casado con él, y aún no había agarrado ningún trabajo por ningún lado. Espera hoy, espera mañana... Siempre comía y bebía de lo que había; cada día le sacaba dinero a Fatma Hanım con mil pretextos, y en sus tratos con los inquilinos que vivían en las fincas de la pobre no quedaba trampa que no hiciera ni enredo que no tramara. Fatma Hanım se daba cuenta de todo lo que hacía.

Pero no lo dejaba ver; como sabía que la paciencia y el aguante también son una devoción, callaba con gusto, como si estuviera haciendo una gran obra meritoria. Tenía un corazón tan puro, tan caritativo, tan devoto, que quienes la conocían de cerca y de lejos decían: «¡Esta no es una persona, es un ángel!». Ni siquiera dentro de casa se quitaba el paño de oración, no dejaba entrar a su marido en la cama sin abluciones, no hacía nada sin la «basmala» y no terminaba ninguna tarea sin un «¡Gracias a Dios!». Incluso las ancianas de la vieja clase distinguida de Erenköy habían acudido a ella durante la derrota de los Balcanes. Sabían que, pidiera lo que pidiera, Dios se lo concedía enseguida...

—¡Fatma Hanım, reza para que nuestros soldados derroten al infiel! —le dijeron.

Pero ella tuvo miedo. ¿Podía uno meterse en los asuntos de Dios? Porque lo que Dios hacía, lo hacía bien. Las mujeres ya salían a la calle destapadas y desvergonzadas. Las mezquitas retumbaban vacías por falta de fieles. A los niños pequeños les ponían sombrero. Mañana, a lo mejor, ni siquiera circuncidarían a aquellas pobres criaturas. Dios, enojado con todos esos males, nos estaba escarmentando con sus infieles. El terremoto, el incendio, el hambre, la opresión, la guerra, el cólera, la peste eran los castigos más famosos de Dios.

¿No decía en los Cuatro Libros que nos envió que siempre había castigado con esos castigos a las naciones que se rebelaban contra Él y no escuchaban sus mandatos? ¿No había hundido en la tierra al pueblo de «Lot» por aquel ultraje infame que cometieron contra los ángeles que pasaban por su tierra disfrazados —es decir, de incógnito—? Gracias a Dios, los ángeles ya no bajaban a la tierra como en otros tiempos. Si no, donde está Estambul ahora soplarían los vientos; y no lagos tan pequeños, sino océanos sin fin se agitarían allí.

Fatma Hanım creía que hasta su marido era una desgracia particular «enviada sobre su cabeza por Dios para ponerla a prueba». Con el afán de sacar la nota máxima en aquel examen divino, le aguantaba todo. Pero había dos cosas... al recordarlas se le encogía el pecho: «¡Dios me perdone, Dios me perdone, Dios me perdone!», decía, apoyando en la barbilla la borla de su rosario, cerraba los ojos y sentía los tormentos de un infierno sin fuego, que prende pero no quema. En su casa, además de una cocinera árabe vieja y veterana, heredada de su madre y de su padre, había una muchacha acogida de diecisiete años, rolliza, blanca y retozona. A aquella muchacha, a la que hacía hacer las abluciones las cinco veces del día, que no dejaba apartarse de sus rodillas, a la que hacía rezar sin parar y leer el Corán, su marido no la miraba con buenos ojos. Ella lo veía, lo comprendía. Cada vez que la muchacha se quedaba a solas con él, se ponía enseguida roja como la grana y morada. Y un día la vieja cocinera Nuruşeb:

—Tengo que decirle una cosa, señora. Esta mañana, bajo los pinos del fondo del jardín, cuando vi al señor apretando y apretando a Makbule hasta dejarla hecha un limón...

Cuando empezaba una historia así:

—¡Calla, calla!...

había gritado ella. En su vida habían oído sus oídos cosa tan horrible. Hizo callar a la cocinera. Pero tampoco volvió a perder de vista a Makbule, para que no se convirtiera otra vez en limón. Por la noche, al acostarse, la encerraba con llave; la abría cuando se levantaba para la oración del alba, y le hacía hacer todo delante de sus ojos.

Hiciera su marido fuera las barbaridades que hiciera, no le habría dolido tanto. ¡Pero dentro de casa, qué escándalo tan espantoso era aquello! Cada vez que se acordaba, el corazón se le empezaba a desbocar; «¡Dios mío, qué prueba tan terrible me pones!», decía, apretaba los dientes, fruncía los labios, y aun así no derramaba ni una lágrima. Después de la muchacha, su marido la había tomado también con el carnero del sacrificio. Eso también la mortificaba mucho. Cuatro o cinco años antes, escuchando un sermón en una mezquita, había oído lo meritorio que era comprar la oveja que se iba a sacrificar cuando aún era cordero y criarla en casa, y enseguida había hecho comprar un cordero de la mejor raza. Lo crio tres años en el jardín con sus propias manos. Le dio de comer avellanas, uvas, castañas. Lo lavaba un día sí y otro no con jabones perfumados. Le puso al cuello collares con espejitos. El carnero del sacrificio casi ocupó el lugar de un hijo. Creció, engordó y se convirtió en un carnero enorme.

Cada Fiesta del Sacrificio no tenía valor para degollarlo: «Si Dios quiere, el año que viene...», decía, y hacía comprar otras reses en el mercado. Pero algún día, de un modo u otro, lo degollaría. Porque aquello iba a ser un regalo para Dios. Abraham, la paz sea con él, no le había negado a su Dios ni a su propio hijo, la niña de sus ojos. Antes iba cada mañana, acariciaba al carnero, lo olía, lo besaba e imaginaba lo cómodamente que cruzaría el puente de Sırat sobre su lomo suave, limpio y blanco como la nieve. Pero ahora estaba privada de esa dicha. Porque nadie podía acercarse al carnero. Su marido, malhumorado e impertinente, había echado a perder el carácter de aquel animal manso como un ángel y lo había acostumbrado a topar. En cuanto alguien salía al jardín, el carnero se le echaba encima; empezaba a recular y recular y a darle topetazos en la barriga, en la cabeza, donde le cayera, y aun después de tirarlo al suelo no se le pasaba la rabia: le mordía como un perro las faldas y el pelo al caído. Ahora lo ataban de día con una cadena en un rincón del jardín, y solo podían soltarlo por el jardín de noche, cuando ya no quedaba nadie fuera.

Así que Fatma Hanım, al levantarse de la alfombrilla después del rosario de la tarde, había visto por la ventana a su marido haciendo topar otra vez al carnero. El impertinente se había recogido los faldones del camisón y, tocándole la cabeza al carnero, saltaba hacia atrás, hacia atrás:

—Topa, topa, venga, topa...

decía, volviendo loco al pobre animal. Cada vez que veía a su marido enredando así con el carnero, le venían a la mente montones de limones amarillos, exprimidos, despachurrados, como frutos venenosos y sucios del infierno; y cada vez que veía un limón en la mesa, en la cocina, en la frutería, en la cesta del vendedor ambulante, el corazón se le empezaba a desbocar y le parecía oír a su marido diciendo con descaro: «Topa, topa, venga, topa...».

No había forma de que digiriera lo que le hacía a Makbule y al carnero. Estaba segura de que, si le echaba una maldición, Dios la cumpliría enseguida. Pero tenía tan buen corazón que no quería que nadie sufriera ningún mal por su causa:

—Dios me perdone; Dios me perdone...

se quedaba murmurando. Pero hoy... No se sabe cómo fue, de pronto se enfadó terriblemente. Tanto que ni siquiera habló. ¿Le estaba bien a un caballero grandullón de cuarenta y cinco años enfurecer a aquel animal bendito? Y además...

Otra vez se le vinieron a la imaginación cestos y cestos de cáscaras de limón exprimidas y podridas: ay, sí, eso sí que no había quien lo aguantara. ¡Qué prueba tan difícil era aquella! Fatma Hanım volvió a hundirse en la alfombrilla de piel de ciervo de la que se había levantado un minuto antes. Le corrían las lágrimas. Alzó las manos. Clavó los ojos en lo alto. La ira la había trastornado tanto que ni siquiera pensó que se estaría metiendo en los asuntos de Dios.

—Dios grande, avergüenza terriblemente a este hombre por las cosas que hace. ¡No te pido nada más! —dijo.

No se levantó; hasta que se puso el sol, hasta que llegó la hora de la oración del ocaso, siguió con sus «Salat y salam».

No había pasado una semana...

Era otra vez noche de Kandil. Fatma Hanım daba un banquete de mevlid a sus amigas devotas. Ya se había comido, se había tomado el café, se había rezado la oración del ocaso. Era una noche de verano con luna, luminosa como un día morado. De lejos llegaban cantos de ruiseñores. En el amplio vestíbulo de la planta baja de la mansión se habían extendido cojines blandos con dibujo de chal, y justo enfrente de la gran puerta acristalada que daba al jardín se había colocado el atril de nogal con nácar de Hafız Saime Molla. Las invitadas, aparte de las muchachas devotas del vecindario, con pañuelo, que servían, eran veintisiete señoras. Todas eran mujeres de peregrinos, de hocas, de ulemas. Todas llevaban pañuelos verdes sobre la cabeza envuelta. No se veía nada que se pareciera a lo europeo, ningún atuendo. Delante de la puerta acristalada se había puesto también una mesa bastante grande cubierta de lino blanco. Sobre ella había jarras y jarras de sorbetes, vasos grandes y pequeños, platos y platos de golosinas y caramelos. Saime Molla se sentó ante su atril. Abrió su libro, se frotó los ojos. Tosió. Todas las invitadas se recogieron en un susurro espiritual. Los cuadros de las paredes, escritos en grandes letras doradas, «Ahogado en el mar de mi rebeldía / me acojo a ti, oh Mensajero de Dios», «He puesto mi confianza en Dios» y demás, parecían crecer todavía más y brillar todavía más a la luz de las lámparas que ardían en llamas, dando a aquel vestíbulo sencillo el aspecto de un templo magnífico. Estaba a punto de empezar la recitación del mevlid. Fatma Hanım echó enseguida una ojeada. Makbule no estaba a la vista... Se dirigió hacia Nuruşeb, que estaba de pie junto a la puerta, atenta, y en voz baja:

—¿Dónde está la chica? —preguntó.

—Fuera.

—¿Por qué no entra?

—No sé...

Pero Fatma Hanım lo sabía. Le llegó a la nariz un olor agudo a limón. Salió disparada. Vio a Makbule allí de pie:

—Chica, ¿por qué no entras? —dijo. Makbule se encogió, se achicó, agachó la cabeza:

—Por nada...

—Entra, te digo.

—Es que no puedo...

—¿Por qué?

—.....

—Dime, ¿por qué, te digo?

La muchacha se encogió todavía más, se achicó, agachó la cabeza. Con una voz mojada, como si llorara, tapándose la cara con el brazo, dándole la espalda a la señora de vergüenza:

—¡Estoy impura! —dijo.

—¡Ay, que Dios te dé tu merecido!

¿Y ahora qué iba a hacer Fatma Hanım? A aquella chica impura no se la podía meter donde se recitaba el mevlid. Era pecado. Si la mandaba arriba, allí estaba el señor... Y si dejaba a Nuruşeb con la chica como un centinela... Tampoco podía fiarse de eso. La vieja árabe se dormía enseguida.

—Venga, sal de aquí al jardín, deprisa. Ven a la puerta acristalada del vestíbulo. Entorna la puerta. Mete la cabeza. Escucha el mevlid. Que el cuerpo se te quede fuera. Clava los ojos en mí. No los apartes nunca. Ni se te ocurra escabullirte. Te juro que te las hago pasar muy mal —dijo.

Volvió a entrar en el vestíbulo. Despacio fue hacia su cojín, junto al atril. Diciendo «Dios me perdone, Dios me perdone», se arrodilló. Un minuto después, la puerta del jardín, en el acristalado de enfrente, se abrió sin ruido. Por la rendija asomó la cabeza de Makbule.

Empezó el mevlid:

Recordemos primero el nombre de Dios,

que es deber de todo siervo en toda obra

La voz de Saime Molla era tan desgarradora, tan conmovedora, que todo el mundo lloraba a lágrima viva. Fatma Hanım también sollozaba. Pero no apartaba la vista de la cara de Makbule, que colgaba como una máscara en la rendija de la puerta.

El señor, que había buscado en todos los cuartos de arriba y de abajo sin encontrar a Makbule, salió al jardín. Él mismo había tramado aquel plan de «la regla» para que ella pudiera quedarse fuera mientras se recitaba el mevlid:

—Así que la nuestra no se lo ha tragado... —dijo.

Se fastidió. La luna llena lo llenaba todo de brumas blancas y moradas. Se detuvo. Se rascó largamente la cabeza descubierta. Por dentro de su amplio camisón entraba un frescor tibio, como una mano rosada e invisible, que lo rascaba por todas partes y le daba picores. Echó a andar. Delante de él caminaba también su sombra, como una alfombra negra y redonda. Sin darse cuenta, pisando su sombra, volvió a ir junto al carnero del sacrificio. Estaba que reventaba de aburrimiento. Llevaba una semana pensando solo en aquel mevlid, esperando solo aquella ocasión. Con un último gesto soltó la cadena del carnero. Mostrándole la mano:

—Topa, topa, venga, topa...

empezó a encrespar al pobre animal. La luna brillante y la noche cálida también le habían sentado muy mal al carnero. Se enfurecía más que de día, se encabritaba, retrocedía tres o cuatro varas y daba topetazos tremendos. Al señor le dolieron las manos: «¡Diablos, parece que esta noche tú también te has desmandado!», dijo, y a duras penas lo agarró por los cuernos. Volvió a encadenarlo a su estaca. Se dio la vuelta. Se desperezó. Miró al cielo. La luna se reía a reventar, como si le dijera, con la sonrisa burlona de un pillo descarado de barrio: «Te quedaste con la plata, ¿eh?...». Estaba que reventaba de fastidio. Un fuego le invadió todo el cuerpo. Se volvió hacia la mansión. Vio que había alguien de pie en la puerta acristalada. «¿Quién será, alguna invitada?», pensó. Pero ¿qué podía hacer una invitada fuera? Se acercó despacio. Por distracción no había enganchado bien la cadena del carnero a la estaca. El carnero empezó a seguirlo. Él no se enteró. Vio un cuerpo sin cabeza.

—¡Qué cosa más rara! ¡Qué cosa más rara! —decía.

Se acercó todavía más. Reconoció el cuerpo rollizo de Makbule por su vestido blanco de falda corta. Avanzó. El corazón le latía con fuerza; por la rendija de la puerta acristalada brotaba una armonía tan dulce, tan sagrada, que hacía estremecerse las almas:

Vino un ave blanca con su ala...........

Alargó la mano. Aquello no era el «Descabezado», sino un cuerpo vivo con la cabeza cortada. La tocó. A Makbule por poco le estalla el corazón del susto. Quiso gritar. Pero los ojos de la señora estaban metidos en los suyos. No se atrevió. Se le cortó la respiración. Empezó a temblar. Cuando oyó al señor decir en voz baja:

—Calla, calla, venga, calla...

se le pasó el miedo en un instante. Respiró aliviada.

Pero el carnero desmandado que estaba detrás del señor, como no sabía bien turco, había entendido aquellas palabras que tranquilizaron a Makbule como:

—Topa, topa, venga, topa...

De pronto montó en una cólera tremenda. Retrocedió, retrocedió. Encabritándose desde cuatro varas, descargó en las posaderas del señor un topetazo tan formidable que... cataplán, crac, se hicieron añicos todos los cristales rojos y verdes de la puerta. Sobre la mesa de sorbetes y golosinas de dentro, que se volcó con estrépito, se desplomaron primero la pobre Makbule, muerta de susto, y encima de ella el desdichado señor, que no entendía lo que había pasado, con los ojos fuera de las órbitas, como un cadáver sin vida. Las invitadas, cuyas almas habían volado a alturas sobrehumanas por el influjo espiritual del mevlid, con aquel estruendo repentino, con aquel espectáculo espantoso, rompieron de golpe sus abluciones y, desconcertadas y deshechas, empezaron a chillar a voz en grito. Fatma Hanım, al ver que su plegaria había sido escuchada de manera tan terrible, se desmayó allí mismo, como fulminada. En cuanto al carnero del sacrificio, más enfurecido todavía por el estallido de los cristales y los gritos de las mujeres, aún no se calmaba; se había subido encima del señor y de Makbule, a los que había tumbado en el suelo, y soltando las faldas de uno para agarrarle el pelo al otro, los estaba despedazando a los dos.$kitap$, 1259) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values ('kasagi-ve-diger-hikayeler', 'es', 15, $kitap$Las pulgas$kitap$, $kitap$No era amor ni nada de eso... ¿Conocen esa mano imprecisa que llamamos «casualidad», que hace la historia, que crea las dichas, que funda los hogares? Pues esa era la que me había unido con Rose Mayer. Tenía apenas veinte años, si es que los tenía. Vivía con mi perrito Koton en uno de los hoteles de segunda de Esmirna. Un día llegó a la habitación de enfrente una muchacha francesa de grandes ojos azules y pelo rubio. Se le notaba en la cara que estaba apenada. Le pregunté al hotelero quién era.

—Vino desde París siguiendo a un médico armenio; la familia del médico no la aceptó y la echaron. La pobre está esperando ahora un vapor para volver a su país —dijo.

¡Qué activo es el corazón de un hombre a los veinte años! Agrandé en mi imaginación aquella aventura sencilla. Empecé a vivir las penas y los pesares de la pobre muchacha de grandes ojos azules enrojecidos de llorar. Creo que esperaba más el dinero que el vapor. Porque, como la seguía a escondidas, veía que todos los días iba a la oficina de correos francesa a preguntar por cartas. Cada vez que nos cruzábamos en las escaleras, en los pasillos, empezamos a mirarnos con atención... Luego, a decirnos «bonjour, bonsoir». Por fin, en una semana, nos hicimos amigos. Me contó llorando lo que le había pasado. La consolé. Le hice filosofía de la vida. No era nada ingenua. Lo sabía todo. Era realista. Pero daba muchísima importancia a su honra y prefería ser una tranquila ama de casa a cualquier felicidad imaginaria. Yo, supuestamente, amaba la tranquilidad igual que ella. No había pasado un mes cuando nos pusimos de acuerdo. Aunque le llegó dinero de su familia de París, no se fue. Se unió a mí. Alquilamos un pisito detrás del Segundo Kordon. ¡Ay, estas uniones libres! Me había vuelto tan feliz... Sentía dentro de mí una tórtola loca de alegría, encerrada mucho tiempo, que arrullaba y aleteaba. Rose, de verdad, no tenía ningún gusto por la calle ni por pasear. De la mañana a la noche se ocupaba de la casa y lo lavaba todo, cada rincón, con un afán que no conocía pausa ni descanso. Había llevado su manía de la limpieza casi hasta la locura. Ella, yo y mi perro nos bañábamos los tres tres veces al día. Por las noches íbamos al Café de París o al cine. A la vuelta, Rose, rendida de cansancio, limpiaba las suelas de nuestros zapatos con agua de lejía, y no contenta con lavarle las patas a Koton, algunas noches enjabonaba al pobre animalito de la cabeza a los pies hasta dejarlo rechinando.

Pero ¿es la felicidad otra cosa que un sueño? Nuestra felicidad tampoco duró mucho. Nos despertamos con una pena amarga. Koton se puso muy enfermo. No comía, no bebía, no jugaba, estaba siempre tumbado, adelgazaba, se consumía. Rose estaba tan desesperada como yo.

—¡El pobre se ha puesto tísico! —decía.

Se lo enseñamos a todos los veterinarios que había. Le dieron quina. No conseguimos que se la bebiera. Purgantes, esto y lo otro, nada sirvió de nada. Por aquel entonces yo tenía un amigo que se llamaba Rahmi. Era el único al que había presentado a Rose. Venía a casa los domingos. Vio nuestra desgracia, lo mucho que sufríamos por Koton.

—¿Se lo habéis enseñado a algún veterinario? —dijo.

—Sí.

—¿A qué veterinario?

Le enumeré todos los veterinarios de Esmirna. Hasta me puse a alabar la pericia y la ciencia de uno en particular. Aquel veterinario, aunque era musulmán, llevaba el nombre de un instrumento musical, santur o violín o mandolina, ya no me acuerdo. Rahmi:

—Querido, si no quieres perder a tu perro, busca un veterinario europeo y enséñaselo —dijo.

—¿Qué diferencia puede haber entre un veterinario europeo y uno asiático? —dije.

—Mucha... —se rio.

—¿Como cuál?

—Ya lo verás cuando le enseñes a tu perro.

Tomé aquella sugerencia por una paradoja. ¡Pero el que se ahoga se agarra a la espuma! En tiempos de desgracia, en la desesperación, qué dulce consuelo es levantar la esperanza sobre los cimientos más vacíos y más podridos. Rose también empezó a decir:

—Al fin y al cabo no estamos haciendo boicot a nadie... Enseñémoselo a un veterinario europeo; a lo mejor Rahmi Bey tiene razón.

Pregunté, averigüé. En Punta había, al parecer, un viejo veterinario italiano. Especialista en peste bovina. Tomé en brazos el cuerpo del pobre Koton, que de tan débil no podía abrir los ojos. Fui a su casa. Me abrió la puerta él mismo. Era un viejecito de barba blanca y partida. Parecía que iba a salir. Llevaba el sombrero puesto y el bastón en la mano.

—¿Qué quiere? —dijo.

—El perro está enfermo —dije.

Apoyó su grueso bastón contra el marco de la puerta. Con sus manos temblorosas y flacas me cogió a Koton de los brazos. Le miró los ojos, la boca. Luego le olfateó el pelo. Le separó con las manos aquel pelo blanco. Miró con mucha, mucha atención.

—¡Tú pon encima puñado de pulgas, él se cura! —dijo.

—¿Qué quiere decir?

—¡Pulgas, hijo, puñado de pulgas!..

Me tendió a Koton. Lo cogí. De pronto me fastidié muchísimo. El viejo chocho y maleducado se estaba burlando de mí.

—¿No le va a dar ninguna medicina? —dije.

El viejo, riendo, repitió de nuevo su consejo impertinente:

—¡Puñado de pulgas! Tú no lavas. Que quedan encima. ¡Esto es medicina!

Me enfadé.

—¿Se está burlando de mí?

—¿Qué burlar? Yo digo verdad. Este no quiere otra medicina...

—¡Viejo chocho!

—Yo, yo chocho, eh...

—Sí, tú...

Del fastidio que tenía, por poco le pego al viejo.

—¿Yo chocho, eh?

—¡Chocho y maleducado! Yo te traigo un animal enfermo como una persona decente, y tú me sueltas tonterías.

¿Saben esa risa fría que tienen los europeos ante las ignorancias espantosas, como si sintieran lástima? El viejo veterinario italiano me miró de arriba abajo con esa risa tan suya. Luego:

—Venga, hombre sin cabeza, tú no entiendes nada. Ve, haz lo que yo digo. Si se cura, tú traes mi visita. Si no se cura, vienes otra vez. Tú me haces «puaj» en la cara.

—...

No esperó la respuesta; dio un tirón a la puerta y se alejó de mí.

¿Debía probar aquel remedio? Por un lado me indignaba que el viejo se hubiera burlado de mí sin tomarme en serio por ser «turco»; por otro, me enfurecía conmigo mismo porque todavía casi creía que aquella burla pudiera ser cierta. Llegué a casa. Le conté a Rose lo maleducado que había sido el viejo.

—A lo mejor es verdad; probemos una vez —dijo.

—¿Estás tonta? —me reí.

—Es una esperanza.

—Está bien.

Pero ¿dónde encontrar pulgas? En una casa que se lavaba dos veces al día no había pulgas, ni siquiera su alma. Al día siguiente volví a tomar en brazos el cuerpo inmóvil de Koton. Fui a la tienda de un amigo mío, comerciante de higos. Le expliqué que necesitaba pulgas.

—En nuestro almacén de sacos no encontrarás un puñado, sino ejércitos —dijo.

¡Dejamos a Koton en aquel almacén con un pan! Le cerramos la puerta. Un día después fui a la tienda a ver a Koton. Abrimos la puerta del almacén. Koton había revivido y estaba de pie. Al verme empezó a dar saltos como en sus viejos tiempos felices. Me alegré tanto... En cuanto lo abracé, corrí derecho a casa. Rose, al ver que nuestro querido perro había vuelto a la vida, se alegró todavía más que yo.

—Cuidado, que no se le escapen las pulgas —dije.

—¿Y cómo hacemos para que no se le escapen?

—No lo laves.

—No lo lavaré.

Rose aguantó una semana. De verdad que no lo lavó. Koton revivió tanto, se le abrió tanto el apetito... Ya no se saciaba con una comida igual a su propio tamaño. Me arrepentía de haber tomado por burla el consejo del doctor, cuyo efecto todavía no lográbamos entender. Además, había insultado al pobre. Pero las faltas confesadas siempre se perdonan. Empezó a inquietarme la necesidad de pedir perdón a aquel viejo que nos había devuelto la felicidad y, a la vez, de pagarle la consulta. Una mañana me levanté y fui a su casa. Esta vez me abrió la puerta una criada joven. Me hizo pasar al cuartito del viejo, de cortinas de tul. Estaba recostado en un sillón de tafilete fumando una pipa de porcelana blanca. No se levantó.

—¿Cómo perro, se curó?

—Sí —dije.

—¡Ves, cómo tú cabeza vacía! ¡Yo digo, tú piensas broma!

Dejé una lira sobre la mesa que tenía al lado. Al salir no pude contenerme y me volví.

—Pero, monsieur —dije—, nuestros veterinarios le dieron tantas medicinas y no hicieron efecto. ¿Cómo hicieron efecto las pulgas para que el perro reviviera?

—A esto tu cabeza no llega.

—¿Por qué, monsieur? ¿Es que no soy un ser humano?

—¡Humano, pero otro humano! ¡Hombre ignorante!

—Pero yo he estudiado.

—¿Estudiaste tanto como vuestros veterinarios? ¡Dan medicina al perro para beber! ¡Sacristi!

Empecé a hablar en francés. Estaba decidido del todo a entender cómo había hecho efecto la pulga. El viejo europeo se echó a reír. Me sentó frente a él. Con su francés italiano de vocales alargadas:

—¡Abre las orejotas de esa cabeza vacía! —dijo.

Aquella orden me sacudió de tal manera que casi sentí que se me alargaban las orejas y se me balanceaban. Con la mano derecha soltaba una punta de su barba partida y agarraba la otra. Empezó a perorar como quien da una lección:

—Vosotros queréis amuleto... Queréis soplo de oración... ¡Queréis medicina! Cuando lo primero que hay que hacer es encontrar las causas de las enfermedades. Cuando se encuentra la causa, quiere decir que se ha encontrado la curación. Tu perro está enfermo. ¿Por qué? ¿Pensaron esto vuestros veterinarios? No... ¡Solo que está enfermo! Hace falta medicina... No, hace falta encontrar la causa. Dios no creó en el mundo ningún animal, ningún órgano sin una función. Hasta los animales más malos, los microbios más dañinos, tienen funciones. Los cuadrúpedos son muy perezosos. Dios les puso pulgas encima. ¿Por qué? Para que, al despertarse, se sientan molestos y no vuelvan a dormirse... Para que, rascándose por las picaduras de esas pulgas, se muevan, es decir, hagan gimnasia... ¿Qué hicisteis vosotros? Lavasteis a este perro. Le echasteis colonia. No le quedó ni una pulga en el cuerpo. Empezó a dormir a gusto. Se despertaba y volvía a dormirse. Cuando se despertaba no tenía encima bichos que no le dejaran dormir. De tanto dormir se le cerró el apetito. Se le estropeó el estómago. No comía, no bebía, no se movía. Se le llenó el cuerpo de toxinas. Enfermó. ¡Si no le hubierais puesto pulgas un mes más, se habría muerto de hambre y de debilidad!..

El viejo veterinario explicó una por una todas las funciones de las pulgas en la vida. Luego pasó a las moscas, a los ratones, a los mosquitos, a los gatos. Para hacer correr a los terneritos, la naturaleza les echaba encima ciertas moscas pegajosas y picadoras en un sitio adonde no llegaba su hocico, por ejemplo en el nacimiento del rabo. Estaba escuchando las verdades de Darwin. Luego el veterinario pasó a las funciones de los órganos. Habló de la función del pelo, del bigote, de las pestañas, de las cejas. Cuando explicó que la barba era un instrumento secundario de la digestión, me quedé desconcertado.

—¡Ay, vosotros los turcos, cortáis órganos tan necesarios para el cuerpo, para la vida, y estropeáis sus funciones! —dijo.

—¿Como cuáles?

—Por ejemplo, os cortáis el vello de debajo de las axilas.

—¿Y cuál es su función?

—Como los pelos de dentro de la nariz, de dentro de la oreja, también tiene una función. Debajo de la axila no hay músculo. Solo una piel fina. Y sin embargo, ahí están las puntas de los pulmones. Para proteger los pulmones del frío y del calor, la naturaleza puso ahí una piel natural...

En media hora aprendí con todo detalle todas las pieles naturales de nuestro cuerpo que arrancamos y las asombrosas e importantes funciones de los demás órganos que cortamos sin pensar. De verdad, los secretos positivos de la vida no eran cosa que cupiera en la cabeza negativa y llena de fe de un asiático. ¡Le di la razón a Rahmi! Rose dejó para siempre de lavar a Koton. Las pulgas de nuestro querido perro se extendieron en poco tiempo por todo el piso. Tanto que... Ya ni a nosotros nos dejaban dormir en la cama hasta mediodía como antes, sino que nos obligaban a levantarnos temprano, antes incluso de que saliera el sol, y a desayunar.$kitap$, 846) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
commit;
