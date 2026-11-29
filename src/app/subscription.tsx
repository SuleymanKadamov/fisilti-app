// Aboneliğim: plan, durum, yenileme tarihi, iptal / devam ettir.
// Gerçek mağazada iptali Apple / Google yapar (kurallar gereği uygulama kendisi iptal edemez):
// bu yüzden mağazanın abonelik sayfası açılır, sonuç RevenueCat → sunucu → uygulama yoluyla gelir.
// Demo modunda iptal doğrudan burada yapılır.
import { router } from 'expo-router';
import React, { useState } from 'react';
import { Linking, Platform, Text, View } from 'react-native';
import { BackHeader, Button, Icon, type IconName, Screen, Sheet, T } from '@/components/ui';
import { type TKey, useT } from '@/i18n';
import { success, tap } from '@/lib/haptics';
import { formatDate, formatTRY, PRICES, planPrice } from '@/lib/pricing';
import { inTrial, isSubscribed, nextBillingAt, useApp } from '@/store';
import { colors, fonts } from '@/theme';

const ANDROID_PACKAGE = 'com.fisiltiapp.kitap';
const storeUrl = () =>
  Platform.OS === 'ios' ? 'https://apps.apple.com/account/subscriptions' : `https://play.google.com/store/account/subscriptions?package=${ANDROID_PACKAGE}`;

function InfoRow({ icon, label, value }: { icon: IconName; label: string; value: string }) {
  return (
    <View style={{ flexDirection: 'row', alignItems: 'center', gap: 12, paddingVertical: 12 }}>
      <Icon name={icon} size={18} color={colors.textMuted} />
      <T v="muted" style={{ flex: 1, fontSize: 14 }}>
        {label}
      </T>
      <Text style={{ flexShrink: 1, textAlign: 'right', fontFamily: fonts.bodySemi, fontSize: 14, color: colors.text }}>{value}</Text>
    </View>
  );
}

