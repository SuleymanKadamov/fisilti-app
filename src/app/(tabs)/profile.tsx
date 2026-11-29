// Profil: fotoğraf, abonelik, haftalık özet, günlük hedef, dil, güvenlik
import AsyncStorage from '@react-native-async-storage/async-storage';
import { router } from 'expo-router';
import React, { useEffect, useState } from 'react';
import { Alert, Platform, Pressable, Switch, Text, View } from 'react-native';
import { Avatar, pickPhoto } from '@/components/Avatar';
import { PinPad } from '@/components/PinPad';
import { Button, Chip, Icon, type IconName, Screen, Sheet, T, Tap } from '@/components/ui';
import { type TKey, UI_LANGS, useT } from '@/i18n';
import { isAdmin } from '@/lib/admin';
import { deleteAccount, setBirthdayEmails, signOut, uploadAvatar } from '@/lib/auth';
import { unblockAll } from '@/lib/community';
import { setCalm, setMascotOn, useCalm, useMascotOn } from '@/lib/motion';
import { ensurePermission, remindersSupported, rescheduleReminders, sendTestReminder } from '@/lib/reminders';
import { formatDate } from '@/lib/pricing';
import { storeEnabled } from '@/lib/purchases';
import * as Updates from 'expo-updates';
import { inTrial, isSubscribed, nextBillingAt, OWNER_PROFILE, streakDays, TRIAL_DAYS, useActiveProfile, useApp, weekSeconds } from '@/store';
import { colors, fonts } from '@/theme';

const REM_TIMES: [number, number][] = [
  [8, 0],
  [12, 30],
  [18, 0],
  [20, 30],
  [22, 0],
];

function ToggleRow({ icon, title, sub, value, onChange }: { icon: IconName; title: string; sub: string; value: boolean; onChange: (v: boolean) => void }) {
  return (
    <View style={{ flexDirection: 'row', alignItems: 'center', gap: 14, padding: 16 }}>
      <Icon name={icon} size={22} color={colors.text} />
      <View style={{ flex: 1, gap: 2 }}>
        <Text style={{ fontFamily: fonts.bodyMedium, fontSize: 15, color: colors.text }}>{title}</Text>
        <T v="small">{sub}</T>
      </View>
      <Switch value={value} onValueChange={onChange} trackColor={{ true: colors.accent, false: colors.border }} accessibilityLabel={title} />
    </View>
  );
}

function Row({ icon, title, onPress, danger }: { icon: IconName; title: string; onPress: () => void; danger?: boolean }) {
  return (
    <Tap onPress={onPress} style={{ flexDirection: 'row', alignItems: 'center', gap: 14, paddingVertical: 14, minHeight: 48 }}>
      <Icon name={icon} size={20} color={danger ? colors.danger : colors.text} />
      <Text style={{ flex: 1, fontFamily: fonts.bodyMedium, fontSize: 15, color: danger ? colors.danger : colors.text }}>{title}</Text>
      <Icon name="chevron-forward" size={16} color={colors.textMuted} />
    </Tap>
  );
}

function Stat({ value, label }: { value: string; label: string }) {
  return (
    <View style={{ flex: 1, gap: 2 }}>
      <Text style={{ fontFamily: fonts.display, fontSize: 22, color: colors.text }}>{value}</Text>
      <T v="muted" style={{ fontSize: 12 }}>
        {label}
      </T>
    </View>
  );
}

