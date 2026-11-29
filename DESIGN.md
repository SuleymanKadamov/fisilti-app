---
name: Fısıltı
description: Dünya klasiklerini dinlemek ve okumak için masalsı, karanlık ve sıcak bir uygulama.
colors:
  closed-door: "#1A0D0D"
  threshold-dark: "#120808"
  abyss: "#0E0707"
  threshold-light: "#3A2410"
  low-panel: "#221111"
  door-panel: "#2B1515"
  raised-panel: "#3A1C1C"
  door-edge: "#4A2525"
  door-edge-subtle: "#2E1A1A"
  door-edge-strong: "#5A3333"
  wine-deep: "#4A1C1C"
  paper-light: "#F3E3D3"
  warm-ink: "#D9A98C"
  faded-ink: "#B58E7A"
  keyhole-light: "#F0A35E"
  keyhole-ink: "#1A1208"
  keyhole-surface: "#2E1A14"
  sage-success: "#7FB7A4"
  ember-danger: "#E8857A"
  reader-day-bg: "#FBFAF7"
  reader-day-fg: "#1E1B16"
  reader-day-muted: "#6B655B"
  reader-day-chip: "#EFECE6"
  reader-day-highlight: "#F6DFB8"
  reader-day-accent: "#B4622A"
  reader-sepia-bg: "#F3E9D6"
  reader-sepia-fg: "#3B2A17"
  reader-sepia-muted: "#76603F"
  reader-sepia-chip: "#E8DCC3"
  reader-sepia-highlight: "#EBCB93"
  reader-sepia-accent: "#A4561F"
  reader-night-fg: "#E6D6C8"
  reader-night-highlight: "#5A3A20"
  kids-sky: "#7FD4F0"
  kids-sky-shadow: "#4BAFD1"
  kids-cream: "#FFF4DC"
  kids-cream-shadow: "#EAD8B0"
  kids-navy: "#1B2A4A"
  kids-navy-shadow: "#0E1830"
  kids-muted: "#34476E"
  kids-yellow: "#FFC94A"
  kids-orange: "#FF8A5B"
  kids-green: "#22C55E"
  kids-green-shadow: "#15964A"
  kids-purple: "#8B5CF6"
  kids-white: "#FFFFFF"
typography:
  display:
    fontFamily: "Fraunces_600SemiBold"
    fontSize: "34px"
    fontWeight: 600
    lineHeight: "38px"
  title:
    fontFamily: "Fraunces_600SemiBold"
    fontSize: "26px"
    fontWeight: 600
    lineHeight: "31px"
  heading:
    fontFamily: "Fraunces_500Medium"
    fontSize: "20px"
    fontWeight: 500
    lineHeight: "25px"
  body:
    fontFamily: "Inter_400Regular"
    fontSize: "15px"
    fontWeight: 400
    lineHeight: "22px"
  muted:
    fontFamily: "Inter_400Regular"
    fontSize: "13px"
    fontWeight: 400
    lineHeight: "18px"
  label:
    fontFamily: "Inter_500Medium"
    fontSize: "12px"
    fontWeight: 500
    letterSpacing: "1px"
  small:
    fontFamily: "Inter_400Regular"
    fontSize: "11px"
    fontWeight: 400
  button:
    fontFamily: "Inter_600SemiBold"
    fontSize: "15px"
    fontWeight: 600
  reading:
    fontFamily: "Literata_400Regular"
    fontSize: "18px"
    fontWeight: 400
    lineHeight: "30.6px"
  kids:
    fontFamily: "Baloo2_700Bold"
    fontWeight: 700
rounded:
  sm: "12px"
  md: "16px"
  lg: "20px"
  xl: "28px"
  pill: "999px"
spacing:
  tight: "8px"
  snug: "12px"
  card: "16px"
  gutter: "20px"
  section: "24px"
