-- Alice Harikalar Diyarında — TR çevirisi (12 bölüm). Tekrar çalıştırılabilir.
-- Önce İngilizce Alice kitabını yönetim panelinden EPUB ile eklemiş olmalısın.
do $do$
declare b text;
begin
  select e.book_id into b from public.editions e
   where e.lang = 'en' and e.title in ('Alice’s Adventures in Wonderland', 'Alice''s Adventures in Wonderland')
   order by (e.title = 'Alice’s Adventures in Wonderland') desc limit 1;
  if b is null then
    raise exception 'İngilizce Alice kitabı bulunamadı. Önce yönetim panelinden EPUB ile ekle.';
  end if;
  insert into public.editions (book_id, lang, title) values (b, 'tr', $kitap$Alice Harikalar Diyarında$kitap$) on conflict (book_id, lang) do update set title = excluded.title;
  delete from public.chapters where book_id = b and lang = 'tr' and idx >= 12;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'tr', 0, $kitap$I: Tavşan Deliğinden Aşağı$kitap$, $kitap$Alice, kıyıda ablasının yanında oturmaktan ve yapacak hiçbir şeyi olmamaktan çok sıkılmaya başlamıştı: bir iki kez ablasının okuduğu kitaba göz atmıştı ama içinde ne resim vardı ne de konuşma. “Resimsiz, konuşmasız bir kitap ne işe yarar ki?” diye düşündü Alice.

Böylece kafasından (elinden geldiğince, çünkü sıcak gün onu çok uykulu ve sersem yapıyordu) papatya zinciri örmenin keyfinin, kalkıp papatya toplama zahmetine değip değmeyeceğini tartıyordu ki birden pembe gözlü bir Beyaz Tavşan yanı başından koşarak geçti.

Bunda çok da şaşılacak bir şey yoktu; Alice, Tavşan’ın kendi kendine “Eyvah! Eyvah! Geç kalacağım!” dediğini duymayı da pek tuhaf bulmadı (sonradan düşündüğünde buna şaşırması gerektiği aklına geldi ama o sırada her şey son derece doğal görünmüştü); ama Tavşan yeleğinin cebinden gerçekten bir saat çıkarıp ona baktı ve sonra aceleyle yoluna devam edince Alice yerinden fırladı, çünkü daha önce ne yelek cebi olan ne de o cepten çıkaracak saati olan bir tavşan görmediği birden aklına geldi; merakından yanıp tutuşarak tarlanın öbür ucuna, onun peşinden koştu ve şans eseri, Tavşan’ın çitin altındaki büyük bir tavşan deliğine dalışını görmeye tam zamanında yetişti.

Bir an sonra Alice de onun peşinden aşağı daldı, oradan nasıl çıkacağını bir kez olsun düşünmeden.

Tavşan deliği bir süre tünel gibi dümdüz ilerliyor, sonra birden aşağı iniyordu; öyle birdenbire ki, Alice durmayı düşünmeye bile fırsat bulamadan kendini çok derin bir kuyudan aşağı düşerken buldu.

Ya kuyu çok derindi ya da o çok yavaş düşüyordu, çünkü aşağı inerken etrafına bakmaya ve bundan sonra ne olacağını merak etmeye bolca vakti oldu. Önce aşağı bakıp nereye doğru gittiğini anlamaya çalıştı ama hiçbir şey göremeyecek kadar karanlıktı; sonra kuyunun duvarlarına baktı ve dolaplarla, kitap raflarıyla dolu olduklarını fark etti; orada burada çivilere asılı haritalar ve resimler gördü. Geçerken raflardan birinden bir kavanoz aldı; üzerinde “Portakal Marmelatı” yazıyordu ama büyük bir hayal kırıklığıyla boş olduğunu gördü: birini öldürür korkusuyla kavanozu aşağı atmak istemedi, bu yüzden yanından düşerken dolaplardan birine koymayı başardı.

“Vay be!” diye düşündü Alice kendi kendine, “böyle bir düşüşten sonra merdivenlerden yuvarlanmak bana vız gelir! Evdekiler beni ne kadar cesur sanacak! Hem evin çatısından düşsem bile ağzımı açıp tek kelime etmem!” (Ki bu büyük ihtimalle doğruydu.)

Aşağı, aşağı, aşağı. Bu düşüş hiç bitmeyecek miydi? “Acaba şimdiye kadar kaç mil düştüm?” dedi yüksek sesle. “Dünyanın merkezine yaklaşıyor olmalıyım. Bir bakalım: dört bin mil aşağısı ediyor, sanırım⁠—” (çünkü Alice derste bu türden birkaç şey öğrenmişti, gerçi dinleyen kimse olmadığı için bilgisini göstermenin pek de iyi bir fırsatı sayılmazdı ama yine de tekrar etmek iyi bir alıştırmaydı) “⁠—evet, aşağı yukarı bu kadar olmalı⁠—peki ama acaba hangi Enlem’e ya da Boylam’a geldim?” (Alice’in Enlem’in de Boylam’ın da ne olduğu hakkında en ufak bir fikri yoktu ama söylemesi hoş, gösterişli kelimeler olduklarını düşünüyordu.)

Biraz sonra yeniden başladı. “Acaba dünyanın içinden geçip öbür tarafa mı çıkacağım! Başları aşağıda yürüyen insanların arasına çıkmak ne komik olur! Antipatiler, sanırım⁠—” (bu sefer dinleyen kimse olmadığına epey sevindi, çünkü kelime hiç de doğru gibi gelmemişti kulağına) “⁠—ama onlara ülkenin adını sormam gerekecek tabii. Affedersiniz hanımefendi, burası Yeni Zelanda mı, Avustralya mı?” (ve bunu söylerken reverans yapmaya çalıştı⁠—havada düşerken reverans yaptığınızı bir düşünün! Sizce becerebilir miydiniz?) “Böyle bir şey sorduğum için ne cahil bir kız olduğumu düşünür! Hayır, sormak hiç olmaz: belki bir yerde yazılı görürüm.”

Aşağı, aşağı, aşağı. Yapacak başka bir şey olmadığından Alice çok geçmeden yine konuşmaya başladı. “Dina bu gece beni çok özleyecek herhalde!” (Dina kediydi.) “Umarım çay saatinde süt tabağını unutmazlar. Dinacığım! Keşke burada, benimle olsaydın! Havada fare yok, korkarım ama bir yarasa yakalayabilirsin, o da fareye çok benzer, biliyorsun. Ama kediler yarasa yer mi acaba?” Ve burada Alice’in uykusu gelmeye başladı ve rüyadaymış gibi kendi kendine söylenip durdu: “Kediler yarasa yer mi? Kediler yarasa yer mi?” ve bazen de “Yarasalar kedi yer mi?” çünkü iki soruya da cevap veremediği için hangisini sorduğunun pek önemi yoktu. Uyuklamaya başladığını hissetti ve tam rüyasında Dina ile el ele yürüdüğünü, ona çok ciddi bir sesle “Hadi Dina, bana doğruyu söyle: hiç yarasa yedin mi?” dediğini görmeye başlamıştı ki birdenbire, güm! güm! bir yığın çalı çırpı ve kuru yaprağın üstüne düştü ve düşüş sona erdi.

Alice’in hiçbir yeri incinmemişti; bir anda ayağa fırladı: yukarı baktı ama tepesi kapkaranlıktı; önünde uzun bir koridor daha vardı ve Beyaz Tavşan hâlâ görünüyordu, aceleyle koridordan aşağı gidiyordu. Kaybedecek bir an bile yoktu: Alice rüzgâr gibi koştu ve Tavşan’ın bir köşeyi dönerken “Ah kulaklarım, bıyıklarım, ne kadar geç oluyor!” dediğini duymaya tam zamanında yetişti. Köşeyi döndüğünde hemen arkasındaydı ama Tavşan artık görünmüyordu: kendini tavandan sarkan bir sıra lambayla aydınlatılmış, uzun, alçak tavanlı bir salonda buldu.

Salonun dört bir yanında kapılar vardı ama hepsi kilitliydi; Alice bir taraftan aşağı, öbür taraftan yukarı bütün kapıları tek tek denedikten sonra, buradan nasıl çıkacağını düşünerek üzgün üzgün salonun ortasından yürüdü.

Birden, tamamen kalın camdan yapılmış küçük, üç ayaklı bir masaya rastladı; üstünde minicik altın bir anahtardan başka bir şey yoktu ve Alice’in aklına ilk gelen, bunun salonun kapılarından birine ait olabileceğiydi; ama ne yazık ki ya kilitler çok büyüktü ya da anahtar çok küçüktü, ne olursa olsun hiçbirini açmıyordu. Ama ikinci turunda daha önce fark etmediği alçak bir perdeye rastladı ve perdenin arkasında aşağı yukarı otuz santim yüksekliğinde küçük bir kapı vardı: küçük altın anahtarı kilide denedi ve büyük bir sevinçle anahtarın uyduğunu gördü!

Alice kapıyı açtı ve kapının bir fare deliğinden pek büyük olmayan dar bir geçide açıldığını gördü: diz çöktü ve geçidin öbür ucundaki, ömrünüzde gördüğünüz en güzel bahçeye baktı. O karanlık salondan çıkıp o rengârenk çiçek tarhlarının, o serin fıskiyelerin arasında dolaşmayı ne kadar çok istiyordu ama kapıdan başını bile geçiremiyordu; “Başım geçse bile,” diye düşündü zavallı Alice, “omuzlarım olmadan pek bir işe yaramaz. Ah, keşke bir dürbün gibi kapanabilseydim! Sanırım yapabilirim, yeter ki nasıl başlanacağını bileyim.” Çünkü son zamanlarda öyle tuhaf şeyler olmuştu ki Alice gerçekten imkânsız olan pek az şey olduğunu düşünmeye başlamıştı.

Küçük kapının yanında beklemenin bir anlamı yok gibiydi, bu yüzden masaya geri döndü; yarı yarıya üstünde başka bir anahtar, ya da en azından insanları dürbün gibi kapatmanın kurallarını anlatan bir kitap bulmayı umuyordu: bu sefer üstünde küçük bir şişe buldu (“ki biraz önce kesinlikle burada değildi,” dedi Alice) ve şişenin boynunda, üzerinde büyük harflerle güzelce “İç Beni” yazan bir kâğıt etiket vardı.

“İç beni” demek kolaydı ama akıllı küçük Alice bunu aceleyle yapacak değildi. “Hayır, önce bir bakayım,” dedi, “üzerinde ‘zehir’ yazıyor mu yazmıyor mu”; çünkü arkadaşlarının öğrettiği basit kuralları hatırlamadıkları için yanan, vahşi hayvanlara yem olan ve başka tatsız şeyler yaşayan çocuklar hakkında birkaç güzel küçük hikâye okumuştu: mesela kıpkırmızı kızgın bir demir çubuğu fazla uzun tutarsanız elinizi yakar; parmağınızı bıçakla çok derin keserseniz genellikle kanar; ve üzerinde “zehir” yazan bir şişeden çok içerseniz er ya da geç size dokunması neredeyse kesindir; bunu da hiç unutmamıştı.

Ama bu şişenin üzerinde “zehir” yazmıyordu, bu yüzden Alice tadına bakmaya cesaret etti ve çok lezzetli bulunca (aslında vişneli turta, muhallebi, ananas, kızarmış hindi, karamel ve tereyağlı sıcak kızarmış ekmek karışımı bir tadı vardı) hemencecik bitirdi.

“Ne tuhaf bir his!” dedi Alice. “Bir dürbün gibi kapanıyor olmalıyım.”

Gerçekten de öyleydi: artık boyu sadece yirmi beş santimdi ve o güzel bahçeye giden küçük kapıdan geçmek için tam doğru boyda olduğunu düşününce yüzü aydınlandı. Ama önce, daha da küçülüp küçülmeyeceğini görmek için birkaç dakika bekledi: bu konuda biraz tedirgindi; “Çünkü sonunda,” dedi Alice kendi kendine, “bir mum gibi büsbütün sönüp gidebilirim. O zaman acaba neye benzerdim?” Ve mum söndürüldükten sonra mumun alevinin neye benzediğini hayal etmeye çalıştı, çünkü öyle bir şeyi hiç gördüğünü hatırlamıyordu.

Bir süre sonra başka bir şey olmadığını görünce hemen bahçeye gitmeye karar verdi; ama ne yazık ki zavallı Alice! Kapıya vardığında küçük altın anahtarı unuttuğunu fark etti ve onu almak için masaya döndüğünde ona asla uzanamayacağını gördü: anahtarı camın içinden apaçık görebiliyordu ve masanın ayaklarından birine tırmanmak için elinden geleni yaptı ama ayak çok kaygandı; uğraşmaktan iyice yorulunca zavallı küçük oturdu ve ağladı.

“Hadi bakalım, böyle ağlamanın bir faydası yok!” dedi Alice kendine, epey sert bir sesle; “Sana tavsiyem hemen şimdi kesmen!” Genellikle kendine çok iyi tavsiyeler verirdi (gerçi onlara pek nadiren uyardı) ve bazen kendini öyle sert azarlardı ki gözleri yaşarırdı; hatta bir keresinde, kendine karşı oynadığı bir kroket oyununda kendini aldattığı için kendi kulaklarını çekmeye çalıştığını hatırlıyordu, çünkü bu tuhaf çocuk iki kişiymiş gibi yapmayı çok severdi. “Ama şimdi iki kişiymiş gibi yapmanın bir faydası yok!” diye düşündü zavallı Alice. “Neredeyse bir tane saygın insan edecek kadar bile kalmadım!”

Çok geçmeden gözü masanın altında duran küçük bir cam kutuya ilişti: kutuyu açtı ve içinde, üzerinde kuş üzümleriyle güzelce “Ye Beni” yazılmış çok küçük bir kek buldu. “Peki, yiyeceğim,” dedi Alice, “beni büyütürse anahtara uzanırım, küçültürse kapının altından sürünerek geçerim; yani her iki durumda da bahçeye girerim, hangisi olursa olsun umurumda değil!”

Küçük bir parça yedi ve elini başının üstüne koyup ne tarafa büyüdüğünü anlamaya çalışarak endişeyle kendi kendine “Ne tarafa? Ne tarafa?” dedi ve aynı boyda kaldığını görünce epey şaşırdı: aslında insan kek yediğinde genellikle böyle olur ama Alice tuhaf şeylerden başka bir şey beklememeye öylesine alışmıştı ki hayatın sıradan biçimde devam etmesi ona çok sıkıcı ve aptalca geldi.

Böylece işe koyuldu ve keki hemencecik bitirdi.$kitap$, 595) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'tr', 1, $kitap$II: Gözyaşı Havuzu$kitap$, $kitap$“Gittikçe tuhaflaşıyor da tuhaflaşıyor!” diye bağırdı Alice (öyle şaşırmıştı ki bir anlığına doğru düzgün konuşmayı bile unutmuştu); “şimdi de dünyanın en büyük dürbünü gibi uzayıp açılıyorum! Hoşça kalın, ayaklarım!” (çünkü aşağı, ayaklarına baktığında neredeyse gözden kaybolacak kadar uzaklaşmış gibiydiler). “Ah, zavallı küçük ayaklarım, acaba şimdi size ayakkabılarınızı, çoraplarınızı kim giydirecek, canlarım? Ben yapamayacağım, eminim! Sizinle uğraşamayacak kadar çok uzakta olacağım: kendi başınızın çaresine bakmalısınız;⁠—ama onlara iyi davranmalıyım,” diye düşündü Alice, “yoksa belki gitmek istediğim yere yürümezler! Bir bakalım: her yılbaşında onlara yeni bir çift çizme hediye ederim.”

Ve bunu nasıl yapacağını kendi kendine planlamaya devam etti. “Kargoyla gitmeleri gerekecek,” diye düşündü; “insanın kendi ayaklarına hediye göndermesi ne komik olacak! Adres de ne tuhaf görünecek!

Sayın Alice’in Sağ Ayağı,
Şömine Önündeki Halı,
Ocak Parmaklığının Yanı,
(Alice’ten Sevgilerle).

Aman Tanrım, ne saçmalıyorum!”

Tam o sırada başı salonun tavanına çarptı: aslında artık boyu iki buçuk metreyi geçmişti; hemen küçük altın anahtarı alıp aceleyle bahçe kapısına koştu.

Zavallı Alice! Yan yatıp tek gözüyle bahçeye bakabilmek bile güç bela oluyordu; içeri girmek ise her zamankinden daha umutsuzdu: oturdu ve yeniden ağlamaya başladı.

“Utanmalısın,” dedi Alice, “senin gibi koca bir kızın” (bunu söylemekte haklıydı) “böyle ağlayıp durması! Hemen kes, diyorum sana!” Ama yine de ağlamaya devam etti, kovalarca gözyaşı döktü; sonunda etrafında on santim derinliğinde, salonun yarısına kadar uzanan kocaman bir havuz oluştu.

Bir süre sonra uzaktan küçük ayakların tıpırtısını duydu ve gelenin ne olduğunu görmek için aceleyle gözlerini kuruladı. Geri dönen Beyaz Tavşan’dı, şık mı şık giyinmişti, bir elinde bir çift beyaz deri eldiven, öbüründe büyük bir yelpaze vardı: büyük bir telaşla tırıs tırıs geliyor, gelirken kendi kendine söyleniyordu: “Ah! Düşes, Düşes! Ah! Onu beklettiysem kim bilir nasıl köpürecek!” Alice öyle çaresizdi ki kimden olursa olsun yardım istemeye hazırdı; bu yüzden Tavşan yanına yaklaşınca alçak, ürkek bir sesle söze başladı: “Affedersiniz efendim⁠—” Tavşan fena halde irkildi, beyaz deri eldivenlerle yelpazeyi düşürdü ve var gücüyle karanlığa doğru koşarak kayboldu.

Alice yelpazeyle eldivenleri aldı ve salon çok sıcak olduğu için konuşmaya devam ederken bir yandan da durmadan yelpazelendi: “Aman aman! Bugün her şey ne kadar garip! Dün her şey her zamanki gibiydi. Acaba gece değiştim mi? Bir düşüneyim: bu sabah kalktığımda aynı mıydım? Biraz farklı hissettiğimi hatırlıyor gibiyim. Ama aynı değilsem, o zaman asıl soru şu: Ben kimim peki? Ah, işte büyük bilmece bu!” Ve onlardan biriyle değiş tokuş edilmiş olabilir mi diye, kendi yaşındaki tanıdığı bütün çocukları tek tek düşünmeye başladı.

“Ada olmadığımdan eminim,” dedi, “çünkü onun saçları uzun uzun bukleler hâlinde, benimkiler hiç bukleli değil; Mabel de olamam, eminim, çünkü ben her türlü şeyi bilirim, o ise, ah! o öyle az şey bilir ki! Hem o o, ben de benim, ve⁠—aman Tanrım, ne kadar kafa karıştırıcı! Eskiden bildiğim her şeyi hâlâ biliyor muyum, bir deneyeyim. Bakalım: dört kere beş on iki eder, dört kere altı on üç eder, dört kere yedi de⁠—aman Tanrım! Bu gidişle yirmiye hiç varamayacağım! Neyse, Çarpım Tablosunun önemi yok: Coğrafyayı deneyelim. Londra, Paris’in başkentidir, Paris de Roma’nın başkentidir, Roma da⁠—hayır, hepsi yanlış, eminim! Mabel’le değiştirilmiş olmalıyım! ‘Küçük arı nasıl da⁠—’yı okumayı deneyeyim,” dedi ve ders okur gibi ellerini kucağında kavuşturup tekrarlamaya başladı ama sesi boğuk ve tuhaf çıkıyordu, kelimeler de eskisi gibi gelmiyordu:⁠—

“Küçük timsah nasıl da
Parlatır pırıl kuyruğunu,
Nil’in sularını döker
Her altın pulunun üstüne!

“Nasıl da neşeyle sırıtır,
Nasıl düzgün açar pençesini,
Ve küçük balıkları buyur eder
Tatlı tatlı gülen çenesine!”

“Doğru kelimelerin bunlar olmadığından eminim,” dedi zavallı Alice ve devam ederken gözleri yine yaşlarla doldu: “Demek sonuçta Mabel’im ben, o daracık küçük evde yaşamak zorunda kalacağım, oynayacak neredeyse hiç oyuncağım olmayacak, ah! bir de öğrenilecek bir sürü ders! Hayır, kararımı verdim; eğer Mabel’sem, burada, aşağıda kalırım! Başlarını eğip ‘Hadi yukarı gel, canım!’ demelerinin hiçbir faydası olmayacak. Sadece yukarı bakıp ‘O zaman ben kimim? Önce onu söyleyin, sonra o kişi olmak hoşuma giderse yukarı gelirim; gitmezse başka biri olana kadar burada kalırım’ derim⁠—ama, ah!” diye bağırdı Alice, birden gözyaşlarına boğularak, “keşke başlarını eğip baksalar! Burada bir başıma olmaktan öyle bıktım ki!”

Bunu söylerken ellerine baktı ve konuşurken Tavşan’ın küçük beyaz deri eldivenlerinden birini giymiş olduğunu görünce şaşırdı. “Bunu nasıl yapabildim?” diye düşündü. “Yeniden küçülüyor olmalıyım.” Kalkıp kendini ölçmek için masanın yanına gitti ve tahmin edebildiği kadarıyla boyunun şimdi altmış santim kadar olduğunu ve hızla küçülmeye devam ettiğini gördü: çok geçmeden bunun sebebinin elindeki yelpaze olduğunu anladı ve büsbütün küçülüp yok olmaktan kurtulmaya tam zamanında, yelpazeyi aceleyle elinden attı.

“Kıl payı kurtuldum!” dedi Alice; bu ani değişiklikten epey korkmuştu ama hâlâ var olduğunu görmek onu çok sevindirdi; “şimdi de bahçeye!” ve olanca hızıyla küçük kapıya koştu: ama ne yazık ki küçük kapı yine kapanmıştı ve küçük altın anahtar eskisi gibi cam masanın üstünde duruyordu. “Durum her zamankinden kötü,” diye düşündü zavallı çocuk, “çünkü daha önce hiç bu kadar küçük olmamıştım, hiç! Bu gerçekten çok kötü, evet öyle!”

Bu sözleri söylerken ayağı kaydı ve bir an sonra, şap! çenesine kadar tuzlu suyun içindeydi. İlk aklına gelen bir şekilde denize düştüğüydü, “o zaman trenle dönebilirim,” dedi kendi kendine. (Alice hayatında bir kez deniz kenarına gitmişti ve İngiliz kıyılarında nereye giderseniz gidin, denizde birkaç tekerlekli soyunma kulübesi, tahta küreklerle kum kazan birkaç çocuk, sonra bir sıra pansiyon ve onların arkasında bir tren istasyonu bulacağınız genel sonucuna varmıştı.) Ama çok geçmeden, iki buçuk metre boyundayken döktüğü gözyaşlarından oluşan havuzun içinde olduğunu anladı.

“Keşke bu kadar ağlamasaydım!” dedi Alice, dışarı çıkmanın yolunu bulmaya çalışarak yüzerken. “Galiba şimdi bunun cezasını kendi gözyaşlarımda boğularak çekeceğim! Bu da tuhaf bir şey olacak, doğrusu! Ama zaten bugün her şey tuhaf.”

