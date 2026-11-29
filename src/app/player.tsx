// Sesli oynatıcı: kapak rengini alan ekran, ses dalgası, hız, uyku zamanlayıcısı, anlatıcı
import { LinearGradient } from 'expo-linear-gradient';
import { BookBuddy } from '@/components/Crew';
import { useMascotOn } from '@/lib/motion';
import { router } from 'expo-router';
import React, { useEffect, useMemo, useState } from 'react';
import { Pressable, ScrollView, Switch, Text, View, useWindowDimensions } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { BookCover, Floating } from '@/components/BookCover';
import { ReadAlong } from '@/components/ReadAlong';
import { EmptyKeyhole } from '@/components/Keyhole';
import { Icon, IconButton, Sheet, T, Tap } from '@/components/ui';
import { formatTime, getBook, NARRATORS, narratorStyle } from '@/data/books';
import { useT } from '@/i18n';
import { narratorsWithAudio } from '@/lib/audio';
import { press, success } from '@/lib/haptics';
import { chapterDuration, chapterUnlocked, narratorFor, useApp } from '@/store';
import { colors, fonts, shade } from '@/theme';

const SPEEDS = [0.75, 1, 1.25, 1.5, 2];
const SLEEP_OPTIONS: (number | 'chapter')[] = [5, 10, 15, 30, 60, 'chapter'];

// Kitaba özgü, her seferinde aynı çıkan ses dalgası görüntüsü
function makeBars(seed: string) {
  let h = 0;
  for (const c of seed) h = (h * 31 + c.charCodeAt(0)) >>> 0;
  const out: number[] = [];
  for (let i = 0; i < 52; i++) {
    h = (h * 1103515245 + 12345) >>> 0;
    const r = (h % 1000) / 1000;
    out.push(0.25 + 0.75 * Math.abs(Math.sin(i * 0.45 + r * 2)) * (0.6 + 0.4 * r));
  }
  return out;
}