components:
  button-primary:
    backgroundColor: "{colors.keyhole-light}"
    textColor: "{colors.keyhole-ink}"
    typography: "{typography.button}"
    rounded: "{rounded.pill}"
    height: "54px"
    padding: "10px 22px"
  button-secondary:
    backgroundColor: "{colors.door-panel}"
    textColor: "{colors.paper-light}"
    typography: "{typography.button}"
    rounded: "{rounded.pill}"
    height: "54px"
    padding: "10px 22px"
  button-ghost:
    backgroundColor: "transparent"
    textColor: "{colors.paper-light}"
    typography: "{typography.button}"
    rounded: "{rounded.pill}"
    height: "54px"
    padding: "10px 22px"
  icon-button:
    backgroundColor: "{colors.door-panel}"
    textColor: "{colors.paper-light}"
    rounded: "{rounded.pill}"
    size: "44px"
  chip:
    backgroundColor: "transparent"
    textColor: "{colors.paper-light}"
    rounded: "{rounded.pill}"
    height: "44px"
    padding: "0 16px"
  chip-active:
    backgroundColor: "{colors.paper-light}"
    textColor: "{colors.closed-door}"
    rounded: "{rounded.pill}"
    height: "44px"
    padding: "0 16px"
  card:
    backgroundColor: "{colors.door-panel}"
    textColor: "{colors.paper-light}"
    rounded: "{rounded.lg}"
    padding: "16px"
  search-field:
    backgroundColor: "{colors.door-panel}"
    textColor: "{colors.paper-light}"
    typography: "{typography.body}"
    rounded: "{rounded.md}"
    height: "50px"
    padding: "0 14px"
  mini-player:
    backgroundColor: "{colors.raised-panel}"
    textColor: "{colors.paper-light}"
    rounded: "{rounded.lg}"
    height: "64px"
    padding: "0 10px"
  tab-bar:
    backgroundColor: "{colors.threshold-dark}"
    textColor: "{colors.faded-ink}"
    typography: "{typography.small}"
---

# Design System: Fısıltı

## Overview

**Creative North Star: "Anahtar Deliği"**

Fısıltı'da her kitap, kapısının ardında duran bir dünyadır. Arayüz kapının kendisidir: koyu, sıcak ve sessiz. Kullanıcı bir kapağa dokunduğunda delikten bakar; kitabın rengi ekrana sızar, oda onun ışığını alır. Sistem bu yüzden iki katmanla düşünür: **kapı** (uygulamanın sabit bordo karanlığı) ve **dünya** (her kitabın kendi rengi, illüstrasyonu ve sesi).

Hava masalsı, şiirsel ve gizemlidir; bu his süsle değil, karanlık ile tek bir ışık arasındaki gerilimle kurulur. Açılıştaki anahtar deliği, ses halkaları ve içeri dalan kamera bu fikrin en açık hâlidir. Günlük ekranlarda aynı fikir daha alçak sesle yaşar: amber ışık az ve anlamlı yerlerde görünür, Fraunces başlıklar kitap sayfası gibi durur, kontroller yumuşak ve dokunsaldır. Görev yüzeylerinde masal geri çekilir; okunabilirlik ve tanıdık kullanım önce gelir.

Yoğunluk orta düzeydedir. Tek bir okuyucu, tek elle, çoğu zaman loş bir ortamda kullanır. Kartlar geniş köşeli, dokunma alanları cömert, raflar yatay kayan kapak dizileridir. Çocuk modu bu dünyanın parçası değildir: gökyüzü mavisi, Baloo yazı tipi ve sert gölgeleriyle ayrı bir alt dünyadır.

**Key Characteristics:**
- Bordo karanlık üzerinde tek bir amber ışık
- Kapaktan ekrana sızan kitap rengi
- Fraunces başlık, Inter arayüz, Literata okuma metni
- Hap biçimli, basınca hafifçe çöken kontroller
- Gölge yalnızca kitap gibi nesnelerde
- Yalnızca koyu arayüz; aydınlık okuma yalnızca okuyucu temalarında

## Colors

Palet tek kaynaklıdır: kırmızıya çalan neredeyse siyah bir karanlık, kağıt rengi metin ve tek bir sıcak ışık. Kod adları `src/theme/index.ts` dosyasındadır; aşağıda parantez içinde verilmiştir.

### Primary
- **Anahtar Işığı** (`accent`): Birincil eylem, oynat düğmesi, ilerleme çubuğu, etkin sekme, metin bağlantısı ve BİTTİ damgası. Delikten sızan ışıktır; ekrandaki en parlak renktir.
- **Işığın Gölgesi** (`accentText`): Yalnızca Anahtar Işığı üzerindeki metin ve ikon.

