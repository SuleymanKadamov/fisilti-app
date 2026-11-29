// =====================================================================
// SESLENDİRME BETİĞİ
// Veritabanındaki bölüm metinlerini yapay zeka sesleriyle MP3'e çevirir
// (öncelik: Gemini TTS [ücretsiz, kart istemez] → Google Cloud → Azure),
// "audio" deposuna yükler ve chapter_audio tablosuna kaydeder.
//
// Kullanım (proje klasöründe):
//   node scripts/generate-audio.mjs --dry                      → sadece kaç karakter olduğunu hesaplar (ücretsiz)
//   node scripts/generate-audio.mjs --book=pofuduk             → tek kitap, bütün diller ve sesler
//   node scripts/generate-audio.mjs --book=pofuduk --lang=tr --narrator=deniz
//   node scripts/generate-audio.mjs                            → bütün kitaplar (eksik olanlar)
//   ... --force                                                → var olanları da yeniden üretir (Gemini ile yapılmışları atlar; onları da istersen --again)
//   ... --first                                                → sadece 1. bölümler (ücretsiz bölümler, önce bunlar)
//   ... --one                                                  → her dilde sadece ilk anlatıcı (en ucuz başlangıç)
//   ... --max-chars=450000                                     → bu kadar karaktere gelince durur (ücretsiz kota: ayda 500.000)
//   node scripts/generate-audio.mjs --stories                  → ana sayfadaki hikâyelerin kısa seslendirmeleri
//
// Örnek başlangıç (ücretsiz kotaya sığar):  node scripts/generate-audio.mjs --first --one --max-chars=450000
//
// Gizli anahtarlar .env.audio dosyasından okunur (bu dosya GitHub'a GİTMEZ, uygulamaya GİRMEZ).
// =====================================================================
import { createClient } from '@supabase/supabase-js';
import { existsSync, readFileSync, writeFileSync } from 'node:fs';

// Anlatıcı → ses (anlatıcı kimlikleri src/data/books.ts içindeki NARRATORS ile aynı olmalı)
//   gemini: Gemini TTS sesi (GEMINI_API_KEY varsa kullanılır; Google AI Studio, ücretsiz katman, kart istemez)
//   google: Google Cloud "Chirp 3: HD" sesi (GOOGLE_TTS_KEY varsa kullanılır; Özbekçe yok)
//   voice:  Azure sesi (Google yoksa ya da Özbekçe için)
// Sesleri değiştirmek için: node scripts/generate-audio.mjs --voices --lang=tr  → Google'daki sesleri listeler
const VOICES = {
  tr: [
    { id: 'deniz', gemini: 'Kore', google: 'tr-TR-Chirp3-HD-Kore', voice: 'tr-TR-EmelNeural', rate: '-5%', speed: 0.95 },
    { id: 'kerem', gemini: 'Charon', google: 'tr-TR-Chirp3-HD-Charon', voice: 'en-US-BrianMultilingualNeural', rate: '-5%', speed: 0.95 },
    { id: 'elif', gemini: 'Aoede', google: 'tr-TR-Chirp3-HD-Aoede', voice: 'de-DE-SeraphinaMultilingualNeural', speed: 1.05 },
  ],
  en: [
    { id: 'emma', gemini: 'Aoede', google: 'en-US-Chirp3-HD-Aoede', voice: 'en-US-JennyNeural', rate: '-5%', speed: 0.95 },
    { id: 'james', gemini: 'Charon', google: 'en-GB-Chirp3-HD-Charon', voice: 'en-GB-RyanNeural' },
  ],
  uz: [
    { id: 'malika', voice: 'uz-UZ-MadinaNeural', rate: '-5%' },
    { id: 'jasur', voice: 'uz-UZ-SardorNeural' },
  ],
  ar: [
    { id: 'layla', gemini: 'Kore', google: 'ar-XA-Chirp3-HD-Kore', voice: 'ar-SA-ZariyahNeural', rate: '-5%', speed: 0.95 },
    { id: 'omar', gemini: 'Charon', google: 'ar-XA-Chirp3-HD-Charon', voice: 'ar-SA-HamedNeural' },
  ],
  es: [
    { id: 'lucia', gemini: 'Kore', google: 'es-ES-Chirp3-HD-Kore', voice: 'es-ES-ElviraNeural', rate: '-5%', speed: 0.95 },
    { id: 'mateo', gemini: 'Charon', google: 'es-ES-Chirp3-HD-Charon', voice: 'es-ES-AlvaroNeural' },
  ],
};
const XML_LANG = { tr: 'tr-TR', en: 'en-US', uz: 'uz-UZ', ar: 'ar-SA', es: 'es-ES' };
let MAX_CHUNK = 2500; // Azure tek istekte en fazla ~10 dk ses üretir; Google en fazla 5000 bayt metin alır

