// Ortak arayüz parçaları: yazı, buton, çip, ilerleme çubuğu, ekran, alt panel.
import { Ionicons } from '@expo/vector-icons';
import { LinearGradient } from 'expo-linear-gradient';
import React, { useEffect, useState } from 'react';
import {
  Animated,
  Easing,
  Keyboard,
  Modal,
  Platform,
  Pressable,
  type PressableProps,
  ScrollView,
  type StyleProp,
  StyleSheet,
  Text,
  type TextProps,
  type TextStyle,
  View,
  type ViewStyle,
} from 'react-native';
import { SafeAreaView, useSafeAreaInsets } from 'react-native-safe-area-context';
import { useT } from '@/i18n';
import { tap } from '@/lib/haptics';
import { useReduceMotion } from '@/lib/motion';
import { alpha, colors, fonts, radius } from '@/theme';

export type IconName = React.ComponentProps<typeof Ionicons>['name'];
export const Icon = Ionicons;

type Variant = 'display' | 'title' | 'heading' | 'body' | 'muted' | 'label' | 'small';
const variants: Record<Variant, TextStyle> = {
  display: { fontFamily: fonts.display, fontSize: 34, lineHeight: 38, color: colors.text },
  title: { fontFamily: fonts.display, fontSize: 26, lineHeight: 31, color: colors.text },
  heading: { fontFamily: fonts.displayMedium, fontSize: 20, lineHeight: 25, color: colors.text },
  body: { fontFamily: fonts.body, fontSize: 15, lineHeight: 22, color: colors.text },
  muted: { fontFamily: fonts.body, fontSize: 13, lineHeight: 18, color: colors.textMuted },
  label: { fontFamily: fonts.bodyMedium, fontSize: 12, letterSpacing: 1, textTransform: 'uppercase', color: colors.textMuted },
  small: { fontFamily: fonts.body, fontSize: 11, color: colors.textMuted },
};

export function T({ v = 'body', style, ...rest }: TextProps & { v?: Variant }) {
  const header = v === 'display' || v === 'title' || v === 'heading';
  return <Text accessibilityRole={header ? 'header' : undefined} {...rest} style={[variants[v], style]} />;
}

/** Dokununca hafifçe çöken yüzey: kart, satır gibi buton olmayan her şey için */
export function Tap({ onPress, style, disabled, children, ...rest }: Omit<PressableProps, 'style'> & { style?: StyleProp<ViewStyle> }) {
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityState={{ disabled: !!disabled }}
      {...rest}
      disabled={disabled}
      onPress={(e) => {
        tap();
        onPress?.(e);
      }}
      style={({ pressed }) => [{ opacity: disabled ? 0.4 : pressed ? 0.85 : 1, transform: [{ scale: pressed ? 0.98 : 1 }] }, style]}
    >
      {children}
    </Pressable>
  );
}

export function Button({
  title,
  onPress,
  kind = 'primary',
  icon,
  style,
  disabled,
}: {
  title: string;
  onPress?: () => void;
  kind?: 'primary' | 'secondary' | 'ghost';
  icon?: IconName;
  style?: ViewStyle;
  disabled?: boolean;
}) {
  const primary = kind === 'primary';
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityState={{ disabled: !!disabled }}
      disabled={disabled}
      onPress={() => {
        tap();
        onPress?.();
      }}
      style={({ pressed }) => [
        styles.btn,
        primary && { backgroundColor: colors.accent },
        kind === 'secondary' && { backgroundColor: colors.surface, borderWidth: 1, borderColor: colors.border },
        kind === 'ghost' && { backgroundColor: 'transparent' },
        { opacity: disabled ? 0.4 : pressed ? 0.85 : 1, transform: [{ scale: pressed ? 0.98 : 1 }] },
        style,
      ]}
    >
      {icon && <Icon name={icon} size={18} color={primary ? colors.accentText : colors.text} />}
      <Text style={[styles.btnText, { color: primary ? colors.accentText : colors.text }]}>{title}</Text>
    </Pressable>
  );
}

