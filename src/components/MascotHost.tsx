// Bilge'nin tepki kartı: ekranın üstünden kayarak gelir, birkaç saniye sonra kendiliğinden gider.
// Ayrıca gerçek olayları izler ve tepki verir:
//  • günlük okuma hedefi tamamlanınca → kutlama + konfeti
//  • bir kitap bitince → kutlama + konfeti
//  • yeni rozet kazanılınca → sevinç
// Senkronizasyonla toplu gelen eski veriler kutlanmaz (sadece şu an olanlar).
import React, { useEffect, useRef, useState } from 'react';
import { Animated, Easing, Pressable, Text, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import { Confetti } from '@/components/Confetti';
import { BookBuddy, type BuddyName } from '@/components/Crew';
import { LiveOwl } from '@/components/LiveOwl';
import { bookTitle, getBook } from '@/data/books';
import { type TKey, useT } from '@/i18n';
import { computeBadges, earnedKey } from '@/lib/badges';
import { cheer, useMascot } from '@/lib/mascot';
import { useMascotOn, useReduceMotion } from '@/lib/motion';
import { useStories } from '@/lib/stories';
import { today, useActiveProfile, useApp } from '@/store';
import { colors, fonts } from '@/theme';

function Watchers() {
  const t = useT();
  const pid = useActiveProfile()?.id ?? '_';
  const uiLang = useApp((s) => s.uiLang);
  const kid = useActiveProfile()?.kind === 'kid';

  // günlük hedef: bu oturumda "tamamlanmadı → tamamlandı" geçişi olursa (günde bir kez)
  const reached = useApp((s) => s.dailyGoalMin > 0 && Math.floor((s.activity[pid]?.[today()] ?? 0) / 60) >= s.dailyGoalMin);
  const prevReached = useRef<{ pid: string; v: boolean } | null>(null);
  useEffect(() => {
    const was = prevReached.current?.pid === pid ? prevReached.current.v : null; // profil değişince baştan
    prevReached.current = { pid, v: reached };
    if (was !== false || !reached) return;
    const st = useStories.getState();
    if (st.goalDay === today()) return;
    st.setGoalDay(today());
    cheer({ mood: 'celebrate', title: t('cheer.goal' as TKey), sub: t('cheer.goalSub' as TKey), confetti: true, crew: { nese: 'cheer', merak: 'cheer', damla: 'joyCry' } });
  }, [reached, pid, t]);

  // kitap bitti: sayı bir artar ve yeni kaydın zamanı az önce ise
  const doneCount = useApp((s) => Object.keys(s.finished[pid] ?? {}).length);
  const prevDone = useRef<{ pid: string; n: number } | null>(null);
  useEffect(() => {
    const was = prevDone.current?.pid === pid ? prevDone.current.n : null;
    prevDone.current = { pid, n: doneCount };
    if (was === null || doneCount !== was + 1) return;
    const list = Object.entries(useApp.getState().finished[pid] ?? {}).sort((a, b) => b[1].at - a[1].at);
    const [bookId, f] = list[0] ?? [];
    if (!bookId || !f || Date.now() - f.at > 2 * 60 * 1000) return;
    const b = getBook(bookId);
    cheer({ mood: 'celebrate', title: t('cheer.finished' as TKey, { title: b ? bookTitle(b, uiLang) : '' }), sub: t('cheer.finishedSub' as TKey), confetti: true, crew: { nese: 'cheer', merak: 'cheer', damla: 'joyCry' } });
  }, [doneCount, pid, t, uiLang]);

  // yeni rozet
  const earned = useApp((s) => earnedKey(s, pid));
  useEffect(() => {
    if (kid) return;
    const st = useStories.getState();
    const seen = st.badgeSeen[pid];
    if (seen === undefined) {
      st.setBadgeSeen(pid, earned); // ilk açılış: var olanlar sessizce "görüldü" sayılır
      return;
    }
    if (seen === earned) return;
    const old = new Set(seen.split(',').filter(Boolean));
    const fresh = earned.split(',').filter((id) => id && !old.has(id));
    st.setBadgeSeen(pid, earned);
    if (!fresh.length || fresh.length > 2) return; // toplu gelen (senkron) rozetler kutlanmaz
    const badge = computeBadges(useApp.getState(), pid).find((x) => x.id === fresh[0]);
    if (badge) cheer({ mood: 'happy', title: t('cheer.badge' as TKey), sub: t(badge.title), crew: { nese: 'cheer' } });
  }, [earned, pid, kid, t]);

  return null;
}

function Toast() {
  const insets = useSafeAreaInsets();
  const reduce = useReduceMotion();
  const cur = useMascot((s) => s.queue[0]);
  const shift = useMascot((s) => s.shift);
  const v = useState(() => new Animated.Value(0))[0];
  const [doneId, setDoneId] = useState<number | null>(null); // konfetisi biten tepki

  useEffect(() => {
    if (!cur) return;
    v.setValue(0);
    Animated.spring(v, { toValue: 1, friction: 7, tension: 70, useNativeDriver: true }).start();
    const id = setTimeout(() => {
      Animated.timing(v, { toValue: 0, duration: reduce ? 1 : 260, easing: Easing.in(Easing.quad), useNativeDriver: true }).start(() => shift());
    }, 4200);
    return () => clearTimeout(id);
  }, [cur, v, shift, reduce]);

  return (
    <>
      {cur?.confetti && doneId !== cur.id && <Confetti key={cur.id} onDone={() => setDoneId(cur.id)} />}
      {cur && (
        <Animated.View
          pointerEvents="box-none"
          style={{
            position: 'absolute',
            top: insets.top + 8,
            left: 12,
            right: 12,
            alignItems: 'center',
            zIndex: 60,
            opacity: v,
            transform: [{ translateY: v.interpolate({ inputRange: [0, 1], outputRange: [-120, 0] }) }],
          }}
        >
          <Pressable
            accessibilityRole="alert"
            accessibilityLiveRegion="polite"
            onPress={() => Animated.timing(v, { toValue: 0, duration: 200, useNativeDriver: true }).start(() => shift())}
            style={{ width: '100%', maxWidth: 520, flexDirection: 'row', alignItems: 'center', gap: 12, padding: 12, borderRadius: 22, backgroundColor: colors.surface, borderWidth: 1, borderColor: colors.accentLine, shadowColor: '#000', shadowOpacity: 0.35, shadowRadius: 18, shadowOffset: { width: 0, height: 8 }, elevation: 10 }}
          >
            <View style={{ width: 58, height: 58, borderRadius: 18, backgroundColor: colors.wineHigh, alignItems: 'center', justifyContent: 'center', overflow: 'visible' }}>
              <LiveOwl size={54} mood={cur.mood} />
            </View>
            <View style={{ flex: 1, gap: 2 }}>
              <Text style={{ fontFamily: fonts.bodySemi, fontSize: 15.5, color: colors.text }}>{cur.title}</Text>
              {!!cur.sub && <Text style={{ fontFamily: fonts.body, fontSize: 13, color: colors.textMuted }}>{cur.sub}</Text>}
            </View>
            {cur.crew && (
              // ekip de katılıyor
              <View style={{ flexDirection: 'row', alignItems: 'flex-end', marginRight: -4 }}>
                {(Object.entries(cur.crew) as [BuddyName, NonNullable<typeof cur.crew>[BuddyName]][]).map(([n, m]) => (
                  <BookBuddy key={n} name={n} mood={m} size={34} />
                ))}
              </View>
            )}
          </Pressable>
        </Animated.View>
      )}
    </>
  );
}

export function MascotHost() {
  const on = useMascotOn();
  if (!on) return null;
  return (
    <>
      <Watchers />
      <Toast />
    </>
  );
}
