// E-kitap okuyucu: Gündüz/Sepya/Gece, yazı boyutu, kelimeye basılı tut → istediğin yere kadar seç → alıntı kaydet.
// Basılı kitap gibi sayfa numarası, tam kaldığı yerden devam, içindekiler / sayfaya git, ilerleme kutlamaları.
import { router, useLocalSearchParams } from 'expo-router';
import React, { memo, useCallback, useEffect, useImperativeHandle, useMemo, useRef, useState } from 'react';
import { ActivityIndicator, AppState, Platform, Pressable, ScrollView, type ScrollViewInstance, Text, TextInput, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { FinishStamp } from '@/components/FinishStamp';
import { KeyholeMark } from '@/components/Keyhole';
import { ShareQuoteSheet } from '@/components/QuoteShare';
import { Button, Icon, IconButton, Progress, Sheet, T, Tap } from '@/components/ui';
import { type Edition, getBook, isRtl, type Lang, pickLang } from '@/data/books';
import { type TKey, translate, useT } from '@/i18n';
import { fetchChapterText } from '@/lib/catalog';
import { readOfflineText } from '@/lib/downloads';
import { pageTurn, press, success } from '@/lib/haptics';
import { cheer } from '@/lib/mascot';
import { bookFrac, bookPages, chapterPages, chapterStart, locatePage, pageAt, READ_WPM } from '@/lib/pages';
import { chapterUnlocked, flushSave, type Quote, useActiveProfile, useApp } from '@/store';
import { colors, fonts, readerThemes, type ReaderThemeKey } from '@/theme';

// Bölüm metnini kelimelere ayırır: her kelimenin bölüm içindeki yeri (karakter aralığı) bilinir
type Word = { i: number; text: string; start: number; end: number; para: number };
function tokenize(chapterText: string) {
  const paras: { tokens: (Word | string)[] }[] = [];
  const words: Word[] = [];
  let offset = 0;
  chapterText.split('\n\n').forEach((p, pi) => {
    const tokens: (Word | string)[] = [];
    let local = 0;
    for (const part of p.split(/(\s+)/)) {
      if (!part) continue;
      if (/^\s+$/.test(part)) tokens.push(part);
      else {
        const w: Word = { i: words.length, text: part, start: offset + local, end: offset + local + part.length, para: pi };
        words.push(w);
        tokens.push(w);
      }
      local += part.length;
    }
    paras.push({ tokens });
    offset += p.length + 2;
  });
  return { paras, words };
}
const cleanQuote = (x: string) => x.trim().replace(/^["“”«»(]+|["“”«»)]+$/g, '').trim();
/** okuyucuyla son ilgilenme anını kaydeder */
const touch = (r: { current: number }) => {
  r.current = Date.now();
};
const THEME_LABEL: Record<ReaderThemeKey, TKey> = { gunduz: 'reader.day', sepya: 'reader.sepia', gece: 'reader.night' };

type ParaProps = {
  tokens: (Word | string)[];
  lo: number; // seçim bu paragrafa değmiyorsa -1
  hi: number;
  saved: string; // altı çizili (kayıtlı alıntı) kelimelerin numaraları, virgülle
  fontSize: number;
  fg: string;
  highlight: string;
  accent: string;
  rtl: boolean;
  selecting: boolean;
  onLong: (i: number) => void;
  onTap: (i: number) => void;
};
/** Tek paragraf. Ayrı ve "memo"lu: kaydırırken ya da seçim değişince sadece etkilenen paragraf yeniden çizilir */
const Para = memo(function Para({ tokens, lo, hi, saved, fontSize, fg, highlight, accent, rtl, selecting, onLong, onTap }: ParaProps) {
  const savedSet = saved ? new Set(saved.split(',').map(Number)) : null;
  const isSaved = (w: Word) => !!savedSet?.has(w.i);
  const tapWord = selecting || Platform.OS === 'web'; // web'de basılı tutma yok: orada ilk dokunuş seçimi başlatır
  return (
    <Text style={{ fontFamily: rtl ? undefined : fonts.reading, fontSize, lineHeight: fontSize * 1.7, color: fg, textAlign: rtl ? 'right' : 'left', writingDirection: rtl ? 'rtl' : 'ltr' }}>
      {tokens.map((tok, ti) => {
        if (typeof tok === 'string') {
          // kelimeler arası boşluk da seçimin içindeyse boyanır
          const prev = tokens[ti - 1] as Word | undefined;
          const next = tokens[ti + 1] as Word | undefined;
          const inSel = !!prev && prev.i >= lo && prev.i < hi;
          const und = !inSel && !!prev && !!next && typeof next !== 'string' && isSaved(prev) && isSaved(next);
          if (!inSel && !und) return tok;
          return (
            <Text key={ti} style={{ backgroundColor: inSel ? highlight : 'transparent', textDecorationLine: und ? 'underline' : 'none', textDecorationColor: accent }}>
              {tok}
            </Text>
          );
        }
        const inSel = tok.i >= lo && tok.i <= hi;
        const und = !inSel && isSaved(tok);
        return (
          <Text
            key={ti}
            onLongPress={() => onLong(tok.i)}
            onPress={tapWord ? () => onTap(tok.i) : undefined}
            suppressHighlighting
            style={inSel || und ? { backgroundColor: inSel ? highlight : 'transparent', textDecorationLine: und ? 'underline' : 'none', textDecorationColor: accent } : undefined}
          >
            {tok.text}
          </Text>
        );
      })}
    </Text>
  );
});