Tam o sırada biraz ötede havuzda bir şeyin şapırdadığını duydu ve ne olduğunu anlamak için yüzerek yaklaştı: önce bunun bir mors ya da su aygırı olması gerektiğini düşündü, ama sonra şimdi ne kadar küçük olduğunu hatırladı ve çok geçmeden bunun da kendisi gibi kayıp suya düşmüş bir fare olduğunu anladı.

“Acaba şimdi bu fareyle konuşmanın bir faydası olur mu?” diye düşündü Alice. “Burada aşağıda her şey öyle olağandışı ki, büyük ihtimalle konuşabilir: denemenin ne zararı var?” Böylece başladı: “Ey Fare, bu havuzdan çıkış yolunu biliyor musun? Burada yüzmekten çok yoruldum, ey Fare!” (Alice bir fareye böyle hitap edilmesi gerektiğini düşündü: daha önce hiç böyle bir şey yapmamıştı ama ağabeyinin Latince Dilbilgisi kitabında “Fare⁠—farenin⁠—fareye⁠—fareyi⁠—ey fare!” diye yazdığını gördüğünü hatırlıyordu.) Fare ona epey meraklı meraklı baktı ve küçük gözlerinden birini kırpar gibi oldu ama hiçbir şey söylemedi.

“Belki İngilizce anlamıyordur,” diye düşündü Alice; “Fatih William’la birlikte gelmiş bir Fransız faresidir herhalde.” (Çünkü bütün tarih bilgisine rağmen Alice’in herhangi bir şeyin ne kadar zaman önce olduğu konusunda pek net bir fikri yoktu.) Bu yüzden yeniden başladı: “Où est ma chatte?” ki bu, Fransızca ders kitabındaki ilk cümleydi ve “Kedim nerede?” demekti. Fare birden sudan sıçradı ve korkudan baştan ayağa titriyor gibiydi. “Ah, özür dilerim!” diye bağırdı Alice aceleyle, zavallı hayvanın duygularını incittiğinden korkarak. “Kedileri sevmediğini tamamen unuttum.”

“Kedileri sevmemek mi!” diye bağırdı Fare tiz, öfkeli bir sesle. “Sen benim yerimde olsan kedileri sever miydin?”

“Eh, belki sevmezdim,” dedi Alice yatıştırıcı bir sesle; “buna kızma. Yine de keşke sana kedimiz Dina’yı gösterebilseydim: onu bir görsen kedileri seveceğini düşünüyorum. Öyle tatlı, öyle sessiz bir şeydir ki,” diye devam etti Alice, yarı kendi kendine, havuzda tembel tembel yüzerken, “ateşin başında öyle güzel mırlayarak oturur ki, patilerini yalar, yüzünü yıkar⁠—hem kucağa almak için öyle yumuşacıktır ki⁠—hem de fare yakalamakta öyle üstüne yoktur ki⁠—ah, özür dilerim!” diye bağırdı Alice yine, çünkü bu kez Fare’nin tüyleri diken diken olmuştu ve gerçekten gücendiğinden emindi. “İstemiyorsan artık ondan bahsetmeyiz.”

“Bahsetmeyiz miymiş!” diye bağırdı kuyruğunun ucuna kadar titreyen Fare. “Sanki ben böyle bir konuda konuşurmuşum gibi! Ailemiz kedilerden hep nefret etmiştir: iğrenç, alçak, kaba şeyler! O adı bir daha duymayayım!”

“Duymayacaksın, söz!” dedi Alice, konuyu değiştirmek için büyük bir aceleyle. “Sen⁠—sen sever misin⁠—şey⁠—köpekleri?” Fare cevap vermedi, bu yüzden Alice hevesle devam etti: “Evimizin yakınında sana göstermek istediğim öyle tatlı bir köpekçik var ki! Parlak gözlü küçük bir teriyer, bilirsin, ah, kahverengi, kıvırcık, uzun uzun tüyleri var! Bir şey attığında getirir, yemeği için arka ayaklarının üstüne oturup yalvarır, daha bir sürü şey⁠—yarısını hatırlayamıyorum⁠—bir çiftçinin köpeği, bilirsin; çiftçi onun çok işe yaradığını, yüz sterlin değerinde olduğunu söylüyor! Bütün sıçanları öldürdüğünü söylüyor ve⁠—aman Tanrım!” diye bağırdı Alice üzgün bir sesle, “korkarım onu yine gücendirdim!” Çünkü Fare var gücüyle ondan uzaklaşarak yüzüyor, giderken havuzu epey çalkalıyordu.

Bunun üzerine Alice arkasından yumuşak bir sesle seslendi: “Fareciğim! Lütfen geri dön, sevmiyorsan ne kedilerden ne de köpeklerden bahsederiz!” Fare bunu duyunca döndü ve yavaşça yüzerek yanına geldi: yüzü bembeyaz olmuştu (öfkeden, diye düşündü Alice) ve alçak, titrek bir sesle şöyle dedi: “Hadi kıyıya çıkalım, orada sana hikâyemi anlatırım, kedilerden ve köpeklerden neden nefret ettiğimi anlarsın.”

Gitmenin tam zamanıydı, çünkü havuz içine düşen kuşlar ve hayvanlarla epey kalabalıklaşmıştı: bir Ördek ve bir Dodo, bir Lori papağanı ve bir Kartal yavrusu ve daha birkaç tuhaf yaratık vardı. Alice önden gitti ve bütün grup kıyıya doğru yüzdü.$kitap$, 579) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'tr', 2, $kitap$III: Kurultay Koşusu ve Uzun Bir Hikâye$kitap$, $kitap$Kıyıda toplananlar gerçekten de tuhaf görünümlü bir topluluktu⁠—tüyleri sırılsıklam sarkmış kuşlar, kürkleri vücutlarına yapışmış hayvanlar; hepsi sırsıklam, huysuz ve rahatsızdı.

İlk soru elbette nasıl kurunacaklarıydı: bunu aralarında tartıştılar ve birkaç dakika sonra Alice kendini onlarla, sanki ömrü boyunca tanıyormuş gibi teklifsizce konuşurken bulmayı son derece doğal buldu. Hatta Lori papağanıyla epey uzun bir tartışmaya girdi; sonunda papağan surat astı ve sadece “Ben senden büyüğüm, daha iyi bilirim” demekle yetindi; Alice de onun kaç yaşında olduğunu bilmeden bunu kabul etmedi ve Lori yaşını söylemeyi kesinlikle reddedince söylenecek başka söz kalmadı.

Sonunda aralarında sözü geçen biri gibi görünen Fare seslendi: “Hepiniz oturun ve beni dinleyin! Sizi hemencecik kuruturum!” Hepsi hemen, ortada Fare olmak üzere büyük bir halka hâlinde oturdular. Alice gözlerini endişeyle ona dikmişti, çünkü çok yakında kurumazsa fena halde üşüteceğinden emindi.

“Öhö öhö!” dedi Fare önemli bir tavırla. “Hepiniz hazır mısınız? Bildiğim en kuru şey budur. Herkes sessiz olsun, lütfen! ‘Davası Papa tarafından desteklenen Fatih William’a, önderlere ihtiyaç duyan ve son zamanlarda gasp ve fetihlere epey alışmış olan İngilizler kısa sürede boyun eğdi. Mercia ve Northumbria kontları Edwin ile Morcar⁠—’ ”

“Brrr!” dedi Lori, titreyerek.

“Affedersiniz!” dedi Fare, kaşlarını çatarak ama çok kibar bir şekilde: “Bir şey mi dediniz?”

“Ben mi? Hayır!” dedi Lori aceleyle.

“Bir şey dediğinizi sandım,” dedi Fare. “⁠—Devam ediyorum. ‘Mercia ve Northumbria kontları Edwin ile Morcar onu desteklediklerini açıkladılar; hatta vatansever Canterbury başpiskoposu Stigand bile bunu uygun buldu⁠—’ ”

“Neyi buldu?” dedi Ördek.

“Bunu buldu,” diye cevap verdi Fare epey huysuzca: “‘bu’nun ne demek olduğunu elbette biliyorsun.”

“Ben bir şey bulduğumda ‘bu’nun ne demek olduğunu gayet iyi bilirim,” dedi Ördek: “genellikle bir kurbağa ya da bir solucandır. Asıl soru şu: başpiskopos ne buldu?”

Fare bu soruyu duymazdan geldi ve aceleyle devam etti: “ ‘⁠—Edgar Atheling ile birlikte William’ı karşılamaya gidip ona tacı sunmayı uygun buldu. William’ın tutumu başta ölçülüydü. Ama Normanlarının küstahlığı⁠—’ Şimdi nasılsın, canım?” diye devam etti, konuşurken Alice’e dönerek.

“Her zamanki kadar ıslak,” dedi Alice üzgün bir sesle: “beni hiç kurutmuyor gibi.”

“Bu durumda,” dedi Dodo ciddiyetle ayağa kalkarak, “daha etkili çarelerin derhal benimsenmesi için toplantının ertelenmesini önergeliyorum⁠—”

“Anlaşılır konuş!” dedi Kartal yavrusu. “O uzun kelimelerin yarısının anlamını bilmiyorum; dahası, senin de bildiğine inanmıyorum!” Ve Kartal yavrusu gülümsemesini saklamak için başını eğdi: diğer kuşlardan bazıları duyulacak şekilde kıkırdadı.

“Söyleyeceğim şey şuydu,” dedi Dodo gücenmiş bir sesle, “bizi kurutmanın en iyi yolu bir Kurultay Koşusu olur.”

“Kurultay Koşusu nedir?” dedi Alice; pek de bilmek istediğinden değil ama Dodo birinin bir şey söylemesi gerektiğini düşünüyormuş gibi durmuştu ve başka hiç kimse bir şey söylemeye niyetli görünmüyordu.

“Şey,” dedi Dodo, “bunu anlatmanın en iyi yolu yapmaktır.” (Ve belki bir kış günü siz de denemek istersiniz diye Dodo’nun bunu nasıl yaptığını anlatayım.)

Önce daire gibi bir koşu pisti çizdi (“tam şeklinin önemi yok,” dedi) ve sonra bütün topluluk pistin üzerine, orasına burasına yerleştirildi. “Bir, iki, üç, başla!” denmedi; ama istedikleri zaman koşmaya başladılar ve istedikleri zaman bıraktılar, bu yüzden koşunun ne zaman bittiğini anlamak kolay değildi. Yine de yarım saat kadar koşup iyice kuruduklarında Dodo birden “Koşu bitti!” diye bağırdı ve hepsi soluk soluğa etrafına toplanıp “Peki ama kim kazandı?” diye sordular.

Dodo bu soruyu uzun uzun düşünmeden cevaplayamadı ve bir parmağını alnına dayayarak (Shakespeare’i resimlerinde genellikle bu pozda görürsünüz) uzun süre oturdu, diğerleri de sessizce bekledi. Sonunda Dodo, “Herkes kazandı ve herkes ödül almalı,” dedi.

“Peki ödülleri kim verecek?” diye sordu bir koro hâlinde bir sürü ses.

“Elbette o,” dedi Dodo, bir parmağıyla Alice’i göstererek; ve bütün topluluk hemen onun etrafına doluşup karmakarışık bir şekilde “Ödüller! Ödüller!” diye bağırdı.

Alice ne yapacağını hiç bilmiyordu; çaresizlik içinde elini cebine soktu ve bir kutu şekerleme çıkardı (neyse ki tuzlu su içine girmemişti) ve ödül olarak hepsine dağıttı. Herkese tam birer tane düştü.

“Ama onun da bir ödül alması gerekir, biliyorsunuz,” dedi Fare.

“Elbette,” diye karşılık verdi Dodo çok ciddi bir şekilde. “Cebinde başka ne var?” diye devam etti, Alice’e dönerek.

“Sadece bir yüksük,” dedi Alice üzgün üzgün.

“Ver bakalım onu buraya,” dedi Dodo.

Sonra hepsi bir kez daha etrafına toplandı ve Dodo yüksüğü törenle takdim ederek “Bu zarif yüksüğü kabul etmenizi rica ederiz,” dedi; bu kısa konuşmayı bitirince de hepsi alkışladı.

Alice bütün bunları çok saçma buldu ama hepsi öyle ciddi görünüyordu ki gülmeye cesaret edemedi; söyleyecek bir şey de bulamadığından sadece eğilerek selam verdi ve olabildiğince ciddi bir yüzle yüksüğü aldı.

Sıradaki iş şekerlemeleri yemekti: bu biraz gürültüye ve karışıklığa yol açtı, çünkü büyük kuşlar kendi şekerlemelerinin tadını alamadıklarından yakındılar, küçükler ise boğazlarına kaçırıp sırtlarına vurulması gerekti. Ama sonunda bu da bitti ve yeniden halka hâlinde oturup Fare’ye biraz daha bir şeyler anlatması için yalvardılar.

“Bana hikâyeni anlatacağına söz vermiştin, biliyorsun,” dedi Alice, “hem de neden⁠—K’lerden ve K’lerden nefret ettiğini,” diye ekledi fısıltıyla, yine gücenir diye yarı yarıya korkarak.

“Benimki uzun, kuyruklu bir hikâye; hem de çok acıklı!” dedi Fare, Alice’e dönüp iç çekerek.

“Kuyruklu olduğu kesin,” dedi Alice, şaşkınlıkla Fare’nin kuyruğuna bakarak; “ama neden acıklı diyorsun?” Ve Fare konuşurken bunun üzerine kafa yormaya devam etti, öyle ki hikâye zihninde aşağı yukarı şöyle bir şekil aldı:⁠—

“Köpek Öfke
dedi bir
gün evde
rastladığı
fareye:
‘Hadi
ikimiz
mahkemeye
gidelim:
seni ben
dava ederim⁠—
Gel, hayır
demek yok;
bir dava
görmeliyiz:
Çünkü
gerçekten
bu sabah
yapacak
hiçbir
işim
yok.’
Fare dedi
köpeğe:
‘Böyle bir
dava,
sayın
bayım,
jürisiz,
yargıçsız,
nefesimizi
boşa
harcamak
olur.’
‘Yargıç
ben olurum,
jüri
ben olurum,’
dedi
kurnaz
yaşlı
Öfke:
‘Bütün
davayı
ben
görürüm
ve
seni
ölüme
mahkûm
ederim.’ ”

“Dinlemiyorsun!” dedi Fare, Alice’e sert bir sesle. “Ne düşünüyorsun?”

“Özür dilerim,” dedi Alice çok alçakgönüllü bir şekilde: “beşinci kıvrıma gelmiştin, değil mi?”

“Hiç de değil! Daha düğüm noktasına bile gelmedim!” diye bağırdı Fare, sert ve çok öfkeli bir sesle.

“Düğüm mü!” dedi her zaman işe yaramaya hazır olan Alice, endişeyle etrafına bakınarak. “Ah, çözmeme yardım etmeme izin ver!”

“Hiçbir şey yapmayacağım,” dedi Fare, kalkıp uzaklaşırken. “Böyle saçma sapan konuşarak bana hakaret ediyorsun!”

“Öyle demek istemedim!” diye yalvardı zavallı Alice. “Ama sen de öyle çabuk alınıyorsun ki!”

Fare cevap olarak sadece homurdandı.

“Lütfen geri dön ve hikâyeni bitir!” diye seslendi Alice arkasından; diğerleri de hep bir ağızdan “Evet, lütfen!” diye katıldılar ama Fare sadece sabırsızca başını salladı ve biraz daha hızlı yürüdü.

“Ne yazık ki kalmadı!” diye iç çekti Lori, Fare gözden kaybolur kaybolmaz; yaşlı bir Yengeç de fırsattan yararlanıp kızına “Ah, kızım! Bu sana asla öfkene yenilmemeyi öğreten bir ders olsun!” dedi. “Sus artık, anne!” dedi genç Yengeç, biraz ters bir sesle. “Bir istiridyenin bile sabrını taşırırsın!”

“Keşke Dina’mız burada olsaydı, ah, keşke!” dedi Alice yüksek sesle, özellikle kimseye hitap etmeden. “Onu hemencecik geri getirirdi!”

“Peki bu Dina kim, sormamda bir sakınca yoksa?” dedi Lori.

Alice hevesle cevap verdi, çünkü evcil hayvanı hakkında konuşmaya her zaman hazırdı: “Dina bizim kedimiz. Fare yakalamakta öyle üstüne yoktur ki, aklınız almaz! Ah, keşke onu kuşların peşindeyken bir görseniz! Küçük bir kuşu görür görmez yer, hem de hemen!”

Bu konuşma toplulukta büyük bir telaş yarattı. Kuşlardan bazıları hemen aceleyle uzaklaştı: yaşlı bir Saksağan büyük bir özenle kendini sarıp sarmalamaya başladı ve “Gerçekten eve gitmem lazım; gece havası boğazıma iyi gelmiyor!” dedi; bir Kanarya da titrek bir sesle yavrularına “Haydi gelin, canlarım! Hepinizin yatma vakti çoktan geldi!” diye seslendi. Türlü bahanelerle hepsi uzaklaştı ve Alice çok geçmeden yapayalnız kaldı.

“Keşke Dina’dan hiç bahsetmeseydim!” dedi kendi kendine üzgün bir sesle. “Burada, aşağıda kimse onu sevmiyor gibi, oysa dünyanın en iyi kedisi olduğundan eminim! Ah, sevgili Dina’m! Acaba seni bir daha görebilecek miyim?” Ve burada zavallı Alice yeniden ağlamaya başladı, çünkü kendini çok yalnız ve mutsuz hissediyordu. Ama biraz sonra uzaktan yine küçük ayak seslerinin tıpırtısını duydu ve Fare’nin fikrini değiştirip hikâyesini bitirmek için geri geldiğini yarı yarıya umarak hevesle başını kaldırdı.$kitap$, 503) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'tr', 3, $kitap$IV: Tavşan Küçük Bill’i Gönderiyor$kitap$, $kitap$Bu, Beyaz Tavşan’dı; ağır ağır, tırıs tırıs geri dönüyor ve bir şey kaybetmiş gibi giderken endişeyle etrafına bakınıyordu; Alice onun kendi kendine şöyle söylendiğini duydu: “Düşes! Düşes! Ah, canım patilerim! Ah, kürküm, bıyıklarım! Gelinciklerin gelincik olduğu kadar kesin, beni idam ettirecek! Acaba onları nereye düşürdüm?” Alice onun yelpazeyle bir çift beyaz deri eldiveni aradığını hemen tahmin etti ve iyi niyetle onları aramaya başladı ama hiçbir yerde görünmüyorlardı⁠—havuzda yüzdüğünden beri her şey değişmiş gibiydi; cam masalı, küçük kapılı o büyük salon tamamen ortadan kaybolmuştu.

Çok geçmeden Tavşan, etrafta arayıp duran Alice’i fark etti ve ona öfkeli bir sesle seslendi: “Mary Ann, burada ne yapıyorsun sen? Hemen eve koş ve bana bir çift eldivenle bir yelpaze getir! Çabuk ol!” Alice öyle korktu ki Tavşan’ın yaptığı yanlışlığı açıklamaya çalışmadan hemen gösterdiği yöne doğru koşturdu.

“Beni hizmetçisi sandı,” dedi kendi kendine koşarken. “Kim olduğumu öğrenince ne kadar şaşıracak! Ama yelpazesini ve eldivenlerini götürsem iyi olur⁠—tabii bulabilirsem.” Bunu söylerken düzenli, küçük bir eve rastladı; kapısında üzerine “B. Tavşan” adı kazınmış parlak pirinç bir levha vardı. Kapıyı çalmadan içeri girdi ve yelpazeyle eldivenleri bulamadan gerçek Mary Ann’e rastlayıp evden kovulmaktan çok korkarak aceleyle yukarı çıktı.

“Ne tuhaf,” dedi Alice kendi kendine, “bir tavşanın ayak işlerini görmek! Sanırım bir dahaki sefere de Dina beni ayak işlerine gönderecek!” Ve neler olacağını hayal etmeye başladı: “ ‘Alice Hanım! Hemen buraya gelin ve yürüyüşünüz için hazırlanın!’ ‘Bir dakikaya geliyorum, dadı! Ama farenin dışarı çıkmamasına göz kulak olmam gerekiyor.’ Ama sanmıyorum,” diye devam etti Alice, “Dina insanlara böyle emirler vermeye başlarsa onu evde tutarlar!”

Bu arada pencerenin önünde bir masa bulunan derli toplu, küçük bir odaya girmişti; masanın üstünde de (umduğu gibi) bir yelpaze ve iki üç çift minicik beyaz deri eldiven vardı: yelpazeyle bir çift eldiveni aldı ve tam odadan çıkacaktı ki gözü aynanın yanında duran küçük bir şişeye ilişti. Bu sefer üzerinde “İç Beni” yazan bir etiket yoktu ama yine de mantarını çıkarıp şişeyi dudaklarına götürdü. “Ne zaman bir şey yesem ya da içsem,” dedi kendi kendine, “ilginç bir şey olacağını biliyorum; bakalım bu şişe ne yapacak. Umarım beni yeniden büyütür, çünkü gerçekten böyle ufacık bir şey olmaktan çok bıktım!”

Gerçekten de büyüttü, hem de beklediğinden çok daha çabuk: şişenin yarısını içmeden başının tavana dayandığını gördü ve boynunun kırılmaması için eğilmek zorunda kaldı. Şişeyi aceleyle bıraktı ve kendi kendine “Bu kadarı yeter⁠—umarım daha fazla büyümem⁠—zaten şimdiden kapıdan çıkamıyorum⁠—keşke bu kadar çok içmeseydim!” dedi.

Ne yazık! Bunu dilemek için artık çok geçti! Büyümeye, büyümeye devam etti ve çok geçmeden yere diz çökmek zorunda kaldı: bir dakika sonra buna bile yer kalmadı; bir dirseğini kapıya dayayıp öbür kolunu başının etrafına kıvırarak uzanmayı denedi. Yine de büyümeye devam etti ve son çare olarak bir kolunu pencereden dışarı, bir ayağını da bacadan yukarı uzattı ve kendi kendine “Artık ne olursa olsun daha fazlasını yapamam. Bana ne olacak?” dedi.

Alice’in şansına, küçük sihirli şişe artık etkisini tamamen göstermişti ve daha fazla büyümedi: yine de durum çok rahatsızdı ve odadan bir daha çıkma ihtimali hiç yok gibi göründüğünden, mutsuz hissetmesine şaşmamalı.

“Evde çok daha hoştu,” diye düşündü zavallı Alice, “insan durmadan büyüyüp küçülmüyor, farelerden ve tavşanlardan emir almıyordu. Neredeyse o tavşan deliğine hiç girmemiş olmayı diliyorum⁠—yine de⁠—yine de⁠—bu tür bir hayat epey ilginç doğrusu! Acaba bana ne oldu? Eskiden masal okurken böyle şeylerin hiç olmadığını düşünürdüm, şimdi ise bir masalın tam ortasındayım! Benim hakkımda bir kitap yazılmalı, evet yazılmalı! Büyüdüğümde bir tane yazacağım⁠—ama zaten büyüdüm,” diye ekledi üzgün bir sesle; “en azından burada daha fazla büyüyecek yer yok.”

“Ama o zaman,” diye düşündü Alice, “şimdiki yaşımdan daha büyük hiç olmayacak mıyım? Bu bir bakıma teselli olur⁠—hiç yaşlı bir kadın olmamak⁠—ama o zaman⁠—hep öğrenilecek derslerim olacak! Ah, bu hiç hoşuma gitmez!”

