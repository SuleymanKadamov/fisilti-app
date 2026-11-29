// E-kitap okuyucu: Gündüz/Sepya/Gece, yazı boyutu, kelimeye basılı tut → istediğin yere kadar seç → alıntı kaydet
import { router, useLocalSearchParams } from 'expo-router';
import React, { useEffect, useRef, useState } from 'react';
import { ActivityIndicator, AppState, Platform, Pressable, ScrollView, type ScrollViewInstance, Text, TextInput, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { FinishStamp } from '@/components/FinishStamp';
import { KeyholeMark } from '@/components/Keyhole';
import { ShareQuoteSheet } from '@/components/QuoteShare';
import { Button, Icon, IconButton, Progress, Sheet, T, Tap } from '@/components/ui';
import { getBook, isRtl, type Lang, pickLang } from '@/data/books';
import { type TKey, useT } from '@/i18n';
import { fetchChapterText } from '@/lib/catalog';
import { readOfflineText } from '@/lib/downloads';
import { pageTurn, press, success } from '@/lib/haptics';
import { chapterUnlocked, type Quote, useActiveProfile, useApp } from '@/store';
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
const PAGES_PER_CHAPTER = 12;
/** okuyucuyla son ilgilenme anını kaydeder */
const touch = (r: { current: number }) => {
  r.current = Date.now();
};
const THEME_LABEL: Record<ReaderThemeKey, TKey> = { gunduz: 'reader.day', sepya: 'reader.sepia', gece: 'reader.night' };

export default function Reader() {
  const { id, lang: langParam } = useLocalSearchParams<{ id: string; lang?: Lang }>();
  const t = useT();
  const book = getBook(String(id));
  const uiLang = useApp((s) => s.uiLang);
  const profile = useActiveProfile();
  const pid = profile?.id ?? '_';
  const saved = useApp((s) => s.progress[pid]?.[id]);
  const reader = useApp((s) => s.reader);
  const sub = useApp((s) => s.subscription);
  const allQuotes = useApp((s) => s.quotes);
  const collections = useApp((s) => s.collections);
  const finished = useApp((s) => s.finished[pid]?.[String(id)]);
  const { setReader, setReadingPosition, saveQuote, addCollection, play, markFinished } = useApp.getState();

  const lang = book ? pickLang(book, (langParam as Lang) ?? uiLang) : 'tr';
  const ed = book?.editions[lang];
  const [chapter, setChapter] = useState(() => (saved?.lang === lang ? saved.chapter : 0));
  const [settingsOpen, setSettingsOpen] = useState(false);
  const [sel, setSel] = useState<{ text: string; page: number } | null>(null);
  const [range, setRange] = useState<{ a: number; b: number | null } | null>(null); // seçilen kelimeler: başlangıç → bitiş
  const [sharing, setSharing] = useState<Quote | null>(null);
  const [picked, setPicked] = useState<string[]>([]);
  const [note, setNote] = useState('');
  const [newColl, setNewColl] = useState<string | null>(null);
  const scrollRef = useRef<ScrollViewInstance>(null);
  const viewRef = useRef({ h: 0, content: 0 }); // okuma alanı ve metin yüksekliği (sona gelindi mi?)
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
    scrollRef.current?.scrollTo({ y: 0, animated: false });
  }, [book, lang, chapter, setReadingPosition]);

  // kayıtlı bölüm artık yoksa (katalog değiştiyse) ilk bölümden aç
  if (book && ed && ed.chapters.length > 0 && !ed.chapters[chapter]) {
    setChapter(0);
    return null;
  }
  if (!book || !ed || !ed.chapters.length) return null;
  const th = readerThemes[reader.theme];
  const ch = ed.chapters[chapter];
  const rtl = isRtl(lang);
  const chText = ch.text || fetched[textKey] || '';
  const { paras, words } = tokenize(chText);

  // kayıtlı alıntıların bu bölümde geçtiği yerler (altı çizili gösterilir)
  const savedRanges = allQuotes
    .filter((q) => q.profileId === pid && q.bookId === id && q.lang === lang && q.chapter === chapter)
    .map((q) => {
      const at = chText.indexOf(q.text);
      return at < 0 ? null : [at, at + q.text.length];
    })
    .filter((r): r is number[] => !!r);
  const isSavedWord = (w: Word) => savedRanges.some(([a, b]) => w.start < b && w.end > a);

  const lo = range ? Math.min(range.a, range.b ?? range.a) : -1;
  const hi = range ? Math.max(range.a, range.b ?? range.a) : -1;
  const selectedText = range ? cleanQuote(chText.slice(words[lo].start, words[hi].end).replace(/\n\n/g, '\n')) : '';

  // basılı tut: seçime başla · seçim açıkken dokun: bitişi belirle
  const onWordLongPress = (w: Word) => {
    press();
    setRange({ a: w.i, b: null });
  };
  const onWordPress = (w: Word) => {
    if (!range) return;
    if (range.b === null && w.i === range.a) return setRange(null);
    setRange({ a: range.a, b: w.i });
  };

  const goChapter = (i: number) => {
    if (i < 0 || i >= ed.chapters.length) return;
    if (!chapterUnlocked(sub, i)) return router.push(`/paywall?book=${String(id)}`);
    pageTurn();
    setRange(null);
    setChapter(i);
  };

  const openQuote = () => {
    if (!range || !selectedText) return;
    setSel({ text: selectedText.slice(0, 1000), page: chapter * PAGES_PER_CHAPTER + words[lo].para + 1 });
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
          checkEnd(0);
        }}
        onContentSizeChange={(_, h) => {
          viewRef.current.content = h;
          checkEnd(0);
        }}
        onScroll={(e) => {
          touch(lastActive);
          viewRef.current.h = e.nativeEvent.layoutMeasurement.height;
          viewRef.current.content = e.nativeEvent.contentSize.height;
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
          {paras.map((p, pi) => (
            <Text
              key={pi}
              style={{
                fontFamily: rtl ? undefined : fonts.reading,
                fontSize: reader.fontSize,
                lineHeight: reader.fontSize * 1.7,
                color: th.fg,
                textAlign: rtl ? 'right' : 'left',
                writingDirection: rtl ? 'rtl' : 'ltr',
              }}
            >
              {p.tokens.map((tok, ti) => {
                if (typeof tok === 'string') {
                  // kelimeler arası boşluk da seçimin içindeyse boyanır
                  const prev = p.tokens[ti - 1] as Word | undefined;
                  const next = p.tokens[ti + 1] as Word | undefined;
                  const inSel = !!prev && prev.i >= lo && prev.i < hi;
                  const saved = !inSel && !!prev && !!next && typeof next !== 'string' && isSavedWord(prev) && isSavedWord(next);
                  return (
                    <Text key={ti} style={{ backgroundColor: inSel ? th.highlight : 'transparent', textDecorationLine: saved ? 'underline' : 'none', textDecorationColor: th.accent }}>
                      {tok}
                    </Text>
                  );
                }
                const inSel = tok.i >= lo && tok.i <= hi;
                const saved = !inSel && isSavedWord(tok);
                return (
                  <Text
                    key={ti}
                    onLongPress={() => onWordLongPress(tok)}
                    // web'de basılı tutma yok: orada ilk dokunuş seçimi başlatır
                    onPress={range ? () => onWordPress(tok) : Platform.OS === 'web' ? () => onWordLongPress(tok) : undefined}
                    suppressHighlighting
                    style={{ backgroundColor: inSel ? th.highlight : 'transparent', textDecorationLine: saved ? 'underline' : 'none', textDecorationColor: th.accent }}
                  >
                    {tok.text}
                  </Text>
                );
              })}
            </Text>
          ))}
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
          <View style={{ flex: 1 }}>
            <Progress value={(chapter + 1) / ed.chapters.length} color={th.accent} track={th.chip} />
          </View>
          <Text style={{ fontFamily: fonts.body, fontSize: 12, color: th.muted, fontVariant: ['tabular-nums'] }}>
            {chapter + 1}/{ed.chapters.length}
          </Text>
          <IconButton name="headset" label={t('reader.listenHere')} bg={th.accent} color={reader.theme === 'gece' ? colors.accentText : colors.white} onPress={() => { play(book.id, { lang, chapter }); router.push('/player'); }} />
          <IconButton name="chevron-forward" label={t('player.next')} bg={th.chip} color={chapter + 1 < ed.chapters.length ? th.fg : th.muted} disabled={chapter + 1 >= ed.chapters.length} onPress={() => goChapter(chapter + 1)} />
        </View>
      </View>

      {/* yazı ayarları */}
      <Sheet visible={settingsOpen} onClose={() => setSettingsOpen(false)}>
        <View style={{ gap: 16 }}>
          <T v="heading">{t('reader.fontSize')}</T>
          <View style={{ flexDirection: 'row', alignItems: 'center', gap: 16 }}>
            <IconButton name="remove" label={t('reader.smaller')} onPress={() => setReader({ fontSize: Math.max(14, reader.fontSize - 1) })} />
            <Text style={{ flex: 1, textAlign: 'center', fontFamily: fonts.reading, fontSize: reader.fontSize, color: colors.text }}>Aa · {reader.fontSize}</Text>
            <IconButton name="add" label={t('reader.bigger')} onPress={() => setReader({ fontSize: Math.min(28, reader.fontSize + 1) })} />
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
