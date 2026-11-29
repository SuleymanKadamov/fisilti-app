// Alıntı paylaşma: Instagram hikayesi / gönderisi için görsel kart üretir
import Constants from 'expo-constants';
import { LinearGradient } from 'expo-linear-gradient';
import * as Sharing from 'expo-sharing';
import React, { useRef, useState } from 'react';
import { ActivityIndicator, Image, Platform, Pressable, Share, Text, View } from 'react-native';
import { captureRef } from 'react-native-view-shot';
import { getBook, isRtl, type Lang } from '@/data/books';
import { COVER_ART } from '@/data/coverArt';
import { useT } from '@/i18n';
import { success } from '@/lib/haptics';
import type { Quote } from '@/store';
import { alpha, colors, fonts, paper, readerThemes, shade } from '@/theme';
import { Button, Chip, Icon, Sheet, T } from './ui';

export type CardStyle = 'bordo' | 'cover' | 'paper';
export type CardFormat = 'story' | 'post';

// Çıktı görselinin gerçek boyutu (Instagram ölçüleri)
const OUT = { story: { w: 1080, h: 1920 }, post: { w: 1080, h: 1350 } } as const;

const APP_NAME = Constants.expoConfig?.name ?? '';

function palette(style: CardStyle, bookColor: string, bookInk: string) {
  if (style === 'cover') return { bg: [shade(bookColor, -0.08), shade(bookColor, 0.45)] as const, fg: bookInk, soft: bookInk + 'B3', accent: bookInk, line: bookInk + '40' };
  if (style === 'paper') return { bg: [paper.cardTop, paper.cardBottom] as const, fg: readerThemes.sepya.fg, soft: readerThemes.sepya.muted, accent: readerThemes.sepya.accent, line: paper.line };
  return { bg: [colors.wineDeep, colors.bg] as const, fg: colors.text, soft: colors.textMuted, accent: colors.accent, line: alpha(colors.text, 0.19) };
}

/** Uzun alıntılarda yazı küçülür, kısa alıntılar iri ve etkileyici görünür */
function quoteSize(len: number, format: CardFormat) {
  const base = len <= 70 ? 28 : len <= 140 ? 22 : len <= 240 ? 18 : len <= 400 ? 15 : 12.5;
  return format === 'post' ? Math.round(base * 0.88) : base;
}

