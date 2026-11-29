# Ödeme kurulumu (RevenueCat)

Kod hazır. Mağaza hesapları (Google Play / Apple) açılınca aşağıdaki adımları sırayla yap.
Anahtar girilmeden uygulama eskisi gibi çalışır, satın alma sadece telefonda taklit edilir.

## 1. RevenueCat hesabı
1. https://app.revenuecat.com adresinden ücretsiz hesap aç.
2. **Create project** → adı: `Fısıltı`.

## 2. Mağaza ürünleri (6 tane)
Her mağazada bu ürünleri oluştur. Ürün kimliğinde mutlaka `month`, `year` veya `family` geçmeli.

| Ürün kimliği | Plan | Fiyat | Deneme |
|---|---|---|---|
| `fisilti_year_trial` | Yıllık | 1.499,99 ₺ | 7 gün ücretsiz |
| `fisilti_month_trial` | Aylık | 359,99 ₺ (ilk 3 ay 179,99 ₺) | 7 gün ücretsiz |
| `fisilti_family_trial` | Aile | 459,99 ₺ | 7 gün ücretsiz |
| `fisilti_year` | Yıllık | 1.499,99 ₺ | yok |
| `fisilti_month` | Aylık | 359,99 ₺ (ilk 3 ay 179,99 ₺) | yok |
| `fisilti_family` | Aile | 459,99 ₺ | yok |

- **Apple:** 6 ürünün hepsini aynı abonelik grubunda oluştur (tablodaki gibi).
- **Google Play:** yapı farklı, aşağıdaki "Google Play" bölümüne bak (6 değil 3 abonelik).

Fiyatları değiştirirsen `src/lib/pricing.ts` dosyasını da aynı yap.

### Google Play
Play Console → **Para kazanma → Abonelikler** → 3 abonelik oluştur:

| Abonelik kimliği | Temel plan | Fiyat | Teklifler |
|---|---|---|---|
| `fisilti_year` | `yillik` (yıllık, otomatik yenilenen) | 1.499,99 ₺ | `deneme`: 7 gün ücretsiz (yeni müşteriler) |
| `fisilti_month` | `aylik` (aylık) | 359,99 ₺ | `deneme`: 7 gün ücretsiz + 3 ay 179,99 ₺ · `indirim`: sadece 3 ay 179,99 ₺ |
| `fisilti_family` | `aile` (aylık) | 459,99 ₺ | `deneme`: 7 gün ücretsiz |

Uygulama "7 gün ücretsiz başlat"ta deneme teklifini, "Hemen satın al"da ücretsiz dönemi olmayan seçeneği
(aylıkta `indirim`, diğerlerinde temel plan) kendisi seçer. Google Play'de ayrı "denemesiz" ürün gerekmez.

## 3. RevenueCat ayarları
1. **Entitlements** → `premium` oluştur ve 6 ürünün hepsini ekle.
   (Google Play ürünleri RevenueCat'te `fisilti_year:yillik` gibi görünür.)
2. **Offerings** → iki teklif oluştur:
   - `default` (Current olarak işaretle): paketler `$rc_annual` → year_trial, `$rc_monthly` → month_trial, `family` (Custom) → family_trial.
     Android'de bu paketlere Google Play ürünlerini bağla: `fisilti_year:yillik`, `fisilti_month:aylik`, `fisilti_family:aile`.
   - `direct` (sadece iOS): paketler `$rc_annual` → year, `$rc_monthly` → month, `family` → family
3. **API keys** → iOS ve Android "public" anahtarlarını `.env` dosyasına yaz:
   ```
   EXPO_PUBLIC_RC_IOS_KEY=appl_...
   EXPO_PUBLIC_RC_ANDROID_KEY=goog_...
   ```

## 4. Webhook (satın alma → sunucu)
1. Uzun ve rastgele bir gizli değer üret (en az 32 karakter).
2. Terminalde:
   ```
   npx supabase secrets set REVENUECAT_WEBHOOK_SECRET=<gizli-değer> --project-ref obnybtvgsukufjgtlacl
   npx supabase functions deploy revenuecat-webhook --project-ref obnybtvgsukufjgtlacl
   ```
3. RevenueCat → **Integrations → Webhooks**:
   - URL: `https://obnybtvgsukufjgtlacl.supabase.co/functions/v1/revenuecat-webhook`
   - Authorization header: `Bearer <gizli-değer>`
4. İsteğe bağlı: hesap değiştirmeleri (TRANSFER) için RevenueCat **Secret API key**'i sunucuya ekle:
   ```
   npx supabase secrets set REVENUECAT_API_KEY=sk_... --project-ref obnybtvgsukufjgtlacl
   ```
   Bu anahtar sadece sunucuda durur. Uygulamaya ve `.env` dosyasına asla yazma.

## 5. Test
Gerçek satın alma Expo Go'da çalışmaz. `YAYIN.md` adım 3'teki sürümü Play Console'da **dahili teste** yükle,
uygulamayı Play Store'dan (test bağlantısıyla) kur. Play Console → **Ayarlar → Lisans testi**'ne kendi
e-postanı ekle: test satın almalarında para çekilmez.

Anahtarları `.env`'ye yazdıktan sonra yeni sürüm (build) almayı unutma: anahtarlar sürüm alınırken uygulamaya girer.