“Ah, seni aptal Alice!” diye cevap verdi kendine. “Burada nasıl ders çalışabilirsin? Baksana, sana bile neredeyse yer yok, ders kitaplarına hiç yer yok!”

Ve böyle devam etti, önce bir tarafı, sonra öbür tarafı tutarak, kendi kendine koca bir sohbet çevirdi; ama birkaç dakika sonra dışarıdan bir ses duydu ve dinlemek için durdu.

“Mary Ann! Mary Ann!” dedi ses. “Eldivenlerimi hemen getir!” Sonra merdivenlerde küçük ayak tıpırtıları duyuldu. Alice bunun kendisini aramaya gelen Tavşan olduğunu biliyordu ve artık Tavşan’dan aşağı yukarı bin kat büyük olduğunu ve ondan korkması için hiçbir sebep olmadığını tamamen unutarak öyle titredi ki ev sarsıldı.

Biraz sonra Tavşan kapıya geldi ve kapıyı açmaya çalıştı; ama kapı içeri doğru açıldığından ve Alice’in dirseği kapıya sıkıca dayandığından bu girişim başarısız oldu. Alice onun kendi kendine “O zaman dolaşıp pencereden girerim,” dediğini duydu.

“İşte onu yapamayacaksın!” diye düşündü Alice ve Tavşan’ın tam pencerenin altında olduğunu duyar gibi olana kadar bekledikten sonra birden elini açıp havada bir şey kapmaya çalıştı. Hiçbir şey yakalayamadı ama küçük bir çığlık, bir düşme sesi ve bir cam kırılma şangırtısı duydu; bundan Tavşan’ın bir salatalık serasına ya da öyle bir şeye düşmüş olabileceği sonucunu çıkardı.

Ardından öfkeli bir ses geldi⁠—Tavşan’ın sesi⁠—“Pat! Pat! Neredesin?” Sonra da Alice’in daha önce hiç duymadığı bir ses: “Valla buradayım efendim! Elma kazıyorum!”

“Elma kazıyormuş, hıh!” dedi Tavşan öfkeyle. “Buraya gel! Gel de çıkmama yardım et!” (Daha fazla cam kırılma sesi.)

“Söyle bakalım Pat, pencerede o ne?”

“Valla bir kol bu, efendim!” (“Kol” kelimesini “gool” diye söylüyordu.)

“Kol mu, seni sersem! Kim bu büyüklükte bir kol görmüş? Baksana, bütün pencereyi dolduruyor!”

“Dolduruyor valla, efendim: ama yine de bir kol bu.”

“Eh, nasıl olursa olsun, orada işi yok: git, onu oradan kaldır!”

Bundan sonra uzun bir sessizlik oldu ve Alice ara sıra sadece fısıltılar duyabildi; şöyle şeyler: “Valla hiç hoşuma gitmiyor efendim, hiç mi hiç!” “Sana ne diyorsam onu yap, korkak!” Sonunda Alice elini yeniden açtı ve havada bir kez daha bir şey kapmaya çalıştı. Bu sefer iki küçük çığlık ve daha fazla cam kırılma sesi geldi. “Ne çok salatalık serası varmış!” diye düşündü Alice. “Acaba şimdi ne yapacaklar? Beni pencereden çekip çıkarmaya gelince, keşke yapabilseler! Burada daha fazla kalmak istemediğim kesin!”

Bir süre başka hiçbir şey duymadan bekledi: sonunda küçük araba tekerleklerinin gıcırtısı ve hep birlikte konuşan bir sürü sesin uğultusu geldi: şu sözleri seçebildi: “Öbür merdiven nerede?⁠—Bir tane getirmem gerekiyordu sadece; öbürü Bill’de⁠—Bill! Getir onu buraya, delikanlı!⁠—Şuraya, şu köşeye dayayın⁠—Hayır, önce birbirine bağlayın⁠—daha yarı yüksekliğe bile ulaşmıyorlar⁠—Ah! Yeter de artar bile; mızmızlanma⁠—Buraya, Bill! Şu ipi tut⁠—Çatı taşır mı?⁠—Şu gevşek kiremide dikkat⁠—Ah, düşüyor! Aşağıdakiler kafanıza dikkat!” (yüksek bir gümbürtü)⁠—“Kim yaptı bunu?⁠—Bill’di sanırım⁠—Bacadan kim inecek?⁠—Yok, ben inmem! Sen in!⁠—Ben de inmem işte!⁠—Bill inecek⁠—Buraya, Bill! Efendi bacadan senin ineceğini söylüyor!”

“Ah! Demek Bill bacadan inmek zorunda, öyle mi?” dedi Alice kendi kendine. “Vay be, her şeyi Bill’in üstüne yıkıyorlar galiba! Hiçbir şey için Bill’in yerinde olmak istemezdim: bu ocak dar, orası kesin; ama sanırım biraz tekme atabilirim!”

Ayağını bacadan aşağı çekebildiği kadar çekti ve küçük bir hayvanın (ne tür bir hayvan olduğunu tahmin edemiyordu) bacanın içinde, hemen üstünde tırmalayıp tırmandığını duyana kadar bekledi: sonra kendi kendine “Bu Bill,” diyerek sert bir tekme attı ve sonra ne olacağını görmek için bekledi.

İlk duyduğu, hep bir ağızdan bağrışan “İşte Bill uçuyor!” sesi oldu; sonra yalnız Tavşan’ın sesi⁠—“Yakalayın onu, çitin yanındakiler!” sonra sessizlik, sonra yine karmakarışık sesler⁠—“Başını tutun⁠—Şimdi biraz konyak⁠—Boğmayın onu⁠—Nasıl oldu, ihtiyar? Ne oldu sana? Anlat bakalım her şeyi!”

En sonunda zayıf, cırlak, küçük bir ses geldi (“Bu Bill,” diye düşündü Alice): “Eh, pek bilmiyorum⁠—Daha fazla istemem, teşekkürler; artık daha iyiyim⁠—ama anlatamayacak kadar çok sarsıldım⁠—tek bildiğim, kutudan fırlayan bir yay gibi bir şey üstüme geldi ve ben de havai fişek gibi havaya uçtum!”

“Gerçekten de öyle uçtun, ihtiyar!” dedi diğerleri.

“Evi yakmalıyız!” dedi Tavşan’ın sesi; Alice de var gücüyle bağırdı: “Eğer yakarsanız, Dina’yı üstünüze salarım!”

Hemen ölüm sessizliği çöktü ve Alice kendi kendine şöyle düşündü: “Acaba şimdi ne yapacaklar? Biraz akılları olsa çatıyı sökerler.” Bir iki dakika sonra yeniden hareketlenmeye başladılar ve Alice, Tavşan’ın “Başlangıç için bir el arabası dolusu yeter,” dediğini duydu.

“Bir el arabası dolusu ne?” diye düşündü Alice; ama uzun süre merak etmesine gerek kalmadı, çünkü bir sonraki an pencereden şakır şakır bir küçük çakıl taşı yağmuru içeri doldu ve bazıları yüzüne çarptı. “Buna bir son vereceğim,” dedi kendi kendine ve bağırdı: “Bunu bir daha yapmasanız iyi olur!” Bu da bir kez daha ölüm sessizliğine yol açtı.

Alice biraz şaşkınlıkla çakıl taşlarının yerde dururken küçük keklere dönüştüğünü fark etti ve aklına parlak bir fikir geldi. “Bu keklerden birini yersem,” diye düşündü, “boyumda kesin bir değişiklik olur; beni daha fazla büyütmesi mümkün olmadığına göre, küçültmesi gerekir, sanırım.”

Böylece keklerden birini yuttu ve hemen küçülmeye başladığını görünce çok sevindi. Kapıdan geçebilecek kadar küçülür küçülmez evden dışarı koştu ve dışarıda bekleyen bir sürü küçük hayvan ve kuş buldu. Zavallı küçük Kertenkele Bill ortadaydı, onu iki kobay tutuyor, bir şişeden bir şey içiriyordu. Alice göründüğü anda hepsi birden üstüne atıldı; ama o var gücüyle koştu ve çok geçmeden kendini sık bir ormanda güvende buldu.

“Yapmam gereken ilk şey,” dedi Alice kendi kendine, ormanda dolaşırken, “yeniden kendi boyuma gelmek; ikincisi de o güzel bahçenin yolunu bulmak. Bence en iyi plan bu olur.”

Kuşkusuz harika bir plan gibi görünüyordu, hem de çok düzgün ve basit bir şekilde düzenlenmişti; tek zorluk, buna nasıl başlayacağı konusunda en ufak bir fikrinin olmamasıydı; ve o ağaçların arasında endişeyle etrafına bakınırken tam başının üstünden gelen küçük, keskin bir havlama büyük bir telaşla yukarı bakmasına neden oldu.

Kocaman bir köpek yavrusu iri, yuvarlak gözleriyle ona yukarıdan bakıyor ve ona dokunmaya çalışarak bir patisini zayıfça uzatıyordu. “Zavallı küçük şey!” dedi Alice okşayıcı bir sesle ve ona ıslık çalmak için çok uğraştı; ama bu arada yavrunun aç olabileceği düşüncesiyle müthiş korkuyordu, çünkü öyleyse bütün okşamalarına rağmen onu yemesi çok olasıydı.

Ne yaptığını pek bilmeden küçük bir çubuk parçası aldı ve yavruya uzattı; bunun üzerine yavru sevinçle havlayarak dört ayağı birden yerden kesilmiş halde havaya zıpladı ve çubuğa saldırıp onu hırpalıyormuş gibi yaptı; sonra Alice ezilmemek için büyük bir devedikeninin arkasına kaçtı; öbür tarafta göründüğü anda yavru yeniden çubuğa saldırdı ve onu yakalamak için aceleyle tepetaklak yuvarlandı; sonra Alice, bunun bir araba beygiriyle oyun oynamaya çok benzediğini düşünerek ve her an ayaklarının altında ezilmeyi bekleyerek, yine devedikeninin etrafında koştu; sonra yavru çubuğa bir dizi kısa saldırı yapmaya başladı, her seferinde biraz ileri, çok geri koşuyor ve bu arada boğuk boğuk havlıyordu; sonunda epey uzakta oturdu, soluk soluğa, dili ağzından sarkmış, iri gözleri yarı kapalı.

Bu, Alice’e kaçmak için iyi bir fırsat gibi göründü; bu yüzden hemen yola koyuldu ve iyice yorulup nefesi kesilene, yavrunun havlaması uzakta iyice zayıf duyulana kadar koştu.

“Yine de ne tatlı bir köpek yavrusuydu!” dedi Alice, dinlenmek için bir düğünçiçeğine yaslanıp yapraklarından biriyle yelpazelenirken: “Ona numaralar öğretmeyi çok isterdim, eğer⁠—eğer bunun için doğru boyda olsaydım! Aman Tanrım! Yeniden büyümem gerektiğini neredeyse unutuyordum! Bir bakalım⁠—bunu nasıl beceririm? Sanırım bir şey yemem ya da içmem gerekiyor; ama asıl büyük soru şu: ne?”

Büyük soru kuşkusuz şuydu: ne? Alice etrafındaki çiçeklere ve ot yapraklarına baktı ama bu koşullarda yenecek ya da içilecek doğru şeye benzeyen hiçbir şey göremedi. Yanında, aşağı yukarı kendi boyunda büyük bir mantar bitmişti; mantarın altına, iki yanına ve arkasına baktıktan sonra üstünde ne olduğuna da bir bakması gerektiği aklına geldi.

Parmak uçlarında yükseldi ve mantarın kenarından baktı; gözleri hemen, tepede kollarını kavuşturmuş oturan ve uzun bir nargileyi sessiz sedasız içen, ne ona ne de başka bir şeye en ufak bir dikkat gösteren büyük, mavi bir tırtılın gözleriyle karşılaştı.$kitap$, 736) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'tr', 4, $kitap$V: Tırtıl’dan Öğüt$kitap$, $kitap$Tırtıl’la Alice bir süre sessizce birbirlerine baktılar: sonunda Tırtıl nargileyi ağzından çıkardı ve ağır, uykulu bir sesle ona hitap etti.

“Sen kimsin?” dedi Tırtıl.

Bu, bir sohbet için pek cesaret verici bir başlangıç değildi. Alice epey çekinerek cevap verdi: “Ben⁠—ben şu anda pek bilmiyorum, efendim⁠—en azından bu sabah kalktığımda kim olduğumu biliyorum ama o zamandan beri birkaç kez değişmiş olmalıyım.”

“Ne demek istiyorsun?” dedi Tırtıl sert bir sesle. “Kendini açıkla!”

“Korkarım kendimi açıklayamam, efendim,” dedi Alice, “çünkü ben kendim değilim, anlıyor musunuz?”

“Anlamıyorum,” dedi Tırtıl.

“Korkarım daha açık anlatamam,” diye cevap verdi Alice çok kibar bir şekilde, “çünkü en başta ben kendim anlayamıyorum; hem bir günde bu kadar farklı boyda olmak insanın kafasını çok karıştırıyor.”

“Karıştırmıyor,” dedi Tırtıl.

“Eh, belki henüz siz öyle bulmadınız,” dedi Alice; “ama bir krizalite dönüşmek zorunda kaldığınızda⁠—bir gün dönüşeceksiniz, biliyorsunuz⁠—ve ondan sonra da bir kelebeğe, bunu biraz tuhaf bulacağınızı düşünüyorum, değil mi?”

“Hiç de değil,” dedi Tırtıl.

“Eh, belki sizin duygularınız farklıdır,” dedi Alice; “tek bildiğim, bu bana çok tuhaf gelirdi.”

“Sana mı!” dedi Tırtıl küçümseyerek. “Sen kimsin?”

Bu da onları yeniden sohbetin başına getirdi. Alice, Tırtıl’ın böyle kısacık laflar etmesine biraz sinirlendi ve dikleşerek çok ciddi bir şekilde, “Bence önce sizin bana kim olduğunuzu söylemeniz gerekir,” dedi.

“Neden?” dedi Tırtıl.

İşte yine kafa karıştırıcı bir soru; Alice iyi bir sebep düşünemediğinden ve Tırtıl çok huysuz bir ruh hâlinde göründüğünden arkasını dönüp uzaklaştı.

“Geri gel!” diye seslendi Tırtıl arkasından. “Söyleyeceğim önemli bir şey var!”

Bu kuşkusuz umut verici geliyordu: Alice döndü ve yeniden geldi.

“Öfkene hâkim ol,” dedi Tırtıl.

“Hepsi bu mu?” dedi Alice, öfkesini elinden geldiğince yutkunarak.

“Hayır,” dedi Tırtıl.

Alice, yapacak başka bir işi olmadığından beklese iyi olacağını düşündü; belki de sonunda dinlemeye değer bir şey söylerdi. Birkaç dakika boyunca Tırtıl hiç konuşmadan nargilesini fokurdattı ama sonunda kollarını çözdü, nargileyi yine ağzından çıkardı ve “Demek değiştiğini düşünüyorsun, öyle mi?” dedi.

“Korkarım öyle, efendim,” dedi Alice; “eskisi gibi bir şeyleri hatırlayamıyorum⁠—hem on dakika üst üste aynı boyda kalamıyorum!”

“Neyi hatırlayamıyorsun?” dedi Tırtıl.

“Şey, ‘Küçük çalışkan arı nasıl da’yı okumaya çalıştım ama hepsi bambaşka çıktı!” diye cevap verdi Alice çok hüzünlü bir sesle.

“‘Yaşlandın, William Baba’yı oku,” dedi Tırtıl.

Alice ellerini kavuşturdu ve başladı:⁠—

“Yaşlandın, William Baba,” dedi delikanlı,
“Saçların da bembeyaz oldu artık;
Yine de durmadan amuda kalkıyorsun⁠—
Bu yaşta doğru mu sence bu hareket?”

“Gençliğimde,” dedi William Baba oğluna,
“Korkardım beynime zarar verir diye;
Ama artık hiç beynim olmadığından eminim,
Kalkıyorum işte, tekrar tekrar, ne diye?”

“Yaşlandın,” dedi genç, “demiştim ya demin,
Hem de görülmemiş şekilde şişmanladın;
Yine de kapıdan geri takla atarak girdin⁠—
Söyle bakalım, nedir bunun sebebi?”

“Gençliğimde,” dedi bilge, kır buklelerini sallayarak,
“Bütün uzuvlarımı esnek tuttum hep
Şu merhemle⁠—kutusu tam bir şilin⁠—
İzin ver de sana iki kutu satayım?”

“Yaşlandın,” dedi genç, “çenen de zayıfladı,
İç yağından sert bir şeyi çiğneyemez;
Yine de kazı bitirdin, kemiği, gagasıyla⁠—
Söyle bakalım, bunu nasıl becerdin?”

“Gençliğimde,” dedi babası, “avukatlığa merak sardım,
Her davayı karımla tartıştım durdum;
Bu da çeneme öyle bir kas gücü verdi ki,
Ömrümün geri kalanında hep sürdü.”

“Yaşlandın,” dedi genç, “kimse tahmin etmez
Gözünün hâlâ eskisi kadar sağlam olduğunu;
Yine de burnunun ucunda bir yılan balığı dengeledin⁠—
Seni bu kadar müthiş becerikli yapan ne?”

“Üç soruya cevap verdim, bu kadarı yeter,”
Dedi babası; “Fazla havalara girme!
Bütün gün böyle saçmalık dinler miyim sanıyorsun?
Defol, yoksa seni merdivenden tekmeyle atarım!”

“Bu doğru okunmadı,” dedi Tırtıl.

“Korkarım tam doğru değil,” dedi Alice çekinerek; “kelimelerden bazıları değişmiş.”

“Baştan sona yanlış,” dedi Tırtıl kesin bir dille ve birkaç dakika sessizlik oldu.

İlk konuşan Tırtıl oldu.

“Ne boyda olmak istiyorsun?” diye sordu.

“Ah, boy konusunda pek seçici değilim,” diye cevap verdi Alice aceleyle; “sadece insan bu kadar sık değişmekten hoşlanmıyor, biliyorsunuz.”

“Bilmiyorum,” dedi Tırtıl.

Alice hiçbir şey söylemedi: hayatında daha önce hiç bu kadar çok itiraz görmemişti ve sabrının taşmak üzere olduğunu hissediyordu.

“Şimdi memnun musun?” dedi Tırtıl.

“Şey, sizin için sakıncası yoksa biraz daha büyük olmak isterdim, efendim,” dedi Alice: “yedi buçuk santim olmak çok berbat bir boy.”

“Gayet de güzel bir boy!” dedi Tırtıl öfkeyle, konuşurken dimdik doğrularak (boyu tam yedi buçuk santimdi).

“Ama ben alışık değilim!” diye yalvardı zavallı Alice acınacak bir sesle. Ve kendi kendine düşündü: “Keşke bu yaratıklar bu kadar çabuk alınmasalar!”

“Zamanla alışırsın,” dedi Tırtıl; ve nargileyi ağzına koyup yeniden içmeye başladı.

Bu sefer Alice, Tırtıl yeniden konuşmaya karar verene kadar sabırla bekledi. Bir iki dakika sonra Tırtıl nargileyi ağzından çıkardı, bir iki kez esnedi ve silkindi. Sonra mantardan indi ve çimenlerin arasında sürünerek uzaklaştı; giderken sadece şunu söyledi: “Bir tarafı seni uzatır, öbür tarafı kısaltır.”

“Neyin bir tarafı? Neyin öbür tarafı?” diye düşündü Alice kendi kendine.

“Mantarın,” dedi Tırtıl, sanki Alice yüksek sesle sormuş gibi; ve bir an sonra gözden kayboldu.

Alice bir dakika boyunca mantarın iki tarafının hangisi olduğunu anlamaya çalışarak düşünceli düşünceli mantara baktı; mantar tamamen yuvarlak olduğundan bunu çok zor bir soru buldu. Ama sonunda kollarını uzanabildiği kadar mantarın etrafına doladı ve her iki eliyle kenarından birer parça kopardı.

“Peki şimdi hangisi hangisi?” dedi kendi kendine ve etkisini denemek için sağ elindeki parçadan biraz kemirdi. Bir sonraki an çenesinin altına sert bir darbe yediğini hissetti: çenesi ayağına çarpmıştı!

Bu çok ani değişiklikten epey korktu ama hızla küçüldüğü için kaybedecek zaman olmadığını hissetti; bu yüzden hemen öbür parçadan biraz yemeye koyuldu. Çenesi ayağına öyle sıkı dayanmıştı ki ağzını açacak yer neredeyse yoktu; ama sonunda başardı ve sol elindeki parçadan bir lokma yutmayı becerdi.

“Hah, sonunda başım serbest!” dedi Alice sevinçli bir sesle; ama bu sevinç bir an sonra, omuzlarının hiçbir yerde görünmediğini fark edince telaşa dönüştü: aşağı baktığında tek görebildiği, çok aşağıda uzanan yeşil yapraklardan bir denizin içinden sap gibi yükselen uçsuz bucaksız uzun bir boyundu.

“Bütün o yeşil şeyler ne olabilir?” dedi Alice. “Hem omuzlarım nereye gitti? Ah, zavallı ellerim, sizi nasıl göremiyorum?” Konuşurken ellerini oynatıyordu ama uzaktaki yeşil yaprakların arasında hafif bir kıpırtıdan başka bir sonuç alınmıyor gibiydi.

Ellerini başına kaldırma şansı yok gibi göründüğünden başını onlara indirmeye çalıştı ve boynunun bir yılan gibi her yöne kolayca kıvrıldığını görünce çok sevindi. Boynunu zarif bir zikzak çizerek aşağı kıvırmayı tam başarmıştı ve içinde dolaştığı ağaçların tepelerinden başka bir şey olmadığını anladığı yaprakların arasına dalmak üzereydi ki keskin bir tıslama onu aceleyle geri çekilmeye zorladı: büyük bir güvercin yüzüne uçmuş, kanatlarıyla ona şiddetle vuruyordu.

“Yılan!” diye çığlık attı Güvercin.

“Ben yılan değilim!” dedi Alice öfkeyle. “Rahat bırak beni!”

“Yılan, diyorum yine!” diye tekrarladı Güvercin, ama daha alçak bir sesle ve bir tür hıçkırıkla ekledi: “Her yolu denedim ama hiçbiri onlara yaramıyor!”

“Neden bahsettiğin hakkında en ufak bir fikrim yok,” dedi Alice.

“Ağaç köklerini denedim, setleri denedim, çitleri denedim,” diye devam etti Güvercin, onu dinlemeden; “ama o yılanlar! Onları memnun etmek imkânsız!”

Alice’in kafası gittikçe daha çok karışıyordu ama Güvercin sözünü bitirene kadar bir şey söylemenin faydası olmadığını düşündü.

“Sanki yumurtaları kuluçkaya yatırmak yeterince zahmetli değilmiş gibi,” dedi Güvercin, “bir de gece gündüz yılanlara karşı tetikte olmam gerekiyor! Baksana, üç haftadır gözümü kırpmadım!”

“Rahatsız edildiğin için çok üzgünüm,” dedi neyi kastettiğini anlamaya başlayan Alice.

“Hem tam ormandaki en yüksek ağaca yerleşmiştim,” diye devam etti Güvercin, sesini çığlığa çevirerek, “tam sonunda onlardan kurtulduğumu düşünüyordum ki, illa gökyüzünden kıvrıla kıvrıla inmeleri gerekiyordu! Öff, Yılan!”

