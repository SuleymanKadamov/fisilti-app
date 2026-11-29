# Seslendirme (Google Chirp 3: HD)

Türkçe, İngilizce, İspanyolca ve Arapça kitaplar Google'ın en doğal sesleriyle (Chirp 3: HD) seslendirilir.
Özbekçe kitaplar Azure ile yapılır (rehber: `AZURE.md`).

## 1. Google Cloud hesabı (10 dakika)
1. https://console.cloud.google.com adresine git, Google hesabınla giriş yap.
2. Üstte **Ücretsiz deneyin / Start free** → ülke: Türkiye → kart bilgilerini gir.
   - Kart sadece kimlik doğrulaması için istenir. **90 gün geçerli 300 $ hediye kredi** verilir.
   - Sen "Ücretli hesaba geç" demedikçe karttan para çekilmez. Kredi ya da süre bitince servis sadece durur.
3. Üstteki proje seçiciden **Yeni proje** → adı: `fisilti` → Oluştur.

## 2. Ses servisini aç
1. Sol menü → **API'ler ve Hizmetler → Kitaplık**.
2. "**Cloud Text-to-Speech API**" ara → **Etkinleştir**.

## 3. API anahtarı al
1. **API'ler ve Hizmetler → Kimlik bilgileri → Kimlik bilgisi oluştur → API anahtarı**.
2. Çıkan anahtarın yanında **Anahtarı düzenle** → **API kısıtlamaları** → **Anahtarı kısıtla** → sadece **Cloud Text-to-Speech API**'yi seç → Kaydet.
   (Anahtar başkasının eline geçse bile sadece ses üretebilir.)
3. Anahtarı kopyala, proje klasöründeki `.env.audio` dosyasına yaz:
   ```
   GOOGLE_TTS_KEY=AIza...
   ```
   `.env.audio` yoksa `.env.audio.example` dosyasını kopyalayıp adını `.env.audio` yap, Supabase gizli anahtarını da doldur.

## 4. Sesleri dinle ve seç (isteğe bağlı)
```
node scripts/generate-audio.mjs --voices --lang=tr
```
Google'daki Türkçe sesleri listeler. Varsayılanlar:
- Deniz → `tr-TR-Chirp3-HD-Kore` (sakin kadın)
- Kerem → `tr-TR-Chirp3-HD-Charon` (derin erkek)
- Elif → `tr-TR-Chirp3-HD-Aoede` (enerjik kadın)

Değiştirmek istersen `scripts/generate-audio.mjs` dosyasının başındaki `VOICES` listesinde `google:` yazan adı değiştir.

## 5. Başlat
```
node scripts/generate-audio.mjs --dry --first --one          ← önce hesapla, hiçbir şey üretmez
node scripts/generate-audio.mjs --first --one                ← bütün kitapların 1. bölümleri, her dilde 1 ses
node scripts/generate-audio.mjs --book=kurk-mantolu-madonna --one   ← tek bir kitabın tamamı
```
- Script yapılanları atlar, istediğin zaman durdurup (Ctrl+C) sonra devam edebilirsin.
- Her ay ilk **1 milyon karakter ücretsiz**, sonrası 300 $ deneme kredisinden düşer (~30 $ / 1 milyon).
- 300 $ kredi yaklaşık **10 milyon karakter** eder. Bütün katalog (Özbekçe hariç, 1 anlatıcı) ~16 milyon.
  Önce en önemli kitapları yap; kalanlar sonraki ayların ücretsiz kotasıyla tamamlanır.
- Kredinin ne kadar kaldığını **Faturalandırma** sayfasında görebilirsin.