### Neutral
- **Kapalı Kapı** (`bg`): Ana zemin, sekme sahneleri ve Gece okuyucu teması.
- **Eşik Karanlığı** (`bgDeep`): Alt sekme çubuğu ve admin form alanları. Zeminden bir adım aşağıdadır.
- **Dipsiz Karanlık** (`bgAbyss`): Oynatıcı ve abonelik degradelerinin bittiği en koyu ton.
- **Aralık Işığı** (`wineDeep`, `threshold`): Ekran üstünden zemine eriyen sıcak ton; `ThresholdGlow` ve karşılama ekranı kullanır.
- **Alçak Panel** (`surfaceLow`): Liste satırı ve seçilmemiş plan kartı.
- **Kapı Paneli** (`surface`): Kart, alt panel, arama alanı ve ikincil buton.
- **Yükseltilmiş Panel** (`surfaceHigh`): Panel üstünde duran yüzeyler; okuyucu seçim çubuğu, alıntı önizlemesi, PIN tuşları ve mini oynatıcı.
- **Kapı Kenarı** (`border`, `borderSubtle`, `borderStrong`): Bir piksellik kart ve çip çizgisi, ilerleme izi; satır ayraçları için daha silik, kesikli eklemeler için daha belirgin tonu vardır.
- **Kağıt Işığı** (`text`): Ana metin ve seçili çip zemini.
- **Sıcak Mürekkep** (`textSoft`): Vurgulu ikincil metin.
- **Solmuş Mürekkep** (`textMuted`): Yardımcı metin, yazar adı, etkin olmayan sekme.
- **Sızan Mürekkep** (`textOnTint`, `textOnTintStrong`): Kitap rengi alan zeminlerde yardımcı metin.

Saydam katmanlar da jetondur: `veil` ailesi koyu zeminlerin, `dim` ailesi görsel ve kitap rengi zeminlerin üstünde kullanılır. Kitap rengi zeminde düğme zemini her zaman `dim` olur, çünkü açık renkli kitaplarda beyaz perde kontrastı düşürür.

### Tertiary
- **Adaçayı** (`success`): Olumlu durum ve tamamlanma.
- **Köz** (`danger`): Hata, silme ve yıkıcı eylem.

### Kitap Rengi
Her kitabın kendi `color` değeri vardır ve veriden gelir; sabit bir jeton değildir. `shade()` ile koyulaştırılarak ekran zeminine dönüşür: kitap detayında üstten Kapalı Kapı'ya, oynatıcıda neredeyse siyaha iner.

### Okuyucu Temaları
Gündüz, Sepya ve Gece temaları okuyucunun kendi paletidir ve varsayılan tema Sepya'dır. Yalnızca okuma yüzeyinde kullanılır; arayüzün geri kalanı aydınlanmaz.

### Çocuk Modu
`kids` paleti yalnızca `/kids` altında kullanılır; bkz. Components.

### Named Rules
**The Tek Işık Rule.** Anahtar Işığı bir ekranda birincil eyleme ve durum bilgisine ayrılır. Süs olarak, geniş yüzey olarak ya da aynı anda birçok öğede kullanılmaz; gücü azlığındadır.

**The Kitap Sızar Rule.** Ekrana renk katacak olan arayüz değil kitaptır. Yeni bir renk icat etmeden önce kitabın kendi rengi `shade()` ile kullanılır.

**The Jeton Önce Rule.** Yeni kodda ham hex yazılmaz, `colors` kullanılır. Eklenen ton önce `src/theme/index.ts` dosyasına girer. Tek istisna kullanıcı verisidir: kapak ve koleksiyon renkleri veritabanına kaydedildiği için jeton değildir.

## Typography

**Display Font:** Fraunces (500, 600)
**Body Font:** Inter (400, 500, 600)
**Reading Font:** Literata (400)
**Kids Font:** Baloo 2 (600, 700, 800)

**Character:** Fraunces eski bir kitabın başlık sayfası gibi yumuşak ve kişiliklidir; Inter ise geri çekilip işini yapar. Uzun metin Literata'ya aittir, çünkü okuma bir arayüz görevi değil, asıl deneyimdir.