“Ama sana söylüyorum, ben yılan değilim!” dedi Alice. “Ben bir⁠—ben bir⁠—”

“Eee! Nesin?” dedi Güvercin. “Bir şey uydurmaya çalıştığını görüyorum!”

“Ben⁠—ben küçük bir kızım,” dedi Alice, o gün geçirdiği değişikliklerin sayısını hatırlayınca epey kararsızca.

“Hah, inandım!” dedi Güvercin en derin bir küçümsemeyle. “Zamanında bir sürü küçük kız gördüm ama hiçbirinin böyle bir boynu yoktu! Hayır, hayır! Sen bir yılansın; inkâr etmenin faydası yok. Sanırım şimdi de bana hiç yumurta tatmadığını söyleyeceksin!”

“Yumurta tattım, elbette,” dedi çok dürüst bir çocuk olan Alice; “ama küçük kızlar da en az yılanlar kadar yumurta yer, biliyorsun.”

“İnanmıyorum,” dedi Güvercin; “ama eğer yiyorlarsa, o zaman onlar da bir tür yılandır, tek söyleyebileceğim bu.”

Bu, Alice için öyle yeni bir fikirdi ki bir iki dakika tamamen sustu; bu da Güvercin’e şunu ekleme fırsatı verdi: “Yumurta arıyorsun, bunu gayet iyi biliyorum; senin küçük bir kız ya da yılan olmanın bana ne önemi var?”

“Benim için epey önemi var,” dedi Alice aceleyle; “ama işin aslı, yumurta aramıyorum; arasaydım bile seninkileri istemezdim: çiğ yumurtayı sevmem.”

“Peki, o zaman defol!” dedi Güvercin somurtkan bir sesle, yeniden yuvasına yerleşirken. Alice ağaçların arasında elinden geldiğince çömeldi, çünkü boynu dalların arasına dolanıp duruyordu ve ara sıra durup çözmek zorunda kalıyordu. Bir süre sonra mantar parçalarının hâlâ elinde olduğunu hatırladı ve önce birinden, sonra öbüründen kemirerek, bazen uzayıp bazen kısalarak çok dikkatli bir şekilde işe koyuldu; sonunda kendini her zamanki boyuna indirmeyi başardı.

Doğru boya yakın bir şey olmayalı öyle uzun zaman olmuştu ki önce çok tuhaf geldi; ama birkaç dakikada alıştı ve her zamanki gibi kendi kendine konuşmaya başladı. “Hah, planımın yarısı tamam! Bütün bu değişiklikler ne kadar kafa karıştırıcı! Bir dakikadan öbürüne ne olacağımdan hiç emin değilim! Neyse, doğru boyuma döndüm: sıradaki iş o güzel bahçeye girmek⁠—acaba bu nasıl olacak?” Bunu söylerken birden açık bir yere çıktı; orada bir metre yirmi santim kadar yüksekliğinde küçük bir ev vardı. “Orada kim yaşıyorsa,” diye düşündü Alice, “bu boyda karşılarına çıkmam hiç olmaz: akıllarını başlarından alırım!” Bu yüzden yeniden sağ elindeki parçayı kemirmeye başladı ve boyunu yirmi üç santime indirene kadar eve yaklaşmaya cesaret edemedi.$kitap$, 606) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'tr', 5, $kitap$VI: Domuz ve Biber$kitap$, $kitap$Bir iki dakika eve bakıp ne yapacağını düşünerek durdu; o sırada birden üniformalı bir uşak ormandan koşarak çıktı⁠—(üniforma giydiği için onu uşak saydı: yoksa sadece yüzüne bakarak karar verseydi, ona balık derdi)⁠—ve parmak boğumlarıyla kapıyı yüksek sesle çaldı. Kapıyı yuvarlak yüzlü, kurbağa gibi iri gözlü, üniformalı başka bir uşak açtı; Alice iki uşağın da başlarının her yanında kıvrılan pudralı saçları olduğunu fark etti. Bütün bunların ne olduğunu çok merak etti ve dinlemek için ormandan biraz dışarı süzüldü.

Balık-Uşak işe koltuğunun altından neredeyse kendisi kadar büyük kocaman bir mektup çıkararak başladı ve bunu öbürüne uzatırken ciddi bir sesle şöyle dedi: “Düşes için. Kraliçe’den kroket oynamaya davet.” Kurbağa-Uşak aynı ciddi sesle, sadece kelimelerin sırasını biraz değiştirerek tekrarladı: “Kraliçe’den. Düşes için kroket oynamaya davet.”

Sonra ikisi de yerlere kadar eğildiler ve bukleleri birbirine dolaştı.

Alice buna öyle güldü ki duyarlar korkusuyla ormana geri kaçmak zorunda kaldı; bir sonraki bakışında Balık-Uşak gitmişti, öbürü de kapının yanında yere oturmuş, aptal aptal gökyüzüne bakıyordu.

Alice çekinerek kapıya gitti ve çaldı.

“Kapıyı çalmanın hiçbir faydası yok,” dedi Uşak, “hem de iki sebepten. Birincisi, ben de kapının senin olduğun tarafındayım; ikincisi, içeride öyle gürültü yapıyorlar ki kimse seni duyamaz.” Gerçekten de içeride son derece olağanüstü bir gürültü vardı⁠—sürekli bir uluma ve hapşırma ve ara sıra da bir tabak ya da çaydanlık paramparça olmuş gibi büyük bir şangırtı.

“Lütfen söyler misiniz,” dedi Alice, “o zaman içeri nasıl gireceğim?”

“Kapıyı çalmanın bir anlamı olabilirdi,” diye devam etti Uşak onu dinlemeden, “eğer kapı aramızda olsaydı. Mesela sen içeride olsaydın, kapıyı çalardın ve ben de seni dışarı çıkarabilirdim, anlıyor musun?” Konuşurken bütün zaman gökyüzüne bakıyordu ve Alice bunu kesinlikle kabalık olarak gördü. “Ama belki elinde değildir,” dedi kendi kendine; “gözleri neredeyse başının tepesinde. Ama yine de sorulara cevap verebilir.⁠—İçeri nasıl gireceğim?” diye tekrarladı yüksek sesle.

“Ben burada oturacağım,” dedi Uşak, “yarına kadar⁠—”

Tam o sırada evin kapısı açıldı ve büyük bir tabak, dümdüz Uşak’ın başına doğru süzülerek fırladı: burnunu sıyırıp geçti ve arkasındaki ağaçlardan birine çarpıp paramparça oldu.

“⁠—ya da belki ertesi güne kadar,” diye devam etti Uşak aynı sesle, tıpkı hiçbir şey olmamış gibi.

“İçeri nasıl gireceğim?” diye sordu Alice yine, daha yüksek bir sesle.

“İçeri girmen gerekiyor mu ki?” dedi Uşak. “Asıl ilk soru bu, biliyorsun.”

Kuşkusuz öyleydi: sadece Alice’in bunun kendisine söylenmesi hoşuna gitmedi. “Gerçekten berbat,” diye mırıldandı kendi kendine, “bütün yaratıkların böyle tartışması. İnsanı çıldırtmaya yeter!”

Uşak bunu, sözünü biraz değiştirerek tekrarlamak için iyi bir fırsat saymış gibiydi. “Ben burada oturacağım,” dedi, “arada bir, günlerce, günlerce.”

“Peki ben ne yapacağım?” dedi Alice.

“Ne istersen,” dedi Uşak ve ıslık çalmaya başladı.

“Ah, onunla konuşmanın hiçbir faydası yok,” dedi Alice çaresizce: “tam bir ahmak!” Ve kapıyı açıp içeri girdi.

Kapı doğrudan, bir ucundan öbür ucuna dumanla dolu büyük bir mutfağa açılıyordu: Düşes ortada üç ayaklı bir taburede oturmuş, bir bebek emziriyordu; aşçı ateşin üstüne eğilmiş, çorbayla dolu gibi görünen büyük bir kazanı karıştırıyordu.

“O çorbada kesinlikle çok fazla biber var!” dedi Alice kendi kendine, hapşırmaktan konuşabildiği kadarıyla.

Havada da kesinlikle çok fazla biber vardı. Düşes bile ara sıra hapşırıyordu; bebeğe gelince, bir an bile durmadan bir hapşırıyor, bir uluyordu. Mutfakta hapşırmayan tek şeyler aşçıyla ocağın önünde oturmuş, ağzı kulaklarına varan büyük bir kediydi.

“Lütfen söyler misiniz,” dedi Alice, biraz çekinerek, çünkü önce kendisinin konuşmasının görgü kurallarına uygun olup olmadığından pek emin değildi, “kediniz neden öyle sırıtıyor?”

“O bir Cheshire kedisi,” dedi Düşes, “sebebi bu. Domuz!”

Son kelimeyi öyle ani bir şiddetle söyledi ki Alice yerinden zıpladı; ama bir an sonra bunun kendisine değil bebeğe söylendiğini gördü, bu yüzden cesaretini topladı ve yeniden devam etti:⁠—

“Cheshire kedilerinin hep sırıttığını bilmiyordum; aslında kedilerin sırıtabildiğini bile bilmiyordum.”

“Hepsi sırıtabilir,” dedi Düşes; “çoğu da sırıtır.”

“Ben sırıtan hiçbir kedi bilmiyorum,” dedi Alice çok kibar bir şekilde, bir sohbete başlamış olmaktan epey memnun.

“Sen pek bir şey bilmiyorsun,” dedi Düşes; “işte gerçek bu.”

Alice bu sözün tonundan hiç hoşlanmadı ve başka bir konu açmanın iyi olacağını düşündü. O bir konu seçmeye çalışırken aşçı çorba kazanını ateşten indirdi ve hemen eline geçen her şeyi Düşes’e ve bebeğe fırlatmaya başladı⁠—önce ocak demirleri geldi; sonra bir tencere, tabak ve kap kacak yağmuru başladı. Düşes kendisine çarptıklarında bile onlara aldırmadı; bebek ise zaten öyle uluyordu ki darbelerin canını acıtıp acıtmadığını söylemek tamamen imkânsızdı.

“Ah, lütfen ne yaptığınıza dikkat edin!” diye bağırdı Alice, korkudan çıldırmışçasına yerinde zıplayarak. “Ah, işte gidiyor o kıymetli burnu!” çünkü alışılmadık derecede büyük bir tencere burnunun dibinden uçup geçmiş, neredeyse burnunu da alıp götürüyordu.

“Herkes kendi işine baksaydı,” dedi Düşes boğuk bir hırıltıyla, “dünya şimdikinden çok daha hızlı dönerdi.”

“Bu da bir avantaj olmazdı,” dedi, bilgisinden biraz gösterme fırsatı bulduğu için çok sevinen Alice. “Bir düşünün, gece ile gündüzün başına neler gelirdi! Biliyorsunuz, dünyanın kendi ekseni etrafında dönmesi yirmi dört saat sürer⁠—”

“Eksen demişken,” dedi Düşes, “kesin şunun kafasını!”

Alice, aşçının bu imayı anlayıp anlamadığını görmek için epey endişeyle ona baktı; ama aşçı harıl harıl çorbayı karıştırıyordu ve dinlemiyor gibiydi, bu yüzden Alice yeniden devam etti: “Yirmi dört saat, sanırım; yoksa on iki mi? Ben⁠—”

“Ah, beni rahatsız etme,” dedi Düşes; “rakamlara hiç dayanamam!” Ve bununla birlikte yeniden çocuğunu emzirmeye başladı, bir yandan ona bir tür ninni söylüyor, her satırın sonunda da onu şiddetle sarsıyordu:

“Küçük oğluna sert konuş,
Hapşırdı mı, döv onu:
Seni kızdırmak için yapar,
Bilir çünkü sinir ettiğini.”

Koro (aşçı ve bebek de katıldı):⁠—

“Vay! vay! vay!”

Düşes şarkının ikinci kıtasını söylerken bebeği durmadan şiddetle havaya atıp tutuyordu ve zavallı küçük öyle uluyordu ki Alice sözleri zor duyabildi:⁠—

“Oğluma sert konuşurum,
Hapşırdı mı, döverim;
Çünkü canı istediğinde
Biberin tadını iyi bilir o!”

Koro.

“Vay! vay! vay!”

“Al! İstersen biraz da sen bak!” dedi Düşes, Alice’e, konuşurken bebeği ona fırlatarak. “Gidip Kraliçe’yle kroket oynamaya hazırlanmalıyım,” ve aceleyle odadan çıktı. Aşçı, Düşes çıkarken arkasından bir tava fırlattı ama tava ıskaladı.

Alice bebeği biraz zorlukla yakaladı, çünkü tuhaf biçimli küçük bir yaratıktı ve kollarını, bacaklarını her yöne uzatıyordu, “tıpkı bir deniz yıldızı gibi,” diye düşündü Alice. Zavallı küçük, Alice onu yakaladığında bir buhar makinesi gibi burnundan soluyordu ve durmadan kendini iki büklüm edip sonra yeniden dümdüz uzatıyordu; öyle ki ilk bir iki dakika onu tutabilmek bile Alice’in elinden gelebilecek en fazla şeydi.

Onu tutmanın doğru yolunu bulur bulmaz (ki bu, onu bir tür düğüm gibi büküp sonra kendini çözmesin diye sağ kulağını ve sol ayağını sıkıca tutmaktı) onu açık havaya çıkardı. “Bu çocuğu yanımda götürmezsem,” diye düşündü Alice, “bir iki gün içinde kesin öldürürler onu: geride bırakmak cinayet olmaz mı?” Son kelimeleri yüksek sesle söyledi ve küçük yaratık cevap olarak homurdandı (artık hapşırmayı bırakmıştı). “Homurdanma,” dedi Alice; “bu kendini ifade etmenin hiç de uygun bir yolu değil.”

Bebek yine homurdandı ve Alice neyi olduğunu anlamak için çok endişeyle yüzüne baktı. Burnunun çok kalkık olduğuna hiç şüphe yoktu, gerçek bir burundan çok bir hortuma benziyordu; gözleri de bir bebek için son derece küçülüyordu: kısacası Alice bu şeyin görünüşünü hiç beğenmedi. “Ama belki sadece hıçkırıyordur,” diye düşündü ve gözyaşı var mı diye yeniden gözlerine baktı.

Hayır, hiç gözyaşı yoktu. “Eğer domuza dönüşeceksen, canım,” dedi Alice ciddiyetle, “seninle artık hiçbir işim olmaz. Haberin olsun!” Zavallı küçük yine hıçkırdı (ya da homurdandı, hangisi olduğunu söylemek imkânsızdı) ve bir süre sessizce yürüdüler.

Alice tam kendi kendine “Peki bu yaratığı eve götürünce ne yapacağım?” diye düşünmeye başlamıştı ki bebek yine öyle şiddetle homurdandı ki Alice biraz telaşla yüzüne baktı. Bu sefer hiç yanılma payı yoktu: ne eksik ne fazla, düpedüz bir domuzdu ve Alice onu daha fazla taşımanın tamamen saçma olacağını hissetti.

Böylece küçük yaratığı yere bıraktı ve onun sessizce tırıs tırıs ormana gittiğini görünce epey rahatladı. “Büyüseydi,” dedi kendi kendine, “korkunç çirkin bir çocuk olurdu: ama sanırım epey yakışıklı bir domuz oldu.” Ve tanıdığı, domuz olarak gayet iyi gidebilecek başka çocukları düşünmeye başladı ve tam kendi kendine “keşke insan onları değiştirmenin doğru yolunu bilseydi⁠—” diyordu ki birkaç metre ötede bir ağaç dalında oturan Cheshire Kedisi’ni görünce biraz irkildi.

Kedi, Alice’i görünce sadece sırıttı. İyi huylu görünüyordu, diye düşündü Alice: yine de çok uzun pençeleri ve bir sürü dişi vardı, bu yüzden ona saygıyla davranılması gerektiğini hissetti.

“Cheshire Pisi,” diye başladı, epey çekinerek, çünkü bu adı beğenip beğenmeyeceğini hiç bilmiyordu: ama Kedi sadece biraz daha geniş sırıttı. “Hah, şimdilik memnun,” diye düşündü Alice ve devam etti. “Lütfen söyler misiniz, buradan hangi yoldan gitmeliyim?”

“Bu büyük ölçüde nereye varmak istediğine bağlı,” dedi Kedi.

“Neresi olduğu pek umurumda değil⁠—” dedi Alice.

“O zaman hangi yoldan gittiğinin de önemi yok,” dedi Kedi.

“⁠—yeter ki bir yere varayım,” diye ekledi Alice açıklama olarak.

“Ah, oraya kesin varırsın,” dedi Kedi, “yeter ki yeterince uzun yürü.”

Alice bunun inkâr edilemeyeceğini hissetti, bu yüzden başka bir soru denedi. “Buralarda ne tür insanlar yaşıyor?”

“O tarafta,” dedi Kedi, sağ patisini çevirerek, “bir Şapkacı yaşıyor: o tarafta da,” öbür patisini sallayarak, “bir Mart Tavşanı yaşıyor. Hangisini istersen ziyaret et: ikisi de deli.”

“Ama deli insanların arasına gitmek istemiyorum,” dedi Alice.

“Ah, buna engel olamazsın,” dedi Kedi: “burada hepimiz deliyiz. Ben deliyim. Sen delisin.”

“Benim deli olduğumu nereden biliyorsun?” dedi Alice.

“Öyle olmalısın,” dedi Kedi, “yoksa buraya gelmezdin.”

Alice bunun hiçbir şey kanıtladığını düşünmedi; yine de devam etti: “Peki senin deli olduğunu nereden biliyorsun?”

“Önce şunu söyle,” dedi Kedi, “bir köpek deli değildir. Bunu kabul ediyor musun?”

“Sanırım,” dedi Alice.

“Pekâlâ, o zaman,” diye devam etti Kedi, “bak, bir köpek kızınca hırlar, memnun olunca da kuyruğunu sallar. Ben ise memnun olunca hırlarım, kızınca da kuyruğumu sallarım. Demek ki ben deliyim.”

“Ben ona hırlamak değil, mırlamak derim,” dedi Alice.

“Ne istersen de,” dedi Kedi. “Bugün Kraliçe’yle kroket oynuyor musun?”

“Çok isterdim,” dedi Alice, “ama henüz davet edilmedim.”

“Beni orada göreceksin,” dedi Kedi ve kayboldu.

Alice buna pek şaşırmadı, tuhaf şeylerin olmasına öylesine alışıyordu ki. Kedi’nin durduğu yere bakarken Kedi birden yeniden ortaya çıktı.

“Bu arada, bebeğe ne oldu?” dedi Kedi. “Sormayı neredeyse unutuyordum.”

“Domuza dönüştü,” dedi Alice sakin bir sesle, tıpkı Kedi doğal bir şekilde geri gelmiş gibi.

“Dönüşeceğini düşünmüştüm,” dedi Kedi ve yeniden kayboldu.

Alice yarı yarıya onu yeniden görmeyi bekleyerek biraz durdu ama Kedi görünmedi ve bir iki dakika sonra Alice, Mart Tavşanı’nın yaşadığı söylenen yöne doğru yürüdü. “Şapkacıları daha önce gördüm,” dedi kendi kendine; “Mart Tavşanı çok daha ilginç olur, hem şimdi mayıs olduğuna göre belki zırdeli değildir⁠—en azından martta olduğu kadar deli değildir.” Bunu söylerken başını kaldırdı ve işte Kedi yine oradaydı, bir ağaç dalında oturuyordu.

“Domuz mu dedin, domates mi?” dedi Kedi.

“Domuz dedim,” diye cevap verdi Alice; “hem keşke böyle birdenbire görünüp kaybolmasan: insanın başını döndürüyorsun.”

“Peki,” dedi Kedi; ve bu sefer çok yavaş kayboldu; kuyruğunun ucundan başladı ve sırıtışıyla bitti; sırıtış, geri kalan her şey kaybolduktan sonra da bir süre orada kaldı.

“Vay be! Sırıtmayan kedi çok gördüm,” diye düşündü Alice; “ama kedisiz bir sırıtış! Hayatımda gördüğüm en tuhaf şey bu!”

Çok uzağa gitmeden Mart Tavşanı’nın evi göründü: bunun doğru ev olması gerektiğini düşündü, çünkü bacalar kulak şeklindeydi ve çatısı kürkle kaplıydı. Öyle büyük bir evdi ki mantarın sol eldeki parçasından biraz daha kemirip boyunu altmış santim kadar yükseltmeden yaklaşmak istemedi: o zaman bile eve epey çekinerek yürüdü ve kendi kendine “Ya sonunda zırdeliyse! Keşke onun yerine Şapkacı’yı görmeye gitseydim!” dedi.$kitap$, 726) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'tr', 6, $kitap$VII: Çılgın Bir Çay Partisi$kitap$, $kitap$Evin önünde bir ağacın altına bir masa kurulmuştu; Mart Tavşanı’yla Şapkacı orada çay içiyorlardı: aralarında bir Fındık Faresi mışıl mışıl uyuyordu, öbür ikisi de onu yastık gibi kullanıyor, dirseklerini üstüne dayayıp başının üzerinden konuşuyorlardı. “Fındık Faresi için çok rahatsız,” diye düşündü Alice; “ama uyuduğuna göre aldırmıyordur herhalde.”

Masa büyüktü ama üçü de bir köşesine sıkış tıkış toplanmıştı: Alice’in geldiğini görünce “Yer yok! Yer yok!” diye bağırdılar. “Bol bol yer var!” dedi Alice öfkeyle ve masanın bir ucundaki büyük bir koltuğa oturdu.

“Biraz şarap al,” dedi Mart Tavşanı, cesaret verici bir sesle.

Alice masanın her yanına baktı ama üstünde çaydan başka bir şey yoktu. “Hiç şarap göremiyorum,” dedi.

“Yok zaten,” dedi Mart Tavşanı.

“O zaman ikram etmeniz pek kibarca olmadı,” dedi Alice öfkeyle.

“Davet edilmeden oturman da pek kibarca olmadı,” dedi Mart Tavşanı.

“Sizin masanız olduğunu bilmiyordum,” dedi Alice; “üç kişiden çok daha fazlası için kurulmuş.”

“Saçının kesilmesi lazım,” dedi Şapkacı. Bir süredir büyük bir merakla Alice’e bakıyordu ve bu, ilk konuşmasıydı.

“Kişisel yorumlar yapmamayı öğrenmelisiniz,” dedi Alice biraz sert bir sesle; “bu çok kaba.”

Şapkacı bunu duyunca gözlerini kocaman açtı; ama tek söylediği şu oldu: “Kuzgun neden yazı masasına benzer?”

“Hah, şimdi biraz eğleneceğiz!” diye düşündü Alice. “Bilmece sormaya başladıklarına sevindim⁠—sanırım bunu bilebilirim,” diye ekledi yüksek sesle.

“Yani cevabını bulabileceğini düşündüğünü mü söylemek istiyorsun?” dedi Mart Tavşanı.

“Aynen öyle,” dedi Alice.

“O zaman ne demek istiyorsan onu söylemelisin,” diye devam etti Mart Tavşanı.

“Söylüyorum,” diye cevap verdi Alice aceleyle; “en azından⁠—en azından ne söylüyorsam onu demek istiyorum⁠—ikisi aynı şey, biliyorsunuz.”