export default function SubscriptionScreen() {
  const t = useT();
  const sub = useApp((s) => s.subscription);
  const account = useApp((s) => s.account);
  const uiLang = useApp((s) => s.uiLang);
  const { cancelSubscription, resumeSubscription } = useApp.getState();
  const [confirm, setConfirm] = useState(false);
  const [msg, setMsg] = useState<string | null>(null);
  const [now] = useState(() => Date.now());

  const active = isSubscribed(sub);
  const trial = inTrial(sub);
  const next = nextBillingAt(sub);
  const date = next ? formatDate(next, uiLang) : '';
  const money = (n: number) => formatTRY(n, uiLang);
  const real = !!account && !account.demo && Platform.OS !== 'web'; // gerçek mağaza aboneliği

  const back = () => (router.canGoBack() ? router.back() : router.replace('/(tabs)/profile'));

  // aylık planda ilk 3 ay indirimli
  const introStart = sub.trialEndsAt ?? sub.startedAt; // indirimli dönem denemeden sonra (denemesizse hemen) başlar
  const introLeft = (() => {
    if (sub.plan !== 'monthly' || !introStart) return 0;
    const months = Math.floor((now - introStart) / (30 * 86400000));
    return Math.max(0, PRICES.introMonths - Math.max(0, months));
  })();
  const priceNow = sub.plan === 'monthly' && introLeft > 0 ? PRICES.monthlyIntro : sub.plan ? planPrice(sub.plan) : 0;

  const doCancel = async () => {
    setConfirm(false);
    if (real) {
      await Linking.openURL(storeUrl()).catch(() => {});
      return; // sonuç mağazadan sunucuya, oradan uygulamaya gelir
    }
    cancelSubscription();
    success();
    setMsg(t('sub.cancelled'));
  };

  const status = !sub.willRenew ? t('sub.stCancelled') : trial ? t('sub.stTrial') : t('sub.stActive');
  const statusColor = !sub.willRenew ? colors.danger : colors.success;

  return (
    <Screen>
      <BackHeader title={t('sub.title')} onBack={back} />

      {!active || !sub.plan ? (
        <View style={{ marginTop: 28, gap: 16 }}>
          <T v="muted" style={{ fontSize: 15 }}>
            {t('sub.none')}
          </T>
          <Button title={t('profile.seePlans')} onPress={() => router.push('/paywall')} />
        </View>
      ) : (
        <>
          <View style={{ marginTop: 22, backgroundColor: colors.surface, borderRadius: 20, paddingHorizontal: 16, paddingVertical: 6, borderWidth: 1, borderColor: colors.border }}>
            <InfoRow icon="ribbon-outline" label={t('sub.plan')} value={t(`plan.${sub.plan}` as TKey)} />
            <View style={{ height: 1, backgroundColor: colors.border }} />
            <InfoRow icon="pricetag-outline" label={t('sub.price')} value={`${money(priceNow)} ${sub.plan === 'yearly' ? t('paywall.perYear') : t('paywall.perMonth')}`} />
            <View style={{ height: 1, backgroundColor: colors.border }} />
            <View style={{ flexDirection: 'row', alignItems: 'center', gap: 12, paddingVertical: 12 }}>
              <Icon name="pulse-outline" size={18} color={colors.textMuted} />
              <T v="muted" style={{ flex: 1, fontSize: 14 }}>
                {t('sub.status')}
              </T>
              <View style={{ flexDirection: 'row', alignItems: 'center', gap: 6 }}>
                <View style={{ width: 8, height: 8, borderRadius: 4, backgroundColor: statusColor }} />
                <Text style={{ fontFamily: fonts.bodySemi, fontSize: 14, color: colors.text }}>{status}</Text>
              </View>
            </View>
          </View>

          {sub.plan === 'monthly' && introLeft > 0 && sub.willRenew && (
            <T v="small" style={{ marginTop: 10, color: colors.accent }}>
              {t('sub.intro', { price: money(PRICES.monthlyIntro), n: introLeft })}
            </T>
          )}

          <View style={{ marginTop: 16, flexDirection: 'row', gap: 10, backgroundColor: colors.accentSurface, borderRadius: 16, padding: 14 }}>
            <Icon name={sub.willRenew ? 'calendar-outline' : 'time-outline'} size={20} color={colors.accent} />
            <T style={{ flex: 1, lineHeight: 20 }}>
              {!sub.willRenew ? (trial ? t('sub.trialCancelled', { date }) : t('sub.endsOn', { date })) : trial ? t('sub.trialEnds', { date }) : t('sub.renews', { date })}
            </T>
          </View>

          {!!msg && (
            <View accessibilityLiveRegion="polite" style={{ flexDirection: 'row', gap: 8, alignItems: 'center', marginTop: 14 }}>
              <Icon name="checkmark-circle" size={18} color={colors.success} />
              <T style={{ flex: 1 }}>{msg}</T>
            </View>
          )}

          <View style={{ marginTop: 24, gap: 12 }}>
            {sub.willRenew ? (
              <>
                <Button title={t('profile.changePlan')} kind="secondary" onPress={() => router.push(`/paywall?plan=${sub.plan}`)} />
                <Button
                  title={t('sub.cancel')}
                  kind="ghost"
                  onPress={() => {
                    tap();
                    setMsg(null);
                    setConfirm(true);
                  }}
                />
              </>
            ) : (
              <Button
                title={t('sub.resume')}
                onPress={async () => {
                  if (real) return Linking.openURL(storeUrl()).catch(() => {});
                  resumeSubscription();
                  success();
                  setMsg(t('sub.resumed'));
                }}
              />
            )}
          </View>
        </>
      )}

      <Sheet visible={confirm} onClose={() => setConfirm(false)}>
        <View style={{ gap: 14 }}>
          <T v="title">{t('sub.cancelTitle')}</T>
          {trial ? (
            <T v="muted" style={{ lineHeight: 20 }}>
              {t('sub.trialFree')}
            </T>
          ) : (
            <T v="muted" style={{ lineHeight: 20 }}>
              {t('sub.keepUntil', { date })}
            </T>
          )}
          <T style={{ fontFamily: fonts.bodySemi }}>{t('sub.cancelLose')}</T>
          {(['sub.lose1', 'sub.lose2', ...(sub.plan === 'family' ? ['sub.lose3'] : [])] as TKey[]).map((k) => (
            <View key={k} style={{ flexDirection: 'row', gap: 10, alignItems: 'center' }}>
              <Icon name="close-circle-outline" size={18} color={colors.danger} />
              <T style={{ flex: 1 }}>{t(k)}</T>
            </View>
          ))}
          {real && (
            <T v="small" style={{ lineHeight: 18 }}>
              {Platform.OS === 'ios' ? t('sub.storeIos') : t('sub.storeAndroid')}
            </T>
          )}
          <Button title={t('sub.keep')} onPress={() => setConfirm(false)} style={{ marginTop: 6 }} />
          <Button title={real ? (Platform.OS === 'ios' ? t('sub.openIos') : t('sub.openAndroid')) : t('sub.confirm')} kind="ghost" onPress={doCancel} />
        </View>
      </Sheet>
    </Screen>
  );
}