function Waveform({ progress, seed, onSeek, onStep, label, value }: { progress: number; seed: string; onSeek: (f: number) => void; onStep: (sec: number) => void; label: string; value: string }) {
  const bars = useMemo(() => makeBars(seed), [seed]);
  const [width, setWidth] = useState(0);
  return (
    <Pressable
      accessibilityRole="adjustable"
      accessibilityLabel={label}
      accessibilityValue={{ text: value }}
      accessibilityActions={[{ name: 'increment' }, { name: 'decrement' }]}
      onAccessibilityAction={(e) => onStep(e.nativeEvent.actionName === 'increment' ? 15 : -15)}
      onLayout={(e) => setWidth(e.nativeEvent.layout.width)}
      onPress={(e) => width && onSeek(e.nativeEvent.locationX / width)}
      style={{ height: 54, flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between' }}
    >
      {bars.map((b, i) => (
        <View
          key={i}
          style={{ width: Math.max(2, width / 52 - 2.5), height: 54 * b, borderRadius: 2, backgroundColor: i / bars.length <= progress ? colors.accent : colors.veilBright }}
        />
      ))}
    </Pressable>
  );
}

function useNow(active: boolean) {
  const [now, setNow] = useState(Date.now);
  useEffect(() => {
    if (!active) return;
    const id = setInterval(() => setNow(Date.now()), 1000);
    return () => clearInterval(id);
  }, [active]);
  return now;
}

const goBack = () => (router.canGoBack() ? router.back() : router.replace('/(tabs)'));

/** Ses yoksa Damla birkaç saniye üzülür (Bilge kapalıysa saat simgesi) */
function SadDamla() {
  const on = useMascotOn();
  const [live, setLive] = useState(true);
  useEffect(() => {
    const id = setTimeout(() => setLive(false), 4000);
    return () => clearTimeout(id);
  }, []);
  if (!on) return <Icon name="time-outline" size={20} color={colors.accent} />;
  return <BookBuddy name="damla" mood={live ? 'cry' : 'shy'} size={44} still={!live} />;
}

export default function Player() {
  const t = useT();
  const player = useApp((s) => s.player);
  const speed = useApp((s) => s.speed);
  const fadeOut = useApp((s) => s.fadeOut);
  const sub = useApp((s) => s.subscription);
  const narratorByLang = useApp((s) => s.narratorByLang);
  const downloads = useApp((s) => s.downloads);
  const { togglePlay, seek, seekTo, setSpeed, setSleep, setFadeOut, setChapter, setNarrator } = useApp.getState();
  const [sleepOpen, setSleepOpen] = useState(false);
  const [voiceOpen, setVoiceOpen] = useState(false);
  const [showText, setShowText] = useState(false);
  const { width, height } = useWindowDimensions();
  const landscape = width > height && height < 560 && width >= 640; // yatay telefon: kapak solda, kontroller sağda
  const compact = height < 720; // küçük telefon: her şey ekrana sığsın
  const contentW = Math.min(width, 560) - 48;
  const coverW = Math.max(90, Math.min(250, landscape ? width * 0.3 : contentW * 0.72, (height - (landscape ? 120 : compact ? 420 : 480)) / 1.45));
  const now = useNow(player.sleep.kind === 'minutes');
  // sadece bu kitabın bu dilde gerçekten sesi olan anlatıcılar seçilebilir (sesi olmayanı seçmek bir şey değiştirmiyordu)
  const availKey = `${player.bookId}:${player.lang}`;
  const [avail, setAvail] = useState<Record<string, string[] | null>>({});
  useEffect(() => {
    if (!player.bookId || avail[availKey] !== undefined) return;
    narratorsWithAudio(player.bookId, player.lang)
      .catch(() => null)
      .then((list) => setAvail((a) => ({ ...a, [availKey]: list })));
  }, [player.bookId, player.lang, availKey, avail]);

  const book = player.bookId ? getBook(player.bookId) : undefined;
  if (!book) {
    return (
      <View style={{ flex: 1, backgroundColor: colors.bg, alignItems: 'center', justifyContent: 'center', gap: 16, padding: 24 }}>
        <EmptyKeyhole text={t('player.nothing')} />
        <IconButton name="close" label={t('common.close')} onPress={goBack} />
      </View>
    );
  }
  const ed = book.editions[player.lang]!;
  const ch = ed.chapters[player.chapter] ?? ed.chapters[0];
  const availList = avail[availKey];
  const voices = NARRATORS.filter((n) => n.lang === player.lang && (!availList || availList.includes(n.id)));
  const chosen = narratorFor(player.lang, narratorByLang[player.lang]);
  // seçilen anlatıcının sesi yoksa gerçekte çalan (ilk sesi olan) gösterilir
  const narrator = voices.find((v) => v.id === chosen?.id) ?? voices[0] ?? chosen;
  const offline = downloads.includes(`${book.id}:${player.lang}`);
  const sleepRemain = player.sleep.kind === 'minutes' ? Math.max(0, (player.sleep.endsAt - now) / 1000) : 0;
  const hasNext = player.chapter + 1 < ed.chapters.length;
  const dur = chapterDuration(player);

  const goChapter = (i: number) => {
    if (i < 0 || i >= ed.chapters.length) return;
    if (!chapterUnlocked(sub, i)) return router.push(`/paywall?book=${book.id}`);
    press();
    setChapter(i);
  };

  const sleepLabel = player.sleep.kind === 'minutes' ? formatTime(sleepRemain) : player.sleep.kind === 'chapter' ? t('player.chapterEnd') : t('player.sleep');

  const topBar = (
    <View style={{ flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', marginTop: 8 }}>
      <IconButton name="chevron-down" label={t('player.minimize')} bg={colors.dim} onPress={goBack} />
      <View style={{ flexDirection: 'row', alignItems: 'center', gap: 6, minHeight: 30, paddingHorizontal: 12, borderRadius: 15, backgroundColor: colors.dim }}>
        <Icon name={offline ? 'checkmark' : 'cloud-outline'} size={14} color={offline ? colors.success : colors.textSoft} />
        <Text style={{ fontFamily: fonts.body, fontSize: 12, color: colors.textOnTintStrong }}>{offline ? t('player.offline') : t('player.stream')}</Text>
      </View>
      <IconButton name="book-outline" label={t('player.toReader')} bg={colors.dim} onPress={() => router.push(`/reader/${book.id}?lang=${player.lang}`)} />
    </View>
  );

  const stage = (
    <>
      {player.noAudio && (
        <View style={{ marginTop: 12, flexDirection: 'row', gap: 12, alignItems: 'center', padding: 12, borderRadius: 16, backgroundColor: colors.veil }}>
          <SadDamla />
          <View style={{ flex: 1, gap: 2 }}>
            <Text style={{ fontFamily: fonts.bodySemi, fontSize: 13, color: colors.text }}>{t('player.noAudio')}</Text>
            <Text style={{ fontFamily: fonts.body, fontSize: 12, color: colors.textOnTint }}>{t('player.noAudioSub')}</Text>
          </View>
          <Tap onPress={() => router.push(`/reader/${book.id}?lang=${player.lang}`)} style={{ paddingHorizontal: 14, minHeight: 44, borderRadius: 22, backgroundColor: colors.accent, justifyContent: 'center' }}>
            <Text style={{ fontFamily: fonts.bodySemi, fontSize: 12, color: colors.accentText }}>{t('book.read')}</Text>
          </Tap>
        </View>
      )}
      {showText || player.noAudio ? (
        <View style={{ flex: 1, minHeight: compact ? 60 : 260, marginTop: 12 }}>
          <ReadAlong bookId={book.id} lang={player.lang} chapter={player.chapter} position={player.position} duration={dur} onSeek={seekTo} />
        </View>
      ) : (
        <View style={{ flex: 1, alignItems: 'center', justifyContent: 'center', minHeight: compact ? 0 : 260, overflow: compact ? 'hidden' : 'visible' }}>
          <Floating distance={player.playing ? 8 : 0} duration={3000}>
            <BookCover book={book} width={coverW} title={ed.title} />
          </Floating>
        </View>
      )}
    </>
  );

  const controls = (
    <>
      {/* bölüm bitti, sonraki kilitli: kutlama + kitaba özel abonelik daveti (en doğru an) */}
      {!player.playing && hasNext && !chapterUnlocked(sub, player.chapter + 1) && dur > 0 && player.position >= dur - 2 && (
        <Tap onPress={() => router.push(`/paywall?book=${book.id}`)} style={{ marginBottom: 14, borderRadius: 20, padding: 16, backgroundColor: colors.accent, flexDirection: 'row', alignItems: 'center', gap: 12 }}>
          <Icon name="sparkles" size={24} color={colors.accentText} />
          <View style={{ flex: 1, gap: 2 }}>
            <Text style={{ fontFamily: fonts.bodySemi, fontSize: 15, color: colors.accentText }}>{t('player.chapterDone', { n: player.chapter + 1 })}</Text>
            <Text style={{ fontFamily: fonts.body, fontSize: 12, color: colors.accentText }}>{t('player.continueTrial')}</Text>
          </View>
          <Icon name="arrow-forward-circle" size={28} color={colors.accentText} />
        </Tap>
      )}

      <View style={{ gap: 4 }}>
        <T v="title" style={{ fontSize: compact ? 21 : 24, lineHeight: compact ? 26 : 29 }} numberOfLines={1}>
          {ch?.title}
        </T>
        <T v="muted" numberOfLines={1} style={{ fontSize: 14, color: colors.textOnTint }}>
          {ed.title} · {t('player.narratedBy', { name: narrator?.name ?? '' })}
        </T>
      </View>

      <View style={{ marginTop: compact ? 12 : 20, gap: 6 }}>
        <Waveform
          label={t('player.position')}
          value={`${formatTime(player.position)} / ${formatTime(dur)}`}
          seed={book.id + player.chapter}
          progress={dur ? player.position / dur : 0}
          onSeek={(f) => seekTo(f * dur)}
          onStep={seek}
        />
        <View style={{ flexDirection: 'row', justifyContent: 'space-between' }}>
          <T v="small" style={{ color: colors.textOnTint, fontVariant: ['tabular-nums'] }}>
            {formatTime(player.position)}
          </T>
          <T v="small" style={{ color: colors.textOnTint, fontVariant: ['tabular-nums'] }}>
            −{formatTime(dur - player.position)}
          </T>
        </View>
      </View>

      <View style={{ flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', marginTop: compact ? 6 : 14 }}>
        <IconButton name="play-skip-back" label={t('player.prev')} bg="transparent" color={player.chapter > 0 ? colors.text : colors.veilEdge} disabled={player.chapter === 0} onPress={() => goChapter(player.chapter - 1)} />
        <IconButton name="play-back" label={t('player.back15')} size={56} bg="transparent" onPress={() => seek(-15)} />
        <IconButton name={player.playing ? 'pause' : 'play'} label={player.playing ? t('player.pause') : t('player.play')} size={compact ? 72 : 84} bg={player.noAudio ? colors.veilStrong : colors.accent} color={player.noAudio ? colors.veilMuted : colors.accentText} onPress={togglePlay} />
        <IconButton name="play-forward" label={t('player.fwd15')} size={56} bg="transparent" onPress={() => seek(15)} />
        <IconButton name="play-skip-forward" label={t('player.next')} bg="transparent" color={hasNext ? colors.text : colors.veilEdge} disabled={!hasNext} onPress={() => goChapter(player.chapter + 1)} />
      </View>

      <View style={{ flexDirection: 'row', gap: 8, marginTop: compact ? 10 : 20 }}>
        {[
          { key: 'speed', top: `${speed}x`, label: t('player.speed'), onPress: () => setSpeed(SPEEDS[(SPEEDS.indexOf(speed) + 1) % SPEEDS.length]) },
          { key: 'sleep', icon: 'moon' as const, label: sleepLabel, onPress: () => setSleepOpen(true), on: player.sleep.kind !== 'off' },
          { key: 'voice', icon: 'mic-outline' as const, label: narrator?.name ?? t('player.voiceTitle'), onPress: () => setVoiceOpen(true) },
          { key: 'text', icon: 'document-text-outline' as const, label: t('player.text'), onPress: () => setShowText((v) => !v), on: showText || player.noAudio },
        ].map((b) => (
          <Pressable
            key={b.key}
            accessibilityRole="button"
            accessibilityLabel={b.top ? `${b.label}: ${b.top}` : b.label}
            accessibilityState={{ selected: !!b.on }}
            onPress={() => {
              press();
              b.onPress();
            }}
            style={({ pressed }) => ({ flex: 1, minHeight: compact ? 54 : 62, paddingHorizontal: 4, paddingVertical: 6, borderRadius: 18, backgroundColor: b.on ? colors.accentVeil : colors.veil, alignItems: 'center', justifyContent: 'center', gap: 4, opacity: pressed ? 0.85 : 1, transform: [{ scale: pressed ? 0.98 : 1 }] })}
          >
            {b.top ? (
              <Text style={{ fontFamily: fonts.bodySemi, fontSize: 15, color: colors.text }}>{b.top}</Text>
            ) : (
              <Icon name={b.icon!} size={18} color={b.on ? colors.accent : colors.text} />
            )}
            <Text numberOfLines={1} style={{ fontFamily: fonts.body, fontSize: 11, color: b.on ? colors.accent : colors.textOnTint }}>
              {b.label}
            </Text>
          </Pressable>
        ))}
      </View>
    </>
  );

  return (
    <LinearGradient colors={[shade(book.color, 0.3), shade(book.color, 0.75), colors.bgAbyss]} locations={[0, 0.5, 1]} style={{ flex: 1 }}>
      <SafeAreaView style={{ flex: 1 }}>
        {landscape ? (
          <View style={{ flex: 1, flexDirection: 'row', gap: 24, width: '100%', maxWidth: 900, alignSelf: 'center', paddingHorizontal: 24 }}>
            <View style={{ flex: 0.8 }}>
              {topBar}
              {stage}
            </View>
            <ScrollView style={{ flex: 1 }} contentContainerStyle={{ flexGrow: 1, justifyContent: 'center', paddingVertical: 12 }} showsVerticalScrollIndicator={false}>
              {controls}
            </ScrollView>
          </View>
        ) : (
          <View style={{ flex: 1, width: '100%', maxWidth: 560, alignSelf: 'center', paddingHorizontal: 24, paddingBottom: compact ? 8 : 16 }}>
            {topBar}
            {stage}
            {controls}
          </View>
        )}
      </SafeAreaView>

      {/* Uyku zamanlayıcısı */}
      <Sheet visible={sleepOpen} onClose={() => setSleepOpen(false)}>
        <View style={{ gap: 16 }}>
          <View style={{ flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center' }}>
            <T v="heading" style={{ fontSize: 22 }}>
              {t('player.sleepTitle')}
            </T>
            {player.sleep.kind !== 'off' && (
              <Tap onPress={() => setSleep('off')} style={{ minHeight: 44, minWidth: 44, alignItems: 'flex-end', justifyContent: 'center' }}>
                <Text style={{ color: colors.accent, fontFamily: fonts.bodyMedium }}>{t('player.off')}</Text>
              </Tap>
            )}
          </View>
          {player.sleep.kind === 'minutes' && <T v="muted">{t('player.stopsIn', { t: formatTime(sleepRemain) })}</T>}
          <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 10 }}>
            {SLEEP_OPTIONS.map((value) => {
              const o = { value, label: value === 'chapter' ? t('player.chapterEnd') : value === 60 ? t('player.hour') : t('common.min', { n: value }) };
              const on =
                (o.value === 'chapter' && player.sleep.kind === 'chapter') ||
                (typeof o.value === 'number' && player.sleep.kind === 'minutes' && player.sleep.total === o.value * 60);
              return (
                <Pressable
                  key={o.label}
                  accessibilityRole="button"
                  accessibilityState={{ selected: on }}
                  onPress={() => {
                    success();
                    setSleep(o.value);
                    setSleepOpen(false);
                  }}
                  style={{ width: '31%', flexGrow: 1, minHeight: 56, borderRadius: 16, borderWidth: 1, borderColor: on ? colors.accent : colors.border, backgroundColor: on ? colors.accent : colors.bg, alignItems: 'center', justifyContent: 'center' }}
                >
                  <Text style={{ fontFamily: fonts.bodySemi, fontSize: 15, color: on ? colors.accentText : colors.text }}>{o.label}</Text>
                </Pressable>
              );
            })}
          </View>
          <View style={{ flexDirection: 'row', alignItems: 'center', gap: 12, paddingVertical: 4 }}>
            <View style={{ flex: 1, gap: 2 }}>
              <Text style={{ fontFamily: fonts.bodySemi, fontSize: 14, color: colors.text }}>{t('player.fade')}</Text>
              <T v="muted" style={{ fontSize: 12 }}>
                {t('player.fadeSub')}
              </T>
            </View>
            <Switch value={fadeOut} onValueChange={setFadeOut} trackColor={{ true: colors.accent, false: colors.border }} thumbColor={fadeOut ? colors.accentText : colors.textMuted} accessibilityLabel={t('player.fade')} />
          </View>
        </View>
      </Sheet>

      {/* Anlatıcı seçimi */}
      <Sheet visible={voiceOpen} onClose={() => setVoiceOpen(false)}>
        <View style={{ gap: 12 }}>
          <T v="heading" style={{ fontSize: 22 }}>
            {t('player.voiceTitle')}
          </T>
          {voices.length === 1 && <T v="muted">{t('player.oneVoice', { name: voices[0].name })}</T>}
          {voices.map((n) => {
            const on = narrator?.id === n.id;
            return (
              <Tap
                key={n.id}
                accessibilityState={{ selected: on }}
                onPress={() => {
                  setNarrator(player.lang, n.id);
                  setVoiceOpen(false);
                }}
                style={{ flexDirection: 'row', alignItems: 'center', gap: 12, padding: 14, borderRadius: 16, borderWidth: 1, borderColor: on ? colors.accent : colors.border, backgroundColor: on ? colors.accentSurface : 'transparent' }}
              >
                <Icon name="mic" size={18} color={on ? colors.accent : colors.textMuted} />
                <View style={{ flex: 1 }}>
                  <Text style={{ fontFamily: fonts.bodySemi, fontSize: 15, color: colors.text }}>{n.name}</Text>
                  <T v="small">{narratorStyle(n, t)}</T>
                </View>
                {on && <Icon name="checkmark-circle" size={20} color={colors.accent} />}
              </Tap>
            );
          })}
        </View>
      </Sheet>
    </LinearGradient>
  );
}
