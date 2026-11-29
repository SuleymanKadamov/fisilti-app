# Yasal metinlerin kaynağı. Çalıştır: python scripts/legal-src.py  → src/data/legal.json
# [KÖŞELİ PARANTEZ] içindekileri yayından önce kendi bilgilerinle değiştir.
# Not: Bu metinler genel bir başlangıçtır, avukat görüşünün yerini tutmaz.
import json, os

APP = 'Fısıltı'
OWNER = 'Fısıltı Kitap'
MAIL = 'fisiltiapp1@gmail.com'
ADDR = 'Adres: İstanbul'
UPDATED = '10 Kasım 2026'

docs = {}

docs['gizlilik'] = {
  'title': 'Gizlilik Politikası ve KVKK Aydınlatma Metni',
  'updated': UPDATED,
  'sections': [
    {'h': '1. Veri sorumlusu', 'p': [
      f'{APP} uygulaması ("Uygulama") {OWNER} tarafından geliştirilmekte ve işletilmektedir. 6698 sayılı Kişisel Verilerin Korunması Kanunu ("KVKK") kapsamında veri sorumlusu {OWNER}\'tır.',
      f'İletişim: {MAIL} · {ADDR}',
    ]},
    {'h': '2. Hangi verileri topluyoruz?', 'p': [
      'Hesap bilgileri: Google ile giriş yaptığında Google hesabının e-posta adresi ve (izin verirsen) adın ile profil fotoğrafın.',
      'Profil bilgileri: senin girdiğin ad, kullanıcı adı (takma ad), doğum tarihi, profil fotoğrafı, ilgi alanların ve uygulama dili.',
      'Kullanım bilgileri: hangi kitabı ne kadar dinlediğin/okuduğun, kaldığın yer, kaydettiğin alıntılar, koleksiyonların, puanların, günlük hedefin, okuyucu ve oynatıcı ayarların.',
      'Puanlar ve yorumlar: kitaplara verdiğin yıldız puanı ve yazdığın yorum. Yazdığın yorum, diğer kullanıcılara kullanıcı adınla (yoksa adın ve soyadının baş harfiyle, ör. "Ali V.") birlikte gösterilir; e-posta adresin hiçbir zaman gösterilmez. Şikâyet ettiğin yorumlar ve engellediğin kullanıcılar da kaydedilir; bunları yalnızca sen ve moderasyon için biz görürüz.',
      'Aile profilleri: hesabına eklediğin diğer profillerin adı, rengi ve fotoğrafı. Çocuk profilleri için yalnızca ad ve renk tutulur; çocuklardan doğrudan hiçbir veri istenmez.',
      'Abonelik bilgileri: hangi planı kullandığın, deneme süresinde olup olmadığın, aboneliğinin bitiş/yenilenme tarihi ve iptal durumu. Ödeme bilgilerin (kart vb.) bize hiç ulaşmaz; ödemeyi Apple App Store veya Google Play alır.',
      'Cihaz bildirimleri: hatırlatma bildirimleri telefonunda yerel olarak planlanır; bildirim içerikleri sunucuya gönderilmez.',
      'Toplamadıklarımız: konumun, rehberin, mikrofon kaydın, reklam kimliğin. Uygulamada reklam ve üçüncü taraf takip aracı yoktur.',
    ]},
    {'h': '3. Verileri neden kullanıyoruz? (Amaç ve hukuki sebep)', 'p': [
      'Hesabını açmak, giriş yapmanı sağlamak ve hizmeti sunmak — sözleşmenin kurulması ve ifası (KVKK m.5/2-c).',
      'İlerlemeni, alıntılarını ve profillerini farklı cihazlarda eşitlemek — sözleşmenin ifası (m.5/2-c).',
      'Aboneliğini doğrulamak ve hangi bölümlere erişebileceğini belirlemek — sözleşmenin ifası (m.5/2-c).',
      'Hesap açmak için en az 13 yaşında olduğunu kontrol etmek — hukuki yükümlülük ve meşru menfaat (m.5/2-ç, m.5/2-f).',
      'Doğum gününde kutlama e-postası göndermek — açık rızan; bu e-postaları Profil → Doğum günü e-postası ayarından istediğin zaman kapatabilirsin (m.5/1).',
      'Güvenliği sağlamak, kötüye kullanımı önlemek ve hataları gidermek — meşru menfaat (m.5/2-f).',
    ]},
    {'h': '4. Verileri kimlerle paylaşıyoruz?', 'p': [
      'Verilerini satmıyoruz ve reklam amacıyla kimseyle paylaşmıyoruz. Hizmeti sunabilmek için yalnızca şu hizmet sağlayıcılarla, gerektiği kadar paylaşılır:',
      'Supabase (veritabanı, dosya depolama ve kimlik doğrulama altyapısı) — sunucu bölgesi: Almanya / Frankfurt (Avrupa Birliği, eu-central-1).',
      'Google (Google ile giriş).',
      'Apple ve Google Play (abonelik satın alma ve ödeme) ile RevenueCat (abonelik durumunun doğrulanması).',
      'Resend (e-posta gönderimi; yalnızca doğum günü e-postası için e-posta adresin ve adın).',
      'Diğer kullanıcılar: yalnızca herkese açık yazdığın yorumlar ve puanlar (kullanıcı adın ya da kısaltılmış adınla). "Çok okunanlar" listesi kimin ne okuduğunu göstermez, sadece toplam sayıları kullanır.',
      'Yasal bir zorunluluk olduğunda yetkili kamu kurum ve kuruluşları.',
    ]},
    {'h': '5. Yurt dışına aktarım', 'p': [
      'Yukarıdaki hizmet sağlayıcıların sunucuları Türkiye dışında (Avrupa Birliği ve/veya ABD) bulunabilir. Bu nedenle verilerin KVKK m.9 kapsamında yurt dışına aktarılır. Aktarım, Kişisel Verileri Koruma Kurulu\'nun öngördüğü uygun güvenceler (standart sözleşmeler) ile veya bu mümkün değilse açık rızana dayanılarak yapılır.',
    ]},
    {'h': '6. Verileri ne kadar saklıyoruz?', 'p': [
      'Hesabın açık olduğu sürece saklarız. Hesabını sildiğinde hesap bilgilerin, ilerlemen, alıntıların, profillerin ve profil fotoğrafın sunucudan kalıcı olarak silinir.',
      'Kanunen saklamamız gereken kayıtlar (varsa) yalnızca yasal süre boyunca tutulur. Yedeklerdeki kopyalar en geç 30 gün içinde silinir.',
    ]},
    {'h': '7. Çocukların gizliliği', 'p': [
      'Hesap açmak için en az 13 yaşında olmak gerekir. Çocuklar, ebeveynin hesabındaki PIN korumalı çocuk profilini kullanabilir. Çocuk profilinde satın alma, sosyal paylaşım ve dış bağlantı yoktur. 13 yaşından küçük birinin hesap açtığını fark edersen bize yaz, hesabı sileriz.',
    ]},
    {'h': '8. Güvenlik', 'p': [
      'Bağlantılar şifrelidir (HTTPS). Veritabanında her kullanıcı yalnızca kendi verisine erişebilir (satır düzeyinde güvenlik). Abonelik durumu yalnızca sunucu tarafından yazılabilir. Hiçbir sistem %100 güvenli değildir; bir ihlal olursa KVKK\'nın öngördüğü şekilde seni ve Kurulu bilgilendiririz.',
    ]},
    {'h': '9. Hakların (KVKK m.11)', 'p': [
      'Verilerinin işlenip işlenmediğini öğrenme, işlenmişse bilgi isteme; amacını ve amacına uygun kullanılıp kullanılmadığını öğrenme; aktarıldığı üçüncü kişileri bilme; eksik veya yanlışsa düzeltilmesini, KVKK m.7 şartlarıyla silinmesini isteme; bu işlemlerin aktarıldığı kişilere bildirilmesini isteme; otomatik sistemlerle aleyhine bir sonuç çıkmasına itiraz etme ve zarara uğradıysan giderilmesini isteme haklarına sahipsin.',
      f'Profilini uygulamada Profil → Profili düzenle\'den değiştirebilir, hesabını Profil → Hesabı sil ile tamamen silebilirsin. Diğer talepler için {MAIL} adresine yazabilirsin; en geç 30 gün içinde ücretsiz yanıt veririz.',
    ]},
    {'h': '10. Değişiklikler', 'p': [
      'Bu metni güncellediğimizde yeni tarihi en üstte gösteririz. Önemli değişikliklerde uygulama içinde haber veririz.',
    ]},
  ],
}