### Hierarchy
- **Display** (600, 34/38): Karşılama gibi tek başına duran büyük anlar. Karşılama ekranında 38/42'ye çıkar.
- **Title** (600, 26/31): Ekran başlıkları.
- **Heading** (500, 20/25): Bölüm başlıkları ve panel başlıkları.
- **Body** (400, 15/22): Arayüz metni.
- **Muted** (400, 13/18): Solmuş Mürekkep rengiyle yardımcı metin.
- **Label** (500, 12, 1px harf aralığı, büyük harf): Küçük bölüm etiketleri.
- **Small** (400, 11): Süre, yazar ve sekme etiketleri.
- **Reading** (400, 18, satır aralığı boyutun 1.7 katı): Kitap metni; kullanıcı 14 ile 28 arasında değiştirir.

### Named Rules
**The Başlık Kitaba Ait Rule.** Fraunces yalnızca başlık ve kitap sesi taşıyan metinde kullanılır. Düğme, etiket ve form metni her zaman Inter'dir.

**The Yerel Büyük Harf Rule.** Büyük harfe çevirirken dil dikkate alınır: Türkçede `i` harfi `İ` olur. `toUpperCase` değil, `toLocaleUpperCase` kullanılır.

**The Arapça Serbest Rule.** Sağdan sola metinde Fraunces zorlanmaz; yazı tipi sisteme bırakılır, hizalama sağa alınır ve harf aralığı sıfırlanır, çünkü aralık Arapça harflerin bağını koparır.

**The Sabit Nesne Rule.** Kapak, damga, 3D kitap ve paylaşılan alıntı kartı üzerindeki yazılar sistem yazı boyutuyla büyümez (`allowFontScaling={false}`), çünkü bunlar arayüz metni değil, oranı korunması gereken nesnelerdir. Geri kalan tüm metinler büyür; bu yüzden düğme ve satırlar sabit `height` değil `minHeight` kullanır.

## Layout

Ekranlar `Screen` kabıyla kurulur: güvenli alan, 20 px yan boşluk ve tablette ortalanan en fazla 760 px genişlik. Alt panel içeriği 640 px, mini oynatıcı 640 px, karşılama ekranı 560 px ile sınırlanır. Kaydırılan ekranlar mini oynatıcının altında kalmasın diye altta 140 px boşluk bırakır.

Ritim 8, 10, 12, 14 ve 16 px aralıklarıyla kurulur. Bölümler arası boşluk genellikle 20 ile 24 px'tir. Raflar yatay kayar ve kenardan kenara taşmak için yan boşluğu eksi değerle iptal eder; böylece bir sonraki kapağın kenarı görünür kalarak kaydırmayı anlatır.

Uygulama yatay kullanımı da destekler. `Screen` sol ve sağ güvenli alanı da gözetir. Sabit yüksekliğe sığan ekranlar küçük telefonda ölçülerini küçültür; oynatıcı yatay telefonda iki sütuna geçer, karşılama ve profil seçimi ise kaydırılabilir. Ekranda sabit bir yükseklik varsayılmaz.

## Elevation & Depth

Arayüz düzdür, nesneler havadadır. Yüzeyler zeminden ton farkı ve bir piksellik Kapı Kenarı çizgisiyle ayrılır. Gölge yalnızca elle tutulabilecek şeylere verilir: kitap kapağı, paylaşılan alıntı kartı ve metin seçiminde beliren okuyucu çubuğu. Derinliği ayrıca ekran geçişleri anlatır: oynatıcı ve abonelik alttan modal olarak gelir, zemin üstten aşağı karanlığa iner. `Screen` kullanan her ekranın üstünde `ThresholdGlow` bulunur: kapı aralığından sızar gibi bordo bir ışık 280 px boyunca zemine erir.

### Shadow Vocabulary
- **Havadaki Kitap** (`#000`, opaklık 0.5, yarıçap 18, y 12, Android elevation 8): Her kitap kapağı.
- **Alıntı Kartı** (`#000`, opaklık 0.5, yarıçap 18, y 10, elevation 10): Paylaşım önizlemesi.
- **Yüzen Çubuk** (`#000`, opaklık 0.35, yarıçap 14, y 6, elevation 8): Okuyucu seçim çubuğu.