// ---------- ayarlar ----------
function loadEnv(file) {
  let text = '';
  try {
    text = readFileSync(file, 'utf8');
  } catch {
    console.error(`\n✘ ${file} bulunamadı. .env.audio.example dosyasını kopyalayıp doldur.\n`);
    process.exit(1);
  }
  const env = {};
  for (const line of text.split(/\r?\n/)) {
    const m = line.match(/^\s*([A-Z0-9_]+)\s*=\s*(.*)\s*$/);
    if (m) env[m[1]] = m[2].replace(/^["']|["']$/g, '');
  }
  return env;
}

const args = Object.fromEntries(
  process.argv.slice(2).map((a) => {
    const [k, v] = a.replace(/^--/, '').split('=');
    return [k, v ?? true];
  }),
);
const env = loadEnv('.env.audio');
const onlyAzure = !!args.azure; // --azure: Gemini/Google anahtarı olsa bile Azure kullan
const useGoogle = !onlyAzure && !!env.GOOGLE_TTS_KEY;
const useOR = !onlyAzure && !!env.OPENROUTER_API_KEY; // OpenRouter (ücretli, ucuz, hızlı): Gemini sesleri
const OR_MODEL = env.OPENROUTER_TTS_MODEL || 'google/gemini-3.8-flash-tts';
const useGemini = !onlyAzure && !useOR && !!env.GEMINI_API_KEY;
let GEMINI_MODEL = env.GEMINI_TTS_MODEL || 'gemini-3.1-flash-tts-preview';
const GEMINI_FALLBACK = 'gemini-2.5-flash-preview-tts'; // 3.1'in ücretsiz kotası biterse / yoksa bununla devam
for (const k of ['SUPABASE_URL', 'SUPABASE_SECRET_KEY']) {
  if (!env[k] && !args.voices) {
    console.error(`✘ .env.audio içinde ${k} eksik`);
    process.exit(1);
  }
}
if (!useOR && !useGemini && !useGoogle && !env.AZURE_SPEECH_KEY && !(args.stories && env.ELEVENLABS_API_KEY) && !args.dry && !args.voices) {
  console.error('✘ .env.audio içinde OPENROUTER_API_KEY, GEMINI_API_KEY, GOOGLE_TTS_KEY ya da AZURE_SPEECH_KEY olmalı');
  process.exit(1);
}

// Google'daki sesleri listele (hangi ses adları var?)
if (args.voices) {
  if (!useGoogle) {
    console.error('✘ GOOGLE_TTS_KEY yok');
    process.exit(1);
  }
  const lc = { tr: 'tr-TR', en: 'en-US', ar: 'ar-XA', es: 'es-ES' }[args.lang ?? 'tr'] ?? args.lang;
  const res = await fetch(`https://texttospeech.googleapis.com/v1/voices?languageCode=${lc}&key=${env.GOOGLE_TTS_KEY}`);
  const body = await res.json();
  if (!res.ok) {
    console.error('✘', body.error?.message ?? res.status);
    process.exit(1);
  }
  for (const v of body.voices ?? []) console.log(`${v.name.padEnd(40)} ${v.ssmlGender}`);
  process.exit(0);
}

const db = createClient(env.SUPABASE_URL, env.SUPABASE_SECRET_KEY, { auth: { persistSession: false } });

/** MP3 süresi (saniye): çerçeve başlıklarını sayar (hangi servisten gelirse gelsin doğru çalışır) */
function mp3Duration(buf) {
  const BR = { 1: [0, 32, 40, 48, 56, 64, 80, 96, 112, 128, 160, 192, 224, 256, 320], 2: [0, 8, 16, 24, 32, 40, 48, 56, 64, 80, 96, 112, 128, 144, 160] };
  const SR = { 3: [44100, 48000, 32000], 2: [22050, 24000, 16000], 0: [11025, 12000, 8000] };
  let i = 0;
  let sec = 0;
  if (buf.slice(0, 3).toString() === 'ID3') i = 10 + ((buf[6] & 0x7f) << 21 | (buf[7] & 0x7f) << 14 | (buf[8] & 0x7f) << 7 | (buf[9] & 0x7f));
  while (i + 4 <= buf.length) {
    if (buf[i] !== 0xff || (buf[i + 1] & 0xe0) !== 0xe0) { i++; continue; }
    const ver = (buf[i + 1] >> 3) & 3; // 3: MPEG1, 2: MPEG2, 0: MPEG2.5
    const br = BR[ver === 3 ? 1 : 2][(buf[i + 2] >> 4) & 15];
    const sr = SR[ver]?.[(buf[i + 2] >> 2) & 3];
    if (!br || !sr || ver === 1) { i++; continue; }
    const samples = ver === 3 ? 1152 : 576;
    const size = Math.floor((samples / 8) * br * 1000 / sr) + ((buf[i + 2] >> 1) & 1);
    sec += samples / sr;
    i += Math.max(size, 1);
  }
  return sec;
}

// ---------- yardımcılar ----------
const escapeXml = (s) => s.replace(/[<>&'"]/g, (c) => ({ '<': '&lt;', '>': '&gt;', '&': '&amp;', "'": '&apos;', '"': '&quot;' })[c]);
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));

/** Çok uzun paragrafı cümlelerden böler (tek parça Azure sınırını aşmasın) */
function splitLong(p) {
  if (p.length <= MAX_CHUNK) return [p];
  const out = [];
  let cur = '';
  for (const s of p.split(/(?<=[.!?…؟。])\s+/)) {
    if (cur && cur.length + s.length + 1 > MAX_CHUNK) {
      out.push(cur);
      cur = '';
    }
    // cümle bile çok uzunsa (noktasız şiir vb.) sert bölünür
    if (s.length > MAX_CHUNK) {
      for (let i = 0; i < s.length; i += MAX_CHUNK) out.push(s.slice(i, i + MAX_CHUNK));
      continue;
    }
    cur = cur ? `${cur} ${s}` : s;
  }
  if (cur) out.push(cur);
  return out;
}

/** Metni paragraflara göre, Azure sınırını aşmayan parçalara böler */
function chunks(body) {
  const paras = body.split(/\n\s*\n/).map((p) => p.trim()).filter(Boolean).flatMap(splitLong);
  const out = [];
  let cur = [];
  let len = 0;
  for (const p of paras) {
    if (len + p.length > MAX_CHUNK && cur.length) {
      out.push(cur);
      cur = [];
      len = 0;
    }
    cur.push(p);
    len += p.length;
  }
  if (cur.length) out.push(cur);
  return out;
}

/** Gemini'nin verdiği ham sesi (16 bit, 24 kHz, mono PCM) MP3'e çevirir */
let Mp3Encoder;
async function pcmToMp3(pcmBuf) {
  if (!Mp3Encoder) {
    try {
      ({ Mp3Encoder } = await import('@breezystack/lamejs'));
    } catch {
      console.error('\n✘ MP3 kodlayıcı yok. Önce şunu çalıştır:  npm install\n');
      process.exit(1);
    }
  }
  const pcm = new Int16Array(pcmBuf.buffer, pcmBuf.byteOffset, Math.floor(pcmBuf.length / 2));
  const enc = new Mp3Encoder(1, 24000, 48);
  const out = [];
  for (let i = 0; i < pcm.length; i += 1152) {
    const b = enc.encodeBuffer(pcm.subarray(i, i + 1152));
    if (b.length) out.push(Buffer.from(b));
  }
  const end = enc.flush();
  if (end.length) out.push(Buffer.from(end));
  return Buffer.concat(out);
}

class QuotaError extends Error {}

// Gemini metni "okunacak metin" olarak anlasın diye başına kısa bir talimat (talimat okunmaz, sadece üslubu belirler)
const GEMINI_STYLE = {
  tr: 'Read the following Turkish text aloud, word for word, as a warm and calm audiobook narrator:',
  en: 'Read the following English text aloud, word for word, as a warm and calm audiobook narrator:',
  ar: 'Read the following Arabic text aloud, word for word, as a warm and calm audiobook narrator:',
  es: 'Read the following Spanish text aloud, word for word, as a warm and calm audiobook narrator:',
  uz: 'Read the following Uzbek text aloud, word for word, as a warm and calm audiobook narrator:',
};

// Gemini bazen uzun parçalarda sebepsiz "SAFETY" deyip ses vermiyor. Çözüm: önce diğer modeli dene,
// olmazsa metni ikiye bölüp parça parça seslendir (MP3 parçaları uç uca eklenir).
function halve(paragraphs) {
  if (paragraphs.length > 1) {
    const m = Math.ceil(paragraphs.length / 2);
    return [paragraphs.slice(0, m), paragraphs.slice(m)];
  }
  const sent = paragraphs[0].match(/[^.!?…]+[.!?…]+["”’»)]*\s*|[^.!?…]+$/g) ?? [paragraphs[0]];
  if (sent.length > 1) {
    const m = Math.ceil(sent.length / 2);
    return [[sent.slice(0, m).join('').trim()], [sent.slice(m).join('').trim()]];
  }
  const t = paragraphs[0];
  const cut = t.lastIndexOf(' ', Math.floor(t.length / 2)) || Math.floor(t.length / 2);
  return [[t.slice(0, cut).trim()], [t.slice(cut).trim()]];
}

async function synthesizeGemini(lang, v, paragraphs, depth = 0) {
  const chars = paragraphs.join('').length;
  let r = await geminiOnce(lang, v, paragraphs, GEMINI_MODEL);
  if (r.audio) return r.audio;
  if (GEMINI_MODEL !== GEMINI_FALLBACK) {
    console.log(`   … ${GEMINI_FALLBACK} ile deneniyor`);
    r = await geminiOnce(lang, v, paragraphs, GEMINI_FALLBACK);
    if (r.audio) return r.audio;
  }
  if (chars > 300 && depth < 6) {
    console.log(`   … metin ikiye bölünüyor (${chars} karakter)`);
    const [a, b] = halve(paragraphs);
    return Buffer.concat([await synthesizeGemini(lang, v, a, depth + 1), await synthesizeGemini(lang, v, b, depth + 1)]);
  }
  throw new Error(`Gemini bu parçayı seslendirmedi (sebep: ${r.why}): "${paragraphs.join(' ').slice(0, 80)}…"`);
}

async function geminiOnce(lang, v, paragraphs, model) {
  const body = {
    contents: [{ parts: [{ text: `${GEMINI_STYLE[lang] ?? GEMINI_STYLE.en}\n\n${paragraphs.join('\n\n')}` }] }],
    generationConfig: { responseModalities: ['AUDIO'], speechConfig: { voiceConfig: { prebuiltVoiceConfig: { voiceName: v.gemini } } } },
  };
  let why = '?';
  let noAudio = 0;
  for (let attempt = 1; attempt <= 6; attempt++) {
    let res;
    try {
      res = await fetch(`https://generativelanguage.googleapis.com/v1beta/models/${model}:generateContent`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json', 'x-goog-api-key': env.GEMINI_API_KEY },
        body: JSON.stringify(body),
        signal: AbortSignal.timeout(240000),
      });
    } catch (e) {
      // internet kopması / zaman aşımı: biraz bekleyip tekrar dene
      console.log(`   … Gemini'ye bağlanılamadı (${e.cause?.code ?? e.cause?.message ?? e.name}), ${10 * attempt} sn sonra tekrar`);
      await sleep(10000 * attempt);
      continue;
    }
    const json = await res.json().catch(() => ({}));
    if (res.ok) {
      const data = json.candidates?.[0]?.content?.parts?.find((p) => p.inlineData)?.inlineData?.data;
      if (data) return { audio: pcmToMp3(Buffer.from(data, 'base64')) };
      const c = json.candidates?.[0];
      why = c?.finishReason ?? json.promptFeedback?.blockReason ?? '?';
      const said = c?.content?.parts?.map((p) => p.text).filter(Boolean).join(' ').slice(0, 120);
      console.log(`   … Gemini ses vermedi (sebep: ${why}${said ? `, yazdı: "${said}"` : ''})`);
      if (++noAudio >= 2) return { why }; // aynı metinde ısrar etme: model değiştir / metni böl
      await sleep(3000);
      continue;
    }
    const msg = json.error?.message ?? '';
    if (res.status === 429) {
      const details = JSON.stringify(json.error?.details ?? []);
      if (/PerDay|per day|daily/i.test(details + msg)) {
        if (model === GEMINI_MODEL && GEMINI_MODEL !== GEMINI_FALLBACK && !env.GEMINI_TTS_MODEL) {
          console.log(`   … ${GEMINI_MODEL} günlük ücretsiz kotası dolu, ${GEMINI_FALLBACK} modeline geçiliyor`);
          GEMINI_MODEL = GEMINI_FALLBACK;
          model = GEMINI_FALLBACK;
          continue;
        }
        throw new QuotaError(`Gemini günlük ücretsiz kota bitti (${model}: ${msg.split('\n')[0].slice(0, 160)}). Yarın aynı komutu çalıştır, kaldığı yerden devam eder.`);
      }
      const m = details.match(/"retryDelay":"(\d+)/);
      const wait = (m ? Number(m[1]) + 2 : 20 * attempt) * 1000;
      console.log(`   … Gemini dakikalık sınır, ${Math.round(wait / 1000)} sn bekleniyor`);
      await sleep(wait);
      continue;
    }
    if (res.status >= 500) {
      await sleep(5000 * attempt);
      continue;
    }
    throw new Error(`Gemini hata ${res.status}: ${msg}`);
  }
  return { why: why === '?' ? 'bağlantı/sunucu hatası' : why };
}

let orFormat = 'mp3';
async function synthesizeOpenRouter(lang, v, paragraphs) {
  for (let attempt = 1; attempt <= 6; attempt++) {
    let res;
    const fmt = orFormat;
    try {
      res = await fetch('https://openrouter.ai/api/v1/audio/speech', {
        method: 'POST',
        headers: { Authorization: `Bearer ${env.OPENROUTER_API_KEY}`, 'Content-Type': 'application/json', 'X-Title': 'Fisilti' },
        body: JSON.stringify({
          model: OR_MODEL,
          input: paragraphs.join('\n\n'),
          voice: v.gemini,
          instructions: `${GEMINI_STYLE[lang] ?? GEMINI_STYLE.en} (Read only the given text, nothing else.)`,
          response_format: fmt,
        }),
        signal: AbortSignal.timeout(300000),
      });
    } catch (e) {
      console.log(`   … OpenRouter'a bağlanılamadı (${e.cause?.code ?? e.cause?.message ?? e.name}), ${10 * attempt} sn sonra tekrar`);
      await sleep(10000 * attempt);
      continue;
    }
    if (res.ok) {
      const buf = Buffer.from(await res.arrayBuffer());
      if (buf.length < 1000) {
        console.log('   … OpenRouter boş ses döndürdü, tekrar deneniyor');
        await sleep(3000);
        continue;
      }
      return fmt === 'pcm' || /pcm|l16/i.test(res.headers.get('content-type') ?? '') ? pcmToMp3(buf) : buf;
    }
    const msg = (await res.text().catch(() => '')).slice(0, 300);
    if (res.status === 402) throw new QuotaError('OpenRouter bakiyen bitti. openrouter.ai/settings/credits → kredi yükle, sonra aynı komutu çalıştır.');
    if (res.status === 400 && fmt === 'mp3' && /format|mp3/i.test(msg)) {
      orFormat = 'pcm'; // bu model sadece ham ses veriyor: MP3'e biz çeviririz
      continue;
    }
    if (res.status === 429 || res.status >= 500) {
      console.log(`   … OpenRouter meşgul (${res.status}), ${10 * attempt} sn bekleniyor`);
      await sleep(10000 * attempt);
      continue;
    }
    throw new Error(`OpenRouter hata ${res.status}: ${msg}`);
  }
  throw new Error('OpenRouter 6 denemede ses vermedi');
}

async function synthesizeGoogle(lang, v, paragraphs) {
  const body = {
    input: { text: paragraphs.join('\n\n') },
    voice: { languageCode: v.google.split('-').slice(0, 2).join('-'), name: v.google },
    audioConfig: { audioEncoding: 'MP3', ...(v.speed && v.speed !== 1 ? { speakingRate: v.speed } : {}) },
  };
  for (let attempt = 1; attempt <= 5; attempt++) {
    const res = await fetch(`https://texttospeech.googleapis.com/v1/text:synthesize?key=${env.GOOGLE_TTS_KEY}`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(body),
    });
    if (res.ok) return Buffer.from((await res.json()).audioContent, 'base64');
    if (res.status === 429 || res.status >= 500) {
      const wait = 5000 * attempt;
      console.log(`   … Google meşgul (${res.status}), ${wait / 1000} sn bekleniyor`);
      await sleep(wait);
      continue;
    }
    const err = await res.json().catch(() => ({}));
    // bazı sesler hız ayarını desteklemeyebilir: hızsız tekrar dene
    if (res.status === 400 && body.audioConfig.speakingRate) {
      delete body.audioConfig.speakingRate;
      continue;
    }
    throw new Error(`Google hata ${res.status}: ${err.error?.message ?? ''}`);
  }
  throw new Error('Google 5 denemede yanıt vermedi');
}

async function synthesize(lang, v, paragraphs) {
  if (useOR && v.gemini) return synthesizeOpenRouter(lang, v, paragraphs);
  if (useGemini && v.gemini) return synthesizeGemini(lang, v, paragraphs);
  if (useGoogle && v.google) return synthesizeGoogle(lang, v, paragraphs);
  const inner = paragraphs.map(escapeXml).join('<break time="700ms"/>');
  const ssml =
    `<speak version="1.0" xmlns="http://www.w3.org/2001/10/synthesis" xml:lang="${XML_LANG[lang]}">` +
    `<voice name="${v.voice}"><prosody rate="${v.rate ?? '0%'}" pitch="${v.pitch ?? '0%'}">` +
    // çok dilli (Multilingual / HD) sesler başka dilde okurken dili açıkça söylemek gerekir
    (v.voice.startsWith(XML_LANG[lang]) ? inner : `<lang xml:lang="${XML_LANG[lang]}">${inner}</lang>`) +
    `</prosody></voice></speak>`;
  for (let attempt = 1; attempt <= 5; attempt++) {
    const res = await fetch(env.AZURE_TTS_URL || `https://${env.AZURE_SPEECH_REGION}.tts.speech.microsoft.com/cognitiveservices/v1`, {
      method: 'POST',
      headers: {
        'Ocp-Apim-Subscription-Key': env.AZURE_SPEECH_KEY,
        'Content-Type': 'application/ssml+xml',
        'X-Microsoft-OutputFormat': 'audio-24khz-48kbitrate-mono-mp3',
        'User-Agent': 'kitap-app-tts',
      },
      body: ssml,
    });
    if (res.ok) return Buffer.from(await res.arrayBuffer());
    if (res.status === 429 || res.status >= 500) {
      const wait = 5000 * attempt;
      console.log(`   … Azure meşgul (${res.status}), ${wait / 1000} sn bekleniyor`);
      await sleep(wait);
      continue;
    }
    throw new Error(`Azure hata ${res.status}: ${await res.text()}`);
  }
  throw new Error('Azure 5 denemede yanıt vermedi');
}

/** Sunucu tek seferde en fazla 1000 satır verir: hepsini sayfa sayfa çek */
async function all(make) {
  const out = [];
  for (let from = 0; ; from += 500) {
    const { data, error } = await make().range(from, from + 499);
    if (error) return { data: null, error };
    out.push(...data);
    if (data.length < 500) return { data: out, error: null };
  }
}

// ---------- ses denemesi: node scripts/generate-audio.mjs --sample ----------
// Azure'daki birkaç sesle aynı paragrafı okutur, ses-deneme/ klasörüne koyar (birkaç bin karakter, ücretsiz kotadan)
if (args.sample) {
  const { mkdirSync } = await import('node:fs');
  const lang = args.lang === 'uz' ? 'uz' : 'tr';
  const TEXT = {
    tr:
      'Şimdiye kadar tesadüf ettiğim insanlardan bir tanesi benim üzerimde belki en büyük tesiri yapmıştır. Aradan aylar geçtiği halde bir türlü bu tesirden kurtulamadım. ' +
      'Ne zaman kendimle başbaşa kalsam, Raif Efendinin saf yüzü, biraz dünyadan uzak, buna rağmen bir insana tesadüf ettikleri zaman şaşkınca tebessüm etmek istiyen bakışları gözlerimin önünde canlanıyor.',
    uz:
      'Solih maxdum bu kun odatdan tashqari yeshilib ketdi, masjiddan chiqib to‘g‘ri qassobning oldig‘a bordi, bir tangalik go‘sht, sakkiz pullik piyoz olib havlisiga keldi. ' +
      'Nigor oyim hozirg‘ina qizlarni ozod qo‘yub, ko‘krak bolasini bag‘rig‘a olg‘an edi.',
  }[lang];
  const CANDIDATES = {
    tr: [
      'tr-TR-EmelNeural',
      'en-US-AvaMultilingualNeural',
      'en-US-EmmaMultilingualNeural',
      'en-US-AndrewMultilingualNeural',
      'en-US-BrianMultilingualNeural',
      'de-DE-SeraphinaMultilingualNeural',
      'fr-FR-VivienneMultilingualNeural',
    ],
    uz: ['uz-UZ-MadinaNeural', 'uz-UZ-SardorNeural', 'en-US-AndrewMultilingualNeural', 'en-US-AvaMultilingualNeural', 'gemini:Kore', 'gemini:Charon'],
  }[lang];
  const dir = `ses-deneme/${lang === 'tr' ? 'azure' : lang}`;
  mkdirSync(dir, { recursive: true });
  for (const [i, name] of CANDIDATES.entries()) {
    const file = `${dir}/${i + 1}-${name.replace(/[:]/g, '-')}.mp3`;
    try {
      if (name.startsWith('gemini:')) {
        if (!env.GEMINI_API_KEY) continue;
        writeFileSync(file, await synthesizeGemini(lang, { gemini: name.slice(7) }, [TEXT]));
      } else writeFileSync(file, await synthesize(lang, { voice: name }, [TEXT]));
      console.log(`✔ ${file}`);
    } catch (e) {
      console.log(`✘ ${name}: ${e.message.slice(0, 140)}`);
    }
    await sleep(3200);
  }
  console.log(`\n${dir} klasöründeki dosyaları dinle, en beğendiğinin numarasını söyle.\n`);
  process.exit(0);
}

// ---------- hikâye seslendirmesi: node scripts/generate-audio.mjs --stories ----------
// Ana sayfadaki hikâyelerde (halkalar) okunan kısa metinleri seslendirir: soru–cevap + "İçinde neler dönüyor?".
// Her dilde ilk anlatıcının sesi kullanılır. Dosyalar "stories" deposuna narration/ altına yüklenir,
// uygulama narration/index.json listesine bakarak hangi kitabın sesi olduğunu bilir.
//   node scripts/generate-audio.mjs --stories --dry      → kaç karakter olduğunu gösterir
//   node scripts/generate-audio.mjs --stories            → eksik olanları üretir (metni değişenleri de yeniler)
//   ... --book=kurk-mantolu-madonna --lang=tr --force --max-chars=10000
// .env.audio'da ELEVENLABS_API_KEY varsa hikâye sesleri ElevenLabs (Eleven v3, sosyal medyadaki doğal sesler) ile üretilir.
//   İsteğe bağlı: ELEVENLABS_VOICE_TR / ELEVENLABS_VOICE_UZ / ELEVENLABS_VOICE_EN = ElevenLabs'ten seçtiğin sesin "Voice ID"si
if (args.stories) {
  const useEleven = !!env.ELEVENLABS_API_KEY;
  // varsayılan: ElevenLabs'in hazır sesleri (Eleven v3 her sesle Türkçe/Özbekçe/İngilizce konuşabilir)
  const elVoice = (lang) => env[`ELEVENLABS_VOICE_${lang.toUpperCase()}`] || env.ELEVENLABS_VOICE || 'JBFqnCBsd6RMkjVDRZzb';
  const elevenTTS = async (lang, paras) => {
    const r = await fetch(`https://api.elevenlabs.io/v1/text-to-speech/${elVoice(lang)}?output_format=mp3_44100_128`, {
      method: 'POST',
      headers: { 'xi-api-key': env.ELEVENLABS_API_KEY, 'Content-Type': 'application/json', Accept: 'audio/mpeg' },
      body: JSON.stringify({ text: paras.join('\n\n'), model_id: env.ELEVENLABS_MODEL || 'eleven_v3', language_code: lang }),
    });
    if (r.status === 401 || r.status === 402 || r.status === 429) {
      const msg = await r.text();
      throw new QuotaError(`ElevenLabs: ${r.status} ${msg.slice(0, 200)}`);
    }
    if (!r.ok) throw new Error(`ElevenLabs: ${r.status} ${(await r.text()).slice(0, 200)}`);
    return Buffer.from(await r.arrayBuffer());
  };
  const HOOKS = JSON.parse(readFileSync('src/data/storyHooks.json', 'utf8'));
  // uygulamadaki src/data/storyHooks.ts ile AYNI olmalı
  const hash = (s) => {
    let h = 0;
    for (let i = 0; i < s.length; i++) h = (h * 31 + s.charCodeAt(i)) | 0;
    return Math.abs(h);
  };
  const shortDesc = (text, max = 260) => {
    const t = text.trim();
    if (t.length <= max) return t;
    const cut = t.slice(0, max);
    const end = Math.max(cut.lastIndexOf('. '), cut.lastIndexOf('! '), cut.lastIndexOf('? '));
    return end > 80 ? cut.slice(0, end + 1) : `${cut.slice(0, cut.lastIndexOf(' '))}…`;
  };

  const { data: books, error: be } = await all(() => {
    let q = db.from('books').select('id, categories, description, kids_age_group').eq('published', true).order('id');
    if (args.book) q = q.eq('id', args.book);
    return q;
  });
  if (be) {
    console.error('✘ Kitaplar okunamadı:', be.message);
    process.exit(1);
  }
  const MAN = 'narration/index.json';
  let man = {};
  const dl = await db.storage.from('stories').download(MAN);
  if (!dl.error) man = JSON.parse(await dl.data.text());

  const langs = args.lang ? [args.lang] : ['tr', 'uz', 'en'];
  const todo = [];
  for (const b of books) {
    if (b.kids_age_group) continue; // çocuk kitapları hikâyelerde yok
    for (const lang of langs) {
      const v = VOICES[lang]?.[0];
      if (!v) continue;
      if (!useEleven && !((useGemini || useOR) && v.gemini) && !(useGoogle && v.google) && !env.AZURE_SPEECH_KEY) continue;
      // kanca: sadece kitaba özel kancası olanlar burada; türlerin hazır kancaları aşağıda BİR KEZ seslendirilir
      // (uygulama her gün kitaba farklı bir kanca seçer: src/data/storyHooks.ts → hookOfDay)
      const own = b.description?.[lang]; // başka dildeki açıklamayı bu dilin sesiyle okutma
      const parts = [];
      if (HOOKS.book[b.id]?.[lang]) parts.push(['hook', [HOOKS.book[b.id][lang].q, HOOKS.book[b.id][lang].a]]);
      if (own && shortDesc(own).length >= 40) parts.push(['inside', [shortDesc(own)]]);
      for (const [kind, paras] of parts) {
        const key = `${b.id}/${lang}-${kind}`;
        const sig = hash(paras.join('|') + (useEleven ? `|el:${elVoice(lang)}` : ''));
        if (!args.force && man[key]?.s === sig) continue;
        todo.push({ key, lang, v, paras, sig });
      }
    }
  }
  // türlerin hazır kancaları (her biri bir kez): anahtar "g-<tür>-<sıra>/<dil>-hook" — uygulamadaki hookOfDay ile aynı
  if (!args.book) {
    for (const [cat, list] of Object.entries(HOOKS.genre)) {
      list.forEach((h, i) => {
        for (const lang of langs) {
          const v = VOICES[lang]?.[0];
          if (!v || !h[lang]) continue;
          if (!useEleven && !((useGemini || useOR) && v.gemini) && !(useGoogle && v.google) && !env.AZURE_SPEECH_KEY) continue;
          const paras = [h[lang].q, h[lang].a];
          const key = `g-${cat}-${i}/${lang}-hook`;
          const sig = hash(paras.join('|') + (useEleven ? `|el:${elVoice(lang)}` : ''));
          if (!args.force && man[key]?.s === sig) continue;
          todo.push({ key, lang, v, paras, sig });
        }
      });
    }
  }
  // --max-chars: bu kadar karaktere gelince dur (ElevenLabs kotasını aşmamak için)
  const limit = args['max-chars'] ? Number(args['max-chars']) : Infinity;
  let sum = 0;
  const jobs = todo.filter((j) => (sum += j.paras.join(' ').length) <= limit);
  const chars = jobs.reduce((n, j) => n + j.paras.join(' ').length, 0);
  console.log(`\n${jobs.length} hikâye sesi üretilecek · ${chars.toLocaleString('tr-TR')} karakter · ${useEleven ? 'ElevenLabs' : 'mevcut anlatıcı sesleri'}`);
  if (args.dry) process.exit(0);
  let ok = 0;
  const saveMan = () => db.storage.from('stories').upload(MAN, Buffer.from(JSON.stringify(man)), { contentType: 'application/json', upsert: true, cacheControl: '300' });
  for (const j of jobs) {
    process.stdout.write(`→ ${j.key} … `);
    try {
      const mp3 = useEleven ? await elevenTTS(j.lang, j.paras) : await synthesize(j.lang, j.v, j.paras);
      const up = await db.storage.from('stories').upload(`narration/${j.key}.mp3`, mp3, { contentType: 'audio/mpeg', upsert: true, cacheControl: '86400' });
      if (up.error) throw new Error(`yüklenemedi: ${up.error.message} (önce 20261121000000_story_audio.sql çalıştırıldı mı?)`);
      man[j.key] = { d: Math.round(mp3Duration(mp3) * 10) / 10, s: j.sig };
      ok++;
      console.log(`✔ ${man[j.key].d} sn`);
      if (ok % 10 === 0) await saveMan();
    } catch (e) {
      console.log(`✘ ${e.message}`);
      if (e instanceof QuotaError) break;
    }
    await sleep(useEleven ? 300 : Number(env.TTS_DELAY_MS ?? (useOR ? 0 : useGemini ? 1000 : 3200)));
  }
  const fin = await saveMan();
  if (fin.error) console.log(`✘ liste yüklenemedi: ${fin.error.message}`);
  console.log(`\nBitti: ${ok}/${jobs.length} hikâye sesi yüklendi.\n`);
  process.exit(0);
}

// ---------- ana akış ----------
const { data: chapters, error } = await all(() => {
  let q = db.from('chapters').select('book_id, lang, idx, body').order('book_id').order('lang').order('idx');
  if (args.book) q = q.eq('book_id', args.book);
  if (args.lang) q = q.eq('lang', args.lang);
  if (args.first) q = q.eq('idx', 0);
  return q;
});
if (error) {
  console.error('✘ Bölümler okunamadı:', error.message);
  process.exit(1);
}
if (!chapters.length) {
  console.error('✘ Bölüm bulunamadı. Kitap kimliğini kontrol et (örn. --book=pofuduk).');
  process.exit(1);
}

const { data: existing } = await all(() => db.from('chapter_audio').select('book_id, lang, idx, narrator').order('path'));
const have = new Set((existing ?? []).map((e) => `${e.book_id}|${e.lang}|${e.idx}|${e.narrator}`));

// Gemini ile üretilen dosyaların listesi (bilgisayarda tutulur)
const DONE_FILE = 'scripts/gemini-sesler.json';
const geminiDone = new Set(existsSync(DONE_FILE) ? JSON.parse(readFileSync(DONE_FILE, 'utf8')) : []);

const jobs = [];
for (const c of chapters) {
  for (const v of (VOICES[c.lang] ?? []).slice(0, args.one ? 1 : undefined)) {
    if (args.narrator && v.id !== args.narrator) continue;
    if (!args.force && have.has(`${c.book_id}|${c.lang}|${c.idx}|${v.id}`)) continue;
    // --force: Gemini ile zaten yeniden yapılmışları tekrar yapma (eski Azure seslerini değiştirirken her gün aynı komut çalışsın)
    if (args.force && !args.again && geminiDone.has(`${c.book_id}/${c.lang}/${v.id}/${c.idx}.mp3`) && (useGemini || useOR) && v.gemini) continue;
    if (!((useGemini || useOR) && v.gemini) && !(useGoogle && v.google) && !env.AZURE_SPEECH_KEY) continue; // bu dil için ses servisi yok (örn. Özbekçe → Azure gerekir)
    jobs.push({ c, v });
  }
}

// karakter sınırı: sıradaki iş sınırı aşacaksa orada dur
const maxChars = args['max-chars'] ? Number(args['max-chars']) : Infinity;
let budget = 0;
const planned = [];
for (const j of jobs) {
  if (budget + j.c.body.length > maxChars) break;
  budget += j.c.body.length;
  planned.push(j);
}

const totalChars = planned.reduce((s, j) => s + j.c.body.length, 0);
const byLang = {};
for (const j of planned) byLang[j.c.lang] = (byLang[j.c.lang] ?? 0) + j.c.body.length;
console.log(`\n${planned.length} ses dosyası üretilecek · ${totalChars.toLocaleString('tr-TR')} karakter`);
for (const [l, n] of Object.entries(byLang)) console.log(`   ${l}: ${n.toLocaleString('tr-TR')} karakter`);
if (planned.length < jobs.length) console.log(`   (sınır yüzünden ${jobs.length - planned.length} dosya sonraki sefere kaldı)`);
// Gemini sesi: ~11,5 karakter = 1 sn ses, 1 sn ses = 25 token; 3.8 Flash TTS: 9 $ / 1M ses tokenı
const orCost = (geminiChars) => ((geminiChars / 11.5) * 25 * Number(env.OPENROUTER_PRICE_PER_M ?? 9)) / 1e6;
const geminiChars = planned.filter((j) => j.v.gemini).reduce((s, j) => s + j.c.body.length, 0);
console.log(useOR
  ? `OpenRouter (${OR_MODEL}): tahmini ~${orCost(geminiChars).toFixed(2)} $ (${Math.round(geminiChars / 11.5 / 3600)} saat ses). Özbekçe Azure ile.\n`
  : useGemini
  ? `Gemini TTS (${GEMINI_MODEL}): ücretsiz katman, kart yok. Günlük sınır dolarsa script durur, ertesi gün devam edersin. Özbekçe Azure ile.\n`
  : useGoogle
  ? `Google Chirp 3 HD: her ay ilk 1.000.000 karakter ücretsiz, sonrası ~30 $ / 1M (deneme kredisinden düşer). Özbekçe Azure ile.\n`
  : `Azure: ücretsiz katmanda ayda 500.000 karaktere kadar 0 $; ücretli katmanda ~${((totalChars / 1e6) * 16).toFixed(2)} $\n`);
if (args.dry) process.exit(0);

let done = 0;
let stop = false;
async function runJob({ c, v }) {
  const path = `${c.book_id}/${c.lang}/${v.id}/${c.idx}.mp3`;
  if (!PARALLEL_LOG) process.stdout.write(`→ ${path} … `);
  try {
    const parts = [];
    const gemini = (useGemini || useOR) && !!v.gemini;
    const google = !gemini && useGoogle && !!v.google;
    MAX_CHUNK = gemini ? 2500 : google ? 1500 : 2500; // Google: 5000 bayt (Türkçe/Arapça harfler 2 bayt sayılır); Gemini: ~5 dk ses
    for (const part of chunks(c.body)) {
      if (stop) return;
      parts.push(await synthesize(c.lang, v, part));
      await sleep(Number(env.TTS_DELAY_MS ?? (useOR && gemini ? 0 : gemini ? 1000 : google ? 400 : 3200))); // Azure ücretsiz katman: dakikada en fazla 20 istek
    }
    const mp3 = Buffer.concat(parts);
    const duration = mp3Duration(mp3);
    const up = await db.storage.from('audio').upload(path, mp3, { contentType: 'audio/mpeg', upsert: true });
    if (up.error) throw new Error(`Supabase'e yüklenemedi: ${up.error.message}`);
    const row = await db.from('chapter_audio').upsert({ book_id: c.book_id, lang: c.lang, idx: c.idx, narrator: v.id, path, duration_sec: duration });
    if (row.error) throw row.error;
    done++;
    if (gemini) {
      geminiDone.add(path);
      writeFileSync(DONE_FILE, JSON.stringify([...geminiDone].sort(), null, 1));
    }
    console.log(`${PARALLEL_LOG ? `✔ ${path} ` : '✔ '}${Math.round(duration)} sn  (${done}/${planned.length})`);
  } catch (e) {
    console.log(`${PARALLEL_LOG ? `✘ ${path} ` : '✘ '}${e.message}${e.cause ? ` (${e.cause.code ?? e.cause.message})` : ''}`);
    if (e instanceof QuotaError) stop = true;
  }
}
// OpenRouter'da aynı anda birkaç bölüm (çok daha hızlı biter); diğerlerinde sırayla
const PARALLEL = Math.max(1, Number(args.parallel ?? (useOR && args.lang !== 'uz' ? 4 : 1)));
const PARALLEL_LOG = PARALLEL > 1;
let next = 0;
await Promise.all(
  Array.from({ length: PARALLEL }, async () => {
    while (!stop && next < planned.length) await runJob(planned[next++]);
  }),
);
console.log(`\nBitti: ${done}/${planned.length} dosya yüklendi.\n`);