export type PageBarHandle = { set: (frac: number) => void };
/**
 * Alt çubuktaki "Sayfa 47 / 312 · bölümde ~6 dk" ve kitap ilerleme çubuğu.
 * Kendi durumunu tutar: kaydırırken bütün okuyucu değil sadece bu küçük parça yeniden çizilir.
 */
function PageBar({ ref, ed, chapter, chapterWords, fg, muted, chip, accent, onOpen }: {
  ref?: React.Ref<PageBarHandle>;
  ed: Edition;
  chapter: number;
  chapterWords: number;
  fg: string;
  muted: string;
  chip: string;
  accent: string;
  onOpen: () => void;
}) {
  const t = useT();
  const [frac, setFrac] = useState(0);
  useImperativeHandle(ref, () => ({ set: (f: number) => setFrac((old) => (Math.abs(old - f) < 0.004 ? old : f)) }), []);
  const total = bookPages(ed);
  const page = pageAt(ed, chapter, frac);
  const minLeft = Math.max(1, Math.round(((1 - frac) * chapterWords) / READ_WPM));
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={`${t('reader.pageOf', { n: page, total })}. ${t('reader.contents')}`}
      onPress={onOpen}
      style={{ flex: 1, minHeight: 44, justifyContent: 'center', gap: 6 }}
    >
      <View style={{ flexDirection: 'row', alignItems: 'baseline', justifyContent: 'space-between', gap: 8 }}>
        <Text numberOfLines={1} style={{ fontFamily: fonts.bodySemi, fontSize: 12, color: fg, fontVariant: ['tabular-nums'] }}>
          {t('reader.pageOf', { n: page, total })}
        </Text>
        {chapterWords > 0 && (
          <Text numberOfLines={1} style={{ fontFamily: fonts.body, fontSize: 11, color: muted, flexShrink: 1 }}>
            {t('reader.minLeft', { n: minLeft })}
          </Text>
        )}
      </View>
      <Progress value={bookFrac(ed, chapter, frac)} color={accent} track={chip} />
    </Pressable>
  );
}

/** Bölüm metni → kelimeler ve paragraf aralıkları (metin değişmedikçe yeniden hesaplanmaz) */
function useTokens(chText: string) {
  return useMemo(() => {
    const tk = tokenize(chText);
    const paraSpan = tk.paras.map((p) => {
      const ws = p.tokens.filter((x): x is Word => typeof x !== 'string');
      return ws.length ? [ws[0].i, ws[ws.length - 1].i] : [-1, -1];
    });
    return { ...tk, paraSpan };
  }, [chText]);
}

/** Kayıtlı alıntıların bu bölümde geçtiği kelimeler → paragraf başına "3,4,5" (altı çizili gösterilir) */
function useSavedByPara(allQuotes: Quote[], pid: string, bookId: string, lang: Lang, chapter: number, chText: string, paras: { tokens: (Word | string)[] }[], words: Word[]) {
  return useMemo(() => {
    const ranges = allQuotes
      .filter((q) => q.profileId === pid && q.bookId === bookId && q.lang === lang && q.chapter === chapter)
      .map((q) => {
        const at = chText.indexOf(q.text);
        return at < 0 ? null : [at, at + q.text.length];
      })
      .filter((r): r is number[] => !!r);
    if (!ranges.length) return paras.map(() => '');
    const per: number[][] = paras.map(() => []);
    for (const w of words) if (ranges.some(([a, b]) => w.start < b && w.end > a)) per[w.para].push(w.i);
    return per.map((x) => x.join(','));
  }, [allQuotes, pid, bookId, lang, chapter, chText, paras, words]);
}

type Range = { a: number; b: number | null } | null;
/** Alıntı seçimi: basılı tut → başla · seçim açıkken dokun → bitiş (aynı kelimeye tekrar dokunmak kapatır) · web'de ilk dokunuş başlatır */
function useSelection() {
  const [range, setRange] = useState<Range>(null);
  const onLong = useCallback((i: number) => {
    press();
    setRange({ a: i, b: null });
  }, []);
  const onTap = useCallback((i: number) => {
    setRange((r) => {
      if (!r) return Platform.OS === 'web' ? { a: i, b: null } : r;
      if (r.b === null && i === r.a) return null;
      return { a: r.a, b: i };
    });
  }, []);
  return [range, setRange, onLong, onTap] as const;
}