docs['kosullar'] = {
  'title': 'Kullanım Koşulları',
  'updated': UPDATED,
  'sections': [
    {'h': '1. Taraflar ve kabul', 'p': [
      f'Bu koşullar, {APP} uygulamasını kullanan sen ("Kullanıcı") ile uygulamayı işleten {OWNER} ("biz") arasındadır. Hesap açarak veya uygulamayı kullanarak bu koşulları kabul etmiş olursun.',
    ]},
    {'h': '2. Hizmet', 'p': [
      f'{APP}, sesli kitap dinleme ve e-kitap okuma hizmeti sunar. Kitapların ilk bölümü ücretsizdir; tüm bölümler, indirme ve aile profilleri abonelikle açılır. Katalog zaman içinde değişebilir; bir kitabın kataloğa eklenmesi veya çıkarılması hak sahipleriyle ilgili sebeplere bağlı olabilir.',
      'Bazı seslendirmeler yapay zekâ ile üretilmiş sentetik seslerdir.',
    ]},
    {'h': '3. Hesap', 'p': [
      'Hesap açmak için en az 13 yaşında olmalısın. 18 yaşından küçüksen uygulamayı ebeveyninin veya yasal temsilcinin izniyle kullanmalısın.',
      'Verdiğin bilgilerin doğru olmasından ve hesabının güvenliğinden sen sorumlusun. Kullanıcı adın başkalarının haklarını ihlal edemez, hakaret, nefret söylemi veya yanıltıcı (ör. "resmi", "destek") ifadeler içeremez; böyle adları değiştirme veya kaldırma hakkımız saklıdır.',
    ]},
    {'h': '4. Kullanım lisansı', 'p': [
      'Abonelik süresince içerikleri yalnızca kişisel ve ticari olmayan amaçla, uygulama içinde dinleme ve okuma hakkın vardır. İndirdiğin içerikler yalnızca uygulama içinde, aboneliğin sürdükçe kullanılabilir.',
      'İçerikleri kopyalamak, kaydetmek, dağıtmak, herkese açık yayınlamak, satmak, uygulamanın güvenlik önlemlerini aşmak, otomatik araçlarla içerik toplamak veya uygulamayı tersine mühendislikle çözmek yasaktır. Alıntı paylaşma özelliği kısa alıntıların kişisel paylaşımı içindir.',
    ]},
    {'h': '5. Puanlar, yorumlar ve topluluk kuralları', 'p': [
      'Kitaplara puan verebilir ve yorum yazabilirsin. Yorumların diğer kullanıcılara görünür; içeriğinden sen sorumlusun.',
      'Hakaret, nefret söylemi, taciz, tehdit, cinsel içerik, reklam/spam, başkasının kişisel bilgisi, telif hakkı ihlali ve kitabın sonunu habersiz açık eden (spoiler) yorumlar yasaktır.',
      'Uygunsuz bir yorumu "Şikâyet et" ile bildirebilir, yazan kişiyi "Engelle" ile engelleyebilirsin; engellediğin kişinin yorumlarını artık görmezsin. Üç farklı kullanıcının şikâyet ettiği yorum otomatik olarak gizlenir; şikâyetleri inceler, kurallara aykırı yorumları kaldırır ve tekrarlayan hesapları kapatabiliriz.',
    ]},
    {'h': '6. Fikri mülkiyet', 'p': [
      f'Uygulamanın tasarımı, yazılımı, logosu, "{APP}" adı, kapak illüstrasyonları, çeviriler ve seslendirmeler bize veya lisans verenlere aittir. Kamu malı (telif süresi dolmuş) eserlerin metinleri herkese aittir; ancak bu eserlerin bizim hazırladığımız düzenlemeleri, çevirileri ve seslendirmeleri korunur.',
    ]},
    {'h': '7. Abonelik ve ödeme', 'p': [
      'Abonelik, deneme süresi, yenileme, iptal ve iade kuralları "Abonelik ve İptal Koşulları" belgesinde anlatılır ve bu koşulların parçasıdır.',
    ]},
    {'h': '8. Hesabın kapatılması', 'p': [
      'Hesabını istediğin zaman uygulamadan silebilirsin. Hesabı silmek aboneliği iptal etmez; aboneliği App Store veya Google Play\'den ayrıca iptal etmelisin. Bu koşulları ciddi şekilde ihlal edersen hesabını askıya alabilir veya kapatabiliriz.',
    ]},
    {'h': '9. Sorumluluğun sınırı', 'p': [
      'Hizmeti kesintisiz ve hatasız sunmak için çalışırız, ancak bakım, internet veya üçüncü taraf hizmetlerden kaynaklanan kesintiler olabilir. Kanunun izin verdiği ölçüde, dolaylı zararlardan sorumlu değiliz. Bu madde, tüketici olarak kanundan doğan haklarını kısıtlamaz.',
    ]},
    {'h': '10. Değişiklikler', 'p': [
      'Bu koşulları güncelleyebiliriz. Önemli değişiklikleri uygulama içinde duyururuz; değişiklikten sonra kullanmaya devam etmen yeni koşulları kabul ettiğin anlamına gelir.',
    ]},
    {'h': '11. Uygulanacak hukuk ve iletişim', 'p': [
      'Bu koşullara Türkiye Cumhuriyeti hukuku uygulanır. Tüketici olarak, değeri yasal sınırın altındaki uyuşmazlıklarda Tüketici Hakem Heyetlerine, üzerindekilerde Tüketici Mahkemelerine başvurabilirsin.',
      f'İletişim: {MAIL}',
    ]},
  ],
}