“Hiç de aynı şey değil!” dedi Şapkacı. “O zaman ‘Yediğimi görürüm’ ile ‘Gördüğümü yerim’in de aynı şey olduğunu söyleyebilirsin!”

“O zaman,” diye ekledi Mart Tavşanı, “‘Aldığımı severim’ ile ‘Sevdiğimi alırım’ın da aynı şey olduğunu söyleyebilirsin!”

“O zaman,” diye ekledi uykusunda konuşuyormuş gibi görünen Fındık Faresi, “‘Uyurken nefes alırım’ ile ‘Nefes alırken uyurum’un da aynı şey olduğunu söyleyebilirsin!”

“Senin için aynı şey,” dedi Şapkacı ve burada sohbet koptu; topluluk bir dakika sessiz oturdu, bu arada Alice kuzgunlar ve yazı masaları hakkında hatırlayabildiği her şeyi düşündü, ki bu pek fazla değildi.

Sessizliği ilk bozan Şapkacı oldu. “Bugün ayın kaçı?” dedi Alice’e dönerek: saatini cebinden çıkarmış, huzursuzca ona bakıyor, ara sıra sallayıp kulağına tutuyordu.

Alice biraz düşündü, sonra “Dördü,” dedi.

“İki gün geri!” diye iç çekti Şapkacı. “Sana tereyağının makineye uymayacağını söylemiştim!” diye ekledi, öfkeyle Mart Tavşanı’na bakarak.

“En iyi tereyağıydı,” diye cevap verdi Mart Tavşanı uysalca.

“Evet, ama içine biraz ekmek kırıntısı da kaçmış olmalı,” diye homurdandı Şapkacı: “ekmek bıçağıyla koymamalıydın.”

Mart Tavşanı saati aldı ve kasvetli bir şekilde ona baktı: sonra onu çay fincanına daldırdı ve yeniden baktı: ama ilk sözünden daha iyi söyleyecek bir şey düşünemedi: “En iyi tereyağıydı, biliyorsun.”

Alice biraz merakla onun omzunun üstünden bakıyordu. “Ne komik bir saat!” dedi. “Ayın kaçı olduğunu gösteriyor da saatin kaç olduğunu göstermiyor!”

“Neden göstersin?” diye mırıldandı Şapkacı. “Senin saatin hangi yılda olduğunu gösteriyor mu?”

“Elbette hayır,” diye hemen cevap verdi Alice: “ama bu, aynı yılın çok uzun süre aynı kalmasından.”

“Benimki de tam öyle,” dedi Şapkacı.

Alice’in kafası fena halde karıştı. Şapkacı’nın sözünün hiçbir anlamı yok gibiydi ama yine de kesinlikle Türkçeydi. “Sizi pek anlamadım,” dedi elinden geldiğince kibar bir şekilde.

“Fındık Faresi yine uyudu,” dedi Şapkacı ve burnuna biraz sıcak çay döktü.

Fındık Faresi sabırsızca başını salladı ve gözlerini açmadan şöyle dedi: “Elbette, elbette; tam da benim söyleyeceğim şeydi.”

“Bilmecenin cevabını buldun mu?” dedi Şapkacı, yeniden Alice’e dönerek.

“Hayır, pes ediyorum,” diye cevap verdi Alice: “cevabı ne?”

“En ufak bir fikrim yok,” dedi Şapkacı.

“Benim de,” dedi Mart Tavşanı.

Alice yorgun yorgun iç çekti. “Bence zamanı cevabı olmayan bilmeceler sorarak harcamaktan daha iyi bir şey yapabilirsiniz,” dedi.

“Zaman’ı benim kadar tanısaydın,” dedi Şapkacı, “onu harcamaktan bahsetmezdin. O bir şey değil, biri.”

“Ne demek istediğinizi anlamıyorum,” dedi Alice.

“Elbette anlamazsın!” dedi Şapkacı, küçümseyerek başını sallayarak. “Herhalde Zaman’la hiç konuşmadın bile!”

“Belki konuşmadım,” diye cevap verdi Alice temkinle: “ama müzik çalışırken tempoyu vurmam gerektiğini biliyorum.”

“Ah! İşte o yüzden,” dedi Şapkacı. “O vurulmaya hiç gelmez. Onunla aranı iyi tutsaydın, saatle istediğin hemen her şeyi yapardı. Mesela sabahın dokuzu olsun, tam derslere başlama vakti: Zaman’a bir fısıldaman yeterdi, saat göz açıp kapayıncaya kadar döner! Bir buçuk, yemek vakti!”

(“Keşke öyle olsa,” dedi Mart Tavşanı kendi kendine fısıltıyla.)

“Bu harika olurdu, kuşkusuz,” dedi Alice düşünceli düşünceli: “ama o zaman⁠—acıkmamış olurdum ki, biliyorsunuz.”

“Belki önce acıkmazdın,” dedi Şapkacı: “ama saati istediğin kadar bir buçukta tutabilirdin.”

“Siz böyle mi yapıyorsunuz?” diye sordu Alice.

Şapkacı hüzünle başını salladı. “Ben mi? Hayır!” diye cevap verdi. “Geçen mart kavga ettik⁠—tam o delirmeden önce, biliyorsun⁠—” (çay kaşığıyla Mart Tavşanı’nı göstererek) “⁠—Kupa Kraliçesi’nin verdiği büyük konserdeydi ve ben de şunu söyleyecektim:

‘Parla, parla, küçük yarasa!
Ne yapıyorsun, merak ederim, ha!’

Şarkıyı biliyorsundur belki?”

“Buna benzer bir şey duymuştum,” dedi Alice.

“Şöyle devam ediyor, biliyorsun,” diye sürdürdü Şapkacı:⁠—

‘Dünyanın üstünde uçarsın,
Gökte bir çay tepsisi gibi.
Parla, parla⁠—’ ”

Burada Fındık Faresi silkindi ve uykusunda şarkı söylemeye başladı: “Parla, parla, parla, parla⁠—” ve öyle uzun süre devam etti ki durdurmak için onu çimdiklemek zorunda kaldılar.

“Eh, daha ilk kıtayı zor bitirmiştim,” dedi Şapkacı, “ki Kraliçe yerinden fırlayıp avazı çıktığı kadar bağırdı: ‘Zamanı öldürüyor! Kesin kafasını!’ ”

“Ne korkunç bir vahşet!” diye haykırdı Alice.

“Ve o zamandan beri,” diye devam etti Şapkacı hüzünlü bir sesle, “istediğim hiçbir şeyi yapmıyor! Artık saat hep altı.”

Alice’in aklına parlak bir fikir geldi. “Buraya bu kadar çok çay takımı konmasının sebebi bu mu?” diye sordu.

“Evet, öyle,” dedi Şapkacı iç çekerek: “hep çay saati ve arada takımları yıkamaya vaktimiz yok.”

“O zaman herhalde masanın etrafında yer değiştirip duruyorsunuz?” dedi Alice.

“Aynen öyle,” dedi Şapkacı: “takımlar kirlendikçe.”

“Peki baştaki yere geri gelince ne oluyor?” diye sormaya cesaret etti Alice.

“Konuyu değiştirsek,” diye araya girdi Mart Tavşanı, esneyerek. “Bundan sıkılmaya başladım. Genç hanımın bize bir hikâye anlatmasını öneriyorum.”

“Korkarım hiç hikâye bilmiyorum,” dedi Alice, bu öneriden epey telaşlanarak.

“O zaman Fındık Faresi anlatsın!” diye bağırdılar ikisi birden. “Uyan, Fındık Faresi!” Ve onu aynı anda iki yanından çimdiklediler.

Fındık Faresi yavaşça gözlerini açtı. “Uyumuyordum,” dedi boğuk, zayıf bir sesle: “söylediğiniz her kelimeyi duydum.”

“Bize bir hikâye anlat!” dedi Mart Tavşanı.

“Evet, lütfen anlat!” diye yalvardı Alice.

“Hem çabuk ol,” diye ekledi Şapkacı, “yoksa bitirmeden yine uyursun.”

“Bir zamanlar üç küçük kız kardeş varmış,” diye başladı Fındık Faresi büyük bir aceleyle; “adları Elsie, Lacie ve Tillie imiş; bir kuyunun dibinde yaşarlarmış⁠—”

“Ne yiyip içerek yaşarlarmış?” dedi yeme içme meselelerine her zaman büyük ilgi gösteren Alice.

“Pekmezle yaşarlarmış,” dedi Fındık Faresi, bir iki dakika düşündükten sonra.

“Bunu yapamazlardı, biliyorsun,” dedi Alice nazikçe; “hasta olurlardı.”

“Oldular zaten,” dedi Fındık Faresi; “çok hasta.”

Alice böyle olağanüstü bir yaşam biçiminin neye benzeyeceğini hayal etmeye çalıştı ama bu kafasını çok karıştırdı, bu yüzden devam etti: “Peki neden bir kuyunun dibinde yaşıyorlarmış?”

“Biraz daha çay al,” dedi Mart Tavşanı, Alice’e, çok içtenlikle.

“Daha hiçbir şey almadım,” diye cevap verdi Alice gücenmiş bir sesle, “o yüzden daha fazla alamam.”

“Daha az alamam demek istiyorsun,” dedi Şapkacı: “hiçten daha fazla almak çok kolay.”

“Kimse sizin fikrinizi sormadı,” dedi Alice.

“Şimdi kim kişisel yorum yapıyor?” diye sordu Şapkacı zafer kazanmış gibi.

Alice buna ne diyeceğini pek bilemedi: bu yüzden kendine biraz çay ve tereyağlı ekmek aldı, sonra Fındık Faresi’ne dönüp sorusunu tekrarladı. “Neden bir kuyunun dibinde yaşıyorlarmış?”

Fındık Faresi yine bir iki dakika düşündü, sonra “O bir pekmez kuyusuymuş,” dedi.

“Öyle bir şey yok!” diye çok öfkeli bir şekilde başlıyordu Alice ama Şapkacı’yla Mart Tavşanı “Şşş! Şşş!” dediler ve Fındık Faresi somurtarak, “Kibar olamıyorsan, hikâyeyi kendin bitirsen iyi olur,” dedi.

“Hayır, lütfen devam et!” dedi Alice çok alçakgönüllü bir şekilde; “bir daha sözünü kesmem. Belki öyle bir kuyu vardır.”

“Belki varmış, hıh!” dedi Fındık Faresi öfkeyle. Yine de devam etmeye razı oldu. “Ve böylece bu üç küçük kız kardeş⁠—çekmeyi öğreniyorlarmış, biliyorsun⁠—”

“Ne çekiyorlarmış?” dedi Alice, verdiği sözü tamamen unutarak.

“Pekmez,” dedi Fındık Faresi, bu sefer hiç düşünmeden.

“Temiz bir fincan istiyorum,” diye araya girdi Şapkacı: “hepimiz bir sandalye kayalım.”

Konuşurken bir sandalye kaydı ve Fındık Faresi de onu izledi: Mart Tavşanı Fındık Faresi’nin yerine geçti ve Alice de epey isteksizce Mart Tavşanı’nın yerine oturdu. Bu değişiklikten bir kazanç sağlayan tek kişi Şapkacı’ydı: Alice ise eskisinden çok daha kötü durumdaydı, çünkü Mart Tavşanı az önce süt ibriğini tabağına devirmişti.

Alice, Fındık Faresi’ni yeniden gücendirmek istemiyordu, bu yüzden çok temkinli bir şekilde başladı: “Ama anlamıyorum. Pekmezi nereden çekiyorlarmış?”

“Su kuyusundan su çekebilirsin,” dedi Şapkacı; “o zaman pekmez kuyusundan da pekmez çekebilirsin diye düşünüyorum⁠—değil mi, aptal?”

“Ama onlar kuyunun içindeymiş,” dedi Alice, Fındık Faresi’ne, bu son sözü duymazdan gelerek.

“Elbette içindeymişler,” dedi Fındık Faresi; “⁠—hem de iyice içinde.”

Bu cevap zavallı Alice’in kafasını öyle karıştırdı ki Fındık Faresi’nin bir süre sözünü kesmeden devam etmesine izin verdi.

“Çekmeyi öğreniyorlarmış,” diye devam etti Fındık Faresi, esneyip gözlerini ovuşturarak, çünkü uykusu iyice geliyordu; “ve her türlü şeyin resmini çekiyorlarmış⁠—M ile başlayan her şeyin⁠—”

“Neden M ile?” dedi Alice.

“Neden olmasın?” dedi Mart Tavşanı.

Alice sustu.

Fındık Faresi bu sırada gözlerini kapamış, uyuklamaya başlamıştı; ama Şapkacı onu çimdikleyince küçük bir çığlıkla yeniden uyandı ve devam etti: “⁠—M ile başlayan, mesela mandallar, mehtap, muhakeme ve mertebe⁠—bilirsin, insanlar ‘mümkün mertebe’ der⁠—sen hiç bir mertebenin resmini gördün mü?”

“Gerçekten, şimdi siz sorunca,” dedi Alice, kafası iyice karışmış halde, “sanmıyorum⁠—”

“O zaman konuşmamalısın,” dedi Şapkacı.

Bu kabalık Alice’in dayanabileceğinden fazlaydı: büyük bir tiksintiyle kalktı ve yürüyüp gitti; Fındık Faresi hemen uykuya daldı ve öbür ikisi onun gidişine en ufak bir dikkat göstermedi, oysa Alice yarı yarıya arkasından seslenirler diye umarak bir iki kez arkasına baktı: onları son gördüğünde Fındık Faresi’ni çaydanlığın içine sokmaya çalışıyorlardı.

“Ne olursa olsun oraya bir daha asla gitmem!” dedi Alice, ormanda yolunu bulmaya çalışırken. “Hayatımda katıldığım en aptalca çay partisi!”

Tam bunu söylerken ağaçlardan birinin içine açılan bir kapısı olduğunu fark etti. “Bu çok tuhaf!” diye düşündü. “Ama bugün her şey tuhaf. Sanırım hemen içeri girsem iyi olur.” Ve içeri girdi.

Bir kez daha kendini o uzun salonda, küçük cam masanın yanında buldu. “Bu sefer daha iyi becereceğim,” dedi kendi kendine ve işe küçük altın anahtarı alıp bahçeye açılan kapının kilidini açmakla başladı. Sonra boyu otuz santim kadar olana kadar mantarı kemirmeye koyuldu (bir parçasını cebinde saklamıştı): sonra küçük geçitten yürüdü: ve sonra⁠—sonunda kendini o güzel bahçede, rengârenk çiçek tarhlarının ve serin fıskiyelerin arasında buldu.$kitap$, 671) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'tr', 7, $kitap$VIII: Kraliçe’nin Kroket Sahası$kitap$, $kitap$Bahçenin girişine yakın büyük bir gül ağacı duruyordu: üzerinde açan güller beyazdı ama yanında üç bahçıvan vardı ve onları harıl harıl kırmızıya boyuyorlardı. Alice bunu çok tuhaf buldu ve onları izlemek için yaklaştı; tam yanlarına vardığında içlerinden birinin şöyle dediğini duydu: “Dikkat et, Beşli! Üstüme öyle boya sıçratma!”

“Elimde değildi,” dedi Beşli somurtkan bir sesle; “Yedili dirseğimi dürttü.”

Bunun üzerine Yedili başını kaldırıp, “Aferin, Beşli! Suçu hep başkalarına at!” dedi.

“Sen hiç konuşma!” dedi Beşli. “Daha dün Kraliçe’nin kafanın kesilmeyi hak ettiğini söylediğini duydum!”

“Ne için?” dedi ilk konuşan.

“Bu seni ilgilendirmez, İkili!” dedi Yedili.

“İlgilendirir, hem de nasıl!” dedi Beşli, “ve ona söyleyeceğim⁠—aşçıya soğan yerine lale soğanı götürdüğü için.”

Yedili fırçasını yere fırlattı ve tam “Bu kadar haksızlığın da⁠—” diye başlamıştı ki gözü tesadüfen onları izleyerek duran Alice’e ilişti ve birden sustu: diğerleri de dönüp baktılar ve hepsi yerlere kadar eğildi.

“Söyler misiniz,” dedi Alice, biraz çekinerek, “o gülleri neden boyuyorsunuz?”

Beşli ile Yedili bir şey söylemediler, İkili’ye baktılar. İkili alçak bir sesle başladı: “Şey, işin aslı şu, küçük hanım, bu buradaki kırmızı bir gül ağacı olmalıydı, biz de yanlışlıkla beyaz bir tane diktik; Kraliçe bunu öğrenecek olursa hepimizin kafası kesilir, biliyorsunuz. Yani gördüğünüz gibi küçük hanım, o gelmeden önce elimizden geleni yapıyoruz ki⁠—” Tam o sırada endişeyle bahçenin öbür ucuna bakan Beşli “Kraliçe! Kraliçe!” diye bağırdı ve üç bahçıvan hemen yüzüstü yere kapandı. Bir sürü ayak sesi duyuldu ve Alice Kraliçe’yi görmek için heyecanla etrafına baktı.

Önce ellerinde sinek desenli sopalar taşıyan on asker geldi; bunların hepsi üç bahçıvan gibi dikdörtgen ve yassıydı, elleri ve ayakları köşelerindeydi: sonra on saray erkânı geldi; bunlar baştan aşağı karolarla süslüydü ve askerler gibi ikişer ikişer yürüyorlardı. Onlardan sonra kraliyet çocukları geldi; on taneydiler ve bu küçük tatlılar el ele, çift çift, neşeyle zıplayarak geliyorlardı: hepsi kupalarla süslüydü. Sonra davetliler geldi, çoğu Kral ve Kraliçe’ydi, aralarında Alice Beyaz Tavşan’ı tanıdı: telaşlı, sinirli bir şekilde konuşuyor, söylenen her şeye gülümsüyordu ve Alice’i fark etmeden geçti. Sonra kıpkırmızı kadife bir yastık üzerinde Kral’ın tacını taşıyan Kupa Valesi geldi; ve bu görkemli alayın en sonunda Kupa Kralı ile Kupa Kraliçesi geldi.

Alice üç bahçıvan gibi yüzüstü yere yatması gerekip gerekmediğinden pek emin değildi ama alaylarda böyle bir kural olduğunu hiç duyduğunu hatırlamıyordu; “hem,” diye düşündü, “herkes yüzüstü yatmak zorunda kalsaydı ve alayı göremeseydi, alayın ne anlamı olurdu?” Bu yüzden olduğu yerde kıpırdamadan durup bekledi.

Alay Alice’in karşısına geldiğinde hepsi durup ona baktı ve Kraliçe sert bir sesle “Bu kim?” dedi. Bunu Kupa Valesi’ne söylemişti, o da cevap olarak sadece eğilip gülümsedi.

“Ahmak!” dedi Kraliçe, sabırsızca başını sallayarak; ve Alice’e dönüp devam etti: “Adın ne, çocuk?”

“Adım Alice, Majesteleri,” dedi Alice çok kibar bir şekilde; ama kendi kendine şunu ekledi: “Ne de olsa bir deste iskambil kâğıdından başka bir şey değiller. Onlardan korkmama gerek yok!”

“Peki bunlar kim?” dedi Kraliçe, gül ağacının etrafında yatan üç bahçıvanı göstererek; çünkü yüzüstü yattıkları ve sırtlarındaki desen destenin geri kalanıyla aynı olduğu için, onların bahçıvan mı, asker mi, saray erkânı mı yoksa kendi çocuklarından üçü mü olduğunu ayırt edemiyordu.

“Nereden bileyim?” dedi Alice, kendi cesaretine şaşırarak. “Benim işim değil.”

Kraliçe öfkeden kıpkırmızı oldu ve bir an ona vahşi bir hayvan gibi baktıktan sonra çığlık attı: “Kesin kafasını! Kesin⁠—”

“Saçmalık!” dedi Alice çok yüksek ve kararlı bir sesle ve Kraliçe sustu.

Kral elini Kraliçe’nin koluna koydu ve çekinerek, “Bir düşün, canım: daha çocuk o!” dedi.

Kraliçe öfkeyle ondan döndü ve Vale’ye “Çevir şunları!” dedi.

Vale bunu tek ayağıyla, çok dikkatli bir şekilde yaptı.

“Kalkın!” dedi Kraliçe tiz, yüksek bir sesle ve üç bahçıvan hemen ayağa fırlayıp Kral’a, Kraliçe’ye, kraliyet çocuklarına ve herkese eğilip selam vermeye başladı.

“Kesin şunu!” diye çığlık attı Kraliçe. “Başımı döndürüyorsunuz.” Ve sonra gül ağacına dönerek devam etti: “Burada ne yapıyordunuz?”

“Majesteleri izin verirlerse,” dedi İkili, konuşurken bir dizinin üstüne çökerek, çok alçakgönüllü bir sesle, “biz çalışıyorduk ki⁠—”

“Anladım!” dedi bu arada gülleri incelemekte olan Kraliçe. “Kesin kafalarını!” ve alay yoluna devam etti; askerlerden üçü talihsiz bahçıvanları idam etmek için geride kaldı, bahçıvanlar da korunmak için Alice’e koştular.

“Kafanız kesilmeyecek!” dedi Alice ve onları yakınlarda duran büyük bir saksının içine koydu. Üç asker onları arayarak bir iki dakika etrafta dolaştı, sonra sessizce öbürlerinin peşinden gitti.

“Kafaları kesildi mi?” diye bağırdı Kraliçe.

“Kafaları gitti, Majesteleri!” diye bağırdı askerler cevap olarak.

“Güzel!” diye bağırdı Kraliçe. “Kroket oynamayı biliyor musun?”

Askerler sustular ve Alice’e baktılar, çünkü soru açıkça ona sorulmuştu.

“Evet!” diye bağırdı Alice.

“O zaman gel!” diye kükredi Kraliçe ve Alice bundan sonra ne olacağını çok merak ederek alaya katıldı.

“Çok⁠—çok güzel bir gün!” dedi yanında çekingen bir ses. Alice, endişeyle yüzüne bakan Beyaz Tavşan’ın yanında yürüyordu.

“Çok,” dedi Alice: “⁠—Düşes nerede?”

“Şşş! Şşş!” dedi Tavşan alçak, telaşlı bir sesle. Konuşurken endişeyle omzunun üstünden baktı, sonra parmak uçlarına yükselip ağzını Alice’in kulağına yaklaştırdı ve fısıldadı: “İdama mahkûm edildi.”

“Ne için?” dedi Alice.

“‘Ne yazık!’ mı dedin?” diye sordu Tavşan.

“Hayır, demedim,” dedi Alice: “hiç de yazık olduğunu düşünmüyorum. ‘Ne için?’ dedim.”

“Kraliçe’nin kulaklarına tokat attı⁠—” diye başladı Tavşan. Alice küçük bir kahkaha çığlığı attı. “Ah, sus!” diye fısıldadı Tavşan korku dolu bir sesle. “Kraliçe duyacak! Bak, Düşes biraz geç geldi ve Kraliçe dedi ki⁠—”

“Yerlerinize geçin!” diye gök gürültüsü gibi bir sesle bağırdı Kraliçe ve herkes birbirine çarparak dört bir yana koşuşturmaya başladı; ama bir iki dakika içinde yerleştiler ve oyun başladı. Alice hayatında böyle tuhaf bir kroket sahası görmediğini düşündü; her yeri tümsek ve hendekti; toplar canlı kirpiler, sopalar canlı flamingolardı ve askerler kemerleri oluşturmak için iki büklüm olup elleri ve ayakları üzerinde durmak zorundaydı.