### Named Rules
**The Nesne Rule.** Gölge bir nesneyi işaret eder, bir yüzeyi değil. Kart, panel ve liste satırı gölge almaz; ton ve çizgiyle ayrılır.

## Shapes

Biçim dili yumuşak ve kavislidir. Köşeler 12, 16, 20 ve 28 px basamaklarıyla büyür; butonlar ve çipler tam haptır, alt panelin üst köşeleri 30 px'tir. Kitap kapağının köşesi genişliğinin %8'idir, böylece her boyutta aynı oranı korur. Kapak oranı 1:1.45'tir ve sol kenarındaki ince koyu şerit kitap sırtını anlatır. Yuvarlak daire iki özel yere ayrılır: ikon butonları ve BİTTİ damgası.

## Components

### Buttons
Yumuşak ve dokunsal; kapı tokmağı gibi eli davet eder.
- **Shape:** Tam hap (54 px yükseklik, 22 px yan boşluk).
- **Primary:** Anahtar Işığı zemin, Işığın Gölgesi metin, Inter 600 15 px; isteğe bağlı 18 px ikon.
- **Press:** Opaklık 0.85 ve 0.98 ölçek, ayrıca dokunsal geri bildirim. Devre dışı durumda opaklık 0.4.
- **Secondary / Ghost:** İkincil, Kapı Paneli zemin ve bir piksel çizgi kullanır. Ghost şeffaftır.

### Icon Buttons
- **Style:** 44 px daire, Kapı Paneli zemin, boyutun %45'i kadar Ionicons ikon, 6 px dokunma payı. Erişilebilirlik etiketi zorunludur.
- **Press:** Opaklık 0.7.

### Chips
- **Style:** En az 44 px yüksek hap, şeffaf zemin, Kapı Kenarı çizgi, Inter 600 13 px; isteğe bağlı 9 px renk noktası.
- **State:** Seçili çip Kağıt Işığı zemin ve Kapalı Kapı metne döner; seçim amberle değil parlaklıkla gösterilir.

### Tap Surfaces
Kart, liste satırı gibi buton görünmeyen dokunulabilir yüzeyler `Tap` kullanır: dokunsal geri bildirim, 0.85 opaklık ve 0.98 ölçek tek yerden gelir. Metinden oluşan bağlantılar da 44 px yüksekliğe sahiptir; `hitSlop` ile değil gerçek yükseklikle.

### Screen Header
Geri düğmeli ekranlar `BackHeader` kullanır; uzun başlık sarar ve başlık rolüyle okunur.

### Cards / Containers
- **Corner Style:** Yuvarlak köşe (20 px); öne çıkan kartlarda 24 px.
- **Background:** Kapı Paneli.
- **Shadow Strategy:** Gölge yok; bkz. Elevation & Depth.
- **Border:** Bir piksel Kapı Kenarı.
- **Internal Padding:** 16 px.

### Inputs / Fields
- **Style:** Kapı Paneli veya Eşik Karanlığı zemin, bir piksel çizgi, 14 ile 16 px köşe, 48 ile 52 px yükseklik, Inter 15 px. Yer tutucu Solmuş Mürekkep'tir.
- **Focus:** Ortak bir odak görünümü tanımlı değildir.

### Navigation
- **Style:** Dört sekmeli alt çubuk, Eşik Karanlığı zemin, 23 px Ionicons, Inter 500 11 px etiket.
- **State:** Etkin sekme dolu ikon ve Anahtar Işığı, diğerleri çizgi ikon ve Solmuş Mürekkep kullanır.
- **Stack:** Başlık çubuğu gizlidir. Oynatıcı ve abonelik alttan kayan modaldır, detay ekranları sağdan kayar.

### Bottom Sheet
- **Style:** Kapı Paneli zemin, üstte 30 px köşe ve çizgi, 40 ile 5 px tutamaç, %50 siyah perde. Klavye açıldığında iPhone'da yukarı kalkar.

### Book Cover (imza)
Sistemin ana nesnesi ve "dünya" katmanının taşıyıcısı. Kaynak sırası: yüklenen kapak, uygulamayla gelen illüstrasyon, kitap renginde degrade. Kategori ve yazar büyük harf, başlık Fraunces'tir ve uzun sözcüklerde otomatik küçülür. Sağ üstte dil rozetleri bulunur; kullanıcının dili Anahtar Işığı ile vurgulanır. Dokununca yay animasyonuyla 0.96'ya çöker.

