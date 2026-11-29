# [Uygulama Adı] — Sesli kitap ve e-kitap uygulaması

Expo (React Native) ile yazıldı. iOS ve Android'de telefon ve tablette çalışır.

- **Arayüz dili:** Türkçe (ana dil), English, Oʻzbekcha
- **Kitap dilleri:** Her kitap 5 dilde: Türkçe, English, Oʻzbekcha, العربية, Español

## Çalıştırma

```bash
npm install
npx expo start
```

Telefonda **Expo Go** ile QR kodu okut veya bilgisayarda `w` tuşuna bas.

`.env` dosyası yoksa uygulama **demo modunda** çalışır. Bu modda Google girişi yerine demo hesap açılır ve veriler sadece cihazda kalır.

---

## Neler var

| Özellik | Dosya |
|---|---|
| Karşılama + arayüz dili seçimi | `src/app/welcome.tsx` |
| Kayıt: Google ile giriş, fotoğraf, ad, doğum günü (13 yaş kontrolü), ilgi alanları | `src/app/signup.tsx` |
| Ana sayfa: seri, hedef, devam et, kategoriler, **Çocuk modu kartı** | `src/app/(tabs)/index.tsx` |
| Keşfet: 5 dilde arama, 11 kategori | `src/app/(tabs)/explore.tsx` |
| Kitap detayı: 3D açılan kitap, 5 okuma dili, anlatıcı, kilitli bölümler | `src/app/book/[id].tsx` |
| Oynatıcı + uyku zamanlayıcısı | `src/app/player.tsx` |
| Okuyucu + alıntı kaydet (bölüm/sayfa, not, koleksiyon), Arapça sağdan sola | `src/app/reader/[id].tsx` |
| Alıntılarım (koleksiyonlar) | `src/app/quotes.tsx` |
| Abonelik: aylık / yıllık / aile, **7 gün deneme** | `src/app/paywall.tsx` |
| Profil: fotoğraf değiştir, dil, haftalık özet, çıkış, hesabı sil | `src/app/(tabs)/profile.tsx` |
| Profiller: çocuk profili her planda ücretsiz, ek yetişkin profili Aile planı ister | `src/app/profiles.tsx` |
| Çocuk modu + birlikte oku | `src/app/kids/` |
| Çeviriler (3 dil) | `src/i18n/index.ts` |
| Kitaplar (örnek içerik) | `src/data/books.ts` |

**Çocuk modu nerede?** Ana sayfada aşağı kaydır, "Çocuk modu" kartına bas. Ya da Profil → Çocuk modu → Profil ekle → Çocuk.

---

## Güvenlik — neler yapıldı

| Tehdit | Önlem |
|---|---|
| Başkasının verisini okuma/değiştirme | Her tabloda **Row Level Security**. Herkes sadece kendi satırını görür. Testlerle doğrulandı (`npm run test:db`) |
| Kendine bedava abonelik verme | Abonelik tablosuna uygulama **yazamaz**. Sadece RevenueCat webhook'u (sunucu) yazar. Kilitli bölümler veritabanı seviyesinde kilitli |
| Şifre çalınması | Şifre yok, Google ile giriş. **PKCE** akışı kullanılıyor |
| Telefondaki oturumun çalınması | Oturum anahtarları iOS Keychain / Android Keystore'da (şifreli kasa) |
| Gizli anahtarın sızması | Uygulamada sadece herkese açık "anon" anahtarı var. `service_role` sadece sunucu fonksiyonlarında. `.env` dosyaları GitHub'a gitmez |
| Sahte e-posta yazma | E-posta adresi veritabanında her zaman Google'dan gelen gerçek adresle değiştirilir |
| Başkasının fotoğrafını değiştirme | Herkes sadece kendi klasörüne yükleyebilir, en fazla 2 MB, sadece resim |
| Çocuğun PIN'i tahmin etmesi | PIN düz metin değil, **tuzlanmış SHA-256** olarak saklanıyor. 5 yanlış denemeden sonra 30 sn, sonra 60 sn… bekleme |
| 13 yaş altı hesap | Hem uygulama hem veritabanı reddeder (KVKK/COPPA). Çocuklar ebeveyn hesabındaki çocuk profilini kullanır |
| Webhook/cron sahteciliği | Gizli anahtar sabit sürede karşılaştırılıyor, 24 karakterden kısa anahtarla fonksiyon çalışmıyor |
| Hesap silme hakkı | "Hesabımı sil" tüm veriyi kalıcı siler (App Store zorunluluğu) |

