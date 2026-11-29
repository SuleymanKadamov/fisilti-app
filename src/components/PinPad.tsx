// Ebeveyn PIN'i: çocuk modundan çıkarken veya ebeveyn ayarlarına girerken sorulur.
// PIN özetlenmiş (hash) saklanır; 5 yanlış denemeden sonra giderek uzayan bekleme süresi var.
import React, { useEffect, useState } from 'react';
import { Modal, Pressable, ScrollView, Text, View } from 'react-native';
import { useT } from '@/i18n';
import { press, success } from '@/lib/haptics';
import { hashPin, lockoutMs, MAX_TRIES, newSalt } from '@/lib/pin';
import { useApp } from '@/store';
import { colors, fonts } from '@/theme';
import { Icon } from './ui';

type Props = { visible: boolean; onClose: () => void; onSuccess: () => void; title?: string };

// Her açılışta temiz başlasın diye panel kapanınca içerik tamamen kaldırılır
export function PinPad(props: Props) {
  return props.visible ? <PinPadInner {...props} /> : null;
}

function useCountdown(until: number) {
  const [now, setNow] = useState(Date.now);
  useEffect(() => {
    if (until <= Date.now()) return;
    const id = setInterval(() => setNow(Date.now()), 500);
    return () => clearInterval(id);
  }, [until]);
  return Math.max(0, Math.ceil((until - now) / 1000));
}

function PinPadInner({ onClose, onSuccess, title }: Props) {
  const t = useT();
  const pin = useApp((s) => s.pin);
  const fails = useApp((s) => s.pinFails);
  const lockedUntil = useApp((s) => s.pinLockedUntil);
  const { setPinHash, pinFailed, pinOk } = useApp.getState();
  const creating = !pin;
  const [code, setCode] = useState('');
  const [first, setFirst] = useState<string | null>(null);
  const [error, setError] = useState('');
  const wait = useCountdown(lockedUntil);
  const locked = wait > 0;

  const check = async (entered: string) => {
    if (creating) {
      if (!first) {
        setFirst(entered);
        setCode('');
      } else if (first === entered) {
        const salt = newSalt();
        setPinHash({ salt, hash: await hashPin(entered, salt) });
        success();
        onSuccess();
      } else {
        setError(t('pin.mismatch'));
        setFirst(null);
        setCode('');
      }
      return;
    }
    const ok = (await hashPin(entered, pin.salt)) === pin.hash;
    if (ok) {
      pinOk();
      success();
      onSuccess();
    } else {
      const n = fails + 1;
      pinFailed(lockoutMs(n));
      setError(n < MAX_TRIES ? t('pin.wrong', { n: MAX_TRIES - n }) : '');
      setCode('');
    }
  };

  const onDigit = (d: string) => {
    if (locked) return;
    press();
    const next = (code + d).slice(0, 4);
    setCode(next);
    if (next.length === 4) setTimeout(() => check(next), 120);
  };

  const heading = creating ? (first ? t('pin.repeat') : t('pin.create')) : (title ?? t('pin.title'));
  const message = locked ? t('pin.lockedOut', { n: wait }) : error || (creating ? t('pin.createSub') : t('pin.enter'));

  return (
    <Modal visible transparent animationType="fade" onRequestClose={onClose}>
      {/* yatay ekranda da iptal düğmesine ulaşılsın diye kaydırılabilir */}
      <ScrollView style={{ flex: 1, backgroundColor: colors.scrimDeep }} contentContainerStyle={{ flexGrow: 1, alignItems: 'center', justifyContent: 'center', padding: 24 }}>
        <View style={{ width: '100%', maxWidth: 340, backgroundColor: colors.surface, borderRadius: 28, padding: 24, gap: 20, alignItems: 'center' }}>
          <Icon name="lock-closed" size={26} color={colors.accent} />
          <Text accessibilityRole="header" style={{ fontFamily: fonts.display, fontSize: 22, color: colors.text, textAlign: 'center' }}>{heading}</Text>
          <Text accessibilityLiveRegion="polite" style={{ fontFamily: fonts.body, fontSize: 13, color: error || locked ? colors.danger : colors.textMuted, textAlign: 'center' }}>{message}</Text>
          <View accessible accessibilityValue={{ min: 0, max: 4, now: code.length }} accessibilityLabel={heading} style={{ flexDirection: 'row', gap: 14 }}>
            {[0, 1, 2, 3].map((i) => (
              <View key={i} style={{ width: 14, height: 14, borderRadius: 7, backgroundColor: i < code.length ? colors.accent : colors.border }} />
            ))}
          </View>
          <View style={{ flexDirection: 'row', flexWrap: 'wrap', width: 252, gap: 12, justifyContent: 'center', opacity: locked ? 0.4 : 1 }}>
            {['1', '2', '3', '4', '5', '6', '7', '8', '9', 'x', '0', '<'].map((k) => (
              <Pressable
                key={k}
                accessibilityRole="button"
                accessibilityLabel={k === 'x' ? t('common.cancel') : k === '<' ? t('pin.erase') : k}
                accessibilityState={{ disabled: locked && k !== 'x' }}
                onPress={() => (k === 'x' ? onClose() : k === '<' ? setCode(code.slice(0, -1)) : onDigit(k))}
                style={({ pressed }) => ({
                  width: 76,
                  height: 60,
                  borderRadius: 18,
                  backgroundColor: k === 'x' || k === '<' ? 'transparent' : pressed ? colors.border : colors.surfaceHigh,
                  alignItems: 'center',
                  justifyContent: 'center',
                })}
              >
                {k === 'x' ? (
                  <Text style={{ fontFamily: fonts.bodyMedium, fontSize: 14, color: colors.textMuted }}>{t('common.cancel')}</Text>
                ) : k === '<' ? (
                  <Icon name="backspace-outline" size={24} color={colors.text} />
                ) : (
                  <Text style={{ fontFamily: fonts.bodySemi, fontSize: 24, color: colors.text }}>{k}</Text>
                )}
              </Pressable>
            ))}
          </View>
        </View>
      </ScrollView>
    </Modal>
  );
}
