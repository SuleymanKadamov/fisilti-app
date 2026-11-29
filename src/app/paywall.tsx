// Abonelik ekranı
import { LegalLinks } from '@/components/LegalLinks';
import { LinearGradient } from 'expo-linear-gradient';
import { router, useLocalSearchParams } from 'expo-router';
import React, { useEffect, useState } from 'react';
import { ActivityIndicator, Linking, Platform, Pressable, ScrollView, Text, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { BookCover } from '@/components/BookCover';
import { Button, Icon, IconButton, T, Tap } from '@/components/ui';
import { adultBooks, bookTitle, getBook } from '@/data/books';
import { type TKey, useT } from '@/i18n';
import { success } from '@/lib/haptics';
import { ensurePermission, rescheduleReminders } from '@/lib/reminders';
import { formatTRY, PRICES, yearlySavingPct } from '@/lib/pricing';
import { buy, lastStoreError, restore, storeEnabled, storePrices } from '@/lib/purchases';
import { isSubscribed, type Plan, TRIAL_DAYS, useApp } from '@/store';
import { colors, fonts, shade } from '@/theme';

// Fiyatlar src/lib/pricing.ts dosyasında (mağaza fiyatları RevenueCat bağlanınca otomatik gelecek)
const PLANS: { id: Plan; desc: TKey; per: TKey; badge?: TKey }[] = [
  { id: 'yearly', desc: 'paywall.yearlyDesc', per: 'paywall.perYear', badge: 'paywall.best' },
  { id: 'monthly', desc: 'paywall.monthlyDesc', per: 'paywall.perMonth', badge: 'paywall.introBadge' },
  { id: 'family', desc: 'paywall.familyDesc', per: 'paywall.perMonth' },
];
const PERKS: TKey[] = ['paywall.perk1', 'paywall.perk2', 'paywall.perk3', 'paywall.perk4'];

export default function Paywall() {
  useApp((s) => s.catalogRev); // kitaplar yenilenince ekran yeniden çizilsin
  const t = useT();
  const { plan: planParam, book: bookParam } = useLocalSearchParams<{ plan?: Plan; book?: string }>();
  // kilitli bir bölümden gelindiyse o kitap öne çıkar: "devamı seni bekliyor"
  const fromBook = bookParam ? getBook(String(bookParam)) : undefined;
  const current = useApp((s) => (isSubscribed(s.subscription) ? s.subscription.plan : null));
  const uiLang = useApp((s) => s.uiLang);
  const money = (n: number) => formatTRY(n, uiLang);
  const subscribe = useApp((s) => s.subscribe);
  const [plan, setPlan] = useState<Plan>(planParam && ['yearly', 'monthly', 'family'].includes(planParam) ? planParam : 'yearly');
  const covers = fromBook ? [...adultBooks.filter((b) => b.id !== fromBook.id).slice(0, 2), fromBook, ...adultBooks.filter((b) => b.id !== fromBook.id).slice(2, 4)] : adultBooks.slice(0, 5);

  const close = () => (router.canGoBack() ? router.back() : router.replace('/(tabs)'));
  const account = useApp((s) => s.account);
  // mağaza yoksa (web / geliştirme / demo hesap) satın alma sadece telefonda taklit edilir; sunucu içerik kilidini açmaz
  const demoBuy = !storeEnabled && (__DEV__ || !!account?.demo);
  const [busy, setBusy] = useState(false);
  const [note, setNote] = useState<string | null>(null);
  const [directPrice, setDirectPrice] = useState<Partial<Record<Plan, string>> | null>(null);
  useEffect(() => {
    if (storeEnabled) storePrices(false).then(setDirectPrice);
  }, []);

  // deneme bitmeden hatırlatma sözü veriyoruz: bildirim izni iste ve hatırlatmayı planla
  const afterTrial = (trial: boolean) => {
    if (!trial || current) return;
    ensurePermission()
      .then(() => rescheduleReminders())
      .catch(() => {});
  };

  const purchase = async (trial: boolean) => {
    setNote(null);
    if (demoBuy) {
      subscribe(plan, trial);
      afterTrial(trial);
      success();
      return close();
    }
    if (!storeEnabled) return setNote(t('paywall.useApp'));
    // Android'de plan değişikliği Google Play'den yapılır (çift abonelik olmasın)
    if (current && Platform.OS === 'android') return Linking.openURL('https://play.google.com/store/account/subscriptions').catch(() => {});
    setBusy(true);
    const r = await buy(plan, trial && !current);
    setBusy(false);
    if (r.ok) {
      if (r.sub) useApp.setState({ subscription: r.sub });
      afterTrial(trial);
      success();
      return close();
    }
    if (r.reason !== 'cancelled') setNote(`${t(r.reason === 'unavailable' ? 'paywall.unavailable' : 'paywall.error')}${lastStoreError ? `\n(${lastStoreError})` : ''}`);
  };

  const doRestore = async () => {
    setNote(null);
    if (!storeEnabled) return setNote(t('paywall.useApp'));
    setBusy(true);
    const r = await restore();
    setBusy(false);
    if (r === 'unavailable') return setNote(t('paywall.unavailable'));
    if (!r) return setNote(t('paywall.nothingToRestore'));
    useApp.setState({ subscription: r });
    success();
    close();
  };

  return (
    <LinearGradient colors={[fromBook ? shade(fromBook.color, 0.35) : colors.wineDeep, colors.bg, colors.bgAbyss]} locations={[0, 0.45, 1]} style={{ flex: 1 }}>
      <SafeAreaView style={{ flex: 1 }}>
        <ScrollView contentContainerStyle={{ paddingBottom: 30 }}>
          <View style={{ width: '100%', maxWidth: 560, alignSelf: 'center', paddingHorizontal: 20, gap: 20 }}>
            <View style={{ alignItems: 'flex-end', marginTop: 8 }}>
              <IconButton name="close" label={t('common.close')} bg={colors.dim} onPress={close} />
            </View>

            <View style={{ height: 150, alignItems: 'center', justifyContent: 'center' }}>
              {covers.map((b, i) => {
                const off = i - (covers.length - 1) / 2;
                return (
                  <View key={b.id} style={{ position: 'absolute', transform: [{ translateX: off * 52 }, { translateY: Math.abs(off) * 10 }, { rotate: `${off * 8}deg` }], zIndex: 10 - Math.abs(off) }}>
                    <BookCover book={b} width={86} />
                  </View>
                );
              })}
            </View>

            <View style={{ gap: 10 }}>
              <T v="display">{fromBook ? t('paywall.bookTitle', { book: bookTitle(fromBook, uiLang) }) : t('paywall.title')}</T>
              <T v="muted" style={{ fontSize: 15, lineHeight: 22 }}>
                {t('paywall.sub', { n: TRIAL_DAYS })}
              </T>
            </View>

            <View style={{ gap: 10 }}>
              {PERKS.map((p) => (
                <View key={p} style={{ flexDirection: 'row', gap: 12, alignItems: 'center' }}>
                  <Icon name="checkmark" size={18} color={colors.accent} />
                  <Text style={{ flex: 1, fontFamily: fonts.body, fontSize: 14, color: colors.text }}>{t(p)}</Text>
                </View>
              ))}
            </View>

            {!current && (
              // deneme nasıl işler: açık ve dürüst (sürpriz ödeme yok)
              <View style={{ gap: 0, backgroundColor: colors.veilSoft, borderRadius: 20, padding: 16 }}>
                {[
                  { icon: 'lock-open' as const, title: t('paywall.tl1'), sub: t('paywall.tl1s') },
                  { icon: 'notifications' as const, title: t('paywall.tl2', { n: TRIAL_DAYS - 1 }), sub: t('paywall.tl2s') },
                  { icon: 'star' as const, title: t('paywall.tl3', { n: TRIAL_DAYS }), sub: t('paywall.tl3s') },
                ].map((s, i, a) => (
                  <View key={i} style={{ flexDirection: 'row', gap: 12 }}>
                    <View style={{ alignItems: 'center' }}>
                      <View style={{ width: 30, height: 30, borderRadius: 15, backgroundColor: i === 0 ? colors.accent : colors.veilStrong, alignItems: 'center', justifyContent: 'center' }}>
                        <Icon name={s.icon} size={15} color={i === 0 ? colors.accentText : colors.text} />
                      </View>
                      {i < a.length - 1 && <View style={{ width: 2, flex: 1, minHeight: 14, backgroundColor: colors.veilStrong }} />}
                    </View>
                    <View style={{ flex: 1, paddingBottom: i < a.length - 1 ? 12 : 0, gap: 2 }}>
                      <Text style={{ fontFamily: fonts.bodySemi, fontSize: 14, color: colors.text }}>{s.title}</Text>
                      <Text style={{ fontFamily: fonts.body, fontSize: 12, color: colors.textMuted }}>{s.sub}</Text>
                    </View>
                  </View>
                ))}
              </View>
            )}

            <View style={{ gap: 12 }}>
              {/* planlar denemeden SONRA başlayacak ücreti gösterir; bugün ödeme alınmadığı açıkça yazılır */}
              {!current && (
                <T v="muted" style={{ fontSize: 13, lineHeight: 18 }}>
                  {t('paywall.pickAfter', { n: TRIAL_DAYS })}
                </T>
              )}
              {PLANS.map((p) => {
                const on = plan === p.id;
                return (
                  <Pressable
                    key={p.id}
                    accessibilityRole="radio"
                    accessibilityState={{ checked: on }}
                    onPress={() => setPlan(p.id)}
                    style={({ pressed }) => ({ borderRadius: 20, borderWidth: on ? 2 : 1, borderColor: on ? colors.accent : colors.border, backgroundColor: on ? colors.accentSurface : colors.surfaceLow, padding: 16, flexDirection: 'row', alignItems: 'center', gap: 12, opacity: pressed ? 0.85 : 1, transform: [{ scale: pressed ? 0.98 : 1 }] })}
                  >
                    <View style={{ width: 22, height: 22, borderRadius: 11, borderWidth: 2, borderColor: on ? colors.accent : colors.border, alignItems: 'center', justifyContent: 'center' }}>
                      {on && <View style={{ width: 10, height: 10, borderRadius: 5, backgroundColor: colors.accent }} />}
                    </View>
                    <View style={{ flex: 1, gap: 2 }}>
                      <Text style={{ fontFamily: fonts.bodySemi, fontSize: 16, color: colors.text }}>
                        {t(`plan.${p.id}` as TKey)}
                        {current === p.id ? ` · ${t('paywall.current')}` : ''}
                      </Text>
                      <T v="muted" style={{ fontSize: 12 }}>
                        {p.id === 'monthly' ? t('paywall.introThen', { intro: money(PRICES.monthlyIntro), full: money(PRICES.monthly) }) : p.id === 'yearly' ? `${t(p.desc)} · ${t('paywall.save', { n: yearlySavingPct() })}` : t(p.desc)}
                      </T>
                    </View>
                    <View style={{ alignItems: 'flex-end', gap: 2, flexShrink: 1 }}>
                      {!current && <Text style={{ fontFamily: fonts.bodySemi, fontSize: 12, color: colors.success }}>{t('paywall.freeDays', { n: TRIAL_DAYS })}</Text>}
                      {p.id === 'monthly' && (
                        <Text style={{ fontFamily: fonts.body, fontSize: 12, color: colors.textMuted, textDecorationLine: 'line-through' }}>{money(PRICES.monthly)}</Text>
                      )}
                      <Text style={{ fontFamily: fonts.bodySemi, fontSize: current ? 15 : 14, color: colors.text }}>
                        {current
                          ? `${money(p.id === 'monthly' ? PRICES.monthlyIntro : PRICES[p.id])} ${t(p.per)}`
                          : t('paywall.then', { p: `${money(p.id === 'monthly' ? PRICES.monthlyIntro : PRICES[p.id])} ${t(p.per)}` })}
                      </Text>
                      {p.id === 'yearly' && (
                        <Text style={{ fontFamily: fonts.body, fontSize: 11, color: colors.accent }}>{t('paywall.yearlyEq', { p: money(PRICES.yearly / 12) })}</Text>
                      )}
                    </View>
                    {p.badge && (
                      <View style={{ position: 'absolute', top: -11, left: 16, minHeight: 22, paddingHorizontal: 10, borderRadius: 11, backgroundColor: colors.accent, justifyContent: 'center' }}>
                        <Text style={{ fontFamily: fonts.bodySemi, fontSize: 11, color: colors.accentText }}>{t(p.badge)}</Text>
                      </View>
                    )}
                  </Pressable>
                );
              })}
            </View>

            <View style={{ gap: 10, alignItems: 'center' }}>
              {/* satın alma: RevenueCat → Google Play / App Store (src/lib/purchases.ts) */}
              <Button
                title={current ? t('paywall.change') : t('paywall.start', { n: TRIAL_DAYS })}
                style={{ alignSelf: 'stretch', minHeight: 58 }}
                disabled={busy}
                onPress={() => purchase(true)}
              />
              {!current && (
                <>
                  <T v="small" style={{ textAlign: 'center' }}>
                    {t('paywall.remind')}
                  </T>
                  <View style={{ flexDirection: 'row', alignItems: 'center', gap: 10, alignSelf: 'stretch' }}>
                    <View style={{ flex: 1, height: 1, backgroundColor: colors.border }} />
                    <T v="small">{t('paywall.or')}</T>
                    <View style={{ flex: 1, height: 1, backgroundColor: colors.border }} />
                  </View>
                  <Button
                    kind="secondary"
                    title={t('paywall.buyNow', { p: `${directPrice?.[plan] ?? money(plan === 'monthly' ? PRICES.monthlyIntro : PRICES[plan])} ${t(plan === 'yearly' ? 'paywall.perYear' : 'paywall.perMonth')}` })}
                    style={{ alignSelf: 'stretch' }}
                    disabled={busy}
                    onPress={() => purchase(false)}
                  />
                </>
              )}
              {busy && <ActivityIndicator color={colors.accent} />}
              {note && (
                <Text accessibilityLiveRegion="polite" style={{ fontFamily: fonts.bodyMedium, fontSize: 13, color: colors.accent, textAlign: 'center' }}>
                  {note}
                </Text>
              )}
              <T v="small" style={{ textAlign: 'center', lineHeight: 16 }}>
                {t('paywall.legal')}
              </T>
              <LegalLinks docs={['kosullar', 'gizlilik', 'abonelik']} />
              <View style={{ flexDirection: 'row', gap: 18 }}>
                <Tap onPress={doRestore} disabled={busy} style={{ minHeight: 44, justifyContent: 'center' }}>
                  <Text style={{ fontFamily: fonts.body, fontSize: 12, color: colors.accent }}>{t('paywall.restore')}</Text>
                </Tap>
                <Tap onPress={close} style={{ minHeight: 44, justifyContent: 'center' }}>
                  <Text style={{ fontFamily: fonts.body, fontSize: 12, color: colors.textMuted }}>{t('paywall.skip')}</Text>
                </Tap>
              </View>
            </View>
          </View>
        </ScrollView>
      </SafeAreaView>
    </LinearGradient>
  );
}