export function IconButton({
  name,
  onPress,
  label,
  size = 44,
  color = colors.text,
  bg = colors.surface,
  style,
  disabled,
}: {
  name: IconName;
  onPress?: () => void;
  label: string;
  size?: number;
  color?: string;
  bg?: string;
  style?: ViewStyle;
  disabled?: boolean;
}) {
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={label}
      accessibilityState={{ disabled: !!disabled }}
      disabled={disabled}
      onPress={() => {
        tap();
        onPress?.();
      }}
      hitSlop={6}
      style={({ pressed }) => [
        { width: size, height: size, borderRadius: size / 2, backgroundColor: bg, alignItems: 'center', justifyContent: 'center' },
        { opacity: pressed ? 0.7 : 1 },
        style,
      ]}
    >
      <Icon name={name} size={size * 0.45} color={color} />
    </Pressable>
  );
}

export function Chip({
  label,
  active,
  onPress,
  dot,
  style,
}: {
  label: string;
  active?: boolean;
  onPress?: () => void;
  dot?: string;
  style?: ViewStyle;
}) {
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityState={{ selected: !!active }}
      onPress={() => {
        tap();
        onPress?.();
      }}
      style={({ pressed }) => [
        styles.chip,
        active ? { backgroundColor: colors.text, borderColor: colors.text } : { borderColor: colors.border },
        { opacity: pressed ? 0.85 : 1, transform: [{ scale: pressed ? 0.98 : 1 }] },
        style,
      ]}
    >
      {dot && <View style={{ width: 9, height: 9, borderRadius: 5, backgroundColor: dot }} />}
      <Text style={[styles.chipText, { color: active ? colors.bg : colors.text }]}>{label}</Text>
    </Pressable>
  );
}

/** İlerleme çubuğu: değer değişince bir anda değil, yumuşakça dolar */
export function Progress({ value, color = colors.accent, track = colors.border, height = 4 }: { value: number; color?: string; track?: string; height?: number }) {
  const pct = Math.min(100, Math.max(0, value * 100));
  const reduce = useReduceMotion();
  const anim = useState(() => new Animated.Value(pct))[0];
  useEffect(() => {
    if (reduce) {
      anim.setValue(pct);
      return;
    }
    const a = Animated.timing(anim, { toValue: pct, duration: 650, easing: Easing.out(Easing.cubic), useNativeDriver: false });
    a.start();
    return () => a.stop();
  }, [pct, anim, reduce]);
  return (
    <View
      accessible
      accessibilityRole="progressbar"
      accessibilityValue={{ min: 0, max: 100, now: Math.round(pct) }}
      style={{ height, borderRadius: height, backgroundColor: track, overflow: 'hidden' }}
    >
      <Animated.View style={{ width: anim.interpolate({ inputRange: [0, 100], outputRange: ['0%', '100%'] }), height, backgroundColor: color, borderRadius: height }} />
    </View>
  );
}

/** Kapı aralığından sızan ışık: ekranın üstünden zemine eriyen sıcak bordo */
export function ThresholdGlow() {
  return <LinearGradient pointerEvents="none" colors={[alpha(colors.wineDeep, 0.75), alpha(colors.wineDeep, 0)]} style={{ position: 'absolute', left: 0, right: 0, top: 0, height: 280 }} />;
}

/** Ekran kabı: güvenli alan + zemin + tablette ortalanmış genişlik */
export function Screen({
  children,
  scroll = true,
  bg = colors.bg,
  edges = ['top', 'left', 'right'],
  contentStyle,
}: {
  children: React.ReactNode;
  scroll?: boolean;
  bg?: string;
  edges?: ('top' | 'bottom' | 'left' | 'right')[];
  contentStyle?: ViewStyle;
}) {
  const inner = <View style={[{ width: '100%', maxWidth: 760, alignSelf: 'center', paddingHorizontal: 20 }, contentStyle]}>{children}</View>;
  return (
    <View style={{ flex: 1, backgroundColor: bg }}>
      {bg === colors.bg && <ThresholdGlow />}
      <SafeAreaView edges={edges} style={{ flex: 1 }}>
        {scroll ? (
          <ScrollView contentContainerStyle={{ paddingBottom: 140 }} showsVerticalScrollIndicator={false} keyboardShouldPersistTaps="handled" automaticallyAdjustKeyboardInsets>
            {inner}
          </ScrollView>
        ) : (
          inner
        )}
      </SafeAreaView>
    </View>
  );
}

