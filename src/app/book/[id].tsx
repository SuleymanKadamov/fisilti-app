// Kitap detayı: 3D açılan kapak, okuma dili (5 dil), anlatıcı sesi, bölümler (kilitli/açık)
import { LinearGradient } from 'expo-linear-gradient';
import { router, useLocalSearchParams } from 'expo-router';
import React, { useEffect, useState } from 'react';
import { Pressable, ScrollView, Text, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { AuthorPhoto } from '@/components/Authors';
import { Book3D } from '@/components/Book3D';
import { Reviews } from '@/components/Reviews';
import { RatingBadge } from '@/components/Stars';
import { Button, Chip, Icon, IconButton, T, Tap } from '@/components/ui';
import { authorName, authorsOfBook, BOOK_YEAR } from '@/data/authors';
import { bookLangs, formatTime, getBook, type Lang, LANGS, NARRATORS, narratorStyle, pickLang, totalDuration } from '@/data/books';
import { useT } from '@/i18n';
import { narratorsWithAudio, playPreview, stopPreview } from '@/lib/audio';
import { fetchChapterText } from '@/lib/catalog';
import { useCommunity } from '@/lib/community';
import { downloadBook, removeDownload } from '@/lib/downloads';
import { formatDate } from '@/lib/pricing';
import { success } from '@/lib/haptics';
import { pageAt } from '@/lib/pages';
import { chapterUnlocked, isSubscribed, narratorFor, useActiveProfile, useApp } from '@/store';
import { colors, fonts, shade } from '@/theme';

const isLang = (x: unknown): x is Lang => LANGS.some((l) => l.id === x);

export default function BookDetail() {
  const t = useT();
  const { id, lang: langParam } = useLocalSearchParams<{ id: string; lang?: string }>();
  const book = getBook(String(id));
  const profile = useActiveProfile();
  const uiLang = useApp((s) => s.uiLang);
  const saved = useApp((s) => s.progress[profile?.id ?? '_']?.[String(id)]);
  const sub = useApp((s) => s.subscription);
  const downloads = useApp((s) => s.downloads);
  const narratorByLang = useApp((s) => s.narratorByLang);
  const done = useApp((s) => s.finished[profile?.id ?? '_']?.[String(id)]);
  const rating = useCommunity((s) => s.ratings[String(id)]);
  const { play, setNarrator, markFinished, unmarkFinished } = useApp.getState();
  const [dlProgress, setDlProgress] = useState<number | null>(null);
  const [lang, setLang] = useState<Lang>(() => (book ? pickLang(book, isLang(langParam) ? langParam : (saved?.lang ?? uiLang)) : 'tr'));
  const [opening, setOpening] = useState(false);
  const [preview, setPreview] = useState<string | null>(null);
  // kapaktaki sayfa önizlemesi: bölüm metni listede yoksa sunucudan getirilir
  const previewCh = saved?.lang === lang ? (saved?.chapter ?? 0) : 0;
  const [pageText, setPageText] = useState<Record<string, string>>({});
  const pageKey = `${id}:${lang}:${previewCh}`;
  const hasText = !!book?.editions[lang]?.chapters[previewCh]?.text;
  useEffect(() => {
    if (!book || hasText || pageText[pageKey] !== undefined) return;
    fetchChapterText(book.id, lang, previewCh).then((b) => setPageText((p) => ({ ...p, [pageKey]: (b ?? '').slice(0, 1500) })));
  }, [book, hasText, lang, previewCh, pageKey, pageText]);

  // sadece sesi gerçekten olan anlatıcılar gösterilir (sunucu yoksa hepsi)
  const availKey = `${id}:${lang}`;
  const [avail, setAvail] = useState<Record<string, string[] | null>>({});
  useEffect(() => {
    if (!book || avail[availKey] !== undefined) return;
    narratorsWithAudio(book.id, lang)
      .catch(() => null)
      .then((list) => setAvail((a) => ({ ...a, [availKey]: list })));
  }, [book, lang, availKey, avail]);
  useEffect(() => stopPreview, []);

  if (!book) return null;
  const authors = authorsOfBook(book);
  const ed = book.editions[lang]!;
  const subscribed = isSubscribed(sub);
  const downloaded = downloads.includes(`${book.id}:${lang}`);
  const availList = avail[availKey];
  const voices = availList === undefined ? [] : NARRATORS.filter((n) => n.lang === lang && (availList === null || availList.includes(n.id)));
  const chosen = narratorFor(lang, narratorByLang[lang]);
  // seçili anlatıcının sesi yoksa çalınacak olan (ilk sesi olan) seçili görünür
  const narrator = voices.find((v) => v.id === chosen?.id) ?? voices[0] ?? chosen;
  const top = shade(book.color, 0.35);
  const savedHere = saved?.lang === lang ? saved : undefined;

  const startListening = (chapter?: number) => {
    if (chapter !== undefined && !chapterUnlocked(sub, chapter)) return router.push(`/paywall?book=${book.id}`);
    play(book.id, { lang, chapter });
    router.push('/player');
  };

  return (
    <View style={{ flex: 1, backgroundColor: colors.bg }}>
      <LinearGradient colors={[top, colors.bg]} locations={[0, 0.55]} style={{ position: 'absolute', left: 0, right: 0, top: 0, height: 700 }} />
      <SafeAreaView edges={['top', 'left', 'right']} style={{ flex: 1 }}>
        <ScrollView contentContainerStyle={{ paddingBottom: 60 }} showsVerticalScrollIndicator={false}>
          <View style={{ width: '100%', maxWidth: 760, alignSelf: 'center', paddingHorizontal: 20 }}>
            <View style={{ flexDirection: 'row', justifyContent: 'space-between', marginTop: 8 }}>
              <IconButton name="chevron-back" label={t('common.back')} bg={colors.dim} onPress={() => (router.canGoBack() ? router.back() : router.replace('/(tabs)'))} />
              <IconButton
                name={dlProgress !== null ? 'hourglass-outline' : downloaded ? 'cloud-done' : 'cloud-download-outline'}
                label={dlProgress !== null ? `${t('book.download')} ${Math.round(dlProgress * 100)}%` : downloaded ? t('book.downloaded') : t('book.download')}
                bg={colors.dim}
                color={downloaded ? colors.success : colors.text}
                onPress={async () => {
                  if (!subscribed) return router.push(`/paywall?book=${book.id}`);
                  if (dlProgress !== null) return;
                  if (downloaded) return removeDownload(book.id, lang);
                  setDlProgress(0);
                  try {
                    await downloadBook(book.id, lang, setDlProgress);
                    success();
                  } finally {
                    setDlProgress(null);
                  }
                }}
              />
            </View>

            {/* 3D kitap: dokununca açılır ve okuyucuya geçer */}
            <Pressable accessibilityRole="button" accessibilityLabel={t('book.openA11y')} onPress={() => setOpening(true)} style={{ alignItems: 'center', marginTop: 10, height: 300, justifyContent: 'center' }}>
              <Book3D
                key={lang}
                book={book}
                width={180}
                title={ed.title}
                open={opening}
                previewText={ed.chapters[previewCh]?.text || pageText[pageKey] || ''}
                footer={savedHere ? `${t('book.leftAt', { ch: ed.chapters[savedHere.chapter]?.title ?? '' })} · ${t('reader.page', { n: pageAt(ed, savedHere.chapter, savedHere.frac ?? 0) })}` : undefined}
                onOpened={() => {
                  router.push(`/reader/${book.id}?lang=${lang}`);
                  setTimeout(() => setOpening(false), 600);
                }}
              />
            </Pressable>
            <T v="small" style={{ textAlign: 'center', marginTop: 6, color: colors.textSoft }}>
              {t('book.tapToOpen')}
            </T>

            <View style={{ alignItems: 'center', gap: 6, marginTop: 16 }}>
              <T v="title" style={{ textAlign: 'center' }}>
                {ed.title}
              </T>
              {/* yazar(lar): dokununca yazar sayfası açılır */}
              {authors.length ? (
                <View style={{ flexDirection: 'row', flexWrap: 'wrap', justifyContent: 'center', gap: 8 }}>
                  {authors.map((a) => (
                    <Tap
                      key={a.id}
                      accessibilityLabel={t('author.open', { name: authorName(a, uiLang) })}
                      onPress={() => router.push(`/author/${a.id}`)}
                      style={{ flexDirection: 'row', alignItems: 'center', gap: 8, minHeight: 44, paddingLeft: 4, paddingRight: 12, borderRadius: 22, backgroundColor: colors.veil }}
                    >
                      <AuthorPhoto author={a} size={32} lang={uiLang} />
                      <Text style={{ fontFamily: fonts.bodyMedium, fontSize: 14, color: colors.text }}>{authorName(a, uiLang)}</Text>
                      <Icon name="chevron-forward" size={14} color={colors.textMuted} />
                    </Tap>
                  ))}
                </View>
              ) : (
                <T v="muted" style={{ fontSize: 14, textAlign: 'center' }}>
                  {book.author}
                </T>
              )}
              <T v="muted" style={{ fontSize: 13, textAlign: 'center' }}>
                {[t('book.meta2', { min: Math.max(1, Math.round(totalDuration(book, lang) / 60)), n: ed.chapters.length }), BOOK_YEAR[book.id] && t('book.year', { y: BOOK_YEAR[book.id] })].filter(Boolean).join(' · ')}
              </T>
              {rating && <RatingBadge avg={rating.avg} n={rating.n} size={13} />}
            </View>

            <View style={{ flexDirection: 'row', gap: 10, marginTop: 20 }}>
              <Button title={t('book.listen')} icon="play" style={{ flex: 1 }} onPress={() => startListening()} />
              <Button title={t('book.read')} icon="book-outline" kind="secondary" style={{ flex: 1 }} onPress={() => setOpening(true)} />
            </View>
            {/* kitabın fragmanı (hikâye): okumadan önce ne anlattığını görmek için */}
            {!book.kids && (
              <Tap
                accessibilityRole="button"
                onPress={() => router.push({ pathname: '/stories/[id]', params: { id: book.id, list: book.id } })}
                style={{ marginTop: 12, alignSelf: 'center', flexDirection: 'row', alignItems: 'center', gap: 8, paddingHorizontal: 16, paddingVertical: 9, borderRadius: 99, borderWidth: 1, borderColor: colors.accentLine, backgroundColor: colors.accentSurface }}
              >
                <Icon name="play-circle" size={18} color={colors.accent} />
                <Text style={{ fontFamily: fonts.bodySemi, fontSize: 13.5, color: colors.text }}>{t('stories.trailer')}</Text>
              </Tap>
            )}

            {/* bitirme damgası: otomatik vurulur, istersen elle de işaretlersin (evde okuduğun kitaplar için) */}
            {done ? (
              <View style={{ marginTop: 14, flexDirection: 'row', alignItems: 'center', gap: 12, padding: 12, paddingRight: 14, borderRadius: 18, backgroundColor: colors.accentSurface, borderWidth: 1, borderColor: colors.accentLine }}>
                <Icon name="ribbon" size={22} color={colors.accent} />
                <View style={{ flex: 1, gap: 2 }}>
                  <Text style={{ fontFamily: fonts.bodySemi, fontSize: 14, color: colors.text }}>
                    {[done.read && t('done.read'), done.listened && t('done.listened')].filter(Boolean).join(' · ') || t('done.stamp')}
                  </Text>
                  <T v="small">{t('done.on', { d: formatDate(done.at, uiLang) })}</T>
                </View>
                <Tap onPress={() => unmarkFinished(book.id)} style={{ minHeight: 44, justifyContent: 'center' }}>
                  <Text style={{ fontFamily: fonts.body, fontSize: 12, color: colors.textMuted }}>{t('done.unmark')}</Text>
                </Tap>
              </View>
            ) : (
              <Tap
                onPress={() => {
                  markFinished(book.id, 'read');
                  success();
                }}
                style={{ marginTop: 10, flexDirection: 'row', alignItems: 'center', justifyContent: 'center', gap: 6, minHeight: 44 }}
              >
                <Icon name="checkmark-circle-outline" size={18} color={colors.textMuted} />
                <Text style={{ fontFamily: fonts.body, fontSize: 13, color: colors.textMuted }}>{t('done.mark')}</Text>
              </Tap>
            )}

            <T v="label" style={{ marginTop: 26, marginBottom: 10 }}>
              {t('book.lang')}
            </T>
            <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 8 }}>
              {bookLangs(book).map((l) => (
                <Chip key={l.id} label={l.label} active={lang === l.id} onPress={() => setLang(l.id)} />
              ))}
            </View>

            {voices.length > 0 && (
              <>
                <T v="label" style={{ marginTop: 24, marginBottom: 10 }}>
                  {t('book.narrator')}
                </T>
                <View style={{ flexDirection: 'row', gap: 10 }}>
                  {voices.map((n) => {
                    const on = narrator?.id === n.id;
                    return (
                      <View
                        key={n.id}
                        style={{ flex: 1, borderRadius: 16, borderWidth: on ? 2 : 1, borderColor: on ? colors.accent : colors.border, backgroundColor: on ? colors.accentSurface : colors.surfaceLow, padding: 12, gap: 6 }}
                      >
                        {/* iki ayrı buton: biri sesi seçer, biri önizler (iç içe buton olmasın) */}
                        <Pressable accessibilityRole="button" accessibilityState={{ selected: on }} onPress={() => setNarrator(lang, n.id)} style={{ gap: 4, minHeight: 44, justifyContent: 'center' }}>
                          <Text style={{ fontFamily: fonts.bodySemi, fontSize: 14, color: colors.text }}>{n.name}</Text>
                          <T v="small">{narratorStyle(n, t)}</T>
                        </Pressable>
                        <Pressable
                          accessibilityRole="button"
                          accessibilityLabel={`${t('book.preview')}: ${n.name}`}
                          onPress={() => {
                            if (preview === n.id) {
                              stopPreview();
                              setPreview(null);
                              return;
                            }
                            setPreview(n.id);
                            playPreview(book.id, lang, n.id, () => setPreview((p) => (p === n.id ? null : p))).then((ok) => {
                              if (!ok) setPreview((p) => (p === n.id ? null : p));
                            });
                          }}
                          style={{ minHeight: 44, paddingHorizontal: 6, borderRadius: 22, backgroundColor: colors.surfaceHigh, flexDirection: 'row', alignItems: 'center', justifyContent: 'center', gap: 4 }}
                        >
                          <Icon name={preview === n.id ? 'volume-high' : 'play'} size={12} color={colors.text} />
                          <Text style={{ fontFamily: fonts.bodyMedium, fontSize: 11, color: colors.text }}>{preview === n.id ? t('book.previewing') : t('book.preview')}</Text>
                        </Pressable>
                      </View>
                    );
                  })}
                </View>
              </>
            )}

            <T style={{ marginTop: 24, color: colors.textOnTint, lineHeight: 23 }}>{book.description[uiLang]}</T>

            <T v="label" style={{ marginTop: 26, marginBottom: 6 }}>
              {t('book.chapters')}
            </T>
            {ed.chapters.map((c, i) => {
              const open = chapterUnlocked(sub, i);
              const current = savedHere?.chapter === i;
              return (
                <Tap key={i} accessibilityHint={open ? undefined : t('book.subscribeMore')} onPress={() => startListening(i)} style={{ flexDirection: 'row', alignItems: 'center', gap: 14, paddingVertical: 14, paddingHorizontal: current ? 12 : 0, marginTop: current ? 6 : 0, borderRadius: current ? 16 : 0, backgroundColor: current ? colors.accentSurface : 'transparent', borderBottomWidth: current ? 0 : 1, borderColor: colors.borderSubtle }}>
                  <Text style={{ width: 26, fontFamily: fonts.display, fontSize: 16, color: current ? colors.accent : colors.textMuted }}>{i + 1}</Text>
                  <View style={{ flex: 1, gap: 2 }}>
                    <Text style={{ fontFamily: fonts.bodyMedium, fontSize: 15, color: open ? colors.text : colors.textMuted }}>{c.title}</Text>
                    <T v="small">
                      {formatTime(c.durationSec)}
                      {i === 0 && !subscribed ? ` · ${t('book.free')}` : ''}
                    </T>
                  </View>
                  <Icon name={open ? (current ? 'volume-high' : 'play-circle-outline') : 'lock-closed'} size={22} color={open ? colors.accent : colors.textMuted} />
                </Tap>
              );
            })}
            {!subscribed && ed.chapters.length > 1 && <Button title={t('book.subscribeMore')} style={{ marginTop: 18 }} onPress={() => router.push(`/paywall?book=${book.id}`)} />}

            <Reviews bookId={book.id} lang={lang} />
          </View>
        </ScrollView>
      </SafeAreaView>
    </View>
  );
}
