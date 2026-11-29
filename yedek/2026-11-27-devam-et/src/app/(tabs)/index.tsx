// Ana sayfa
import { LinearGradient } from 'expo-linear-gradient';
import { router, useIsFocused } from 'expo-router';
import React, { useCallback, useEffect, useMemo, useState } from 'react';
import { FlatList, Platform, Pressable, ScrollView, Text, View } from 'react-native';
import { AuthorShelf } from '@/components/Authors';
import { Featured } from '@/components/Featured';
import { RatingBadge } from '@/components/Stars';
import { TopShelf } from '@/components/TopShelf';
import { useCommunity } from '@/lib/community';
import { Avatar } from '@/components/Avatar';
import { BookCover } from '@/components/BookCover';
import { LiveOwl } from '@/components/LiveOwl';
import { StoryRow } from '@/components/StoryRow';
import { BookBuddy, type BuddyMood, type BuddyName } from '@/components/Crew';
import { CrewIntro } from '@/components/CrewIntro';
import { cheer } from '@/lib/mascot';
import { bookFrac, bookPages, pageAt } from '@/lib/pages';
import { useMascotOn, ScreenActive } from '@/lib/motion';
import { useStories } from '@/lib/stories';
import { Button, Chip, Icon, IconButton, Progress, Screen, SectionHeader, T, Tap } from '@/components/ui';
import { adultBooks, type Book, bookTitle, CATEGORY_IDS, type CategoryId, getBook, type Lang, LANGS, ownLangFirst } from '@/data/books';
import { catKey, type TKey, useT } from '@/i18n';
import { isSubscribed, type State as AppState, streakDays, today, TRIAL_DAYS, useActiveProfile, useApp } from '@/store';
import { colors, fonts, kids, shade } from '@/theme';

function greetingKey(): TKey {
  const h = new Date().getHours();
  if (h < 6) return 'home.night';
  if (h < 12) return 'home.morning';
  if (h < 18) return 'home.day';
  return 'home.evening';
}

const SHELF_ITEM = 112 + 14; // kapak + boşluk
const Shelf = React.memo(function Shelf({ books: list }: { books: Book[] }) {
  const uiLang = useApp((s) => s.uiLang);
  const ratings = useCommunity((s) => s.ratings);
  // rafta en çok 20 kitap ("Tümünü gör" Keşfet'e gider); kapaklar ekrana girdikçe çizilir
  const books = useMemo(() => ownLangFirst(list, uiLang).slice(0, 20), [list, uiLang]);
  return (
    <FlatList
      horizontal
      data={books}
      keyExtractor={(b) => b.id}
      showsHorizontalScrollIndicator={false}
      contentContainerStyle={{ gap: 14, paddingRight: 20 }}
      style={{ marginHorizontal: -20, paddingLeft: 20 }}
      initialNumToRender={4}
      maxToRenderPerBatch={4}
      windowSize={5}
      removeClippedSubviews={Platform.OS === 'android'}
      getItemLayout={(_, i) => ({ length: SHELF_ITEM, offset: SHELF_ITEM * i, index: i })}
      renderItem={({ item: b }) => (
        <View style={{ width: 112, gap: 8 }}>
          <BookCover book={b} width={112} onPress={() => router.push(`/book/${b.id}`)} />
          <Text numberOfLines={1} style={{ fontFamily: fonts.bodyMedium, fontSize: 13, color: colors.text }}>
            {bookTitle(b, uiLang)}
          </Text>
          {ratings[b.id] ? (
            <RatingBadge avg={ratings[b.id].avg} n={ratings[b.id].n} size={11} />
          ) : (
            <Text numberOfLines={1} style={{ fontFamily: fonts.body, fontSize: 11, color: colors.textMuted }}>
              {b.author}
            </Text>
          )}
        </View>
      )}
    />
  );
});

/** "Kaldığın yerden": en son açılan (bitirilmemiş) kitap. Seçici sadece kısa bir anahtar döndürür;
 *  çalarken ilerleme saniyede 4 kez kaydedilse de bu kart yalnızca bölüm/kitap değişince yeniden çizilir. */