export function QuoteCard({ quote, style, format, width, chapterLabel }: { quote: Quote; style: CardStyle; format: CardFormat; width: number; chapterLabel?: string }) {
  const book = getBook(quote.bookId);
  if (!book) return null;
  const ed = book.editions[quote.lang as Lang];
  const p = palette(style, book.color, book.ink);
  const k = width / 300; // her şey genişliğe göre ölçeklenir
  const height = width * (OUT[format].h / OUT[format].w);
  const rtl = isRtl(quote.lang as Lang);
  const text = quote.text.length > 600 ? quote.text.slice(0, 600).trimEnd() + '…' : quote.text;
  const size = quoteSize(text.length, format) * k;
  const serif = style === 'paper' ? fonts.reading : fonts.display;

  return (
    <View style={{ width, height, overflow: 'hidden' }}>
      <LinearGradient colors={p.bg} start={{ x: 0.1, y: 0 }} end={{ x: 0.9, y: 1 }} style={{ position: 'absolute', left: 0, right: 0, top: 0, bottom: 0 }} />
      {/* süs: köşede büyük yarı saydam daire */}
      <View style={{ position: 'absolute', width: width * 0.9, height: width * 0.9, borderRadius: width, right: -width * 0.45, top: -width * 0.35, backgroundColor: p.accent, opacity: 0.08 }} />
      <View style={{ position: 'absolute', width: width * 0.6, height: width * 0.6, borderRadius: width, left: -width * 0.3, bottom: -width * 0.2, backgroundColor: p.accent, opacity: 0.06 }} />

      <View style={{ flex: 1, paddingHorizontal: 30 * k, paddingTop: (format === 'story' ? 56 : 30) * k, paddingBottom: (format === 'story' ? 40 : 24) * k }}>
        <View style={{ flex: 1, justifyContent: 'center', overflow: 'hidden' }}>
          <Text allowFontScaling={false} style={{ fontFamily: rtl ? undefined : serif, fontSize: size, lineHeight: size * 1.38, color: p.fg, textAlign: rtl ? 'right' : 'left', writingDirection: rtl ? 'rtl' : 'ltr' }}>
            {/* tırnak işareti metnin içinde: hiçbir zaman üstüne binmez */}
            <Text style={{ fontFamily: fonts.display, color: p.accent }}>“ </Text>
            {text}
            <Text style={{ fontFamily: fonts.display, color: p.accent }}> ”</Text>
          </Text>
        </View>

        <View style={{ height: 1, backgroundColor: p.line, marginVertical: 18 * k }} />

        <View style={{ flexDirection: rtl ? 'row-reverse' : 'row', alignItems: 'center', gap: 12 * k }}>
          {/* mini kapak: kitabın gerçek kapağı (yoksa renkli kutu + baş harf) */}
          <View style={{ width: 44 * k, height: 64 * k, borderRadius: 5 * k, overflow: 'hidden', backgroundColor: book.color, borderWidth: style === 'cover' ? 1 : 0, borderColor: book.ink + '60', alignItems: 'center', justifyContent: 'center' }}>
            {COVER_ART[book.id] || book.coverUrl ? (
              <Image source={COVER_ART[book.id] ?? { uri: book.coverUrl }} style={{ width: '100%', height: '100%' }} resizeMode="cover" />
            ) : (
              <>
                <View style={{ position: 'absolute', left: 3 * k, top: 0, bottom: 0, width: 1.5 * k, backgroundColor: colors.spine }} />
                <Text allowFontScaling={false} style={{ fontFamily: fonts.display, fontSize: 18 * k, color: book.ink }}>{(ed?.title ?? book.title)[0]}</Text>
              </>
            )}
          </View>
          <View style={{ flex: 1, gap: 2 * k }}>
            <Text allowFontScaling={false} numberOfLines={1} style={{ fontFamily: fonts.bodySemi, fontSize: 13 * k, color: p.fg, textAlign: rtl ? 'right' : 'left' }}>
              {ed?.title ?? book.title}
            </Text>
            <Text allowFontScaling={false} numberOfLines={1} style={{ fontFamily: fonts.body, fontSize: 11 * k, color: p.soft, textAlign: rtl ? 'right' : 'left' }}>
              {book.author}
            </Text>
            {chapterLabel ? (
              <Text allowFontScaling={false} numberOfLines={1} style={{ fontFamily: fonts.body, fontSize: 10 * k, color: p.soft, opacity: 0.85, textAlign: rtl ? 'right' : 'left' }}>
                {chapterLabel}
              </Text>
            ) : null}
          </View>
        </View>

        {APP_NAME ? (
          <View style={{ flexDirection: 'row', alignItems: 'center', justifyContent: 'center', gap: 6 * k, marginTop: (format === 'story' ? 30 : 16) * k }}>
            <Icon name="headset" size={12 * k} color={p.soft} />
            <Text allowFontScaling={false} style={{ fontFamily: fonts.bodyMedium, fontSize: 11 * k, letterSpacing: 1.5 * k, color: p.soft }}>{APP_NAME.toLocaleUpperCase('tr')}</Text>
          </View>
        ) : null}
      </View>
    </View>
  );
}

const STYLES: { id: CardStyle; key: 'share.bordo' | 'share.cover' | 'share.paper' }[] = [
  { id: 'bordo', key: 'share.bordo' },
  { id: 'cover', key: 'share.cover' },
  { id: 'paper', key: 'share.paper' },
];