docs['abonelik'] = {
  'title': 'Abonelik ve İptal Koşulları',
  'updated': UPDATED,
  'sections': [
    {'h': '1. Planlar ve fiyatlar', 'p': [
      'Aylık: 359,99 ₺ / ay. Yeni aboneler için ilk 3 ay 179,99 ₺ / ay.',
      'Yıllık: 1.499,99 ₺ / yıl.',
      'Aile: 459,99 ₺ / ay, 3 yetişkin profili ve çocuk profilleri.',
      'Güncel ve bağlayıcı fiyat, satın alma anında App Store veya Google Play ekranında gösterilen fiyattır. Fiyatlara KDV dahildir.',
    ]},
    {'h': '2. Ücretsiz deneme', 'p': [
      'İlk kez abone olanlara 7 günlük ücretsiz deneme sunulabilir. Deneme bitmeden en az 24 saat önce iptal etmezsen deneme sonunda seçtiğin planın ücreti alınır. Denemeyi istemezsen abone olurken "Hemen satın al" seçeneğiyle ücretli aboneliği hemen başlatabilirsin; bu durumda ilk ödeme o anda alınır. Deneme ve indirimli dönem kişi başına bir kez kullanılabilir. Mağaza kuralları gereği bazı cihazlarda ücretsiz deneme ve indirimli ilk 3 ay birlikte sunulamayabilir; geçerli teklif satın alma ekranında yazar.',
    ]},
    {'h': '3. Otomatik yenileme', 'p': [
      'Abonelik, dönem sonundan en az 24 saat önce iptal edilmezse aynı süre ve o anki fiyatla otomatik olarak yenilenir. Ücret, Apple kimliğine veya Google Play hesabına bağlı ödeme yönteminden mağaza tarafından tahsil edilir.',
    ]},
    {'h': '4. İptal', 'p': [
      'Aboneliğini istediğin zaman iptal edebilirsin: uygulamada Profil → Aboneliği yönet → Aboneliği iptal et, ya da doğrudan iPhone\'da Ayarlar → Apple Kimliği → Abonelikler, Android\'de Google Play → Ödemeler ve abonelikler.',
      'İptal ettiğinde ödediğin dönemin sonuna kadar her şeye erişimin devam eder; sonraki dönem için ücret alınmaz. Dönem bitmeden "Devam ettir" ile aboneliği geri açabilirsin.',
      'Uygulamayı silmek veya hesabını silmek aboneliği iptal etmez.',
    ]},
    {'h': '5. Plan değişikliği', 'p': [
      'Planını uygulamadan değiştirebilirsin. Yükseltmeler genellikle hemen, düşürmeler mevcut dönemin sonunda geçerli olur; kalan süre için yapılacak hesaplamayı mağaza yapar.',
    ]},
    {'h': '6. Cayma hakkı ve iade', 'p': [
      'Mesafeli Sözleşmeler Yönetmeliği m.15/1-ğ uyarınca, elektronik ortamda anında ifa edilen dijital içerik hizmetlerinde, ifaya onayınla başlandıktan sonra cayma hakkı kullanılamaz. Ücretsiz deneme bu sebeple sunulur: deneme süresinde iptal edersen hiç ücret ödemezsin.',
      'Satın almalar Apple veya Google üzerinden yapıldığı için iade talepleri de onların kurallarına göre yine onlara yapılır: Apple için reportaproblem.apple.com, Google Play için Google Play → Sipariş geçmişi. Teknik bir sorun yaşarsan bize de yazabilirsin, yardımcı oluruz.',
    ]},
    {'h': '7. Aile planı', 'p': [
      'Aile planında hesap sahibi en fazla 3 yetişkin profili ve çocuk profilleri oluşturabilir. Profiller aynı hesap altında yer alır ve aynı aileye ait kişilerin kullanımı içindir. Abonelik sona erdiğinde ek yetişkin profillerine erişim kapanır, profillerdeki veriler silinmez.',
    ]},
    {'h': '8. Abonelik bitince', 'p': [
      'Abonelik sona erdiğinde kitapların ilk bölümleri ücretsiz kalır; diğer bölümler ve indirilen içerikler kilitlenir. İlerlemen, alıntıların ve koleksiyonların silinmez; yeniden abone olunca kaldığın yerden devam edersin.',
    ]},
    {'h': '9. Fiyat değişikliği', 'p': [
      'Fiyatları değiştirebiliriz. Mevcut aboneliğin fiyatı değişirse mağaza seni önceden bilgilendirir ve gerekiyorsa onayını ister; onaylamazsan abonelik dönem sonunda yenilenmez.',
    ]},
  ],
}