function recentKey(s: AppState, pid: string) {
  const progress = s.progress[pid];
  if (!progress) return '';
  const finished = s.finished[pid];
  let best: [string, { lang: string; chapter: number; updatedAt: number; frac?: number }] | undefined;
  for (const [bid, x] of Object.entries(progress)) {
    if (finished?.[bid] && x.updatedAt <= finished[bid].at) continue;
    if (!best || x.updatedAt > best[1].updatedAt) best = [bid, x];
  }
  // okuyucudaki yer kabaca (%5 adımla) anahtara girer: sayfa ilerledikçe kart güncellenir ama her kayıtta değil
  return best ? `${best[0]}|${best[1].lang}|${best[1].chapter}|${Math.round((best[1].frac ?? 0) * 20) / 20}` : '';
}

const GoalCard = React.memo(function GoalCard({ pid }: { pid: string }) {
  const t = useT();
  // dakika değişmedikçe yeniden çizilmez
  const todayMin = useApp((s) => Math.floor((s.activity[pid]?.[today()] ?? 0) / 60));
  const streak = useApp((s) => streakDays(s.activity[pid]));
  const goal = useApp((s) => s.dailyGoalMin);
  return (
    <Tap accessibilityLabel={t('stats.open')} onPress={() => router.push('/stats')} style={{ marginTop: 20, backgroundColor: colors.surface, borderRadius: 20, padding: 16, flexDirection: 'row', gap: 14, alignItems: 'center', borderWidth: 1, borderColor: colors.border }}>
      <View style={{ width: 48, height: 48, borderRadius: 14, backgroundColor: colors.accentSurfaceHigh, alignItems: 'center', justifyContent: 'center' }}>
        <Icon name="flame" size={24} color={colors.accent} />
      </View>
      <View style={{ flex: 1, gap: 8 }}>
        <View style={{ flexDirection: 'row', justifyContent: 'space-between', flexWrap: 'wrap', columnGap: 10 }}>
          <Text style={{ fontFamily: fonts.bodySemi, fontSize: 15, color: colors.text, flexShrink: 1 }}>{streak > 0 ? t('home.streak', { n: streak }) : t('home.startStreak')}</Text>
          <T v="muted">
            {todayMin} / {t('common.min', { n: goal })}
          </T>
        </View>
        <Progress value={todayMin / goal} height={6} />
        <T v="muted" style={{ fontSize: 12 }}>
          {todayMin >= goal ? t('home.goalDone') : t('home.goalLeft', { n: goal - todayMin })}
        </T>
      </View>
      <Icon name="chevron-forward" size={18} color={colors.textMuted} />
    </Tap>
  );
});

const ContinueCard = React.memo(function ContinueCard({ pid }: { pid: string }) {
  const t = useT();
  const key = useApp((s) => recentKey(s, pid));
  const play = useApp((s) => s.play);
  if (!key) return null;
  const [id, lang, ch, fr] = key.split('|');
  const book = getBook(id);
  if (!book || book.kids) return null;
  const p = { lang: lang as Lang, chapter: Number(ch) };
  const ed = book.editions[p.lang];
  return (
    <View style={{ marginTop: 24, gap: 12 }}>
      <T v="label">{t('home.continue')}</T>
      {/* kitabın rengi kapağın arkasından karta sızar */}
      <LinearGradient colors={[shade(book.color, 0.55), colors.surface]} locations={[0, 0.62]} start={{ x: 0, y: 0.2 }} end={{ x: 1, y: 0.8 }} style={{ borderRadius: 24, padding: 16, flexDirection: 'row', gap: 16, alignItems: 'center' }}>
        <BookCover book={book} width={86} title={bookTitle(book, p.lang)} onPress={() => router.push(`/book/${book.id}?lang=${p.lang}`)} />
        <View style={{ flex: 1, gap: 8 }}>
          <T v="heading">{bookTitle(book, p.lang)}</T>
          <T v="muted">
            {book.editions[p.lang]?.chapters[p.chapter]?.title ?? ''} · {LANGS.find((l) => l.id === p.lang)?.label}
          </T>
          {ed ? (
            <>
              <T v="small">{t('reader.pageOf', { n: pageAt(ed, p.chapter, Number(fr) || 0), total: bookPages(ed) })}</T>
              <Progress value={bookFrac(ed, p.chapter, Number(fr) || 0)} />
            </>
          ) : null}
          <View style={{ flexDirection: 'row', gap: 10, alignItems: 'center' }}>
            <IconButton name="play" label={t('home.resume')} bg={colors.accent} color={colors.accentText} onPress={() => play(book.id, { lang: p.lang })} />
            <IconButton name="book-outline" label={t('home.toReader')} bg={colors.surfaceHigh} onPress={() => router.push(`/reader/${book.id}?lang=${p.lang}`)} />
          </View>
        </View>
      </LinearGradient>
    </View>
  );
});