/** Geri düğmesi + ekran başlığı */
export function BackHeader({ title, onBack }: { title: string; onBack: () => void }) {
  const t = useT();
  return (
    <View style={{ flexDirection: 'row', alignItems: 'center', gap: 12, marginTop: 8 }}>
      <IconButton name="chevron-back" label={t('common.back')} onPress={onBack} />
      <T v="title" style={{ flex: 1 }}>
        {title}
      </T>
    </View>
  );
}

/** Alttan açılan panel */
export function Sheet({ visible, onClose, children, bg = colors.surface }: { visible: boolean; onClose: () => void; children: React.ReactNode; bg?: string }) {
  const insets = useSafeAreaInsets();
  const t = useT();
  const reduce = useReduceMotion();
  const [kb, setKb] = useState(0); // klavye yüksekliği
  useEffect(() => {
    // Android pencereyi zaten kendisi küçültüyor; bu ayar iPhone için
    if (Platform.OS !== 'ios') return;
    const a = Keyboard.addListener('keyboardWillShow', (e) => setKb(e.endCoordinates.height));
    const b = Keyboard.addListener('keyboardWillHide', () => setKb(0));
    return () => {
      a.remove();
      b.remove();
    };
  }, []);
  return (
    <Modal visible={visible} transparent animationType={reduce ? 'fade' : 'slide'} onRequestClose={onClose}>
      {/* klavye açılınca panel klavyenin yüksekliği kadar yukarı kalkar, yazılan yazı görünür kalır */}
      <View style={{ flex: 1, paddingBottom: kb }}>
        <Pressable style={{ flex: 1, backgroundColor: colors.scrim }} onPress={onClose} accessibilityRole="button" accessibilityLabel={t('common.close')} />
        <View accessibilityViewIsModal style={[styles.sheet, { backgroundColor: bg, paddingBottom: kb ? 16 : insets.bottom + 24, maxHeight: '92%' }]}>
          <View style={styles.handle} />
          <ScrollView bounces={false} keyboardShouldPersistTaps="handled" showsVerticalScrollIndicator={false}>
            <View style={{ width: '100%', maxWidth: 640, alignSelf: 'center' }}>{children}</View>
          </ScrollView>
        </View>
      </View>
    </Modal>
  );
}

export function SectionHeader({ title, action, onAction, left }: { title: string; action?: string; onAction?: () => void; left?: React.ReactNode }) {
  return (
    <View style={{ flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', gap: 12, marginBottom: 12, minHeight: 44 }}>
      {left}
      <T v="heading" style={{ flex: 1 }}>
        {title}
      </T>
      {action && (
        <Pressable accessibilityRole="button" onPress={onAction} style={{ minHeight: 44, justifyContent: 'center' }}>
          <Text style={{ color: colors.accent, fontFamily: fonts.bodyMedium, fontSize: 13 }}>{action}</Text>
        </Pressable>
      )}
    </View>
  );
}

const styles = StyleSheet.create({
  btn: {
    minHeight: 54,
    borderRadius: 27,
    paddingHorizontal: 22,
    paddingVertical: 10,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'center',
    gap: 8,
  },
  btnText: { fontFamily: fonts.bodySemi, fontSize: 15, flexShrink: 1, textAlign: 'center' },
  chip: {
    minHeight: 44,
    paddingHorizontal: 16,
    borderRadius: radius.pill,
    borderWidth: 1,
    flexDirection: 'row',
    alignItems: 'center',
    gap: 7,
  },
  chipText: { fontFamily: fonts.bodySemi, fontSize: 13 },
  sheet: {
    borderTopLeftRadius: 30,
    borderTopRightRadius: 30,
    borderTopWidth: 1,
    borderColor: colors.border,
    paddingHorizontal: 20,
    paddingTop: 12,
  },
  handle: { width: 40, height: 5, borderRadius: 3, backgroundColor: colors.borderStrong, alignSelf: 'center', marginBottom: 16 },
});