docs['hesap-silme'] = {
  'title': 'Hesabını ve Verilerini Silme',
  'updated': UPDATED,
  'sections': [
    {'h': '1. Uygulamadan silme (en hızlı yol)', 'p': [
      f'{APP} uygulamasında Profil → en alttaki "Hesabı sil" → "Evet, kalıcı olarak sil" adımlarını izle. Hesabın ve aşağıdaki verilerin hemen silinir.',
    ]},
    {'h': '2. Uygulamaya giremiyorsan', 'p': [
      f'{MAIL} adresine, hesabını açtığın Google e-posta adresinden "Hesap silme talebi" konulu bir e-posta gönder. Kimliğini doğruladıktan sonra hesabını en geç 30 gün içinde sileriz ve sana haber veririz.',
    ]},
    {'h': '3. Neler silinir?', 'p': [
      'Hesap bilgilerin (ad, kullanıcı adı, doğum tarihi, e-posta), profil fotoğrafın, aile ve çocuk profillerin, dinleme/okuma ilerlemen, alıntıların, koleksiyonların, hedeflerin, rozetlerin ve uygulama ayarların.',
      'Sunucudaki abonelik kaydın da silinir. Telefonunda indirdiğin kitaplar uygulamayı kaldırdığında silinir.',
    ]},
    {'h': '4. Neler saklanabilir?', 'p': [
      'Satın alma ve fatura kayıtları Apple / Google tarafından tutulur; bu kayıtlar onların sorumluluğundadır. Yasal yükümlülükler gerektirmedikçe bizde hiçbir kişisel veri kalmaz; sunucu yedeklerinden de en geç 30 gün içinde silinir.',
    ]},
    {'h': '5. Abonelik', 'p': [
      'Hesabını silmek aboneliğini iptal etmez. Ücret alınmaya devam etmemesi için aboneliğini önce Google Play → Ödemeler ve abonelikler (iPhone\'da Ayarlar → Apple Kimliği → Abonelikler) üzerinden iptal et.',
    ]},
  ],
}

out = os.path.join(os.path.dirname(__file__), '..', 'src', 'data', 'legal.json')
json.dump({'app': APP, 'contact': MAIL, 'docs': docs}, open(out, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print('yazıldı:', os.path.normpath(out))