/** Ekipten biri birkaç saniye hareket edip sakinleşir (ekranı yormasın diye) */
const PeekBuddy = React.memo(function PeekBuddy({ name, mood, size }: { name: BuddyName; mood: BuddyMood; size: number }) {
  const on = useMascotOn();
  const [live, setLive] = useState(true);
  useEffect(() => {
    const id = setTimeout(() => setLive(false), 6000);
    return () => clearTimeout(id);
  }, []);
  if (!on) return null;
  return <BookBuddy name={name} mood={live ? mood : 'idle'} size={size} still={!live} />;
});

/** Selam veren Bilge: açılışta el sallar (gece uykulu), birkaç saniye sonra sakinleşir; dokununca selamını söyler */
const GreetOwl = React.memo(function GreetOwl() {
  const t = useT();
  const on = useMascotOn();
  const [night] = useState(() => {
    const h = new Date().getHours();
    return h >= 22 || h < 5;
  });
  const [live, setLive] = useState(true);
  // günün ilk açılışında Bilge selam verir (günde bir kez)
  useEffect(() => {
    const st = useStories.getState();
    if (!on || st.greetDay === today()) return;
    if (!st.crewMet) {
      st.setGreetDay(today()); // ilk gün tanışma sahnesi var, ayrıca selam kartı çıkmasın
      return;
    }
    const id = setTimeout(() => {
      useStories.getState().setGreetDay(today());
      cheer(night ? { mood: 'reading', title: t('greet.night' as TKey), crew: { nese: 'sleepy', merak: 'sleepy', damla: 'sleepy' } } : { mood: 'wave', title: t('greet.day' as TKey), crew: { nese: 'wink' } });
    }, 2500);
    return () => clearTimeout(id);
  }, [on, night, t]);
  useEffect(() => {
    const id = setTimeout(() => setLive(false), 6000); // ekranı yormamak için 6 sn sonra durur
    return () => clearTimeout(id);
  }, [live]);
  if (!on) return null;
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={t(night ? ('greet.night' as TKey) : ('greet.day' as TKey))}
      onPress={() => {
        setLive(true);
        cheer(night ? { mood: 'reading', title: t('greet.night' as TKey), crew: { nese: 'sleepy', merak: 'sleepy', damla: 'sleepy' } } : { mood: 'wave', title: t('greet.day' as TKey), crew: { nese: 'wink' } });
      }}
      style={{ marginRight: 10 }}
    >
      <LiveOwl size={46} mood={night ? 'reading' : 'wave'} bob={live} still={!live} />
    </Pressable>
  );
});