Alice’in başta karşılaştığı asıl zorluk flamingosunu idare etmekti: gövdesini bacakları aşağı sarkacak şekilde koltuğunun altına epey rahat bir şekilde sıkıştırmayı başardı ama genellikle tam boynunu güzelce düzeltip başıyla kirpiye vurmak üzereyken flamingo kıvrılıp öyle şaşkın bir ifadeyle yüzüne bakıyordu ki Alice kahkahayı basmadan edemiyordu: başını aşağı indirip yeniden başlamak üzereyken de kirpinin açılıp sürünerek uzaklaşmakta olduğunu görmek çok sinir bozucuydu: bütün bunlara ek olarak, kirpiyi göndermek istediği her yerde genellikle yolda bir tümsek ya da hendek oluyordu; iki büklüm askerler de durmadan kalkıp sahanın başka yerlerine yürüyüp gittiklerinden Alice çok geçmeden bunun gerçekten çok zor bir oyun olduğu sonucuna vardı.

Oyuncuların hepsi sıra beklemeden aynı anda oynuyor, bu arada durmadan kavga ediyor, kirpiler için dövüşüyorlardı; çok kısa sürede Kraliçe öfkeden kudurmuş halde ayaklarını yere vura vura dolaşıyor ve aşağı yukarı dakikada bir “Kesin onun kafasını!” diye bağırıyordu.

Alice çok huzursuz olmaya başladı: kuşkusuz henüz Kraliçe’yle hiçbir anlaşmazlığı olmamıştı ama bunun her an olabileceğini biliyordu; “ve o zaman,” diye düşündü, “bana ne olur? Burada insanların kafasını kesmeye bayılıyorlar; asıl şaşılacak şey, hâlâ hayatta kalan birilerinin olması!”

Kaçmanın bir yolunu arıyor ve görünmeden uzaklaşıp uzaklaşamayacağını düşünüyordu ki havada tuhaf bir görüntü fark etti: önce kafası çok karıştı ama bir iki dakika izledikten sonra bunun bir sırıtış olduğunu anladı ve kendi kendine “Bu Cheshire Kedisi: şimdi konuşacak birim olacak,” dedi.

“Nasıl gidiyor?” dedi Kedi, konuşabilecek kadar ağzı belirir belirmez.

Alice gözler görünene kadar bekledi, sonra başını salladı. “Onunla konuşmanın faydası yok,” diye düşündü, “kulakları, ya da en azından biri gelene kadar.” Bir dakika sonra başının tamamı göründü; bunun üzerine Alice flamingosunu yere bıraktı ve onu dinleyecek birinin olmasından çok memnun, oyunu anlatmaya başladı. Kedi artık yeterince göründüğünü düşünmüş olmalıydı ki geri kalanı ortaya çıkmadı.

“Hiç de adil oynadıklarını düşünmüyorum,” diye başladı Alice epey şikâyetçi bir sesle, “hem öyle korkunç kavga ediyorlar ki insan kendi sesini duyamıyor⁠—hem belli başlı hiçbir kuralları yok gibi; en azından varsa da kimse uymuyor⁠—hem her şeyin canlı olmasının insanın kafasını ne kadar karıştırdığını tahmin bile edemezsin; mesela bir sonraki geçmem gereken kemer sahanın öbür ucunda yürüyüp duruyor⁠—hem az önce Kraliçe’nin kirpisine vuracaktım, ama benimkinin geldiğini görünce kaçtı!”

“Kraliçe’yi nasıl buluyorsun?” dedi Kedi alçak bir sesle.

“Hiç beğenmiyorum,” dedi Alice: “öyle son derece⁠—” Tam o sırada Kraliçe’nin hemen arkasında durup dinlediğini fark etti: bu yüzden devam etti: “⁠—kazanmaya yakın ki oyunu bitirmeye bile değmez.”

Kraliçe gülümsedi ve geçip gitti.

“Kiminle konuşuyorsun?” dedi Kral, Alice’in yanına gelip büyük bir merakla Kedi’nin kafasına bakarak.

“Bir arkadaşım⁠—bir Cheshire Kedisi,” dedi Alice: “izin verin de tanıştırayım.”

“Görünüşünü hiç beğenmedim,” dedi Kral: “yine de isterse elimi öpebilir.”

“Öpmesem daha iyi,” dedi Kedi.

“Küstahlık etme,” dedi Kral, “hem bana öyle bakma!” Konuşurken Alice’in arkasına geçti.

“Kedi de krala bakabilir,” dedi Alice. “Bunu bir kitapta okumuştum ama nerede olduğunu hatırlamıyorum.”

“Neyse, kaldırılması gerek,” dedi Kral çok kararlı bir şekilde ve o sırada yanlarından geçmekte olan Kraliçe’ye seslendi: “Canım! Şu kediyi kaldırttırsan!”

Kraliçe’nin büyük küçük bütün zorlukları çözmek için tek bir yolu vardı. “Kesin kafasını!” dedi, dönüp bakmadan bile.

“Celladı ben getiririm,” dedi Kral hevesle ve aceleyle gitti.

Alice, uzaktan Kraliçe’nin öfkeyle çığlık attığını duyunca geri dönüp oyunun nasıl gittiğine bakmasının iyi olacağını düşündü. Kraliçe’nin sıralarını kaçırdıkları için oyunculardan üçünü idama mahkûm ettiğini zaten duymuştu ve durum hiç hoşuna gitmiyordu, çünkü oyun öyle karmakarışıktı ki sıranın kendisinde olup olmadığını hiç bilemiyordu. Bu yüzden kirpisini aramaya gitti.

Kirpisi başka bir kirpiyle kavga ediyordu; bu Alice’e birini öbürüyle vurmak için mükemmel bir fırsat gibi göründü: tek zorluk, flamingosunun bahçenin öbür tarafına gitmiş olmasıydı; Alice onun orada çaresizce bir ağaca uçmaya çalıştığını görebiliyordu.

Flamingoyu yakalayıp geri getirdiğinde kavga bitmiş ve iki kirpi de gözden kaybolmuştu: “ama pek önemi yok,” diye düşündü Alice, “sahanın bu tarafındaki bütün kemerler gitmiş zaten.” Bu yüzden flamingoyu yeniden kaçmasın diye koltuğunun altına sıkıştırdı ve arkadaşıyla biraz daha sohbet etmek için geri döndü.

Cheshire Kedisi’nin yanına döndüğünde etrafında epey büyük bir kalabalığın toplandığını görünce şaşırdı: cellat, Kral ve Kraliçe arasında bir tartışma vardı, üçü de aynı anda konuşuyordu; geri kalan herkes ise tamamen susmuştu ve çok tedirgin görünüyordu.

Alice göründüğü anda üçü de meseleyi çözmesi için ona başvurdu ve tartışmalarını ona tekrarladılar; ama üçü aynı anda konuştuğundan tam olarak ne dediklerini anlamak gerçekten çok zordu.

Cellat’ın iddiası şuydu: kesilecek bir gövde olmadıkça bir kafayı kesemezsiniz; daha önce hiç böyle bir şey yapmak zorunda kalmamıştı ve bu yaştan sonra da başlayacak değildi.

Kral’ın iddiası şuydu: kafası olan her şeyin kafası kesilebilir ve saçmalamamak gerekir.

Kraliçe’nin iddiası şuydu: göz açıp kapayıncaya kadar bu konuda bir şey yapılmazsa herkesi, istisnasız herkesi idam ettirecekti. (Bütün topluluğu bu kadar ciddi ve endişeli gösteren de bu son sözdü.)

Alice’in aklına “Kedi Düşes’in: bunu ona sorsanız iyi olur,” demekten başka bir şey gelmedi.

“Hapiste,” dedi Kraliçe cellada: “getir onu buraya.” Ve cellat ok gibi fırlayıp gitti.

Cellat gider gitmez Kedi’nin kafası silinmeye başladı ve cellat Düşes’le geri döndüğünde tamamen kaybolmuştu; bu yüzden Kral’la cellat onu aramak için deli gibi oraya buraya koşturdular, topluluğun geri kalanı ise oyuna geri döndü.$kitap$, 688) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'tr', 8, $kitap$IX: Sahte Kaplumbağa’nın Hikâyesi$kitap$, $kitap$“Seni yeniden gördüğüme ne kadar sevindiğimi bilemezsin, sevgili dostum!” dedi Düşes, koluna sevgiyle Alice’in koluna girerken; ve birlikte yürüyüp gittiler.

Alice onu böyle hoş bir ruh hâlinde bulduğuna çok sevindi ve mutfakta karşılaştıklarında onu öyle vahşileştirenin belki de sadece biber olduğunu düşündü.

“Ben Düşes olduğumda,” dedi kendi kendine (ama pek umutlu bir sesle değil), “mutfağımda hiç biber bulundurmayacağım. Çorba onsuz da gayet iyi olur⁠—Belki de insanları hep biber sinirli yapıyordur,” diye devam etti, yeni bir tür kural bulmuş olmaktan çok memnun, “sirke de ekşi suratlı⁠—papatya çayı da acı sözlü⁠—ve⁠—ve arpa şekeri gibi şeyler de çocukları tatlı huylu yapıyordur. Keşke insanlar bunu bilseler: o zaman tatlı konusunda bu kadar cimri olmazlardı, biliyorsunuz⁠—”

Bu arada Düşes’i tamamen unutmuştu ve onun sesini kulağının dibinde duyunca biraz irkildi. “Bir şey düşünüyorsun, canım, bu da konuşmayı unutturuyor sana. Bunun ahlak dersinin ne olduğunu şimdi söyleyemem ama birazdan hatırlayacağım.”

“Belki hiç ahlak dersi yoktur,” diye söylemeye cesaret etti Alice.

“Tüh, tüh, çocuk!” dedi Düşes. “Her şeyin bir ahlak dersi vardır, yeter ki bulmayı bil.” Ve konuşurken kendini Alice’in yanına daha da sıkıştırdı.

Alice ona bu kadar yakın durmaktan pek hoşlanmadı: birincisi, Düşes çok çirkindi; ikincisi, boyu çenesini Alice’in omzuna dayamaya tam uygundu ve çenesi rahatsız edecek kadar sivriydi. Ama kaba olmak istemedi, bu yüzden elinden geldiğince katlandı.

“Oyun şimdi biraz daha iyi gidiyor,” dedi, sohbeti biraz sürdürmek için.

“Öyle,” dedi Düşes: “ve bunun ahlak dersi şudur⁠—‘Ah, aşktır, aşktır dünyayı döndüren!’ ”

“Biri,” diye fısıldadı Alice, “dünyayı herkesin kendi işine bakmasının döndürdüğünü söylemişti!”

“Ah, neyse! Aşağı yukarı aynı anlama gelir,” dedi Düşes, sivri küçük çenesini Alice’in omzuna gömerek ekledi: “ve bunun ahlak dersi şudur⁠—‘Sen anlamı kolla, sesler kendi başının çaresine bakar.’ ”

“Her şeyde ahlak dersi bulmaya ne kadar meraklı!” diye düşündü Alice kendi kendine.

“Herhalde neden kolumu beline dolamadığımı merak ediyorsundur,” dedi Düşes bir duraklamadan sonra: “sebebi, flamingonun huyundan emin olmamam. Bir deneyeyim mi?”

“Isırabilir,” diye cevap verdi Alice temkinle, bu denemenin yapılmasını hiç de istemeyerek.

“Çok doğru,” dedi Düşes: “flamingolar da hardal da ısırır. Ve bunun ahlak dersi şudur⁠—‘Tencere yuvarlanmış, kapağını bulmuş.’ ”

“Ama hardal kuş değil ki,” dedi Alice.

“Her zamanki gibi haklısın,” dedi Düşes: “meseleleri ne kadar açık ortaya koyuyorsun!”

“Bence bir maden,” dedi Alice.

“Elbette öyle,” dedi Alice’in söylediği her şeye katılmaya hazır görünen Düşes; “buraya yakın büyük bir hardal madeni var. Ve bunun ahlak dersi şudur⁠—‘Benimki çoğaldıkça seninki azalır.’ ”

“Ah, biliyorum!” diye bağırdı bu son sözü dinlememiş olan Alice, “bir sebze. Sebzeye benzemiyor ama sebze.”

“Sana tamamen katılıyorum,” dedi Düşes; “ve bunun ahlak dersi şudur⁠—‘Göründüğün gibi ol’⁠—ya da daha basit söylememi istersen⁠—‘Başkalarına, olduğunun ya da olmuş olabileceğinin, olmuş olduğundan başka bir şey olmadığının, onlara başka bir şey olarak görünmüş olacağından başka bir şey olarak görünebileceğinden başka bir şey olmadığını asla düşünme.’ ”

“Sanırım bunu yazılı olarak görsem daha iyi anlardım,” dedi Alice çok kibar bir şekilde: “ama siz söylerken pek takip edemiyorum.”

“İstesem söyleyebileceklerimin yanında bu hiçbir şey,” diye cevap verdi Düşes memnun bir sesle.

“Lütfen bundan daha uzun söylemek için zahmet etmeyin,” dedi Alice.

“Ah, zahmetten bahsetme!” dedi Düşes. “Şimdiye kadar söylediğim her şeyi sana hediye ediyorum.”

“Ucuz bir hediye!” diye düşündü Alice. “İyi ki doğum günü hediyelerini böyle vermiyorlar!” Ama bunu yüksek sesle söylemeye cesaret edemedi.

“Yine mi düşünüyorsun?” diye sordu Düşes, sivri küçük çenesini bir kez daha batırarak.

“Düşünmeye hakkım var,” dedi Alice sertçe, çünkü biraz endişelenmeye başlamıştı.

“Aşağı yukarı,” dedi Düşes, “domuzların uçmaya hakkı kadar; ve bunun ah⁠—”

Ama burada, Alice’in büyük şaşkınlığıyla, Düşes’in sesi en sevdiği “ahlak” kelimesinin tam ortasında bile söndü ve Alice’in koluna girmiş olan kolu titremeye başladı. Alice başını kaldırdı ve işte Kraliçe karşılarında duruyordu, kollarını kavuşturmuş, fırtına gibi kaşlarını çatmıştı.

“Güzel bir gün, Majesteleri!” diye başladı Düşes alçak, zayıf bir sesle.

“Şimdi seni adil bir şekilde uyarıyorum,” diye bağırdı Kraliçe, konuşurken ayağını yere vurarak; “ya sen ya da kafan gidecek, hem de yarım göz açıp kapayıncaya kadar! Seçimini yap!”

Düşes seçimini yaptı ve bir anda gitti.

“Oyuna devam edelim,” dedi Kraliçe, Alice’e; Alice tek kelime edemeyecek kadar korkmuştu, yavaş yavaş onun peşinden kroket sahasına döndü.

Diğer davetliler Kraliçe’nin yokluğunu fırsat bilip gölgede dinleniyorlardı: ama onu görür görmez aceleyle oyuna döndüler; Kraliçe de sadece bir anlık gecikmenin onlara canlarına mal olacağını söylemekle yetindi.

Oynadıkları bütün süre boyunca Kraliçe diğer oyuncularla kavga etmeyi ve “Kesin onun kafasını!” diye bağırmayı hiç bırakmadı. Mahkûm ettikleri askerler tarafından gözaltına alınıyordu; askerler de elbette bunu yapmak için kemer olmayı bırakmak zorundaydılar, öyle ki yarım saat kadar sonra hiç kemer kalmamıştı ve Kral, Kraliçe ve Alice dışındaki bütün oyuncular gözaltındaydı ve idama mahkûmdu.

Sonra Kraliçe nefes nefese kalarak durdu ve Alice’e, “Sahte Kaplumbağa’yı gördün mü?” dedi.

“Hayır,” dedi Alice. “Sahte Kaplumbağa’nın ne olduğunu bile bilmiyorum.”

“Sahte Kaplumbağa Çorbası’nın yapıldığı şey,” dedi Kraliçe.

“Hiç görmedim, adını da duymadım,” dedi Alice.

“O zaman gel,” dedi Kraliçe, “sana hikâyesini anlatsın.”

Birlikte yürürlerken Alice, Kral’ın alçak bir sesle genel olarak topluluğa “Hepiniz affedildiniz,” dediğini duydu. “Hah, bu iyi bir şey!” dedi kendi kendine, çünkü Kraliçe’nin emrettiği idamların sayısı onu epey üzmüştü.

Çok geçmeden güneşte mışıl mışıl uyuyan bir Griffon’a rastladılar. (Griffon’un ne olduğunu bilmiyorsanız, resme bakın.) “Kalk, tembel şey!” dedi Kraliçe, “ve bu genç hanımı Sahte Kaplumbağa’yı görmeye ve hikâyesini dinlemeye götür. Benim gidip emrettiğim bazı idamlarla ilgilenmem gerek”; ve Alice’i Griffon’la yalnız bırakarak yürüyüp gitti. Alice yaratığın görünüşünü pek beğenmedi ama genel olarak onunla kalmanın, o vahşi Kraliçe’nin peşinden gitmek kadar güvenli olacağını düşündü: bu yüzden bekledi.

Griffon doğruldu ve gözlerini ovuşturdu: sonra gözden kaybolana kadar Kraliçe’yi izledi: sonra kıkırdadı. “Ne komik!” dedi Griffon, yarı kendi kendine, yarı Alice’e.

“Komik olan ne?” dedi Alice.

“Ne olacak, o,” dedi Griffon. “Hepsi onun hayali: kimseyi idam ettikleri yok ki, biliyon. Hadi gel!”

“Burada herkes ‘hadi gel!’ diyor,” diye düşündü Alice, yavaş yavaş onun peşinden giderken: “hayatımda hiç bu kadar emir almamıştım, hiç!”

Çok uzağa gitmeden uzakta, küçük bir kaya çıkıntısında üzgün ve yalnız oturan Sahte Kaplumbağa’yı gördüler; yaklaştıkça Alice onun kalbi kırılacakmış gibi iç çektiğini duyabiliyordu. Ona derinden acıdı. “Derdi ne?” diye sordu Griffon’a ve Griffon neredeyse daha önceki sözlerin aynısıyla cevap verdi: “Hepsi onun hayali: hiç de derdi yok ki, biliyon. Hadi gel!”

Böylece Sahte Kaplumbağa’nın yanına gittiler; o da gözyaşlarıyla dolu iri gözleriyle onlara baktı ama hiçbir şey söylemedi.

“Bu genç hanım buradaki,” dedi Griffon, “senin hikâyeni bilmek istiyor, istiyor yani.”

“Ona anlatacağım,” dedi Sahte Kaplumbağa derin, boğuk bir sesle: “ikiniz de oturun ve ben bitirene kadar tek kelime etmeyin.”

Böylece oturdular ve birkaç dakika kimse konuşmadı. Alice kendi kendine düşündü: “Başlamazsa nasıl bitirecek, anlamıyorum.” Ama sabırla bekledi.

“Bir zamanlar,” dedi Sahte Kaplumbağa sonunda, derin bir iç çekişle, “gerçek bir Kaplumbağaydım.”

Bu sözleri, Griffon’un ara sıra çıkardığı “Hıcckrrh!” nidası ve Sahte Kaplumbağa’nın durmadan süren ağır hıçkırıklarından başka hiçbir şeyin bozmadığı çok uzun bir sessizlik izledi. Alice neredeyse kalkıp “İlginç hikâyeniz için teşekkürler, efendim,” diyecekti ama devamı olması gerektiğini düşünmeden edemedi, bu yüzden kımıldamadan oturdu ve hiçbir şey söylemedi.

“Küçükken,” diye devam etti Sahte Kaplumbağa sonunda, daha sakin bir şekilde ama hâlâ ara sıra biraz hıçkırarak, “denizdeki okula giderdik. Öğretmenimiz yaşlı bir Kaplumbağaydı⁠—ona Tosbağa derdik⁠—”

“Tosbağa değilse ona neden Tosbağa diyordunuz?” diye sordu Alice.

“Ona Tosbağa derdik çünkü bize dersi tosbağa gibi ağır ağır öğretirdi,” dedi Sahte Kaplumbağa öfkeyle: “gerçekten çok kalın kafalısın!”

“Böyle basit bir soru sorduğun için utanmalısın,” diye ekledi Griffon; sonra ikisi de sessizce oturup, yerin dibine girmeye hazır olan zavallı Alice’e baktılar. Sonunda Griffon, Sahte Kaplumbağa’ya “Devam et, ihtiyar! Bütün günü buna harcama!” dedi ve o da şu sözlerle devam etti:

“Evet, denizdeki okula giderdik, inanmasan da⁠—”

“İnanmadığımı hiç söylemedim!” diye sözünü kesti Alice.

“Söyledin,” dedi Sahte Kaplumbağa.

“Kes sesini!” diye ekledi Griffon, Alice yeniden konuşamadan. Sahte Kaplumbağa devam etti.

“En iyi eğitimi aldık⁠—aslında her gün okula giderdik⁠—”

“Ben de gündüzlü okula gittim,” dedi Alice; “bu kadar övünmene gerek yok.”

“Ek derslerle mi?” diye sordu Sahte Kaplumbağa biraz endişeyle.

“Evet,” dedi Alice, “Fransızca ve müzik öğrendik.”

“Ya çamaşır yıkama?” dedi Sahte Kaplumbağa.

“Elbette hayır!” dedi Alice öfkeyle.

“Ah! O zaman seninki gerçekten iyi bir okul değilmiş,” dedi Sahte Kaplumbağa büyük bir rahatlamayla. “Bizimkinde faturanın sonunda şöyle yazardı: ‘Fransızca, müzik ve çamaşır yıkama⁠—ekstra.’ ”

“Denizin dibinde yaşarken buna pek ihtiyacın olmamıştır,” dedi Alice.

“Onu öğrenmeye param yetmedi,” dedi Sahte Kaplumbağa iç çekerek. “Sadece normal dersleri aldım.”

“Neydi onlar?” diye sordu Alice.

“Önce elbette Kokuma ve Kazma,” diye cevap verdi Sahte Kaplumbağa; “sonra da Aritmetiğin çeşitli dalları⁠—Topallama, Çıkışma, Çarpıklaştırma ve Böbürlenme.”

“‘Çarpıklaştırma’yı hiç duymadım,” diye söylemeye cesaret etti Alice. “Nedir o?”

Griffon şaşkınlıkla iki pençesini birden kaldırdı. “Ne! Çarpıklaştırmayı hiç duymamış!” diye bağırdı. “Düzeltmenin ne olduğunu biliyorsundur herhalde?”

“Evet,” dedi Alice tereddütle: “şey demek⁠—bir⁠—şeyi⁠—daha⁠—düzgün yapmak.”

“Pekâlâ, o zaman,” diye devam etti Griffon, “çarpıklaştırmanın ne olduğunu bilmiyorsan, sen bir ahmaksın.”

Alice bu konuda daha fazla soru sormaya cesaret edemedi, bu yüzden Sahte Kaplumbağa’ya döndü ve “Başka ne öğrenmeniz gerekiyordu?” dedi.

“Şey, Tarif vardı,” diye cevap verdi Sahte Kaplumbağa, dersleri yüzgeçleriyle sayarak, “⁠—Tarif, eski ve yeni, Denizcoğrafya ile birlikte: sonra Gerinme⁠—Gerinme öğretmeni yaşlı bir mığrı balığıydı, haftada bir gelirdi: bize Gerinme, Esneme ve Yağlı Bayılma öğretirdi.”

