// İstatistikler ve rozetler: yıllık kitap hedefi, son 7 gün, toplam süre, kazanılan rozetler.
// Hepsi bu profile özel; telefondaki veriden hesaplanır (sunucuya ayrıca bir şey yazılmaz).
import { router } from 'expo-router';
import React, { useState } from 'react';
import { Text, View } from 'react-native';
import { BackHeader, Chip, Icon, Progress, Screen, T } from '@/components/ui';
import { useT } from '@/i18n';
import { bestStreak, computeBadges } from '@/lib/badges';
import { streakDays, today, useActiveProfile, useApp } from '@/store';
import { colors, fonts } from '@/theme';

const GOALS = [6, 12, 24, 52];

export default function Stats() {
  const t = useT();
  const profile = useActiveProfile();
  const pid = profile?.id ?? '_';
  const days = useApp((s) => s.activity[pid]);
  const pageDays = useApp((s) => s.pages[pid]);
  const finished = useApp((s) => s.finished[pid]);
  const goal = useApp((s) => s.yearGoal[pid] ?? 0);
  const dailyGoal = useApp((s) => s.dailyGoalMin);
  const setYearGoal = useApp((s) => s.setYearGoal);
  const [now] = useState(() => new Date());

  const year = now.getFullYear();
  const month = today(now).slice(0, 7);
  const doneList = Object.values(finished ?? {});
  const doneYear = doneList.filter((f) => new Date(f.at).getFullYear() === year).length;
  const doneMonth = doneList.filter((f) => today(new Date(f.at)).slice(0, 7) === month).length;
  const totalSec = Object.values(days ?? {}).reduce((a, b) => a + b, 0);
  const monthSec = Object.entries(days ?? {})
    .filter(([d]) => d.startsWith(month))
    .reduce((a, [, v]) => a + v, 0);
  const best = Math.max(bestStreak(days), streakDays(days));

  // son 7 gün (bugün en sağda)
  const week = Array.from({ length: 7 }, (_, i) => {
    const d = new Date(now);
    d.setDate(d.getDate() - (6 - i));
    return { key: today(d), label: t('stats.days').split(',')[d.getDay()], min: Math.round((days?.[today(d)] ?? 0) / 60) };
  });
  const maxMin = Math.max(dailyGoal, ...week.map((w) => w.min), 1);
  const weekPages = week.map((w) => pageDays?.[w.key] ?? 0);
  const weekPagesSum = weekPages.reduce((a, b) => a + b, 0);
  const maxPages = Math.max(1, ...weekPages);
  const totalPages = Object.values(pageDays ?? {}).reduce((a, b) => a + b, 0);

  const time = (sec: number) => {
    const m = Math.round(sec / 60);
    return m >= 60 ? t('common.hm', { h: Math.floor(m / 60), m: m % 60 }) : t('common.min', { n: m });
  };

  // rozet listesi; kazanılanlar değişince ekran yenilensin diye anahtar izlenir
  useApp((s) => s.quotes.length + Object.keys(s.progress[pid] ?? {}).length);
  const badges = computeBadges(useApp.getState(), pid, year);
  const earned = badges.filter((b) => b.done).length;

  return (
    <Screen>
      <BackHeader title={t('stats.title')} onBack={() => (router.canGoBack() ? router.back() : router.replace('/(tabs)/profile'))} />

      {/* yıllık hedef */}
      <View style={{ marginTop: 18, backgroundColor: colors.surface, borderRadius: 22, padding: 18, gap: 12 }}>
        <View style={{ flexDirection: 'row', alignItems: 'baseline', justifyContent: 'space-between' }}>
          <T v="label">{t('stats.yearGoal', { y: year })}</T>
          {goal > 0 && <Text style={{ fontFamily: fonts.bodySemi, fontSize: 13, color: colors.accent }}>{Math.min(100, Math.round((doneYear / goal) * 100))}%</Text>}
        </View>
        <Text style={{ fontFamily: fonts.display, fontSize: 30, color: colors.text }}>
          {goal > 0 ? t('stats.ofBooks', { n: doneYear, g: goal }) : t('stats.booksThisYear', { n: doneYear })}
        </Text>
        {goal > 0 && <Progress value={doneYear / goal} height={10} track={colors.bg} />}
        <T v="muted" style={{ fontSize: 13 }}>
          {goal > 0 ? (doneYear >= goal ? t('stats.goalDone') : t('stats.goalLeft', { n: goal - doneYear })) : t('stats.setGoal')}
        </T>
        <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 8 }}>
          {GOALS.map((g) => (
            <Chip key={g} label={t('stats.nBooks', { n: g })} active={goal === g} onPress={() => setYearGoal(goal === g ? 0 : g)} />
          ))}
        </View>
      </View>

      {/* son 7 gün */}
      <T v="label" style={{ marginTop: 24, marginBottom: 10 }}>
        {t('stats.last7')}
      </T>
      <View style={{ backgroundColor: colors.surface, borderRadius: 22, padding: 18 }}>
        <View style={{ height: 120, flexDirection: 'row', alignItems: 'flex-end', gap: 10 }}>
          <View pointerEvents="none" style={{ position: 'absolute', left: 0, right: 0, bottom: (dailyGoal / maxMin) * 120, borderTopWidth: 1, borderStyle: 'dashed', borderColor: colors.accent + '80' }} />
          {week.map((w) => (
            <View key={w.key} accessible accessibilityLabel={`${w.label}: ${t('common.min', { n: w.min })}`} style={{ flex: 1, height: Math.max(4, (w.min / maxMin) * 120), borderRadius: 6, backgroundColor: w.min >= dailyGoal ? colors.accent : colors.borderStrong }} />
          ))}
        </View>
        <View style={{ flexDirection: 'row', gap: 10, marginTop: 8 }}>
          {week.map((w) => (
            <Text key={w.key} style={{ flex: 1, textAlign: 'center', fontFamily: fonts.body, fontSize: 11, color: colors.textMuted }}>
              {w.label}
            </Text>
          ))}
        </View>
        <T v="small" style={{ marginTop: 10 }}>
          {t('stats.goalLine', { n: dailyGoal })}
        </T>
      </View>

      {/* bu hafta okunan sayfa */}
      <View style={{ marginTop: 14, backgroundColor: colors.surface, borderRadius: 22, padding: 18, gap: 10 }}>
        <View style={{ flexDirection: 'row', alignItems: 'center', gap: 10 }}>
          <View style={{ width: 40, height: 40, borderRadius: 20, backgroundColor: colors.accentSurfaceHigh, alignItems: 'center', justifyContent: 'center' }}>
            <Icon name="document-text" size={20} color={colors.accent} />
          </View>
          <View style={{ flex: 1 }}>
            <Text style={{ fontFamily: fonts.display, fontSize: 22, color: colors.text }}>{t('stats.pagesWeek', { n: weekPagesSum })}</Text>
            <T v="muted" style={{ fontSize: 12 }}>
              {t('stats.pagesHint')}
            </T>
          </View>
        </View>
        <View style={{ height: 44, flexDirection: 'row', alignItems: 'flex-end', gap: 10 }}>
          {week.map((w, i) => (
            <View key={w.key} accessible accessibilityLabel={`${w.label}: ${weekPages[i]}`} style={{ flex: 1, height: Math.max(3, (weekPages[i] / maxPages) * 44), borderRadius: 5, backgroundColor: weekPages[i] ? colors.accent : colors.borderStrong }} />
          ))}
        </View>
      </View>

      {/* sayılar */}
      <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 10, marginTop: 14 }}>
        {[
          { v: time(monthSec), l: t('stats.thisMonth') },
          { v: time(totalSec), l: t('stats.total') },
          { v: `${doneMonth}`, l: t('stats.finishedMonth') },
          { v: `${best}`, l: t('stats.bestStreak') },
          { v: `${totalPages}`, l: t('stats.pagesTotal') },
        ].map((x) => (
          <View key={x.l} style={{ flexGrow: 1, flexBasis: '45%', backgroundColor: colors.surface, borderRadius: 18, padding: 16, gap: 2 }}>
            <Text style={{ fontFamily: fonts.display, fontSize: 22, color: colors.text }}>{x.v}</Text>
            <T v="muted" style={{ fontSize: 12 }}>
              {x.l}
            </T>
          </View>
        ))}
      </View>

      {/* rozetler */}
      <View style={{ flexDirection: 'row', justifyContent: 'space-between', alignItems: 'baseline', marginTop: 26, marginBottom: 10 }}>
        <T v="label">{t('stats.badges')}</T>
        <T v="small">{t('stats.earned', { n: earned, all: badges.length })}</T>
      </View>
      <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 10, marginBottom: 30 }}>
        {badges.map((b) => (
          <View
            key={b.id}
            accessible
            accessibilityLabel={`${t(b.title)}: ${t(b.desc)}`}
            accessibilityState={{ disabled: !b.done }}
            style={{ flexGrow: 1, flexBasis: '30%', minWidth: 100, alignItems: 'center', gap: 6, paddingVertical: 16, paddingHorizontal: 8, borderRadius: 18, backgroundColor: b.done ? colors.accentSurfaceHigh : colors.surfaceLow, borderWidth: 1, borderColor: b.done ? colors.accentLine : colors.borderSubtle }}
          >
            <View style={{ width: 52, height: 52, borderRadius: 26, alignItems: 'center', justifyContent: 'center', backgroundColor: b.done ? colors.accent : colors.surfaceHigh }}>
              <Icon name={b.done ? b.icon : 'lock-closed'} size={24} color={b.done ? colors.accentText : colors.textMuted} />
            </View>
            <Text style={{ fontFamily: fonts.bodySemi, fontSize: 13, color: b.done ? colors.text : colors.textMuted, textAlign: 'center' }}>{t(b.title)}</Text>
            <Text style={{ fontFamily: fonts.body, fontSize: 11, lineHeight: 15, color: colors.textMuted, textAlign: 'center' }}>{t(b.desc)}</Text>
          </View>
        ))}
      </View>
    </Screen>
  );
}
