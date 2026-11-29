// Çevrimdışı dinleme ve okuma: bölümlerin ses dosyalarını ve yazılarını telefonun uygulamaya özel klasörüne indirir.
// Bu klasöre başka uygulamalar erişemez. Abonelik bitince kilitli bölümler zaten çalmaz.
import { Directory, File, Paths } from 'expo-file-system';
import { Platform } from 'react-native';
import { getBook, type Lang } from '@/data/books';
import { chapterUnlocked, narratorFor, useApp } from '@/store';
import { audioKey, resolveSource } from './audio';
import { fetchBookTexts } from './catalog';

export const downloadSupported = Platform.OS !== 'web';

// indirilen kitap yazıları: belge klasörü/text/<kitap>/<dil>.json  →  { "0": "metin", "1": "..." }
const textFile = (bookId: string, lang: Lang) => new File(new Directory(Paths.document, 'text', bookId), `${lang}.json`);
const textCache = new Map<string, Record<number, string>>();

/** İndirilmiş bölüm yazısı (internet olmadan okumak için). Yoksa null. */
export async function readOfflineText(bookId: string, lang: Lang, idx: number): Promise<string | null> {
  if (!downloadSupported) return null;
  const key = `${bookId}:${lang}`;
  try {
    let texts = textCache.get(key);
    if (!texts) {
      const f = textFile(bookId, lang);
      if (!f.exists) return null;
      texts = JSON.parse(await f.text()) as Record<number, string>;
      textCache.set(key, texts);
    }
    return texts[idx] ?? null;
  } catch {
    return null;
  }
}

/** Kitabın açık bölümlerini indirir. İlerleme 0–1 arası bildirilir. */
export async function downloadBook(bookId: string, lang: Lang, onProgress?: (f: number) => void) {
  const s = useApp.getState();
  const book = getBook(bookId);
  const chapters = book?.editions[lang]?.chapters ?? [];
  const narrator = narratorFor(lang, s.narratorByLang[lang])?.id ?? '';
  const files: Record<string, string> = {};

  if (downloadSupported) {
    // 1) yazılar (hızlı, tek seferde): kilitli bölümler sunucudan zaten gelmez
    const texts = await fetchBookTexts(bookId, lang);
    if (texts && Object.keys(texts).length) {
      const dirT = new Directory(Paths.document, 'text', bookId);
      dirT.create({ intermediates: true, idempotent: true });
      const f = textFile(bookId, lang);
      if (f.exists) f.delete();
      f.create();
      await f.write(JSON.stringify(texts));
      textCache.set(`${bookId}:${lang}`, texts);
    }
    onProgress?.(0.1);
    // 2) sesler
    const dir = new Directory(Paths.document, 'audio', bookId, lang, narrator);
    dir.create({ intermediates: true, idempotent: true });
    for (let i = 0; i < chapters.length; i++) {
      if (!chapterUnlocked(s.subscription, i)) continue;
      const url = await resolveSource(bookId, lang, i, narrator, true);
      if (url) {
        const target = new File(dir, `${i}.mp3`);
        if (target.exists) target.delete();
        const saved = await File.downloadFileAsync(url, target);
        files[audioKey(bookId, lang, narrator, i)] = saved.uri;
      }
      onProgress?.(0.1 + (0.9 * (i + 1)) / chapters.length);
    }
  }

  const key = `${bookId}:${lang}`;
  useApp.setState((st) => ({
    downloads: st.downloads.includes(key) ? st.downloads : [...st.downloads, key],
    downloadFiles: { ...st.downloadFiles, ...files },
  }));
  return Object.keys(files).length;
}

/** İndirilen dosyaları siler */
export function removeDownload(bookId: string, lang: Lang) {
  const prefix = `${bookId}:${lang}:`;
  const st = useApp.getState();
  const rest: Record<string, string> = {};
  for (const [k, uri] of Object.entries(st.downloadFiles)) {
    if (k.startsWith(prefix)) {
      try {
        const f = new File(uri);
        if (f.exists) f.delete();
      } catch {
        // dosya zaten yoksa sorun değil
      }
    } else rest[k] = uri;
  }
  try {
    const f = textFile(bookId, lang);
    if (f.exists) f.delete();
  } catch {
    // yazı dosyası yoksa sorun değil
  }
  textCache.delete(`${bookId}:${lang}`);
  useApp.setState({ downloads: st.downloads.filter((k) => k !== `${bookId}:${lang}`), downloadFiles: rest });
}
