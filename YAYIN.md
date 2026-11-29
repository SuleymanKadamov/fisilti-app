# Google Play'e yayın (Android)

Sırayla yap. Kod tarafı hazır; burada sadece hesap açma ve yükleme adımları var.

## 0. Hazır olanlar
- `eas.json`: bulutta Android sürümü (build) almak için ayarlar.
- `.easignore`: buluta hangi dosyaların gideceği. `.env` gider (içinde sadece herkese açık anahtarlar var),
  `.env.audio` ve diğer gizli dosyalar **gitmez**.
- Mağaza metinleri: `store/magaza-metinleri.md` · Ekran görüntüleri: `store/ekran-goruntuleri/`
- Yasal sayfalar: `legal-site/` (GitHub Pages'e yükle). Yeni sayfa: `hesap-silme.html` (Google Play bunu istiyor).

## 1. Google Play geliştirici hesabı (25 $, bir kere)
1. https://play.google.com/console → Google hesabınla gir → **Kişisel** hesap türü.
2. 25 $ ödemesi. ⚠️ Kartın yurt dışı ödemeye açık olmalı (Google Cloud'da yaşadığımız sorun burada da olabilir).
3. Kimlik doğrulama: kimlik ve adres belgesi ister, 1-3 gün sürebilir.

## 2. Expo hesabı ve EAS (ücretsiz)
Proje klasöründe, VS Code terminalinde:
```
npm install -g eas-cli
eas login
eas init
```
`eas init` bir proje kimliği oluşturup `app.json` içine yazar. "Create project?" sorarsa **Yes**.

## 3. İlk Android sürümünü al
Proje git deposu olmadığı için önce şu satır (PowerShell):
```
$env:EAS_NO_VCS=1
eas build -p android --profile production
```
- "Generate a new Android Keystore?" → **Yes** (imza anahtarını Expo güvenle saklar; kaybetme derdi yok).
- 15-25 dakika sürer. Bitince `.aab` dosyasının indirme bağlantısı çıkar.

Telefonda hızlıca denemek için (Play'e yüklemeden, APK):
```
eas build -p android --profile preview
```

## 4. Play Console'da uygulama
1. **Uygulama oluştur** → Ad: `Fısıltı: Sesli Kitap & E-Kitap` · Dil: Türkçe · Uygulama · Ücretsiz.
2. **Test → Dahili test** → Yeni sürüm → `.aab` dosyasını yükle → kendini test kullanıcısı olarak ekle.
3. **Mağaza girişi**: metinler `store/magaza-metinleri.md`, görseller `store/ekran-goruntuleri/` (android-1..7, play-feature).
4. **Uygulama içeriği** (sol menü, hepsini doldur):
   - Gizlilik politikası: `https://suleymankadamov.github.io/fisilti/gizlilik.html`
   - Hesap silme: `https://suleymankadamov.github.io/fisilti/hesap-silme.html`
   - Reklam: **Hayır** · Veri güvenliği: e-posta, ad, uygulama etkinliği toplanır; şifrelenir; silme talebi mümkün.
   - Hedef kitle: **13 yaş ve üzeri** (çocuk modu ebeveyn kontrollü; uygulama çocuklara yönelik değil).
   - İçerik derecelendirmesi anketi: kitap/eğitim, şiddet yok.

## 5. Ödeme (abonelik)
Play Console'da dahili test sürümü yüklendikten sonra `REVENUECAT.md` → "Google Play" bölümü.

## 6. Kapalı test (yeni kişisel hesaplarda zorunlu)
Google, yeni **kişisel** geliştirici hesaplarının üretime çıkmadan önce **kapalı test** yapmasını istiyor:
en az **12 test kullanıcısı**, **14 gün** boyunca uygulamayı yüklü tutmalı.
1. **Test → Kapalı test** → sürüm oluştur (aynı `.aab`) → test kullanıcılarını e-posta listesiyle ekle
   (arkadaşlar, aile, sınıf; Google hesapları olmalı).
2. Katılım bağlantısını onlara gönder, uygulamayı yüklesinler.
3. 14 gün sonra Play Console **Üretime erişim başvurusu** açılır.

## 7. Yayın
**Üretim → Yeni sürüm** → aynı `.aab` → incelemeye gönder. İlk inceleme birkaç gün sürebilir.