### Mini Player (imza)
Sekme çubuğunun 8 px üstünde yüzen 64 px kart. Kapağı, başlığı, bölümü ve oynat düğmesini taşır; alt kenarında 2 px amber ilerleme akar.

### Empty Keyhole (imza)
Boş durumlar `EmptyKeyhole` ile çizilir: amber anahtar deliği ve çevresinde üç silik ses halkası, açılış animasyonunun durağan hâlidir. Küçük `KeyholeMark` okuyucuda bölüm başlangıcını işaretler; süs olarak başka yerde çoğaltılmaz.

### Finish Stamp (imza)
Kitap bitince kapağa vurulan yuvarlak mürekkep mührü: -14 derece eğik, kesikli iç halkalı. 420 ms'de 2.4 kattan "pat" diye oturur. Küçük kapaklarda yalnızca amber bir tik olur.

### Threshold Motion (imza)
Anahtar deliği açılışı, ses halkaları ve dokununca atlanabilen içeri dalış. Kapaklar `Floating` ile sinüs eğrisinde yavaşça süzülür; oynatıcıda yalnızca çalarken süzülür. Hareketler yavaş, yumuşak ve döngüseldir.

"Hareketi azalt" açıkken her hareket `src/lib/motion.ts` üzerinden durur: döngüler durağan kalır, ekranlar ve alt paneller kaymak yerine yumuşakça belirir, 3D kitap dönmeden okuyucuya geçer, BİTTİ damgası doğrudan yerinde görünür, otomatik kaydırma atlar. Yeni her animasyon `useReduceMotion` ya da `reduceMotion` ile bağlanır.

### Kids World (ayrı alt dünya)
Gök mavisi zemin, krem ve lacivert, Baloo 2 yazı, karakter maskotları. Derinlik burada bulanıklıksız sert gölgeyle kurulur (yarıçap 0, y 8 ile 10): nesneler oyuncak gibi kalındır. Bu dil yetişkin ekranlarına taşınmaz, yetişkin dili de buraya girmez.

İki dünyanın tek temas noktası ana sayfadaki çocuk modu kartıdır: kart yetişkin diliyle çizilir, çocuk dünyası yalnızca içindeki yuvarlak gözetleme deliğinden görünür. Profil seçiminde çocuk profili maskotunu korur, adı ise yetişkin yazısıyla yazılır. Ebeveyn PIN'i bilinçli olarak yetişkin dilindedir.

## Do's and Don'ts

### Do:
- **Do** her yeni ekranı önce kapı ve dünya katmanlarıyla düşün: uygulama sabit karanlığı taşır, renk kitaptan gelir.
- **Do** birincil eylemi ekranda bir kez Anahtar Işığı ile göster.
- **Do** yeni yüzeyleri ton farkı ve bir piksellik Kapı Kenarı ile ayır.
- **Do** dokunulabilir her öğeyi `tap()` dokunsal geri bildirimiyle bağla ve en az 44 px gerçek yükseklik ver.
- **Do** ortak `T`, `Button`, `Tap`, `Chip`, `Progress`, `Screen`, `BackHeader` ve `Sheet` bileşenlerini kullan.
- **Do** her animasyonda ve otomatik kaydırmada "Hareketi azalt" ayarına uy.
- **Do** boş durumları `EmptyKeyhole` ile çiz.
- **Do** beş dilin en uzun metnini ve sağdan sola düzeni deneyerek yerleşimi doğrula.

### Don't:
- **Don't** Anahtar Işığı'nı geniş zemin ya da süs olarak kullanma.
- **Don't** yetişkin ekranlarına aydınlık tema ekleme; aydınlık yalnızca okuyucu temalarına aittir.
- **Don't** kart, panel ve liste satırına gölge verme.
- **Don't** Fraunces'i düğme, etiket ya da form metninde kullanma.
- **Don't** çocuk modu renklerini, Baloo yazı tipini ya da sert gölgeyi yetişkin ekranlarına taşıma.
- **Don't** yeni kodda ham hex değer yaz.
- **Don't** masalsı havayı okunabilirliğin ya da tanıdık kullanımın önüne koyma.