---

## 2. aşama: Sunucuyu bağlama (Supabase)

Bunu bir kere yapman yeterli. Hepsi ücretsiz planlarda başlar.

### 1. Supabase projesi
1. https://supabase.com adresinde hesap aç ve yeni bir proje oluştur (bölge: Frankfurt).
2. **Project Settings → API** bölümünden `Project URL` ve `anon public` anahtarını kopyala.
3. Proje klasöründe `.env.example` dosyasının adını `.env` yap ve iki değeri yapıştır.

### 2. Veritabanı
```bash
npx supabase login
npx supabase link --project-ref PROJE_KODUN
npm run test:db                 # önce bilgisayarında güvenlik testleri
npx supabase db push            # tabloları ve güvenlik kurallarını yükler
```
Örnek kitapları yüklemek için Supabase panelinde **SQL Editor**'ü aç, `supabase/seed.sql` içeriğini yapıştır ve **Run**'a bas.

### 3. Google ile giriş
1. https://console.cloud.google.com adresinde **APIs & Services → Credentials → OAuth client ID → Web application** oluştur.
2. "Authorized redirect URIs" kısmına şunu ekle: `https://PROJE_KODUN.supabase.co/auth/v1/callback`
3. Supabase paneli → **Authentication → Providers → Google** → Client ID ve Secret'ı yapıştır, aç.
4. **Authentication → URL Configuration → Redirect URLs** kısmına `kitapapp://auth/callback` ekle. Expo Go ile denerken `exp://**` adresini de ekle.

### 4. Doğum günü e-postası
1. https://resend.com adresinde hesap aç, alan adını doğrula ve bir API anahtarı al.
2. `supabase/.env.example` dosyasını `supabase/.env` olarak kopyala ve doldur.
3. Şu komutları çalıştır:
```bash
npx supabase secrets set --env-file supabase/.env
npx supabase functions deploy birthday-emails
npx supabase functions deploy delete-account
npx supabase functions deploy revenuecat-webhook
```
4. Supabase paneli → **SQL Editor**'de bir kere şunu çalıştır (zamanlayıcı bu bilgileri okur):
```sql
select vault.create_secret('https://PROJE_KODUN.supabase.co', 'project_url');
select vault.create_secret('supabase/.env içindeki CRON_SECRET', 'cron_secret');
```
Bundan sonra her sabah 09:00'da (İstanbul) o gün doğum günü olanlara 3 dilde "İyi ki doğdun" e-postası gider. Aynı kişiye bir yılda tek e-posta gider.

> E-posta neden Gmail'den değil de Resend'den? Gmail hesabından toplu otomatik e-posta göndermek Google kurallarına aykırı, hesap kapanır ve e-postalar spama düşer. Resend kendi alan adınla gönderir ve e-posta kullanıcının Gmail kutusuna düzgünce ulaşır.

---

## Hâlâ GEÇİCİ olanlar (kodda `GEÇİCİ` diye işaretli)

- **Ses:** İlerleme sanal sayılıyor. Sıradaki adım: `expo-audio` ve yapay zeka seslendirmesi.
- **Ödeme:** RevenueCat bağlanacak. Sunucu tarafı (`revenuecat-webhook`) hazır, uygulama tarafı kaldı.
- **Fiyatlar:** `src/app/paywall.tsx` dosyasında `[FİYAT]` yazıyor.
- **Admin paneli:** Kitapları web'den yüklemek için yapılacak.

Test için: Profil → "Uygulamayı sıfırla" (demo modunda).
