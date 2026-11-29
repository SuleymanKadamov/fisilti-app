# Sesli okuma kurulumu (Azure)

Öğrenci mailin gelince bu adımları sırayla yap. Toplam 15-20 dakika sürer.

## 1. Azure for Students hesabı
1. https://azure.microsoft.com/free/students adresine git.
2. **Start free** → okul mailinle giriş yap. Kart istemez, 100 $ kredi verir (12 ay geçerli).

## 2. Konuşma (Speech) servisi
1. https://portal.azure.com → üstteki arama kutusuna **Speech service** yaz → **Create**.
2. Ayarlar:
   - **Subscription:** Azure for Students
   - **Resource group:** Create new → `fisilti`
   - **Region:** `West Europe` (Türkiye'ye en yakın, Türkçe ve Özbekçe sesler var)
   - **Name:** `fisilti-ses` (benzersiz olmalı, olmazsa sonuna rakam ekle)
   - **Pricing tier:** `Free F0`. Ayda 500.000 karakter ücretsiz. Kotayı aşarsan o ay durur, para çekmez.
3. **Review + create** → **Create**. Bitince **Go to resource**.
4. Soldan **Keys and Endpoint**: **KEY 1**'i kopyala. **Location/Region** `westeurope` olmalı.

## 3. Anahtarları bilgisayara yaz
1. Proje klasöründe `.env.audio.example` dosyasını kopyala, adını `.env.audio` yap.
2. Doldur:
   ```
   SUPABASE_URL=https://obnybtvgsukufjgtlacl.supabase.co
   SUPABASE_SECRET_KEY=sb_secret_...   ← Supabase → Project Settings → API Keys → Secret keys
   AZURE_SPEECH_KEY=...                ← az önce kopyaladığın KEY 1
   AZURE_SPEECH_REGION=westeurope
   ```
   Bu dosya sadece senin bilgisayarında durur. Kimseye gönderme, GitHub'a yükleme. Uygulamaya da girmez.

## 4. Önce hesapla (ücretsiz, hiçbir şey üretmez)
```
node scripts/generate-audio.mjs --dry --first --one
```
Ekranda kaç dosya ve kaç karakter olacağı yazar.

## 5. Başlat
Önerilen sıra (her dilde 1 anlatıcı, önce 1. bölümler):
```
node scripts/generate-audio.mjs --first --one --max-chars=450000
```
- Bu ücretsiz kotanın içinde kalır. Kitapların 1. bölümleri sesli olur.
- Kalan ilk bölümler gelecek ay aynı komutla devam eder; script yapılanları atlar.
- Bilgisayar açık kalmalı. Her parça arasında 3 saniye bekler, çünkü ücretsiz katmanda dakikada en fazla 20 istek yapılabiliyor.

## Ne kadar tutar? (yaklaşık, 1 anlatıcı ile)

| Ne | Karakter | Ücretsiz katman | Ücretli (~15-16 $ / 1M) |
|---|---|---|---|
| Bütün kitapların 1. bölümleri | ~0,9 milyon | 2 ay | ~15 $ |
| Çocuk masalları (tamamı, 5 dil) | ~0,1 milyon | 1 ay | ~2 $ |
| Türkçe kitaplar (tamamı) | ~1,4 milyon | 3 ay | ~22 $ |
| Özbekçe kitaplar (tamamı) | ~1,1 milyon | 3 ay | ~18 $ |
| Bütün katalog | ~17 milyon | — | ~260 $ |

Öğrenci kredisi (100 $) yaklaşık 6 milyon karaktere yeter. Önerim:
1. Önce **ücretsiz katmanla** ilk bölümler ve çocuk masalları.
2. Sonra en çok dinlenen kitaplar, kitap kitap: `--book=kurk-mantolu-madonna --one`.
3. Bütün kataloğu seslendirmek için uygulama para kazanmaya başlayınca ücretli katmana (S0) geçeriz.

Ücretli katmana geçmek istersen: Speech kaynağı → **Pricing tier** → `Standard S0`. O zaman öğrenci kredisinden düşer.