“O neye benziyordu?” dedi Alice.

“Şey, sana kendim gösteremem,” dedi Sahte Kaplumbağa: “çok kaskatıyım. Griffon da hiç öğrenmedi.”

“Vaktim olmadı,” dedi Griffon: “ama Klasik Diller öğretmenine gittim. Yaşlı bir yengeçti o, öyleydi.”

“Ben ona hiç gitmedim,” dedi Sahte Kaplumbağa iç çekerek: “Gülünce ve Ağlanca öğretirdi, öyle derlerdi.”

“Öğretirdi, öğretirdi,” dedi Griffon, bu sefer o iç çekerek; ve iki yaratık da yüzlerini pençelerine gömdü.

“Peki günde kaç saat ders yapıyordunuz?” dedi Alice, konuyu değiştirmek için acele ederek.

“İlk gün on saat,” dedi Sahte Kaplumbağa: “ertesi gün dokuz, öyle devam eder.”

“Ne tuhaf bir program!” diye haykırdı Alice.

“İşte bu yüzden onlara ‘azders’ denir,” dedi Griffon: “çünkü günden güne azalırlar.”

Bu, Alice için tamamen yeni bir fikirdi ve bir sonraki sözünü söylemeden önce bunu biraz düşündü. “O zaman on birinci gün tatil olmalıydı?”

“Elbette öyleydi,” dedi Sahte Kaplumbağa.

“Peki on ikinci gün ne yapıyordunuz?” diye hevesle devam etti Alice.

“Dersler hakkında bu kadar yeter,” diye araya girdi Griffon çok kararlı bir sesle: “şimdi ona oyunlar hakkında bir şey anlat.”$kitap$, 656) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'tr', 9, $kitap$X: Istakoz Kadrili$kitap$, $kitap$Sahte Kaplumbağa derin derin iç çekti ve yüzgeçlerinden birinin tersini gözlerinin üzerinden geçirdi. Alice’e baktı ve konuşmaya çalıştı ama bir iki dakika hıçkırıklar sesini boğdu. “Boğazına kemik takılmış gibi,” dedi Griffon: ve onu sarsıp sırtını yumruklamaya koyuldu. Sonunda Sahte Kaplumbağa sesine kavuştu ve yanaklarından yaşlar süzülerek yeniden devam etti:⁠—

“Deniz altında pek fazla yaşamamış olabilirsin⁠—” (“Yaşamadım,” dedi Alice)⁠—“ve belki de hiçbir ıstakozla tanıştırılmamışsındır⁠—” (Alice “Bir keresinde tadına bak⁠—” demeye başladı ama aceleyle kendini toparladı ve “Hayır, hiç,” dedi) “⁠—bu yüzden bir Istakoz Kadrili’nin ne kadar nefis bir şey olduğu hakkında hiçbir fikrin olamaz!”

“Gerçekten de yok,” dedi Alice. “Nasıl bir dans bu?”

“Şöyle,” dedi Griffon, “önce deniz kıyısı boyunca bir sıra oluşturursunuz⁠—”

“İki sıra!” diye bağırdı Sahte Kaplumbağa. “Foklar, kaplumbağalar, somonlar ve benzerleri; sonra bütün denizanalarını yoldan temizledikten sonra⁠—”

“Bu genellikle biraz zaman alır,” diye sözünü kesti Griffon.

“⁠—iki kez ileri çıkarsınız⁠—”

“Her birinizin eşi bir ıstakoz olarak!” diye bağırdı Griffon.

“Elbette,” dedi Sahte Kaplumbağa: “iki kez ileri çıkar, eşinle karşılıklı dans edersin⁠—”

“⁠—ıstakozları değiştirir, aynı sırayla geri çekilirsin,” diye devam etti Griffon.

“Sonra, biliyorsun,” diye devam etti Sahte Kaplumbağa, “şeyleri fırlatırsın⁠—”

“Istakozları!” diye bağırdı Griffon, havaya sıçrayarak.

“⁠—denize olabildiğince uzağa⁠—”

“Peşlerinden yüzersin!” diye çığlık attı Griffon.

“Denizde bir takla atarsın!” diye bağırdı Sahte Kaplumbağa, çılgınca hoplayıp zıplayarak.

“Istakozları yine değiştirirsin!” diye avazı çıktığı kadar haykırdı Griffon.

“Yeniden karaya dönersin, ilk figür bu kadar,” dedi Sahte Kaplumbağa, birden sesini alçaltarak; ve bu arada deli gibi oraya buraya zıplayan iki yaratık yeniden çok üzgün ve sessiz bir şekilde oturup Alice’e baktılar.

“Çok güzel bir dans olmalı,” dedi Alice çekinerek.

“Biraz görmek ister misin?” dedi Sahte Kaplumbağa.

“Hem de çok,” dedi Alice.

“Hadi, ilk figürü deneyelim!” dedi Sahte Kaplumbağa, Griffon’a. “Istakozlar olmadan da yapabiliriz, biliyorsun. Hangimiz şarkı söyleyecek?”

“Ah, sen söyle,” dedi Griffon. “Ben sözleri unuttum.”

Böylece ciddiyetle Alice’in etrafında dönüp durarak dans etmeye başladılar, arada bir fazla yakından geçtiklerinde ayak parmaklarına basıyor ve tempoyu tutmak için ön pençelerini sallıyorlardı; bu sırada Sahte Kaplumbağa çok yavaş ve hüzünlü bir şekilde şunu söyledi:⁠—

“ ‘Biraz daha hızlı yürür müsün?’ dedi bir mezgit bir salyangoza.
‘Hemen arkamızda bir yunus var, kuyruğuma basıyor da.

Bak, ıstakozlar ve kaplumbağalar nasıl da hevesle ilerliyor!
Çakılların üstünde bekliyorlar⁠—gelip dansa katılır mısın?

Katılır mısın, katılmaz mısın, katılır mısın, dansa katılır mısın?
Katılır mısın, katılmaz mısın, katılmaz mısın, dansa katılmaz mısın?

Ne kadar nefis olacağını gerçekten hayal bile edemezsin,
Bizi alıp ıstakozlarla birlikte denize fırlattıklarında!’
Ama salyangoz ‘Çok uzak, çok uzak!’ deyip yan gözle baktı⁠—
Mezgite nazikçe teşekkür ettiğini ama dansa katılmayacağını söyledi.

Katılmazdı, katılamazdı, katılmazdı, katılamazdı, dansa katılmazdı.
Katılmazdı, katılamazdı, katılmazdı, katılamazdı, dansa katılamazdı.

‘Ne kadar uzağa gittiğimizin ne önemi var?’ dedi pullu dostu.
‘Öbür tarafta başka bir kıyı var, biliyorsun.
İngiltere’den uzaklaştıkça Fransa’ya yaklaşırsın⁠—
O zaman sararıp solma, sevgili salyangoz, gel de dansa katıl.

Katılır mısın, katılmaz mısın, katılır mısın, dansa katılır mısın?
Katılır mısın, katılmaz mısın, katılmaz mısın, dansa katılmaz mısın?’ ”

“Teşekkür ederim, izlemesi çok ilginç bir dans,” dedi Alice, sonunda bittiği için çok sevinerek: “hem mezgit hakkındaki o tuhaf şarkıyı çok sevdim!”

“Ah, mezgitlere gelince,” dedi Sahte Kaplumbağa, “onlar⁠—onları görmüşsündür elbette?”

“Evet,” dedi Alice, “akşam yemeğ⁠—de sık sık gördüm⁠—” aceleyle kendini toparladı.

“Akşamyemeğ’in nerede olduğunu bilmiyorum,” dedi Sahte Kaplumbağa, “ama onları bu kadar sık gördüysen neye benzediklerini elbette biliyorsundur.”

“Sanırım biliyorum,” diye cevap verdi Alice düşünceli düşünceli. “Kuyrukları ağızlarında⁠—ve her yanları ekmek kırıntısıyla kaplı.”

“Kırıntılar konusunda yanılıyorsun,” dedi Sahte Kaplumbağa: “kırıntılar denizde yıkanıp giderdi. Ama kuyrukları ağızlarında; bunun sebebi de⁠—” burada Sahte Kaplumbağa esnedi ve gözlerini kapadı.⁠—“Ona sebebini falan anlat,” dedi Griffon’a.

“Sebebi şu,” dedi Griffon, “ıstakozlarla dansa gitmekte ısrar ettiler. Bu yüzden denize fırlatıldılar. Bu yüzden çok uzun bir yoldan düşmek zorunda kaldılar. Bu yüzden kuyrukları ağızlarına sıkıca takıldı. Bu yüzden onları bir daha çıkaramadılar. Hepsi bu.”

“Teşekkür ederim,” dedi Alice, “çok ilginç. Mezgitler hakkında daha önce hiç bu kadar çok şey bilmiyordum.”

“İstersen sana bundan fazlasını da anlatabilirim,” dedi Griffon. “Neden mezgit dendiğini biliyor musun?”

“Hiç düşünmedim,” dedi Alice. “Neden?”

“Çizmeleri ve ayakkabıları o yapar,” diye cevap verdi Griffon çok ciddi bir şekilde.

Alice’in kafası tamamen karıştı. “Çizmeleri ve ayakkabıları o mu yapar!” diye tekrarladı şaşkın bir sesle.

“E, senin ayakkabıların neyle yapılır?” dedi Griffon. “Yani onları bu kadar parlak yapan ne?”

Alice ayakkabılarına baktı ve cevap vermeden önce biraz düşündü. “Ayakkabı boyasıyla yapılıyor, sanırım.”

“Deniz altında çizmeler ve ayakkabılar,” diye devam etti Griffon derin bir sesle, “mezgitle parlatılır. İşte şimdi öğrendin.”

“Peki neyden yapılırlar?” diye sordu Alice büyük bir merakla.

“Dilleri dilbalığından, tabanları da kalkanbalığının tabanından, elbette,” diye cevap verdi Griffon epey sabırsızca: “bunu herhangi bir karides bile söylerdi sana.”

“Ben mezgit olsaydım,” dedi düşünceleri hâlâ şarkıda olan Alice, “yunusa ‘Lütfen geri dur: seni yanımızda istemiyoruz!’ derdim.”

“Onu yanlarında götürmek zorundaydılar,” dedi Sahte Kaplumbağa: “hiçbir akıllı balık bir yunus olmadan hiçbir yere gitmez.”

“Gerçekten mi?” dedi Alice büyük bir şaşkınlıkla.

“Elbette,” dedi Sahte Kaplumbağa: “baksana, bir balık bana gelip bir yolculuğa çıkacağını söyleseydi, ‘Hangi yunusla?’ derdim.”

“‘Hangi yönle’ demek istemiyor musun?” dedi Alice.

“Ne söylüyorsam onu demek istiyorum,” diye cevap verdi Sahte Kaplumbağa gücenmiş bir sesle. Griffon da ekledi: “Hadi, biraz da senin maceralarını dinleyelim.”

“Size maceralarımı anlatabilirim⁠—bu sabahtan başlayarak,” dedi Alice biraz çekinerek: “ama düne dönmenin bir faydası yok, çünkü o zaman başka bir insandım.”

“Bütün bunları açıkla,” dedi Sahte Kaplumbağa.

“Hayır, hayır! Önce maceralar,” dedi Griffon sabırsız bir sesle: “açıklamalar öyle korkunç uzun sürer ki.”

Böylece Alice onlara Beyaz Tavşan’ı ilk gördüğü andan itibaren maceralarını anlatmaya başladı. Başta biraz tedirgindi, çünkü iki yaratık her iki yanından ona öyle yaklaştılar ve gözlerini, ağızlarını öyle kocaman açtılar ki; ama anlattıkça cesareti arttı. Dinleyicileri, Tırtıl’a “Yaşlandın, William Baba”yı okuduğu ve kelimelerin hep farklı çıktığı kısma gelene kadar tamamen sessiz kaldılar; o zaman Sahte Kaplumbağa derin bir nefes aldı ve “Bu çok tuhaf,” dedi.

“Her şey olabileceği kadar tuhaf,” dedi Griffon.

“Hepsi farklı çıkmış!” diye düşünceli düşünceli tekrarladı Sahte Kaplumbağa. “Şimdi onun bir şey okumaya çalışmasını dinlemek isterdim. Başlamasını söyle.” Griffon’a, sanki onun Alice üzerinde bir tür yetkisi varmış gibi baktı.

“Kalk ve ‘Tembelin sesi bu’yu oku,” dedi Griffon.

“Bu yaratıklar insana nasıl da emir veriyor ve ders okutuyorlar!” diye düşündü Alice; “hemen okula gitsem daha iyi.” Yine de kalktı ve okumaya başladı ama kafası Istakoz Kadrili’yle öyle doluydu ki ne söylediğini pek bilmiyordu ve kelimeler gerçekten çok tuhaf çıktı:⁠—

“Istakozun sesi bu; ilan ettiğini duydum:
‘Beni fazla kızarttınız, saçımı şekerlemeliyim.’
Ördek nasıl göz kapaklarıyla, o da burnuyla
Kemerini, düğmelerini düzeltir, ayak uçlarını dışa çevirir.”

Kumlar kurudu mu, tarla kuşu gibi neşelidir,
Köpekbalığından küçümseyen bir sesle söz eder,
Ama sular yükselip köpekbalıkları etrafta dolaşınca,
Sesi ürkek ve titrek bir hal alır.

“Bu, benim çocukken okuduğumdan farklı,” dedi Griffon.

“Eh, ben bunu daha önce hiç duymadım,” dedi Sahte Kaplumbağa; “ama olağanüstü bir saçmalık gibi geliyor.”

Alice hiçbir şey söylemedi; yüzünü ellerinin arasına alıp oturmuş, acaba bir daha hiçbir şey doğal bir şekilde olacak mı diye düşünüyordu.

“Bunun açıklanmasını isterdim,” dedi Sahte Kaplumbağa.

“Açıklayamaz,” dedi Griffon aceleyle. “Sonraki kıtaya geç.”

“Ama ayak uçları ne olacak?” diye ısrar etti Sahte Kaplumbağa. “Onları burnuyla nasıl dışa çevirebilir ki?”

“Dansta ilk pozisyon bu,” dedi Alice; ama bütün bu şeyden kafası fena halde karışmıştı ve konuyu değiştirmeyi çok istiyordu.

“Sonraki kıtaya geç,” diye sabırsızca tekrarladı Griffon: “‘Bahçesinin önünden geçtim’ diye başlıyor.”

Alice, her şeyin yanlış çıkacağından emin olsa da itaatsizlik etmeye cesaret edemedi ve titrek bir sesle devam etti:⁠—

“Bahçesinin önünden geçtim ve tek gözümle gördüm,
Baykuşla Panter’in bir turtayı nasıl paylaştığını⁠—
Panter aldı turtanın kabuğunu, sosunu ve etini,
Baykuş’a da bu ikramdan payına tabak düştü.
Turta bitince Baykuş’a bir lütuf olarak,
Kaşığı cebine koymasına nazikçe izin verildi:
Panter ise bıçakla çatalı bir hırıltıyla aldı
Ve ziyafeti bitirdi⁠—”

“Okurken açıklamıyorsan bütün bu şeyleri okumanın ne faydası var?” diye sözünü kesti Sahte Kaplumbağa. “Bu, şimdiye kadar duyduğum en kafa karıştırıcı şey!”

“Evet, bence bıraksan iyi olur,” dedi Griffon: Alice de bunu yapmaktan son derece memnun oldu.

“Istakoz Kadrili’nin başka bir figürünü deneyelim mi?” diye devam etti Griffon. “Yoksa Sahte Kaplumbağa’nın sana bir şarkı söylemesini mi istersin?”

“Ah, lütfen bir şarkı, eğer Sahte Kaplumbağa bu kadar nazik olursa,” diye cevap verdi Alice öyle hevesle ki Griffon epey gücenmiş bir sesle şöyle dedi: “Hım! Zevkler ve renkler tartışılmaz! Ona ‘Kaplumbağa Çorbası’nı söyler misin, ihtiyar?”

Sahte Kaplumbağa derin derin iç çekti ve bazen hıçkırıklarla boğulan bir sesle şunu söylemeye başladı:⁠—

“Güzel Çorba, öyle koyu ve yeşil,
Sıcak bir kâsede bekliyor, bak!
Böyle bir lezzete kim eğilmez ki?
Akşamın çorbası, güzel Çorba!
Akşamın çorbası, güzel Çorba!
Gü-üzel Çor-orba!
Gü-üzel Çor-orba!
Ak⁠—şamın ço-o-orbası,
Güzel, güzel Çorba!

“Güzel Çorba! Kim balık ister,
Av eti ya da başka bir yemek?
Kim her şeyini vermez ki iki
Kuruşluk güzel Çorba için?
Sadece iki kuruşluk güzel Çorba için?
Gü-üzel Çor-orba!
Gü-üzel Çor-orba!
Ak⁠—şamın ço-o-orbası,
Güzel, gü-zel çorba!”

“Nakaratı bir daha!” diye bağırdı Griffon ve Sahte Kaplumbağa tam tekrarlamaya başlamıştı ki uzaktan “Duruşma başlıyor!” diye bir ses duyuldu.

“Hadi gel!” diye bağırdı Griffon ve Alice’i elinden tutarak şarkının sonunu beklemeden aceleyle koştu.

“Ne duruşması?” diye sordu Alice koşarken soluk soluğa; ama Griffon sadece “Hadi gel!” diye cevap verdi ve daha da hızlı koştu; bu arada onları izleyen meltemin taşıdığı o hüzünlü sözler gittikçe daha zayıf duyuluyordu:⁠—

“Ak-şamın ço-o-orbası,
Güzel, güzel Çorba!”$kitap$, 600) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'tr', 10, $kitap$XI: Turtaları Kim Çaldı?$kitap$, $kitap$Oraya vardıklarında Kupa Kralı ile Kupa Kraliçesi tahtlarında oturuyorlardı; etraflarında büyük bir kalabalık toplanmıştı⁠—her türden küçük kuşlar ve hayvanlar, bir de bütün iskambil destesi: Vale zincirlere vurulmuş halde karşılarında duruyordu, onu korumak için iki yanında birer asker vardı; Kral’ın yanında da bir elinde boru, öbüründe tomar hâlinde bir parşömen tutan Beyaz Tavşan duruyordu. Mahkemenin tam ortasında bir masa vardı, masanın üstünde de büyük bir tabak turta: öyle güzel görünüyorlardı ki onlara bakmak bile Alice’i epey acıktırdı⁠—“Keşke duruşmayı bitirip ikramları dağıtsalar!” diye düşündü. Ama bunun hiç ihtimali yok gibi görünüyordu, bu yüzden vakit geçirmek için etrafındaki her şeye bakmaya başladı.

Alice daha önce hiç mahkemeye gitmemişti ama kitaplarda mahkemeler hakkında okumuştu ve oradaki hemen her şeyin adını bildiğini görünce epey memnun oldu. “Şu yargıç,” dedi kendi kendine, “kocaman peruğundan belli.”

Bu arada yargıç Kral’dı; tacını peruğun üstüne taktığı için (bunu nasıl yaptığını görmek isterseniz kitabın başındaki resme bakın) hiç de rahat görünmüyordu ve kesinlikle ona yakışmamıştı.

“Şu da jüri yeri,” diye düşündü Alice, “şu on iki yaratık da,” (“yaratık” demek zorundaydı, çünkü bazıları hayvan, bazıları kuştu) “herhalde jüri üyeleri.” Bu son kelimeyi kendi kendine iki üç kez tekrarladı, onunla epey gurur duyuyordu: çünkü kendi yaşındaki çok az küçük kızın bunun anlamını bildiğini düşünüyordu ve bunda haklıydı da. Yine de “jürici” deseydi de olurdu.

On iki jüri üyesinin hepsi taş tahtalara harıl harıl bir şeyler yazıyordu. “Ne yapıyorlar?” diye fısıldadı Alice, Griffon’a. “Duruşma başlamadan yazacak bir şeyleri olamaz ki.”

“Adlarını yazıyorlar,” diye fısıldayarak cevap verdi Griffon, “duruşmanın sonuna kadar unuturlar diye korkuyorlar.”

“Aptal şeyler!” diye yüksek, öfkeli bir sesle başladı Alice ama aceleyle durdu, çünkü Beyaz Tavşan “Mahkemede sessizlik!” diye bağırdı ve Kral gözlüğünü takıp kimin konuştuğunu anlamak için endişeyle etrafına bakındı.

Alice, sanki omuzlarının üstünden bakıyormuş gibi, bütün jüri üyelerinin taş tahtalarına “aptal şeyler!” yazdıklarını görebiliyordu; hatta içlerinden birinin “aptal” kelimesini nasıl yazacağını bilmediğini ve yanındakine sormak zorunda kaldığını bile seçebiliyordu. “Duruşma bitmeden tahtaları ne güzel bir karmakarışıklık olacak!” diye düşündü Alice.

Jüri üyelerinden birinin gıcırdayan bir kalemi vardı. Alice buna elbette dayanamadı, mahkemenin etrafından dolaşıp onun arkasına geçti ve çok geçmeden kalemi elinden almak için bir fırsat buldu. Bunu öyle çabuk yaptı ki zavallı küçük jüri üyesi (Kertenkele Bill’di) kalemine ne olduğunu hiç anlayamadı; her yerde aradıktan sonra günün geri kalanında tek parmağıyla yazmak zorunda kaldı; bu da pek işe yaramıyordu, çünkü tahtada hiç iz bırakmıyordu.

“Münadi, suçlamayı oku!” dedi Kral.

Bunun üzerine Beyaz Tavşan boruyu üç kez öttürdü, sonra parşömen tomarını açtı ve şunu okudu:⁠—

“Kupa Kraliçesi bir gün turtalar yaptı,
Hem de bir yaz günü:
Kupa Valesi o turtaları çaldı,
Ve alıp götürdü hepsini!”

“Kararınızı düşünün,” dedi Kral jüriye.

“Daha değil, daha değil!” diye aceleyle sözünü kesti Tavşan. “Ondan önce daha bir sürü şey var!”

“İlk tanığı çağırın,” dedi Kral; Beyaz Tavşan boruyu üç kez öttürdü ve “İlk tanık!” diye seslendi.

İlk tanık Şapkacı’ydı. Bir elinde bir çay fincanı, öbüründe bir dilim tereyağlı ekmekle içeri girdi. “Affedersiniz Majesteleri,” diye başladı, “bunları içeri getirdiğim için: ama beni çağırdıklarında çayımı tam bitirmemiştim.”

“Bitirmeliydin,” dedi Kral. “Ne zaman başladın?”

Şapkacı, onun peşinden Fındık Faresi’yle kol kola mahkemeye gelmiş olan Mart Tavşanı’na baktı. “On dört Mart’tı, sanırım,” dedi.

“On beş,” dedi Mart Tavşanı.

“On altı,” diye ekledi Fındık Faresi.

“Bunu yazın,” dedi Kral jüriye ve jüri hevesle üç tarihi de tahtalarına yazdı, sonra onları topladı ve sonucu şilin ve peniye çevirdi.

“Şapkanı çıkar,” dedi Kral, Şapkacı’ya.

“Benim değil,” dedi Şapkacı.