/** "Unutmadın mı?" kartı: bugün hedef tamamlanmadıysa Bilge her gün farklı bir yüzle hatırlatır */
const NUDGE_MOODS = ['angry', 'sad', 'sleepy', 'shock', 'think', 'love'] as const;
const OwlNudge = React.memo(function OwlNudge({ pid }: { pid: string }) {
  const t = useT();
  const key = useApp((s) => recentKey(s, pid));
  const behind = useApp((s) => Math.floor((s.activity[pid]?.[today()] ?? 0) / 60) < s.dailyGoalMin);
  const play = useApp((s) => s.play);
  const off = useStories((s) => s.nudgeOff);
  const hide = useStories((s) => s.hideNudge);
  const on = useMascotOn();
  if (!on || !key || !behind || off === today()) return null;
  const [id, lang, ch] = key.split('|');
  const book = getBook(id);
  if (!book || book.kids) return null;
  // her gün farklı yüz (ayın gününe göre)
  const mood = NUDGE_MOODS[Number(today().slice(-2)) % NUDGE_MOODS.length];
  return (
    <View style={{ marginTop: 16, borderRadius: 22, backgroundColor: colors.surface, borderWidth: 1, borderColor: colors.accentLine, padding: 14, flexDirection: 'row', alignItems: 'center', gap: 12 }}>
      <View style={{ width: 64, height: 64, borderRadius: 18, backgroundColor: colors.wineHigh, alignItems: 'center', justifyContent: 'center' }}>
        <LiveOwl size={58} mood={mood} />
      </View>
      <View style={{ flex: 1, gap: 4 }}>
        <Text style={{ fontFamily: fonts.bodySemi, fontSize: 15.5, color: colors.text }}>{t(`nudge.${mood}` as TKey)}</Text>
        <Text numberOfLines={1} style={{ fontFamily: fonts.body, fontSize: 12.5, color: colors.textMuted }}>
          {bookTitle(book, lang as Lang)} · {t('nudge.chapter' as TKey, { n: Number(ch) + 1 })}
        </Text>
        <Pressable
          accessibilityRole="button"
          onPress={() => {
            play(book.id, { lang: lang as Lang });
            router.push('/player');
          }}
          style={({ pressed }) => ({ alignSelf: 'flex-start', marginTop: 6, flexDirection: 'row', alignItems: 'center', gap: 6, paddingHorizontal: 14, paddingVertical: 8, borderRadius: 99, backgroundColor: colors.accent, opacity: pressed ? 0.85 : 1 })}
        >
          <Text style={{ fontFamily: fonts.bodySemi, fontSize: 13, color: colors.accentText }}>{t('nudge.go' as TKey)}</Text>
          <Icon name="arrow-forward" size={14} color={colors.accentText} />
        </Pressable>
      </View>
      <Pressable accessibilityRole="button" accessibilityLabel={t('common.close')} hitSlop={10} onPress={() => hide(today())} style={{ alignSelf: 'flex-start', padding: 4 }}>
        <Icon name="close" size={18} color={colors.textMuted} />
      </Pressable>
    </View>
  );
});

const KidsCard = React.memo(function KidsCard() {
  const t = useT();
  const hasKid = useApp((s) => s.profiles.some((p) => p.kind === 'kid'));
  return (
    /* çocuk modu girişi: yetişkin kartı, içinden yalnızca küçük bir delikle çocuk dünyası görünür */
    <Tap onPress={() => router.push('/profiles')} style={{ marginTop: 28, borderRadius: 24, backgroundColor: colors.surface, borderWidth: 1, borderColor: colors.border, padding: 14, flexDirection: 'row', alignItems: 'center', gap: 14 }}>
      <View style={{ width: 68, height: 68, borderRadius: 34, backgroundColor: kids.sky, alignItems: 'center', justifyContent: 'center', overflow: 'hidden' }}>
        <LiveOwl size={52} bob={false} />
      </View>
      <View style={{ flex: 1, gap: 2 }}>
        <T v="heading">{t('home.kidsTitle')}</T>
        <T v="muted">{hasKid ? t('home.kidsSub') : t('profiles.add')}</T>
      </View>
      <Icon name="chevron-forward" size={18} color={colors.textMuted} />
    </Tap>
  );
});

type Section = { key: string; render: () => React.ReactNode };

