// "Kim dinliyor?" — profiller. Çocuk profili her planda ücretsiz; ek yetişkin profili Aile planı ister.
import { router } from 'expo-router';
import React, { useState } from 'react';
import { Pressable, ScrollView, Text, TextInput, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Avatar } from '@/components/Avatar';
import { Owl } from '@/components/Mascots';
import { PinPad } from '@/components/PinPad';
import { Button, Icon, Sheet, T, Tap, ThresholdGlow } from '@/components/ui';
import { useT } from '@/i18n';
import { FAMILY_ADULTS } from '@/lib/pricing';
import { isSubscribed, KIDS_DAILY_LIMIT_MIN, useApp } from '@/store';
import { colors, fonts } from '@/theme';

export default function Profiles() {
  const t = useT();
  const profiles = useApp((s) => s.profiles);
  const setActive = useApp((s) => s.setActiveProfile);
  const addProfile = useApp((s) => s.addProfile);
  const plan = useApp((s) => (isSubscribed(s.subscription) ? s.subscription.plan : null));
  const pin = useApp((s) => s.pin);
  const [adding, setAdding] = useState(false);
  const [name, setName] = useState('');
  const [kind, setKind] = useState<'adult' | 'kid'>('kid');
  const [pinFor, setPinFor] = useState<null | (() => void)>(null);

  const adultCount = profiles.filter((p) => p.kind === 'adult').length;
  const familyFull = kind === 'adult' && plan === 'family' && adultCount >= FAMILY_ADULTS;
  const adultBlocked = kind === 'adult' && ((adultCount >= 1 && plan !== 'family') || familyFull);

  const open = (id: string, isKid: boolean) => {
    const go = () => {
      setActive(id);
      router.replace(isKid ? '/kids' : '/(tabs)');
    };
    // çocuk profiline ilk girişte PIN oluşturulur ki çıkış kilitlenebilsin
    if (isKid && !pin) setPinFor(() => go);
    else go();
  };

  const save = () => {
    const n = name.replace(/[\u0000-\u001F<>]/g, '').trim();
    if (!n || adultBlocked) return;
    addProfile(n, kind);
    setAdding(false);
  };

  return (
    <View style={{ flex: 1, backgroundColor: colors.bg }}>
      <ThresholdGlow />
      <SafeAreaView style={{ flex: 1 }}>
      <ScrollView contentContainerStyle={{ flexGrow: 1, justifyContent: 'center', padding: 24 }} showsVerticalScrollIndicator={false}>
      <View style={{ width: '100%', maxWidth: 560, alignSelf: 'center', gap: 36 }}>
        <View style={{ alignItems: 'center', gap: 8 }}>
          <T v="title" style={{ fontSize: 30, lineHeight: 36, textAlign: 'center' }}>
            {t('profiles.title')}
          </T>
          <T v="muted" style={{ fontSize: 14, textAlign: 'center' }}>
            {plan === 'family' ? t('profiles.family') : t('profiles.familyUpsell')}
          </T>
        </View>

        <View style={{ flexDirection: 'row', flexWrap: 'wrap', justifyContent: 'center', gap: 24 }}>
          {profiles.map((p) => {
            const kid = p.kind === 'kid';
            return (
              <Tap key={p.id} accessibilityLabel={kid ? `${p.name} · ${t('profiles.kid')}` : p.name} onPress={() => open(p.id, kid)} style={{ alignItems: 'center', gap: 10, width: 130 }}>
                {kid ? (
                  <View style={{ width: 120, height: 120, borderRadius: 60, backgroundColor: p.color, alignItems: 'center', justifyContent: 'center', borderWidth: 4, borderColor: colors.veilEdge }}>
                    <Owl size={76} />
                  </View>
                ) : (
                  <Avatar uri={p.avatarUri} name={p.name} size={120} color={p.color} radius={36} />
                )}
                <Text style={{ fontFamily: fonts.bodyMedium, fontSize: 15, color: colors.text, textAlign: 'center' }}>
                  {p.name}
                  {kid ? ` · ${t('profiles.kid')}` : ''}
                </Text>
              </Tap>
            );
          })}
          {profiles.length < 6 && (
            <Tap
              accessibilityLabel={t('profiles.add')}
              onPress={() => {
                setName('');
                setKind('kid');
                setAdding(true);
              }}
              style={{ alignItems: 'center', gap: 10, width: 130 }}
            >
              <View style={{ width: 120, height: 120, borderRadius: 36, borderWidth: 2, borderStyle: 'dashed', borderColor: colors.borderStrong, alignItems: 'center', justifyContent: 'center' }}>
                <Icon name="add" size={34} color={colors.textMuted} />
              </View>
              <Text style={{ fontFamily: fonts.bodyMedium, fontSize: 15, color: colors.textMuted, textAlign: 'center' }}>{t('profiles.add')}</Text>
            </Tap>
          )}
        </View>

        <View style={{ backgroundColor: colors.surface, borderRadius: 20, padding: 16, flexDirection: 'row', gap: 14, alignItems: 'center', borderWidth: 1, borderColor: colors.border }}>
          <Icon name="lock-closed-outline" size={22} color={colors.text} />
          <T v="muted" style={{ flex: 1, lineHeight: 19 }}>
            {t('profiles.info', { n: KIDS_DAILY_LIMIT_MIN })}
          </T>
        </View>
      </View>
      </ScrollView>
      </SafeAreaView>

      <Sheet visible={adding} onClose={() => setAdding(false)}>
        <View style={{ gap: 18 }}>
          <T v="heading">{t('profiles.new')}</T>
          <View style={{ flexDirection: 'row', gap: 10 }}>
            {(['kid', 'adult'] as const).map((k) => (
              <Pressable
                key={k}
                accessibilityRole="button"
                accessibilityState={{ selected: kind === k }}
                onPress={() => setKind(k)}
                style={{ flex: 1, minHeight: 56, borderRadius: 16, borderWidth: 1, borderColor: kind === k ? colors.accent : colors.border, backgroundColor: kind === k ? colors.accentSurfaceHigh : 'transparent', flexDirection: 'row', gap: 8, alignItems: 'center', justifyContent: 'center' }}
              >
                {k === 'kid' ? <Owl size={26} /> : <Icon name="person" size={18} color={colors.text} />}
                <Text style={{ fontFamily: fonts.bodySemi, color: colors.text }}>{k === 'kid' ? t('profiles.kid') : t('profiles.adult')}</Text>
              </Pressable>
            ))}
          </View>
          <TextInput
            value={name}
            onChangeText={setName}
            maxLength={24}
            placeholder={t('profiles.name')}
            placeholderTextColor={colors.textMuted}
            accessibilityLabel={t('profiles.name')}
            style={{ minHeight: 52, borderRadius: 16, borderWidth: 1, borderColor: colors.border, backgroundColor: colors.bg, color: colors.text, paddingHorizontal: 16, fontFamily: fonts.body, fontSize: 15 }}
          />
          {familyFull ? (
            <T v="muted" style={{ lineHeight: 19 }}>
              {t('profiles.familyFull', { n: FAMILY_ADULTS })}
            </T>
          ) : adultBlocked ? (
            <>
              <T v="muted" style={{ lineHeight: 19 }}>
                {t('profiles.needFamily')}
              </T>
              <Button
                title={t('profiles.seeFamily')}
                onPress={() => {
                  setAdding(false);
                  router.push('/paywall?plan=family');
                }}
              />
            </>
          ) : (
            <Button title={t('profiles.create')} onPress={save} disabled={!name.trim()} />
          )}
        </View>
      </Sheet>

      <PinPad
        visible={!!pinFor}
        onClose={() => setPinFor(null)}
        onSuccess={() => {
          const fn = pinFor;
          setPinFor(null);
          fn?.();
        }}
      />
    </View>
  );
}