“Çalıntı!” diye haykırdı Kral, jüriye dönerek; jüri de hemen bu gerçeği not etti.

“Satmak için tutuyorum,” diye ekledi Şapkacı açıklama olarak; “hiç kendime ait şapkam yok. Ben bir şapkacıyım.”

Burada Kraliçe gözlüğünü taktı ve Şapkacı’ya dik dik bakmaya başladı; Şapkacı da sarardı ve kıpır kıpır oldu.

“İfadeni ver,” dedi Kral; “ve sinirlenme, yoksa seni hemen orada idam ettiririm.”

Bu, tanığa hiç cesaret vermiş gibi görünmüyordu: durmadan bir ayağından öbürüne yaslanıyor, huzursuzca Kraliçe’ye bakıyordu ve şaşkınlığından tereyağlı ekmek yerine çay fincanından kocaman bir parça ısırdı.

Tam o sırada Alice çok tuhaf bir his duydu; ne olduğunu anlayana kadar bu onu epey şaşırttı: yeniden büyümeye başlıyordu ve önce kalkıp mahkemeden çıkmayı düşündü; ama sonra yer olduğu sürece olduğu yerde kalmaya karar verdi.

“Keşke beni bu kadar sıkıştırmasan,” dedi yanında oturan Fındık Faresi. “Nefes bile alamıyorum.”

“Elimde değil,” dedi Alice çok uysalca: “büyüyorum.”

“Burada büyümeye hakkın yok,” dedi Fındık Faresi.

“Saçmalama,” dedi Alice daha cesurca: “biliyorsun, sen de büyüyorsun.”

“Evet ama ben makul bir hızla büyüyorum,” dedi Fındık Faresi: “o gülünç şekilde değil.” Ve çok somurtkan bir şekilde kalkıp mahkemenin öbür tarafına geçti.

Bütün bu süre boyunca Kraliçe, Şapkacı’ya dik dik bakmayı hiç bırakmamıştı ve tam Fındık Faresi mahkemenin öbür tarafına geçerken mahkeme görevlilerinden birine “Bana son konserdeki şarkıcıların listesini getir!” dedi; bunun üzerine zavallı Şapkacı öyle titredi ki iki ayakkabısı da ayağından fırladı.

“İfadeni ver,” diye öfkeyle tekrarladı Kral, “yoksa sinirli olsan da olmasan da seni idam ettiririm.”

“Ben zavallı bir adamım, Majesteleri,” diye başladı Şapkacı titrek bir sesle, “⁠—ve çayıma daha başlamamıştım⁠—bir hafta kadar olmuştu ya da⁠—hem tereyağlı ekmek öyle inceldi ki⁠—hem de çayın çıtırdaması⁠—”

“Neyin çıtırdaması?” dedi Kral.

“Çayla başladı,” diye cevap verdi Şapkacı.

“Çıtırdama elbette Ç ile başlar!” dedi Kral sertçe. “Beni aptal mı sanıyorsun? Devam et!”

“Ben zavallı bir adamım,” diye devam etti Şapkacı, “ve ondan sonra çoğu şey çıtırdadı⁠—sadece Mart Tavşanı dedi ki⁠—”

“Demedim!” diye büyük bir aceleyle sözünü kesti Mart Tavşanı.

“Dedin!” dedi Şapkacı.

“İnkâr ediyorum!” dedi Mart Tavşanı.

“İnkâr ediyor,” dedi Kral: “o kısmı çıkarın.”

“Eh, her neyse, Fındık Faresi dedi ki⁠—” diye devam etti Şapkacı, onun da inkâr edip etmeyeceğini görmek için endişeyle etrafına bakarak: ama Fındık Faresi mışıl mışıl uyuduğundan hiçbir şeyi inkâr etmedi.

“Ondan sonra,” diye devam etti Şapkacı, “biraz daha tereyağlı ekmek kestim⁠—”

“Ama Fındık Faresi ne dedi?” diye sordu jüri üyelerinden biri.

“Onu hatırlayamıyorum,” dedi Şapkacı.

“Hatırlamalısın,” dedi Kral, “yoksa seni idam ettiririm.”

Zavallı Şapkacı çay fincanını ve tereyağlı ekmeğini düşürdü ve bir dizinin üstüne çöktü. “Ben zavallı bir adamım, Majesteleri,” diye başladı.

“Sen çok zavallı bir konuşmacısın,” dedi Kral.

Burada kobaylardan biri alkış tuttu ve mahkeme görevlileri tarafından hemen bastırıldı. (Bu epey zor bir kelime olduğundan bunun nasıl yapıldığını size açıklayayım. Ağzı iplerle bağlanan büyük, kanvas bir torbaları vardı: kobayı baş aşağı bu torbanın içine soktular ve sonra üstüne oturdular.)

“Bunun yapıldığını gördüğüme sevindim,” diye düşündü Alice. “Gazetelerde, duruşmaların sonunda, ‘Alkışlama girişimleri oldu, mahkeme görevlileri tarafından derhal bastırıldı’ diye o kadar çok okudum ki ve şimdiye kadar ne anlama geldiğini hiç anlamamıştım.”

“Bu konuda bildiğin bu kadarsa, kürsüden inebilirsin,” diye devam etti Kral.

“Daha aşağı inemem,” dedi Şapkacı: “zaten yerdeyim.”

“O zaman oturabilirsin,” diye cevap verdi Kral.

Burada öbür kobay alkış tuttu ve bastırıldı.

“Hah, kobaylar bitti!” diye düşündü Alice. “Şimdi daha iyi ilerleriz.”

“Çayımı bitirmeyi tercih ederim,” dedi Şapkacı, şarkıcıların listesini okuyan Kraliçe’ye endişeli bir bakış atarak.

“Gidebilirsin,” dedi Kral ve Şapkacı ayakkabılarını giymeyi bile beklemeden aceleyle mahkemeden çıktı.

“⁠—ve dışarıda kafasını kesiverin,” diye ekledi Kraliçe görevlilerden birine: ama görevli kapıya varamadan Şapkacı gözden kaybolmuştu.

“Sonraki tanığı çağırın!” dedi Kral.

Sonraki tanık Düşes’in aşçısıydı. Elinde biberliği taşıyordu ve Alice daha o mahkemeye girmeden, kapının yanındaki insanların hep birden hapşırmaya başlamasından onun kim olduğunu tahmin etti.

“İfadeni ver,” dedi Kral.

“Vermem,” dedi aşçı.

Kral endişeyle Beyaz Tavşan’a baktı, o da alçak bir sesle “Majesteleri bu tanığı çapraz sorguya çekmeli,” dedi.

“Eh, gerekiyorsa gerekiyor,” dedi Kral hüzünlü bir tavırla ve kollarını kavuşturup gözleri neredeyse görünmez olana kadar aşçıya kaşlarını çattıktan sonra derin bir sesle “Turtalar neyden yapılır?” dedi.

“Çoğunlukla biberden,” dedi aşçı.

“Pekmezden,” dedi arkasından uykulu bir ses.

“Yakalayın şu Fındık Faresi’ni,” diye çığlık attı Kraliçe. “Kesin şu Fındık Faresi’nin kafasını! Atın şu Fındık Faresi’ni mahkemeden! Bastırın onu! Çimdikleyin onu! Kesin bıyıklarını!”

Birkaç dakika boyunca bütün mahkeme Fındık Faresi’ni dışarı atmakla uğraşırken karmakarışık oldu ve herkes yeniden yerine yerleştiğinde aşçı ortadan kaybolmuştu.

“Boş ver!” dedi Kral büyük bir rahatlamayla. “Sonraki tanığı çağırın.” Ve alçak sesle Kraliçe’ye ekledi: “Gerçekten, canım, sonraki tanığı sen çapraz sorguya çekmelisin. Alnımı fena halde ağrıtıyor!”

Alice, sonraki tanığın nasıl biri olacağını çok merak ederek listeyi karıştıran Beyaz Tavşan’ı izledi, “⁠—çünkü henüz pek fazla delilleri yok,” dedi kendi kendine. Beyaz Tavşan cırlak küçük sesinin bütün gücüyle “Alice!” adını okuduğunda ne kadar şaşırdığını bir düşünün!$kitap$, 534) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
  insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (b, 'tr', 11, $kitap$XII: Alice’in Tanıklığı$kitap$, $kitap$“Burada!” diye bağırdı Alice; o anın telaşında son birkaç dakikada ne kadar büyüdüğünü tamamen unutmuştu ve öyle bir aceleyle ayağa fırladı ki eteğinin ucuyla jüri yerini devirdi, bütün jüri üyelerini aşağıdaki kalabalığın kafalarının üstüne yuvarladı; orada çoluk çocuk gibi yayılıp kaldılar; bu da ona bir hafta önce kazara devirdiği kırmızı balıklı fanusu çok hatırlattı.

“Ah, özür dilerim!” diye haykırdı büyük bir telaşla ve onları elinden geldiğince çabuk toplamaya başladı, çünkü kırmızı balıklar kazası kafasında dönüp duruyordu ve onların hemen toplanıp jüri yerine geri konmazlarsa öleceklerine dair belli belirsiz bir fikri vardı.

“Duruşma devam edemez,” dedi Kral çok ciddi bir sesle, “bütün jüri üyeleri kendi yerlerine dönene kadar⁠—hepsi,” diye tekrarladı büyük bir vurguyla, bunu söylerken Alice’e sert sert bakarak.

Alice jüri yerine baktı ve aceleyle Kertenkele’yi baş aşağı koyduğunu gördü; zavallı küçük hiç kıpırdayamadığı için hüzünlü bir şekilde kuyruğunu sallıyordu. Alice onu hemen çıkarıp düzgünce yerleştirdi; “pek bir önemi olduğundan değil,” dedi kendi kendine; “bence duruşmada baş aşağı da baş yukarı da aynı derecede işe yarar.”

Jüri devrilmenin şokunu biraz atlatır atlatmaz ve taş tahtalarıyla kalemleri bulunup kendilerine geri verilir verilmez, kazanın tarihçesini yazmak için çok çalışkan bir şekilde işe koyuldular; sadece Kertenkele hariç, o, ağzı açık oturup mahkemenin tavanına bakmaktan başka bir şey yapamayacak kadar sarsılmış görünüyordu.

“Bu iş hakkında ne biliyorsun?” dedi Kral, Alice’e.

“Hiçbir şey,” dedi Alice.

“Hiçbir şey mi?” diye ısrar etti Kral.

“Hiçbir şey,” dedi Alice.

“Bu çok önemli,” dedi Kral jüriye dönerek. Tam bunu tahtalarına yazmaya başlıyorlardı ki Beyaz Tavşan araya girdi: “Majesteleri elbette önemsiz demek istiyor,” dedi çok saygılı bir sesle ama konuşurken kaşlarını çatıp Kral’a yüz ifadeleriyle işaretler yapıyordu.

“Önemsiz, elbette, onu demek istedim,” dedi Kral aceleyle ve alçak sesle kendi kendine devam etti: “önemli⁠—önemsiz⁠—önemsiz⁠—önemli⁠—” sanki hangi kelimenin kulağa daha iyi geldiğini deniyormuş gibi.

Jürinin bazıları “önemli”, bazıları “önemsiz” yazdı. Alice bunu görebiliyordu, çünkü tahtalarının üstünden bakabilecek kadar yakındı; “ama hiç önemi yok,” diye düşündü kendi kendine.

Tam o sırada bir süredir defterine harıl harıl bir şeyler yazan Kral “Sessizlik!” diye gıdakladı ve defterinden okudu: “Kural Kırk İki. Bir kilometreden uzun boylu herkes mahkemeyi terk etsin.”

Herkes Alice’e baktı.

“Ben bir kilometre boyunda değilim,” dedi Alice.

“Öylesin,” dedi Kral.

“Neredeyse üç kilometre,” diye ekledi Kraliçe.

“Eh, ne olursa olsun gitmeyeceğim,” dedi Alice: “hem bu gerçek bir kural değil: daha demin uydurdunuz.”

“Bu, kitaptaki en eski kural,” dedi Kral.

“O zaman Bir Numara olması gerekirdi,” dedi Alice.

Kral sarardı ve aceleyle defterini kapattı. “Kararınızı düşünün,” dedi jüriye alçak, titrek bir sesle.

“Daha gelecek deliller var, Majesteleri,” dedi Beyaz Tavşan, büyük bir aceleyle yerinden fırlayarak; “bu kâğıt az önce bulundu.”

“İçinde ne var?” dedi Kraliçe.

“Henüz açmadım,” dedi Beyaz Tavşan, “ama sanığın birine⁠—birine yazdığı bir mektup gibi görünüyor.”

“Öyle olmalı,” dedi Kral, “meğer ki hiç kimseye yazılmış olsun, ki bu pek alışılmış bir şey değildir, biliyorsun.”

“Kime gönderilmiş?” dedi jüri üyelerinden biri.

“Hiç kimseye gönderilmemiş,” dedi Beyaz Tavşan; “aslında dışında hiçbir şey yazmıyor.” Konuşurken kâğıdı açtı ve ekledi: “Sonuçta mektup değil: bir manzume.”

“Sanığın el yazısıyla mı?” diye sordu jüri üyelerinden bir başkası.

“Hayır, değil,” dedi Beyaz Tavşan, “işin en tuhaf yanı da bu.” (Jürinin hepsi şaşkın görünüyordu.)

“Başka birinin el yazısını taklit etmiş olmalı,” dedi Kral. (Jürinin hepsinin yüzü yeniden aydınlandı.)

“Majesteleri izin verirlerse,” dedi Vale, “onu ben yazmadım ve benim yazdığımı kanıtlayamazlar: sonunda imza yok.”

“İmzalamadıysan,” dedi Kral, “bu, durumu daha da kötüleştirir. Mutlaka bir kötülük düşünüyordun, yoksa dürüst bir adam gibi adını imzalardın.”

Bunun üzerine genel bir alkış koptu: bu, Kral’ın o gün söylediği ilk gerçekten akıllıca şeydi.

“Bu onun suçlu olduğunu kanıtlar,” dedi Kraliçe.

“Hiçbir şey kanıtlamaz!” dedi Alice. “Baksanıza, ne hakkında olduklarını bile bilmiyorsunuz!”

“Oku onları,” dedi Kral.

Beyaz Tavşan gözlüğünü taktı. “Nereden başlayayım, Majesteleri?” diye sordu.

“Baştan başla,” dedi Kral ciddiyetle, “ve sona gelene kadar devam et: sonra dur.”

Beyaz Tavşan’ın okuduğu manzume şuydu:⁠—

“Dediler ki onun yanına gitmişsin,
Ve benden ona bahsetmişsin:
O da benim için iyi şeyler söylemiş,
Ama yüzemediğimi eklemiş.

O da haber yollamış gitmediğimi
(Bunun doğru olduğunu biliriz):
Eğer kadın işi daha da ileri götürürse,
Senin hâlin ne olur, kim bilir?

Ben ona bir verdim, onlar ona iki,
Sen bize üç ya da daha fazla verdin;
Hepsi ondan sana geri döndü,
Gerçi önceden benimdiler, bilirsin.

Eğer ben ya da kadın bir gün
Bu işe karışacak olursak,
O, onları serbest bırakman için sana güvenir,
Tıpkı bizim olduğumuz gibi, tamamen.

Benim kanaatim şuydu ki sen
(O krize girmeden evvel)
Bir engeldin, girmiştin araya:
Onunla bizim ve onun arasına.

Ona onları en çok onun sevdiğini söyleme,
Çünkü bu sonsuza dek kalmalı
Herkesten gizli bir sır olarak,
Seninle benim aramda saklı.”

“Bu, şimdiye kadar duyduğumuz en önemli delil,” dedi Kral, ellerini ovuşturarak; “o halde şimdi jüri⁠—”

“İçlerinden biri bunu açıklayabilirse,” dedi Alice (son birkaç dakikada öyle büyümüştü ki Kral’ın sözünü kesmekten hiç korkmuyordu), “ona altı peni veririm. Bunda zerre kadar anlam olduğuna inanmıyorum.”

Jürinin hepsi tahtalarına “Bunda zerre kadar anlam olduğuna inanmıyor” diye yazdı ama hiçbiri kâğıdı açıklamaya kalkışmadı.

“Bunda hiç anlam yoksa,” dedi Kral, “bu bizi dünya kadar zahmetten kurtarır, biliyorsun, çünkü bir anlam bulmaya çalışmamıza gerek kalmaz. Yine de bilmiyorum,” diye devam etti, manzumeyi dizinin üstüne serip tek gözüyle bakarak; “sonuçta bunlarda bir anlam görür gibiyim. ‘—Ama yüzemediğimi eklemiş⁠—’ sen yüzemezsin, değil mi?” diye ekledi Vale’ye dönerek.

Vale üzgün üzgün başını salladı. “Yüzebilecek gibi mi görünüyorum?” dedi. (Kesinlikle öyle görünmüyordu, çünkü tamamen kartondan yapılmıştı.)

“Şimdilik her şey yolunda,” dedi Kral ve manzumeyi kendi kendine mırıldanmaya devam etti: “ ‘Bunun doğru olduğunu biliriz⁠—’ bu jüri, elbette⁠—‘Ben ona bir verdim, onlar ona iki⁠—’ baksana, turtalarla yaptığı bu olmalı, biliyorsun⁠—”

“Ama devamında ‘Hepsi ondan sana geri döndü’ diyor,” dedi Alice.

“İşte, oradalar!” dedi Kral zafer kazanmış gibi, masadaki turtaları göstererek. “Bundan daha açık bir şey olamaz. Sonra yine⁠—‘O krize girmeden evvel⁠—’ sen hiç krize girmedin, değil mi canım?” dedi Kraliçe’ye.

“Asla!” dedi Kraliçe öfkeyle, konuşurken Kertenkele’ye bir hokka fırlatarak. (Talihsiz küçük Bill, iz bırakmadığını görünce tek parmağıyla tahtasına yazmayı bırakmıştı; ama şimdi yüzünden aşağı süzülen mürekkebi, bittiği zamana kadar kullanarak aceleyle yeniden başladı.)

“O zaman bu sözler senin kafana girmiyor,” dedi Kral, gülümseyerek mahkemenin etrafına bakarak. Ölüm sessizliği oldu.

“Bu bir kelime oyunu!” diye ekledi Kral gücenmiş bir sesle ve herkes güldü. “Jüri kararını düşünsün,” dedi Kral, o gün aşağı yukarı yirminci kez.

“Hayır, hayır!” dedi Kraliçe. “Önce ceza⁠—karar sonra.”

“Saçma sapan!” dedi Alice yüksek sesle. “Önce cezanın verilmesi de ne demek!”

“Kes sesini!” dedi Kraliçe, mosmor olarak.

“Kesmeyeceğim!” dedi Alice.

“Kesin onun kafasını!” diye avazı çıktığı kadar bağırdı Kraliçe. Kimse kıpırdamadı.

“Sizi kim takar ki?” dedi Alice (bu sırada tam boyuna ulaşmıştı). “Siz bir deste iskambil kâğıdından başka bir şey değilsiniz!”

Bunun üzerine bütün deste havaya yükseldi ve uçarak üstüne indi: Alice yarı korku, yarı öfkeyle küçük bir çığlık attı ve onları kovalamaya çalıştı ve kendini kıyıda, başı ablasının kucağında yatarken buldu; ablası ağaçlardan yüzüne uçuşarak düşen birkaç kuru yaprağı nazikçe temizliyordu.

“Uyan, sevgili Alice!” dedi ablası; “Ne kadar uzun uyudun!”

“Ah, öyle tuhaf bir rüya gördüm ki!” dedi Alice ve ablasına, hatırlayabildiği kadarıyla, az önce okuduğunuz bütün bu tuhaf Maceralarını anlattı; bitirince ablası onu öptü ve şöyle dedi: “Gerçekten de tuhaf bir rüyaymış, canım: ama şimdi koş, çayına git; geç oluyor.” Böylece Alice kalkıp koşarak gitti ve koşarken, haklı olarak, ne harika bir rüya olduğunu düşündü.

Ama ablası, Alice onu bıraktığı gibi kımıldamadan oturdu; başını eline dayamış, batan güneşi seyrederek küçük Alice’i ve bütün harika Maceralarını düşündü; sonunda o da bir bakıma rüya görmeye başladı ve rüyası şuydu:⁠—

Önce küçük Alice’in kendisini gördü rüyasında; minicik eller yine dizinin üstünde kenetlenmişti, parlak, istekli gözler onun gözlerine bakıyordu⁠—sesinin tonunu bile duyabiliyor, hep gözlerine giren dağınık saçlarını geri atmak için başını o tuhaf küçük hareketle sallayışını görebiliyordu⁠—ve o dinledikçe ya da dinliyormuş gibi oldukça, etrafındaki her yer küçük kız kardeşinin rüyasındaki tuhaf yaratıklarla canlandı.

Beyaz Tavşan aceleyle geçerken uzun otlar ayaklarının dibinde hışırdadı⁠—korkmuş Fare yakındaki havuzda şapırdayarak yolunu açtı⁠—Mart Tavşanı ve arkadaşları bitmek bilmeyen yemeklerini paylaşırken çay fincanlarının tıngırtısını ve talihsiz konuklarını idama gönderen Kraliçe’nin tiz sesini duyabiliyordu⁠—domuz-bebek yine Düşes’in dizinde hapşırıyor, etrafında tabaklar ve kap kacak şangırdıyordu⁠—Griffon’un çığlığı, Kertenkele’nin taş kaleminin gıcırtısı ve bastırılan kobayların boğulma sesleri yine havayı dolduruyor, uzaktan gelen zavallı Sahte Kaplumbağa’nın hıçkırıklarına karışıyordu.

Böylece gözleri kapalı oturmaya devam etti ve kendini yarı yarıya Harikalar Diyarı’nda sandı; oysa gözlerini yeniden açması yeterdi, her şey sıkıcı gerçekliğe dönüşecekti⁠—otlar yalnızca rüzgârda hışırdıyor olacak, havuz da sazların sallanmasıyla dalgalanacaktı⁠—tıngırdayan çay fincanları çınlayan koyun çanlarına, Kraliçe’nin tiz çığlıkları da çoban çocuğun sesine dönüşecekti⁠—bebeğin hapşırığı, Griffon’un çığlığı ve bütün öbür tuhaf sesler de (bunu biliyordu) hareketli çiftlik avlusunun karmakarışık gürültüsüne dönüşecekti⁠—uzaktaki sığırların böğürmesi de Sahte Kaplumbağa’nın ağır hıçkırıklarının yerini alacaktı.

Son olarak, bu küçük kız kardeşinin ileride nasıl kendisi de yetişkin bir kadın olacağını gözünün önüne getirdi; olgunluk yılları boyunca çocukluğunun saf ve sevgi dolu kalbini nasıl koruyacağını: başka küçük çocukları nasıl etrafına toplayıp birçok tuhaf masalla, belki de çok eskilerin Harikalar Diyarı rüyasıyla onların gözlerini nasıl parlak ve hevesli kılacağını: kendi çocukluğunu ve mutlu yaz günlerini hatırlayarak onların bütün basit üzüntülerini nasıl paylaşacağını ve bütün basit sevinçlerinden nasıl zevk alacağını.$kitap$, 592) on conflict (book_id, lang, idx) do update set title = excluded.title, body = excluded.body, duration_sec = excluded.duration_sec;
end
$do$;