export default function ProfileTab() {
  const calm = useCalm();
  const mascot = useMascotOn();
  const t = useT();
  const profile = useActiveProfile();
  const pid = profile?.id ?? '_';
  const account = useApp((s) => s.account);
  const sub = useApp((s) => s.subscription);
  const days = useApp((s) => s.activity[pid]);
  const allQuotes = useApp((s) => s.quotes);
  const goal = useApp((s) => s.dailyGoalMin);
  const uiLang = useApp((s) => s.uiLang);
  const { setPinHash, setUiLang, updateAccount, resetAll } = useApp.getState();
  const [pinOpen, setPinOpen] = useState(false);
  const [delOpen, setDelOpen] = useState(false);
  const [now] = useState(Date.now);
  const [admin, setAdmin] = useState(false);
  const rem = useApp((s) => s.reminders);
  const [remMsg, setRemMsg] = useState<string | null>(null);
  const setReminders = async (patch: Partial<typeof rem>) => {
    setRemMsg(null);
    const turningOn = patch.daily === true || patch.weekly === true;
    if (turningOn) {
      if (!remindersSupported) return setRemMsg(t('rem.webNo'));
      if (!(await ensurePermission())) return setRemMsg(t('rem.denied'));
    }
    useApp.setState((s) => ({ reminders: { ...s.reminders, ...patch } }));
    rescheduleReminders();
  };
  useEffect(() => {
    if (account && !account.demo) isAdmin().then(setAdmin);
  }, [account]);

  const isOwner = profile?.id === OWNER_PROFILE;
  const weekMin = Math.round(weekSeconds(days) / 60);
  const weekQuotes = allQuotes.filter((q) => q.profileId === pid && now - q.createdAt < 7 * 86400000).length;
  const trialLeft = sub.trialEndsAt ? Math.max(0, Math.ceil((sub.trialEndsAt - now) / 86400000)) : 0;
  const planName = sub.plan ? t(`plan.${sub.plan}` as TKey) : '';

  const changePhoto = async () => {
    const uri = await pickPhoto();
    if (!uri || !account) return;
    updateAccount({ avatarUri: uri });
    if (!account.demo) {
      const url = await uploadAvatar(account.id, uri).catch(() => null);
      if (url) updateAccount({ avatarUri: url });
    }
  };

  const leave = async (remote: 'signout' | 'delete') => {
    try {
      if (account && !account.demo) await (remote === 'delete' ? deleteAccount() : signOut());
    } catch {
      return;
    }
    await AsyncStorage.clear();
    resetAll();
    router.replace('/welcome');
  };

  return (
    <Screen>
      <View style={{ flexDirection: 'row', alignItems: 'center', gap: 16, marginTop: 16 }}>
        <Pressable accessibilityRole={isOwner ? 'button' : 'image'} accessibilityLabel={isOwner ? t('profile.editPhoto') : profile?.name} disabled={!isOwner} onPress={changePhoto}>
          <Avatar uri={profile?.avatarUri} name={profile?.name ?? '?'} size={72} radius={36} color={profile?.color} />
          {isOwner && (
            <View style={{ position: 'absolute', right: -2, bottom: -2, width: 26, height: 26, borderRadius: 13, backgroundColor: colors.accent, alignItems: 'center', justifyContent: 'center', borderWidth: 2, borderColor: colors.bg }}>
              <Icon name="camera" size={13} color={colors.accentText} />
            </View>
          )}
        </Pressable>
        <View style={{ gap: 3, flex: 1 }}>
          <T v="title" numberOfLines={1}>
            {profile?.name}
          </T>
          {isOwner && !!account?.username && (
            <T v="muted" numberOfLines={1} style={{ color: colors.textSoft }}>
              @{account.username}
            </T>
          )}
          <T v="muted" numberOfLines={1}>
            {account?.demo ? t('profile.demoAccount') : account?.email}
          </T>
          {isOwner && account?.birthday && (
            <T v="muted" style={{ fontSize: 12 }}>
              {t('profile.birthday', { date: account.birthday.split('-').reverse().join('.') })}
            </T>
          )}
        </View>
        {isOwner && (
          <Tap accessibilityLabel={t('profile.edit')} onPress={() => router.push('/edit-profile')} style={{ width: 44, height: 44, borderRadius: 22, backgroundColor: colors.surface, borderWidth: 1, borderColor: colors.border, alignItems: 'center', justifyContent: 'center' }}>
            <Icon name="create-outline" size={19} color={colors.text} />
          </Tap>
        )}
      </View>

      <View style={{ marginTop: 20, backgroundColor: colors.surface, borderRadius: 20, padding: 16, gap: 10, borderWidth: 1, borderColor: colors.border }}>
        {sub.plan && isSubscribed(sub, now) ? (
          <>
            <Text style={{ fontFamily: fonts.bodySemi, fontSize: 15, color: colors.text }}>{inTrial(sub, now) ? t('profile.trialLeft', { n: trialLeft }) : t('profile.planActive', { plan: planName })}</Text>
            <T v="muted" style={!sub.willRenew ? { color: colors.danger } : undefined}>
              {!sub.willRenew ? t('profile.cancelledUntil', { date: formatDate(nextBillingAt(sub, now) ?? now, uiLang) }) : t('profile.remind')}
            </T>
            <View style={{ flexDirection: 'row', gap: 8, flexWrap: 'wrap' }}>
              <Chip label={t('profile.manageSub')} active onPress={() => router.push('/subscription')} />
              {sub.willRenew && <Chip label={t('profile.changePlan')} onPress={() => router.push('/paywall')} />}
            </View>
          </>
        ) : (
          <>
            <Text style={{ fontFamily: fonts.bodySemi, fontSize: 15, color: colors.text }}>{t('home.trialTitle', { n: TRIAL_DAYS })}</Text>
            <T v="muted">{t('profile.perks')}</T>
            <Chip label={t('profile.seePlans')} active onPress={() => router.push('/paywall')} style={{ alignSelf: 'flex-start' }} />
          </>
        )}
      </View>

      <T v="label" style={{ marginTop: 26, marginBottom: 10 }}>
        {t('profile.thisWeek')}
      </T>
      <Tap accessibilityLabel={t('stats.open')} onPress={() => router.push('/stats')} style={{ backgroundColor: colors.surface, borderRadius: 20, padding: 18, gap: 14, borderWidth: 1, borderColor: colors.border }}>
        <View style={{ flexDirection: 'row', gap: 10 }}>
          <Stat value={weekMin >= 60 ? t('common.hm', { h: Math.floor(weekMin / 60), m: weekMin % 60 }) : t('common.min', { n: weekMin })} label={t('profile.listened')} />
          <Stat value={`${streakDays(days)}`} label={t('profile.streak')} />
          <Stat value={`${weekQuotes}`} label={t('profile.quotes')} />
        </View>
        <View style={{ flexDirection: 'row', alignItems: 'center', gap: 8, borderTopWidth: 1, borderColor: colors.border, paddingTop: 12 }}>
          <Icon name="ribbon-outline" size={18} color={colors.accent} />
          <Text style={{ flex: 1, fontFamily: fonts.bodySemi, fontSize: 14, color: colors.accent }}>{t('stats.open')}</Text>
          <Icon name="chevron-forward" size={18} color={colors.accent} />
        </View>
      </Tap>

      <T v="label" style={{ marginTop: 26, marginBottom: 10 }}>
        {t('profile.goal')}
      </T>
      <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 8 }}>
        {[10, 20, 30, 60].map((m) => (
          <Chip key={m} label={t('common.min', { n: m })} active={goal === m} onPress={() => useApp.setState({ dailyGoalMin: m })} />
        ))}
      </View>

      <T v="label" style={{ marginTop: 26, marginBottom: 10 }}>
        {t('rem.title')}
      </T>
      <View style={{ backgroundColor: colors.surface, borderRadius: 20, borderWidth: 1, borderColor: colors.border, overflow: 'hidden' }}>
        <ToggleRow icon="notifications-outline" title={t('rem.daily')} sub={t('rem.dailySub')} value={rem.daily} onChange={(v) => setReminders({ daily: v })} />
        {rem.daily && (
          <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 8, paddingHorizontal: 16, paddingBottom: 14 }}>
            {REM_TIMES.map(([h, m]) => (
              <Chip key={`${h}:${m}`} label={`${String(h).padStart(2, '0')}:${String(m).padStart(2, '0')}`} active={rem.hour === h && rem.minute === m} onPress={() => setReminders({ hour: h, minute: m })} />
            ))}
          </View>
        )}
        <View style={{ height: 1, backgroundColor: colors.border }} />
        <ToggleRow icon="stats-chart-outline" title={t('rem.weekly')} sub={t('rem.weeklySub')} value={rem.weekly} onChange={(v) => setReminders({ weekly: v })} />
        {isOwner && account && !account.demo && (
          <>
            <View style={{ height: 1, backgroundColor: colors.border }} />
            <ToggleRow
              icon="gift-outline"
              title={t('profile.bdayMail')}
              sub={t('profile.bdayMailSub')}
              value={account.birthdayEmails !== false}
              onChange={(v) => {
                updateAccount({ birthdayEmails: v });
                setBirthdayEmails(account.id, v).catch(() => updateAccount({ birthdayEmails: !v }));
              }}
            />
          </>
        )}
      </View>
      <T v="label" style={{ marginTop: 26, marginBottom: 10 }}>
        {t('motion.title' as TKey)}
      </T>
      <View style={{ backgroundColor: colors.surface, borderRadius: 20, borderWidth: 1, borderColor: colors.border, overflow: 'hidden' }}>
        <ToggleRow icon="sparkles-outline" title={t('motion.calm' as TKey)} sub={t('motion.calmSub' as TKey)} value={calm} onChange={setCalm} />
        <View style={{ height: 1, backgroundColor: colors.border }} />
        <ToggleRow icon="happy-outline" title={t('motion.mascot' as TKey)} sub={t('motion.mascotSub' as TKey)} value={mascot} onChange={setMascotOn} />
      </View>
      {__DEV__ && remindersSupported && (
        <Chip label="Test bildirimi (5 sn)" style={{ alignSelf: 'flex-start', marginTop: 10 }} onPress={() => sendTestReminder()} />
      )}
      {remMsg && (
        <T v="small" accessibilityLiveRegion="polite" style={{ marginTop: 8, color: colors.danger }}>
          {remMsg}
        </T>
      )}

      <T v="label" style={{ marginTop: 26, marginBottom: 10 }}>
        {t('profile.appLang')}
      </T>
      <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 8 }}>
        {UI_LANGS.map((l) => (
          <Chip key={l.id} label={l.label} active={uiLang === l.id} onPress={() => setUiLang(l.id)} />
        ))}
      </View>

      <View style={{ marginTop: 24, borderTopWidth: 1, borderColor: colors.border }}>
        <Row icon="happy-outline" title={t('profile.kids')} onPress={() => router.push('/profiles')} />
        <Row icon="people-outline" title={t('profile.switch')} onPress={() => router.push('/profiles')} />
        <Row icon="lock-closed-outline" title={t('profile.changePin')} onPress={() => setPinOpen(true)} />
        <Row icon="bookmark-outline" title={t('profile.myQuotes')} onPress={() => router.push('/quotes')} />
        {admin && <Row icon="construct-outline" title="Yönetim paneli" onPress={() => router.push('/admin')} />}
        {account && !account.demo && (
          <Row
            icon="ban-outline"
            title={t('profile.unblock')}
            onPress={async () => {
              const ok = await unblockAll();
              if (!ok) return;
              if (Platform.OS === 'web') window.alert(t('profile.unblockDone'));
              else Alert.alert(t('profile.unblockDone'));
            }}
          />
        )}
        {account && !account.demo && <Row icon="log-out-outline" title={t('profile.signOut')} onPress={() => leave('signout')} />}
        <Row icon="trash-outline" title={account?.demo ? t('profile.reset') : t('profile.deleteAccount')} danger onPress={() => (account?.demo ? leave('delete') : setDelOpen(true))} />
      </View>

      <T v="label" style={{ marginTop: 26, marginBottom: 4 }}>
        {t('legal.title')}
      </T>
      <View>
        <Row icon="shield-checkmark-outline" title={t('legal.privacy')} onPress={() => router.push('/legal/gizlilik')} />
        <Row icon="document-text-outline" title={t('legal.terms')} onPress={() => router.push('/legal/kosullar')} />
        <Row icon="card-outline" title={t('legal.sub')} onPress={() => router.push('/legal/abonelik')} />
      </View>

      {/* sürüm bilgisi: hangi güncellemenin çalıştığını görmek için (destek / hata ayıklama) */}
      <Text selectable style={{ color: colors.textMuted, fontSize: 11, textAlign: 'center', marginTop: 4, marginBottom: 10 }}>
        {`Sürüm ${Updates.runtimeVersion ?? '-'} · ${Updates.isEmbeddedLaunch ? 'yerleşik' : `güncelleme ${String(Updates.updateId ?? '').slice(0, 8)}`}${Updates.createdAt ? ` · ${Updates.createdAt.toISOString().slice(0, 16).replace('T', ' ')}` : ''} · mağaza ${storeEnabled ? 'açık' : 'kapalı'}`}
      </Text>

      <Sheet visible={delOpen} onClose={() => setDelOpen(false)}>
        <View style={{ gap: 14 }}>
          <T v="title">{t('profile.deleteTitle')}</T>
          <T v="muted" style={{ lineHeight: 20 }}>
            {t('profile.deleteBody')}
          </T>
          <Button title={t('common.cancel')} onPress={() => setDelOpen(false)} style={{ marginTop: 6 }} />
          <Button
            title={t('profile.deleteConfirm')}
            kind="ghost"
            onPress={() => {
              setDelOpen(false);
              leave('delete');
            }}
          />
        </View>
      </Sheet>

      <PinPad
        visible={pinOpen}
        title={t('pin.current')}
        onClose={() => setPinOpen(false)}
        onSuccess={() => {
          setPinOpen(false);
          setPinHash(null); // bir sonraki çocuk profiline girişte yeni PIN istenir
        }}
      />
    </Screen>
  );
}