/** Paylaşma penceresi: önizleme + stil + boyut seçimi */
export function ShareQuoteSheet({ quote, onClose }: { quote: Quote | null; onClose: () => void }) {
  const t = useT();
  const cardRef = useRef<React.ComponentRef<typeof View>>(null);
  const bigRef = useRef<React.ComponentRef<typeof View>>(null); // web: tam boy gizli kart (net görsel için)
  const [style, setStyle] = useState<CardStyle>('bordo');
  const [format, setFormat] = useState<CardFormat>('story');
  const [busy, setBusy] = useState(false);
  const [msg, setMsg] = useState<string | null>(null);

  const book = quote ? getBook(quote.bookId) : undefined;
  const ed = book && quote ? book.editions[quote.lang as Lang] : undefined;
  const chapterLabel = quote && ed ? `${ed.chapters[quote.chapter]?.title ?? ''} · ${t('quotes.pageShort', { n: quote.page })}` : undefined;
  const previewW = format === 'story' ? 210 : 260;

  const shareImage = async () => {
    if (!quote || busy) return;
    setBusy(true);
    setMsg(null);
    try {
      const out = OUT[format];
      if (Platform.OS === 'web') {
        const uri = await captureRef(bigRef, { format: 'png', quality: 1, result: 'data-uri' });
        const blob = await (await fetch(uri)).blob();
        const file = new File([blob], 'alinti.png', { type: 'image/png' });
        const nav = navigator as Navigator & { canShare?: (d: { files: File[] }) => boolean };
        if (nav.canShare?.({ files: [file] })) {
          await nav.share({ files: [file] });
        } else {
          const a = document.createElement('a');
          a.href = uri;
          a.download = 'alinti.png';
          a.click();
          setMsg(t('share.downloaded'));
        }
      } else {
        const uri = await captureRef(cardRef, { format: 'png', quality: 1, width: out.w, height: out.h, result: 'tmpfile' });
        await Sharing.shareAsync(uri, { mimeType: 'image/png', UTI: 'public.png', dialogTitle: t('share.title') });
      }
      success();
    } catch (e) {
      // kullanıcı paylaşımı iptal ederse hata sayma
      if (!(e instanceof Error && /abort|cancel/i.test(e.message))) setMsg(t('share.error'));
    } finally {
      setBusy(false);
    }
  };

  const shareText = () => {
    if (!quote) return;
    Share.share({ message: `“${quote.text}”\n— ${ed?.title ?? book?.title}, ${book?.author}` });
  };

  return (
    <Sheet visible={!!quote} onClose={onClose}>
      {quote && (
        <View style={{ gap: 14 }}>
          <T v="heading" style={{ textAlign: 'center' }}>
            {t('share.title')}
          </T>

          {/* önizleme — görsel bu kutudan çekilir */}
          <View style={{ alignItems: 'center' }}>
            <View style={{ borderRadius: 18, overflow: 'hidden', shadowColor: colors.black, shadowOpacity: 0.5, shadowRadius: 18, shadowOffset: { width: 0, height: 10 }, elevation: 10 }}>
              <View ref={cardRef} collapsable={false}>
                <QuoteCard quote={quote} style={style} format={format} width={previewW} chapterLabel={chapterLabel} />
              </View>
            </View>
          </View>

          {Platform.OS === 'web' && (
            <View pointerEvents="none" style={{ position: 'absolute', left: -20000, top: 0 }}>
              <View ref={bigRef} collapsable={false}>
                <QuoteCard quote={quote} style={style} format={format} width={OUT[format].w} chapterLabel={chapterLabel} />
              </View>
            </View>
          )}

          {/* stil seçimi */}
          <View style={{ flexDirection: 'row', justifyContent: 'center', gap: 18 }}>
            {STYLES.map((s) => {
              const on = s.id === style;
              const p = palette(s.id, book?.color ?? colors.bg, book?.ink ?? colors.text);
              return (
                <Pressable key={s.id} accessibilityRole="button" accessibilityState={{ selected: on }} accessibilityLabel={t(s.key)} onPress={() => setStyle(s.id)} style={{ alignItems: 'center', gap: 6, minWidth: 56 }}>
                  <View style={{ width: 40, height: 40, borderRadius: 20, padding: 2, borderWidth: 2, borderColor: on ? colors.accent : 'transparent' }}>
                    <LinearGradient colors={p.bg} style={{ flex: 1, borderRadius: 16, alignItems: 'center', justifyContent: 'center' }}>
                      <Text style={{ fontFamily: fonts.display, fontSize: 16, color: p.accent }}>“</Text>
                    </LinearGradient>
                  </View>
                  <Text style={{ fontFamily: on ? fonts.bodySemi : fonts.body, fontSize: 11, color: on ? colors.text : colors.textMuted }}>{t(s.key)}</Text>
                </Pressable>
              );
            })}
          </View>

          {/* boyut seçimi */}
          <View style={{ flexDirection: 'row', justifyContent: 'center', gap: 8 }}>
            <Chip label={`${t('share.story')} 9:16`} active={format === 'story'} onPress={() => setFormat('story')} />
            <Chip label={`${t('share.post')} 4:5`} active={format === 'post'} onPress={() => setFormat('post')} />
          </View>

          {msg && (
            <T v="small" style={{ textAlign: 'center', color: msg === t('share.error') ? colors.danger : colors.success }}>
              {msg}
            </T>
          )}

          {busy ? (
            <View style={{ height: 54, flexDirection: 'row', alignItems: 'center', justifyContent: 'center', gap: 10 }}>
              <ActivityIndicator color={colors.accent} />
              <T v="muted">{t('share.making')}</T>
            </View>
          ) : (
            <Button title={t('share.image')} icon="image-outline" onPress={shareImage} />
          )}
          <Button title={t('share.text')} kind="ghost" icon="text-outline" onPress={shareText} />
        </View>
      )}
    </Sheet>
  );
}
