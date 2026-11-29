# Product

<!-- impeccable:product-schema 1 -->

## Platform

adaptive

## Users

Birincil kullanıcı, dünya klasiklerini seven yetişkin. Yolda, işte, sporda ya da yatmadan önce kitap dinliyor veya okuyor; işi, bir kitaba kaldığı yerden dönüp devam etmek.

İkincil kullanıcı, Aile planı ve çocuk profilleriyle uygulamayı kullanan ebeveyn. Tasarım kararlarında öncelik yetişkin okuyucu/dinleyicidedir. Uygulama genel kitleye yöneliktir (13 yaş ve üzeri hesap); çocuklar ebeveyn hesabındaki çocuk profilini kullanır.

## Product Purpose

Fısıltı, dünya klasiklerini tek uygulamada hem sesli kitap hem e-kitap olarak sunan bir abonelik uygulamasıdır. Her kitabın ilk bölümü ücretsizdir; tüm bölümler, indirme ve aile profilleri abonelikle açılır.

Başarı, kullanıcının kitaba düzenli olarak geri dönmesi, kitabı bitirmesi ve aboneliğini sürdürmesidir. Sayısal başarı hedefi henüz belirlenmedi.

## Positioning

Fısıltı'nın ayırt edici iki özelliği:

- **Dinleme ve okuma tek yerde:** sesli kitap, e-kitap, sesle takipli metin ve alıntılar ayrı ürünler gibi değil, aynı kitabın parçaları gibi çalışır.
- **Beş dilde klasikler:** kitaplar Türkçe, English, Oʻzbekcha, العربية ve Español baskılarıyla sunulur.

## Operating Context

- Kullanım çoğu zaman hareket hâlinde ya da yatmadan önce geçer: ekran kapalı dinleme, kilit ekranı ve kulaklık kontrolü, uyku zamanlayıcısı, internetsiz kullanım bu bağlamın parçasıdır.
- Uygulama iOS ve Android'de, telefon ve tablette çalışır. Web çıktısı da vardır; satın alma, indirme ve hatırlatmalar yalnızca mobilde çalışır. Kitap yönetimi için admin ekranları bulunur.
- Dağıtım App Store ve Google Play üzerinden yapılır; ödeme ve iptal mağaza hesabından yürür. Yayın adımları `YAYIN.md` dosyasındadır.

## Capabilities and Constraints

**Dinleme:** anlatıcı seçimi (Deniz, Kerem, Elif), hız ayarı, uyku zamanlayıcısı, indirme, arka planda çalma.

**Okuma:** gündüz, sepya ve gece temaları; yazı boyutu ayarı; alıntı kaydetme, not ekleme, koleksiyonlar ve alıntıyı kart olarak paylaşma; Arapça için sağdan sola metin.

**Alışkanlık:** günlük hedef ve seri, yıllık hedef, istatistikler, rozetler, kitap bitince "BİTTİ" damgası, haftalık özet, hatırlatmalar, cihazlar arası eşitleme.

**Aile:** Aile planında 3 yetişkin profili; çocuk profili her planda ücretsiz. Çocuk modu PIN korumalıdır, yaşa göre masallar, birlikte okuma, uyku masalı zamanı ve rozetler içerir; çocuk modunda satın alma ve dış bağlantı yoktur.

**Abonelik:** aylık, yıllık ve aile planları; yeni abonelere 7 gün ücretsiz deneme; deneme bitmeden önce hatırlatma. Geçerli fiyatların tek kaynağı `src/lib/pricing.ts` dosyasıdır; mağazalar bağlandığında gerçek fiyat RevenueCat'ten gelir.

**Kısıtlar:**

- Arayüz dilleri Türkçe (ana dil), English ve Oʻzbekcha; kitap dilleri bunlara ek olarak العربية ve Español'u içerir.
- Giriş Google ile yapılır, şifre yoktur. `.env` yoksa uygulama, verileri yalnızca cihazda tutan demo modunda çalışır.
- Abonelik uygulama tarafından değil, yalnızca sunucu webhook'u ile yazılır; kilitli bölümler veritabanı düzeyinde kilitlidir.
- Hesap silme uygulama içinde sunulmalıdır. Uygulama reklam göstermez ve izleme (tracking) yapmaz.
- Anlatımlar yapay zeka sesleriyle üretilir: Türkçe, İngilizce, İspanyolca ve Arapça için Google Chirp 3 HD, Özbekçe için Azure.
- Uygulama "Çocuklar" kategorisine konmaz.

**Açık kararlar:**

- Hedef platform dili `adaptive`, ancak mevcut arayüz şu anda iki işletim sisteminde büyük ölçüde ortak. `Platform.OS` ayrımları görünümden çok davranışı etkiliyor. Hangi yüzeylerin ne kadar uyarlanacağı henüz belirlenmedi.
- README'nin "Hâlâ GEÇİCİ olanlar" bölümü koddan geride olabilir; yayın ve entegrasyon durumu kod ve ilgili rehberden doğrulanmalıdır.

## Brand Commitments

- Ad: **Fısıltı** (Türkçe karakterlerle). Mağaza adı: `Fısıltı: Sesli Kitap & E-Kitap`. Paket adlarındaki `kitap-app` / `kitapapp` teknik addır, markada kullanılmaz.
- Mevcut mesajlar: "Dinle, oku, kaldığın yerden devam et", "Kulağına bir hikâye fısıldayalım", "Her kitap bir dünya".
- Mevcut metinler kullanıcıya "sen" diye hitap eder.
- Dil adları kendi yazılışlarıyla gösterilir: Türkçe, English, Oʻzbekcha, العربية, Español.

## Evidence on Hand

- Mağaza metinleri ve gizlilik yanıtları: `store/magaza-metinleri.md`
- Ekran görüntüleri ve Play öne çıkan görseli: `store/ekran-goruntuleri/`
- Yasal sayfalar: `legal-site/`, uygulama içi metinler: `src/data/legal.json`
- Kitap içerikleri ve kaynak dosyaları: `content/`, örnek veriler: `src/data/books.ts`

Proje taramasında kullanıcı yorumu, referans, kullanıcı sayısı, mağaza puanı veya basın haberi bulunmadı. Bunlar kanıt olmadan yazılmamalı, kitap sayısı da güncel katalogdan doğrulanmadan belirtilmemelidir.

## Product Principles

1. **Önce yetişkin okuyucu.** Ana akışlar klasik dinleyen ve okuyan yetişkine göre kurulur; çocuk ve aile özellikleri bu akışların önüne geçmez.
2. **Kitaba dönüş en kısa yol olsun.** Kullanıcı kaldığı yeri aramamalı; kitaba dönmek her zaman ilk ve en kolay eylem olmalıdır.
3. **Dinlemek ve okumak aynı kitaptır.** İki biçim arasındaki geçiş ve paylaşılan özellikler ayrı ürünler gibi hissettirmemelidir.
4. **Beş dil birinci sınıftır.** Her yeni özellik beş kitap dili ve sağdan sola metinle birlikte düşünülür.
5. **Her telefon kendi alışkanlığıyla.** Ürün aynı kalır, gezinme ve kontrol davranışı işletim sisteminin beklentisine uyar.

## Accessibility & Inclusion

- Arapça kitaplarda sağdan sola metin korunmalıdır.
- Okuyucuda yazı boyutu ve tema seçimi temel yetenektir; yeni okuma özellikleri tüm tema ve boyutlarda çalışmalıdır.
- Uyarlanmış yüzeyler iOS ve Android'in sistem erişilebilirlik ayarlarına uymalıdır.
- Resmî bir erişilebilirlik standardı henüz belirlenmedi.