function Home() {
  const catalogRev = useApp((s) => s.catalogRev); // kitaplar yenilenince ekran yeniden çizilsin
  const t = useT();
  const profile = useActiveProfile();
  const pid = profile?.id ?? '_';
  // sadece "yeni kullanıcı mı" bilgisi; ilerleme her kaydedildiğinde ana sayfa yeniden çizilmez
  const isNew = useApp((s) => !s.progress[pid] || Object.keys(s.progress[pid]).length === 0);
  const interests = useApp((s) => s.interests);
  const uiLang = useApp((s) => s.uiLang);
  const subscribed = useApp((s) => isSubscribed(s.subscription));
  const play = useApp((s) => s.play);
  const [cat, setCat] = useState<CategoryId | 'all'>('all');

  // ilk kez gelen kullanıcı: tek dokunuşla dinleyeceği bir ilk hikâye (ilgi alanına ve diline uygun)
  const firstBook = useMemo(() => {
    if (!isNew) return undefined;
    const inLang = adultBooks.filter((b) => !!b.editions[uiLang]);
    const pool = inLang.filter((b) => b.categories.some((c) => interests.includes(c)));
    const pick = (list: Book[]) => list.find((b) => b.id === 'kurk-mantolu-madonna') ?? list[0];
    return pick(pool.length ? pool : inLang) ?? adultBooks[0];
    // catalogRev: liste sunucudan yenilenince yeniden seç
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [isNew, uiLang, interests, catalogRev]);
  const firstLang = firstBook ? (firstBook.editions[uiLang] ? uiLang : (Object.keys(firstBook.editions)[0] as typeof uiLang)) : uiLang;

  // raf listeleri her çizimde yeniden süzülmez: katalog, dil, ilgi alanı ya da kategori değişince hesaplanır
  const mainShelf = useMemo(() => {
    if (cat !== 'all') return adultBooks.filter((b) => b.categories.includes(cat));
    const forYou = adultBooks.filter((b) => b.categories.some((c) => interests.includes(c)));
    return forYou.length ? forYou : adultBooks;
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [cat, interests, catalogRev]);
  const shelves = useMemo(
    () =>
      (
        [
          ['detective', t('home.detective'), adultBooks.filter((b) => b.categories.includes('polisiye'))],
          ['lang', t('home.inYourLang'), adultBooks.filter((b) => !!b.editions[uiLang])],
          ['classics', t('home.classics'), adultBooks.filter((b) => b.categories.includes('klasik'))],
          ['stories', t('home.stories'), adultBooks.filter((b) => b.categories.some((c) => c === 'oyku' || c === 'tiyatro'))],
          ['genre', t('home.genre'), adultBooks.filter((b) => b.categories.some((c) => c === 'fantastik' || c === 'bilimkurgu'))],
          ['biz', t('home.bizSelf'), adultBooks.filter((b) => b.categories.includes('is') || b.categories.includes('kisisel'))],
        ] as [string, string, Book[]][]
      ).filter(([, , list]) => list.length > 0),
    // eslint-disable-next-line react-hooks/exhaustive-deps
    [uiLang, catalogRev],
  );

  // Ana sayfa tek bir kaydırmalı liste: ekranın altında kalan raflar, kullanıcı oraya inince çizilir
  const sections: Section[] = [
    {
      key: 'top',
      render: () => (
        <View style={{ flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', marginTop: 12 }}>
          <View style={{ gap: 4, flex: 1 }}>
            <T v="muted">
              {t(greetingKey())}
              {profile ? `, ${profile.name}` : ''}
            </T>
            <T v="title" style={{ fontSize: 27 }}>
              {t('home.title')}
            </T>
          </View>
          <GreetOwl />
          <Pressable accessibilityRole="button" accessibilityLabel={t('home.switchProfile')} onPress={() => router.push('/profiles')}>
            <Avatar uri={profile?.avatarUri} name={profile?.name ?? '?'} size={46} radius={23} color={profile?.color} />
          </Pressable>
        </View>
      ),
    },
    { key: 'stories', render: () => <StoryRow /> },
    { key: 'nudge', render: () => <OwlNudge pid={pid} /> },
    { key: 'featured', render: () => <Featured /> },
    { key: 'goal', render: () => <GoalCard pid={pid} /> },
  ];
  if (firstBook)
    sections.push({
      key: 'first',
      render: () => (
        <View style={{ marginTop: 20, backgroundColor: colors.surface, borderRadius: 24, padding: 16, gap: 14, borderWidth: 1, borderColor: colors.accentLine }}>
          {/* Neşe (öneri sorumlusu) köşeden göz kırpıyor */}
          <View pointerEvents="none" style={{ position: 'absolute', right: 10, top: -26 }}>
            <PeekBuddy name="nese" mood="happy" size={56} />
          </View>
          <T v="label" style={{ color: colors.accent }}>
            {t('home.firstLabel')}
          </T>
          <View style={{ flexDirection: 'row', gap: 16, alignItems: 'center' }}>
            <BookCover book={firstBook} width={86} title={bookTitle(firstBook, firstLang)} onPress={() => router.push(`/book/${firstBook.id}?lang=${firstLang}`)} />
            <View style={{ flex: 1, gap: 6 }}>
              <T v="heading">{bookTitle(firstBook, firstLang)}</T>
              <T v="muted">{firstBook.author}</T>
              <T v="small">{t('home.firstSub', { n: Math.max(1, Math.round((firstBook.editions[firstLang]?.chapters[0]?.durationSec ?? 600) / 60)) })}</T>
            </View>
          </View>
          <Button
            title={t('home.firstCta')}
            icon="play"
            onPress={() => {
              play(firstBook.id, { lang: firstLang, chapter: 0 });
              router.push('/player');
            }}
          />
        </View>
      ),
    });
  if (!subscribed)
    sections.push({
      key: 'trial',
      render: () => (
        <Tap onPress={() => router.push('/paywall')} style={{ marginTop: 14, borderRadius: 20, overflow: 'hidden' }}>
          <LinearGradient colors={[colors.wineHigh, colors.wineLow]} start={{ x: 0, y: 0 }} end={{ x: 1, y: 1 }} style={{ padding: 16, flexDirection: 'row', alignItems: 'center', gap: 12 }}>
            <View style={{ flex: 1, gap: 4 }}>
              <Text style={{ fontFamily: fonts.display, fontSize: 18, color: colors.textBright }}>{t('home.trialTitle', { n: TRIAL_DAYS })}</Text>
              <Text style={{ fontFamily: fonts.body, fontSize: 12, color: colors.textOnWine }}>{t('home.trialSub')}</Text>
            </View>
            <Icon name="arrow-forward-circle" size={32} color={colors.accent} />
          </LinearGradient>
        </Tap>
      ),
    });
  sections.push(
    { key: 'continue', render: () => <ContinueCard pid={pid} /> },
    {
      key: 'main',
      render: () => (
        <>
          <ScrollView horizontal showsHorizontalScrollIndicator={false} style={{ marginTop: 24, marginHorizontal: -20 }} contentContainerStyle={{ gap: 8, paddingHorizontal: 20 }}>
            <Chip label={t('common.all')} active={cat === 'all'} onPress={() => setCat('all')} />
            {CATEGORY_IDS.filter((c) => c !== 'cocuk').map((c) => (
              <Chip key={c} label={t(catKey(c))} active={cat === c} onPress={() => setCat(c)} />
            ))}
          </ScrollView>
          <View style={{ marginTop: 20 }}>
            <SectionHeader left={<PeekBuddy name="nese" mood="wink" size={40} />} title={cat === 'all' ? t('home.forYou') : t(catKey(cat))} action={t('common.seeAll')} onAction={() => router.push('/explore')} />
            <Shelf books={mainShelf} />
          </View>
        </>
      ),
    },
    {
      key: 'popular',
      render: () => (
        <View style={{ marginTop: 28 }}>
          <SectionHeader title={t('home.popular')} />
          <TopShelf />
        </View>
      ),
    },
    {
      key: 'authors',
      render: () => (
        <View style={{ marginTop: 28 }}>
          <SectionHeader title={t('home.authors')} />
          <AuthorShelf />
        </View>
      ),
    },
    { key: 'kids', render: () => <KidsCard /> },
    ...shelves.map(([key, title, list]) => ({
      key,
      render: () => (
        <View style={{ marginTop: 28 }}>
          <SectionHeader title={title} />
          <Shelf books={list} />
        </View>
      ),
    })),
  );

  const renderItem = useCallback(({ item }: { item: Section }) => <>{item.render()}</>, []);
  return (
    <Screen scroll={false} contentStyle={{ flex: 1 }}>
      <FlatList
        data={sections}
        keyExtractor={(x) => x.key}
        renderItem={renderItem}
        extraData={sections}
        contentContainerStyle={{ paddingBottom: 140 }}
        showsVerticalScrollIndicator={false}
        initialNumToRender={6}
        maxToRenderPerBatch={2}
        windowSize={5}
      />
      {/* ilk açılışta ekiple tanışma */}
      <CrewIntro />
    </Screen>
  );
}

/** Sekme görünmüyorken içindeki maskot/animasyonlar dursun */
export default function HomeScreen() {
  const focused = useIsFocused();
  return (
    <ScreenActive value={focused}>
      <Home />
    </ScreenActive>
  );
}