export default function Reader() {
  const { id, lang: langParam } = useLocalSearchParams<{ id: string; lang?: Lang }>();
  const t = useT();
  const book = getBook(String(id));
  const uiLang = useApp((s) => s.uiLang);
  const profile = useActiveProfile();
  const pid = profile?.id ?? '_';
  // kayıtlı yer sadece açılışta okunur (kaydırırken yer kaydedildikçe ekran yeniden çizilmesin)
  const [saved] = useState(() => useApp.getState().progress[pid]?.[id]);
  const reader = useApp((s) => s.reader);
  const sub = useApp((s) => s.subscription);
  const allQuotes = useApp((s) => s.quotes);
  const collections = useApp((s) => s.collections);
  const finished = useApp((s) => s.finished[pid]?.[String(id)]);
  const { setReader, setReadingPosition, saveQuote, addCollection, play, markFinished, setReadFrac, setMilestone, addPages } = useApp.getState();

  const lang = book ? pickLang(book, (langParam as Lang) ?? uiLang) : 'tr';
  const ed = book?.editions[lang];
  const [chapter, setChapter] = useState(() => (saved?.lang === lang ? saved.chapter : 0));
  const [settingsOpen, setSettingsOpen] = useState(false);
  const [sel, setSel] = useState<{ text: string; page: number } | null>(null);
  const [range, setRange, onLong, onTap] = useSelection(); // seçilen kelimeler: başlangıç → bitiş
  const [sharing, setSharing] = useState<Quote | null>(null);
  const [picked, setPicked] = useState<string[]>([]);
  const [note, setNote] = useState('');
  const [newColl, setNewColl] = useState<string | null>(null);
  const [contentsOpen, setContentsOpen] = useState(false);
  const [gotoText, setGotoText] = useState('');
  const [toast, setToast] = useState<string | null>(null);
  const scrollRef = useRef<ScrollViewInstance>(null);
  const viewRef = useRef({ h: 0, content: 0, y: 0 }); // okuma alanı, metin yüksekliği ve kaydırma yeri
  const barRef = useRef<PageBarHandle>(null);
  // açılınca / bölüm değişince gidilecek yer (bölüm içi oran). null = bekleyen yok
  const restoreRef = useRef<number | null>(saved?.lang === lang && saved.chapter === chapter ? (saved.frac ?? 0) : 0);
  const announceRef = useRef(true); // ilk açılışta "kaldığın yerden devam" de
  const maxPageRef = useRef(0); // bu oturumda ulaşılan en ileri sayfa (okunan sayfa sayımı için)
  const saveTimer = useRef<ReturnType<typeof setTimeout> | null>(null);
  const fracRef = useRef(0);
  const [fetched, setFetched] = useState<Record<string, string>>({}); // sunucudan sonradan gelen bölüm metinleri
  const textKey = `${id}:${lang}:${chapter}`;
  const needsText = !!ed && !ed.chapters[chapter]?.text && chapterUnlocked(sub, chapter) && fetched[textKey] === undefined;
  useEffect(() => {
    if (!needsText) return;
    // önce telefona indirilmiş yazıya bak (internetsiz okuma), yoksa sunucudan getir
    readOfflineText(String(id), lang, chapter)
      .then((local) => local ?? fetchChapterText(String(id), lang, chapter))
      .then((body) => setFetched((f) => ({ ...f, [textKey]: body ?? '' })));
  }, [needsText, id, lang, chapter, textKey]);

  // okuma süresi: son 2 dakikada sayfayla ilgilendiysen her 15 sn sayılır (açık unutulan ekran sayılmaz)
  const lastActive = useRef(0);
  useEffect(() => {
    lastActive.current = Date.now();
    const iv = setInterval(() => {
      if (AppState.currentState === 'active' && Date.now() - lastActive.current < 120_000) useApp.getState().addReadingTime(15);
    }, 15_000);
    return () => clearInterval(iv);
  }, []);

  useEffect(() => {
    touch(lastActive);
    if (book) setReadingPosition(book.id, lang, chapter);
  }, [book, lang, chapter, setReadingPosition]);

  // çıkarken son yeri hemen kaydet
  useEffect(
    () => () => {
      if (saveTimer.current) clearTimeout(saveTimer.current);
      if (book) useApp.getState().setReadFrac(book.id, fracRef.current);
    },
    [book],
  );
  // uygulama arka plana geçince / kapatılınca da yer kaybolmasın: hemen kaydet ve diske yaz
  useEffect(() => {
    if (!book) return;
    const sub = AppState.addEventListener('change', (st) => {
      if (st === 'active') return;
      if (saveTimer.current) clearTimeout(saveTimer.current);
      saveTimer.current = null;
      useApp.getState().setReadFrac(book.id, fracRef.current);
      flushSave();
    });
    return () => sub.remove();
  }, [book]);

  // bilgi baloncuğu kısa süre sonra kaybolsun
  useEffect(() => {
    if (!toast) return;
    const id = setTimeout(() => setToast(null), 2600);
    return () => clearTimeout(id);
  }, [toast]);

  const ch = ed?.chapters[chapter];
  const chText = ch ? ch.text || fetched[textKey] || '' : '';
  const { paras, words, paraSpan } = useTokens(chText);
  // --- konum: kaydırma oranı ↔ sayfa ---
  const curFrac = () => {
    const v = viewRef.current;
    const max = v.content - v.h;
    return max > 0 ? Math.max(0, Math.min(1, v.y / max)) : 0;
  };
  // bekleyen "şuraya git" isteğini uygula (metin yüklenip yüksekliği belli olunca)
  const applyRestore = () => {
    const want = restoreRef.current;
    const v = viewRef.current;
    if (want === null || !ed || !chText || !v.h || !v.content) return;
    restoreRef.current = null;
    const y = Math.max(0, (v.content - v.h) * want);
    v.y = y;
    scrollRef.current?.scrollTo({ y, animated: false });
    // yeni bölümün yerleşimi bir kare sonra bitebiliyor: aynı yere bir kez daha git
    setTimeout(() => scrollRef.current?.scrollTo({ y, animated: false }), 60);
    fracRef.current = want;
    barRef.current?.set(want);
    const pg = pageAt(ed, chapter, want);
    maxPageRef.current = pg;
    if (announceRef.current && want > 0.02) setToast(t('reader.resumed', { n: pg }));
    announceRef.current = false;
  };
  // bölüm/metin değişince bekleyen "şuraya git" isteğini uygula (yükseklik değişmese bile)
  useEffect(() => {
    const id = requestAnimationFrame(() => applyRestore());
    return () => cancelAnimationFrame(id);
    // eslint-disable-next-line react-hooks/exhaustive-deps -- sadece bölüm/metin değişince çalışsın
  }, [textKey, chText]);
  // basılı kitap gibi sayfa sınırları: metnin içinde, sayfanın bittiği paragrafın altına "— 47 —"
  const pageBreaks = useMemo(() => {
    const m = new Map<number, number>();
    if (!ed || !words.length) return m;
    const n = chapterPages(ed, chapter);
    const start = chapterStart(ed, chapter);
    for (let k = 1; k < n; k++) {
      const w = words[Math.min(words.length - 1, Math.round((k * words.length) / n) - 1)];
      if (w) m.set(w.para, start + k - 1);
    }
    m.set(words[words.length - 1].para, start + n - 1); // bölümün son sayfası
    return m;
  }, [ed, chapter, words]);
  const savedByPara = useSavedByPara(allQuotes, pid, String(id), lang, chapter, chText, paras, words);

  // kayıtlı bölüm artık yoksa (katalog değiştiyse) ilk bölümden aç
  if (book && ed && ed.chapters.length > 0 && !ed.chapters[chapter]) {
    setChapter(0);
    return null;
  }
  if (!book || !ed || !ed.chapters.length) return null;
  const th = readerThemes[reader.theme];
  const rtl = isRtl(lang);
  if (!ch) return null;

  const lo = range ? Math.min(range.a, range.b ?? range.a) : -1;
  const hi = range ? Math.max(range.a, range.b ?? range.a) : -1;
  const selectedText = range ? cleanQuote(chText.slice(words[lo].start, words[hi].end).replace(/\n\n/g, '\n')) : '';

  const onPosition = (y: number) => {
    viewRef.current.y = y;
    const frac = curFrac();
    fracRef.current = frac;
    barRef.current?.set(frac);
    // yeri biraz bekleyerek kaydet (her kaydırmada depoya yazma)
    if (!saveTimer.current)
      saveTimer.current = setTimeout(() => {
        saveTimer.current = null;
        setReadFrac(book.id, fracRef.current);
      }, 700);
    // ileri okunan sayfalar ve kitap dilimi kutlamaları (atlamalar sayılmaz)
    const pg = pageAt(ed, chapter, frac);
    if (restoreRef.current === null && pg > maxPageRef.current) {
      const gained = pg - maxPageRef.current;
      maxPageRef.current = pg;
      if (gained <= 2) {
        addPages(gained);
        const bf = bookFrac(ed, chapter, frac);
        const ms = bf >= 0.75 ? 3 : bf >= 0.5 ? 2 : bf >= 0.25 ? 1 : 0;
        const had = useApp.getState().progress[pid]?.[book.id]?.ms ?? 0;
        if (ms > had && !finished?.read) {
          setMilestone(book.id, ms);
          const k = (['', 'quarter', 'half', 'three'] as const)[ms];
          cheer({ mood: ms === 2 ? 'celebrate' : 'happy', title: translate(uiLang, `cheer.${k}` as TKey), sub: translate(uiLang, `cheer.${k}Sub` as TKey), confetti: ms === 2, crew: ms === 3 ? { nese: 'cheer', merak: 'cheer' } : { nese: 'cheer' } });
        }
      }
    }
  };

  const goChapter = (i: number, frac = 0) => {
    if (i < 0 || i >= ed.chapters.length) return;
    if (!chapterUnlocked(sub, i)) return router.push(`/paywall?book=${String(id)}`);
    setRange(null);
    if (i === chapter) {
      restoreRef.current = frac;
      applyRestore();
      return;
    }
    pageTurn();
    restoreRef.current = frac;
    viewRef.current.y = 0;
    setChapter(i);
  };
  const goPage = (n: number) => {
    const at = locatePage(ed, n);
    setContentsOpen(false);
    goChapter(at.chapter, at.frac);
  };

  const openQuote = () => {
    if (!range || !selectedText) return;
    setSel({ text: selectedText.slice(0, 1000), page: pageAt(ed, chapter, words[lo].start / Math.max(1, chText.length)) });
    setRange(null);
    setPicked([]);
    setNote('');
    setNewColl(null);
  };

  const save = () => {
    if (!sel) return;
    saveQuote({ bookId: book.id, lang, chapter, page: sel.page, text: sel.text, note: note.trim(), collectionIds: picked });
    success();
    setSel(null);
  };

  const isLocked = !chapterUnlocked(sub, chapter + 1) && chapter + 1 < ed.chapters.length;
  // son bölümün sonuna gelince kitap "okundu" sayılır
  const isLast = chapter === ed.chapters.length - 1 && chText.length > 0;
  const checkEnd = (y: number) => {
    const view = viewRef.current;
    if (!isLast || finished?.read || !view.h || !view.content) return;
    if (y + view.h >= view.content - 120) {
      markFinished(book.id, 'read');
      success();
    }
  };

  return (
    <SafeAreaView style={{ flex: 1, backgroundColor: th.bg }}>
      <View style={{ flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between', paddingHorizontal: 16, paddingTop: 4 }}>
        <IconButton name="close" label={t('common.close')} bg={th.chip} color={th.fg} onPress={() => router.back()} />
        <Text numberOfLines={1} style={{ flex: 1, textAlign: 'center', fontFamily: fonts.body, fontSize: 13, color: th.muted, marginHorizontal: 8 }}>
          {ed.title} · {ch.title}
        </Text>
        <Pressable accessibilityRole="button" accessibilityLabel={t('reader.settings')} onPress={() => setSettingsOpen(true)} style={{ width: 44, height: 44, borderRadius: 22, backgroundColor: th.chip, alignItems: 'center', justifyContent: 'center' }}>
          <Text style={{ fontFamily: fonts.display, fontSize: 17, color: th.fg }}>Aa</Text>
        </Pressable>
      </View>

      <ScrollView
        ref={scrollRef}
        contentContainerStyle={{ paddingBottom: 40 }}
        scrollEventThrottle={200}
        onLayout={(e) => {
          viewRef.current.h = e.nativeEvent.layout.height;
          applyRestore();
          checkEnd(viewRef.current.y);
        }}
        onContentSizeChange={(_, h) => {
          viewRef.current.content = h;
          applyRestore();
          checkEnd(viewRef.current.y);
        }}
        onScroll={(e) => {
          touch(lastActive);
          viewRef.current.h = e.nativeEvent.layoutMeasurement.height;
          viewRef.current.content = e.nativeEvent.contentSize.height;
          onPosition(e.nativeEvent.contentOffset.y);
          checkEnd(e.nativeEvent.contentOffset.y);
        }}
      >
        <View style={{ width: '100%', maxWidth: 680, alignSelf: 'center', paddingHorizontal: 28, paddingTop: 28, gap: 18 }}>
          <View style={{ alignItems: rtl ? 'flex-end' : 'flex-start', gap: 10 }}>
            <KeyholeMark size={15} color={th.accent} />
            <Text accessibilityRole="header" style={{ fontFamily: rtl ? undefined : fonts.display, fontSize: 13, letterSpacing: rtl ? 0 : 2, color: th.muted, textAlign: rtl ? 'right' : 'left' }}>{ch.title.toLocaleUpperCase(lang === 'tr' ? 'tr' : 'en')}</Text>
          </View>
          {needsText && <ActivityIndicator color={th.accent} style={{ marginTop: 40 }} />}
          {!needsText && !chText && chapterUnlocked(sub, chapter) && <Text style={{ fontFamily: fonts.body, fontSize: 15, lineHeight: 22, color: th.muted, textAlign: 'center', marginTop: 40 }}>{t('player.textMissing')}</Text>}
          {paras.map((p, pi) => {
            const [f, l] = paraSpan[pi];
            const hit = range && f >= 0 && hi >= f && lo <= l;
            const pb = pageBreaks.get(pi);
            return (
              <React.Fragment key={`${textKey}:${pi}`}>
              <Para
                tokens={p.tokens}
                lo={hit ? lo : -1}
                hi={hit ? hi : -1}
                saved={savedByPara[pi] ?? ''}
                fontSize={reader.fontSize}
                fg={th.fg}
                highlight={th.highlight}
                accent={th.accent}
                rtl={rtl}
                selecting={!!range}
                onLong={onLong}
                onTap={onTap}
              />
              {pb !== undefined && (
                <View accessibilityLabel={t('reader.page', { n: pb })} style={{ flexDirection: 'row', alignItems: 'center', gap: 12, marginVertical: 2, opacity: 0.75 }}>
                  <View style={{ flex: 1, height: 1, backgroundColor: th.muted, opacity: 0.35 }} />
                  <Text style={{ fontFamily: fonts.body, fontSize: 12, letterSpacing: 1, color: th.muted, fontVariant: ['tabular-nums'] }}>{pb}</Text>
                  <View style={{ flex: 1, height: 1, backgroundColor: th.muted, opacity: 0.35 }} />
                </View>
              )}
              </React.Fragment>
            );
          })}
          {!!chText && <Text style={{ fontFamily: fonts.body, fontSize: 12, color: th.muted, textAlign: 'center', marginTop: 8 }}>{t('reader.tapHint')}</Text>}

          {isLast && finished?.read && (
            <View style={{ marginTop: 18, borderRadius: 24, paddingVertical: 26, paddingHorizontal: 20, backgroundColor: th.chip, alignItems: 'center', gap: 10 }}>
              <FinishStamp size={110} animate />
              <Text style={{ fontFamily: fonts.display, fontSize: 21, color: th.fg, textAlign: 'center', marginTop: 6 }}>{t('done.title')}</Text>
              <Text style={{ fontFamily: fonts.body, fontSize: 13, lineHeight: 19, color: th.muted, textAlign: 'center' }}>{t('done.sub')}</Text>
            </View>
          )}

          {isLocked && (
            <Tap onPress={() => router.push(`/paywall?book=${String(id)}`)} style={{ marginTop: 10, borderRadius: 20, padding: 18, backgroundColor: th.chip, gap: 6, alignItems: 'center' }}>
              <Icon name="lock-closed" size={20} color={th.accent} />
              <Text style={{ fontFamily: fonts.display, fontSize: 17, color: th.fg }}>{t('reader.locked')}</Text>
              <Text style={{ fontFamily: fonts.body, fontSize: 13, color: th.muted, textAlign: 'center' }}>{t('reader.lockedSub')}</Text>
            </Tap>
          )}
        </View>
      </ScrollView>

      {/* seçim çubuğu */}
      {range && (
        <View style={{ paddingHorizontal: 16, marginBottom: 4 }}>
          <View style={{ padding: 10, paddingLeft: 16, borderRadius: 26, backgroundColor: colors.surfaceHigh, flexDirection: 'row', alignItems: 'center', gap: 10, width: '100%', maxWidth: 648, alignSelf: 'center', shadowColor: colors.black, shadowOpacity: 0.35, shadowRadius: 14, shadowOffset: { width: 0, height: 6 }, elevation: 8 }}>
            <View style={{ flex: 1, gap: 2 }}>
              <Text numberOfLines={1} style={{ fontFamily: fonts.bodySemi, fontSize: 13, color: colors.text }}>
                {range.b === null ? t('reader.selExtend') : t('reader.selWords', { n: hi - lo + 1 })}
              </Text>
              <Text numberOfLines={1} style={{ fontFamily: fonts.body, fontSize: 12, color: colors.textMuted }}>
                “{selectedText}”
              </Text>
            </View>
            <IconButton name="close" label={t('common.cancel')} bg="transparent" onPress={() => setRange(null)} />
            <Tap onPress={openQuote} style={{ minHeight: 44, paddingHorizontal: 16, borderRadius: 22, backgroundColor: colors.accent, flexDirection: 'row', alignItems: 'center', gap: 6 }}>
              <Icon name="bookmark-outline" size={16} color={colors.accentText} />
              <Text style={{ fontFamily: fonts.bodySemi, fontSize: 14, color: colors.accentText }}>{t('reader.saveSel')}</Text>
            </Tap>
          </View>
        </View>
      )}

      {/* alt çubuk */}
      <View style={{ paddingHorizontal: 20, paddingBottom: 12, paddingTop: 10, gap: 12, width: '100%', maxWidth: 680, alignSelf: 'center' }}>
        <View style={{ flexDirection: 'row', gap: 6, padding: 4, borderRadius: 22, backgroundColor: th.chip }}>
          {(Object.keys(readerThemes) as ReaderThemeKey[]).map((k) => {
            const on = reader.theme === k;
            return (
              <Pressable
                key={k}
                accessibilityRole="button"
                accessibilityState={{ selected: on }}
                onPress={() => setReader({ theme: k })}
                style={{ flex: 1, minHeight: 44, borderRadius: 22, backgroundColor: on ? readerThemes[k].bg : 'transparent', alignItems: 'center', justifyContent: 'center', borderWidth: on ? 1 : 0, borderColor: th.muted + '40' }}
              >
                <Text style={{ fontFamily: fonts.bodySemi, fontSize: 13, color: on ? readerThemes[k].fg : th.fg }}>{t(THEME_LABEL[k])}</Text>
              </Pressable>
            );
          })}
        </View>
        <View style={{ flexDirection: 'row', alignItems: 'center', gap: 10 }}>
          <IconButton name="chevron-back" label={t('player.prev')} bg={th.chip} color={chapter > 0 ? th.fg : th.muted} disabled={chapter === 0} onPress={() => goChapter(chapter - 1)} />
          <PageBar
            key={textKey}
            ref={barRef}
            ed={ed}
            chapter={chapter}
            chapterWords={words.length}
            fg={th.fg}
            muted={th.muted}
            chip={th.chip}
            accent={th.accent}
            onOpen={() => {
              setGotoText('');
              setContentsOpen(true);
            }}
          />
          <IconButton name="headset" label={t('reader.listenHere')} bg={th.accent} color={reader.theme === 'gece' ? colors.accentText : colors.white} onPress={() => { play(book.id, { lang, chapter }); router.push('/player'); }} />
          <IconButton name="chevron-forward" label={t('player.next')} bg={th.chip} color={chapter + 1 < ed.chapters.length ? th.fg : th.muted} disabled={chapter + 1 >= ed.chapters.length} onPress={() => goChapter(chapter + 1)} />
        </View>
      </View>

      {/* "kaldığın yerden devam" baloncuğu */}
      {toast && (
        <View pointerEvents="none" style={{ position: 'absolute', left: 0, right: 0, bottom: 150, alignItems: 'center' }}>
          <View style={{ paddingVertical: 10, paddingHorizontal: 16, borderRadius: 20, backgroundColor: colors.surfaceHigh, flexDirection: 'row', alignItems: 'center', gap: 8, shadowColor: colors.black, shadowOpacity: 0.3, shadowRadius: 12, shadowOffset: { width: 0, height: 4 }, elevation: 6 }}>
            <Icon name="bookmark" size={14} color={colors.accent} />
            <Text style={{ fontFamily: fonts.bodySemi, fontSize: 13, color: colors.text }}>{toast}</Text>
          </View>
        </View>
      )}

      {/* içindekiler ve sayfaya git */}
      <Sheet visible={contentsOpen} onClose={() => setContentsOpen(false)}>
        <View style={{ gap: 14 }}>
          <View style={{ flexDirection: 'row', alignItems: 'baseline', justifyContent: 'space-between' }}>
            <T v="heading">{t('reader.contents')}</T>
            <T v="small">{t('reader.totalPages', { n: bookPages(ed) })}</T>
          </View>
          <View style={{ flexDirection: 'row', gap: 10, alignItems: 'center' }}>
            <TextInput
              value={gotoText}
              onChangeText={(v) => setGotoText(v.replace(/[^0-9]/g, '').slice(0, 5))}
              keyboardType="number-pad"
              placeholder={t('reader.gotoPh', { n: bookPages(ed) })}
              placeholderTextColor={colors.textMuted}
              accessibilityLabel={t('reader.goto')}
              returnKeyType="go"
              onSubmitEditing={() => gotoText && goPage(Number(gotoText))}
              style={{ flex: 1, minHeight: 48, paddingHorizontal: 16, borderRadius: 24, borderWidth: 1, borderColor: colors.border, backgroundColor: colors.bg, color: colors.text, fontFamily: fonts.body, fontSize: 15 }}
            />
            <Button title={t('reader.goto')} disabled={!gotoText} onPress={() => goPage(Number(gotoText))} />
          </View>
          <ScrollView style={{ maxHeight: 360 }} contentContainerStyle={{ gap: 4 }}>
            {ed.chapters.map((c, i) => {
              const a = chapterStart(ed, i);
              const b = a + chapterPages(ed, i) - 1;
              const on = i === chapter;
              const locked = !chapterUnlocked(sub, i);
              return (
                <Tap
                  key={i}
                  onPress={() => {
                    setContentsOpen(false);
                    goChapter(i);
                  }}
                  style={{ minHeight: 48, paddingHorizontal: 14, paddingVertical: 10, borderRadius: 14, backgroundColor: on ? colors.accentSurfaceHigh : 'transparent', flexDirection: 'row', alignItems: 'center', gap: 12 }}
                >
                  <Text style={{ width: 26, fontFamily: fonts.bodySemi, fontSize: 13, color: on ? colors.accent : colors.textMuted, fontVariant: ['tabular-nums'] }}>{i + 1}</Text>
                  <Text numberOfLines={1} style={{ flex: 1, fontFamily: on ? fonts.bodySemi : fonts.body, fontSize: 14, color: colors.text }}>
                    {c.title}
                  </Text>
                  {locked ? <Icon name="lock-closed" size={14} color={colors.textMuted} /> : <Text style={{ fontFamily: fonts.body, fontSize: 12, color: colors.textMuted, fontVariant: ['tabular-nums'] }}>{t('reader.pages', { a, b })}</Text>}
                </Tap>
              );
            })}
          </ScrollView>
        </View>
      </Sheet>

      {/* yazı ayarları */}
      <Sheet visible={settingsOpen} onClose={() => setSettingsOpen(false)}>
        <View style={{ gap: 16 }}>
          <T v="heading">{t('reader.fontSize')}</T>
          <View style={{ flexDirection: 'row', alignItems: 'center', gap: 16 }}>
            <IconButton name="remove" label={t('reader.smaller')} onPress={() => {
                restoreRef.current = curFrac();
                setReader({ fontSize: Math.max(14, reader.fontSize - 1) });
              }} />
            <Text style={{ flex: 1, textAlign: 'center', fontFamily: fonts.reading, fontSize: reader.fontSize, color: colors.text }}>Aa · {reader.fontSize}</Text>
            <IconButton name="add" label={t('reader.bigger')} onPress={() => {
                restoreRef.current = curFrac();
                setReader({ fontSize: Math.min(28, reader.fontSize + 1) });
              }} />
          </View>
        </View>
      </Sheet>

      {/* alıntı kaydet */}
      <Sheet visible={!!sel} onClose={() => setSel(null)}>
        {sel && (
          <View style={{ gap: 18 }}>
            <View style={{ backgroundColor: colors.surfaceHigh, borderRadius: 20, padding: 18, gap: 10 }}>
              <Text style={{ fontFamily: rtl ? undefined : fonts.display, fontSize: 19, lineHeight: 26, color: colors.textBright, textAlign: rtl ? 'right' : 'left' }}>“{sel.text}”</Text>
              <View style={{ flexDirection: 'row', alignItems: 'center', gap: 6 }}>
                <Icon name="book-outline" size={13} color={colors.textSoft} />
                <Text style={{ fontFamily: fonts.body, fontSize: 12, color: colors.textSoft }}>
                  {ed.title} · {ch.title} · {t('reader.page', { n: sel.page })}
                </Text>
              </View>
            </View>

            <View style={{ gap: 10 }}>
              <T v="label">{t('reader.addToColl')}</T>
              <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 8 }}>
                {collections.map((c) => {
                  const on = picked.includes(c.id);
                  return (
                    <Pressable
                      key={c.id}
                      accessibilityRole="button"
                      accessibilityState={{ selected: on }}
                      onPress={() => setPicked(on ? picked.filter((x) => x !== c.id) : [...picked, c.id])}
                      style={{ minHeight: 44, paddingHorizontal: 16, borderRadius: 22, borderWidth: 1, borderColor: on ? colors.text : colors.border, backgroundColor: on ? colors.text : 'transparent', flexDirection: 'row', alignItems: 'center', gap: 8 }}
                    >
                      <View style={{ width: 10, height: 10, borderRadius: 5, backgroundColor: c.color }} />
                      <Text style={{ fontFamily: fonts.bodySemi, fontSize: 14, color: on ? colors.surface : colors.text }}>{c.name}</Text>
                    </Pressable>
                  );
                })}
                {newColl === null ? (
                  <Tap onPress={() => setNewColl('')} style={{ minHeight: 44, paddingHorizontal: 16, borderRadius: 22, borderWidth: 1, borderStyle: 'dashed', borderColor: colors.borderStrong, justifyContent: 'center' }}>
                    <Text style={{ fontFamily: fonts.body, fontSize: 14, color: colors.textSoft }}>{t('reader.newColl')}</Text>
                  </Tap>
                ) : (
                  <TextInput
                    autoFocus
                    value={newColl}
                    onChangeText={setNewColl}
                    placeholder={t('reader.newCollPh')}
                    placeholderTextColor={colors.textMuted}
                    accessibilityLabel={t('reader.newCollPh')}
                    maxLength={30}
                    onSubmitEditing={() => {
                      if (newColl.trim()) setPicked([...picked, addCollection(newColl.trim())]);
                      setNewColl(null);
                    }}
                    style={{ minHeight: 44, minWidth: 140, paddingHorizontal: 14, borderRadius: 22, borderWidth: 1, borderColor: colors.accent, color: colors.text, fontFamily: fonts.body }}
                  />
                )}
              </View>
            </View>

            <View style={{ gap: 8 }}>
              <T v="label">{t('reader.note')}</T>
              <TextInput
                value={note}
                onChangeText={setNote}
                placeholder={t('reader.notePh')}
                maxLength={1000}
                placeholderTextColor={colors.textMuted}
                accessibilityLabel={t('reader.note')}
                multiline
                style={{ minHeight: 50, borderRadius: 16, borderWidth: 1, borderColor: colors.border, backgroundColor: colors.bg, color: colors.text, padding: 14, fontFamily: fonts.body, fontSize: 14 }}
              />
            </View>

            <View style={{ flexDirection: 'row', gap: 10 }}>
              <IconButton
                name="share-outline"
                label={t('common.share')}
                size={54}
                bg="transparent"
                style={{ borderWidth: 1, borderColor: colors.border }}
                onPress={() => {
                  // kaydetmeden önce görsel kart olarak paylaş
                  const q: Quote = { id: 'tmp', profileId: pid, bookId: book.id, lang, chapter, page: sel.page, text: sel.text, note, collectionIds: [], createdAt: 0 };
                  setSel(null);
                  setTimeout(() => setSharing(q), 350);
                }}
              />
              <Button title={picked.length ? t('reader.saveToN', { n: picked.length }) : t('common.save')} onPress={save} style={{ flex: 1 }} />
            </View>
          </View>
        )}
      </Sheet>
      <ShareQuoteSheet quote={sharing} onClose={() => setSharing(null)} />
    </SafeAreaView>
  );
}
