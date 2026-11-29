// Açılış animasyonu: kapağında ışık saçan anahtar deliği olan kitap.
// Anahtar deliğinden ses halkaları yayılır, bir fısıltı belirir, sonra kamera deliğin içine dalar.
// Telefonun kendi açılış ekranıyla (splash-icon.png) aynı görüntüyle başlar, böylece geçiş fark edilmez.
// Dokununca atlanır; "Hareketi azalt" açıksa kısaca kaybolur.
import React, { useEffect, useRef, useState } from 'react';
import { AccessibilityInfo, Animated, Easing, Pressable, StyleSheet, Text, useWindowDimensions, View } from 'react-native';
import { useT } from '@/i18n';
import { fonts, colors, keyhole } from '@/theme';

const BOOK = require('../../assets/splash-icon.png');
const SIZE = 240; // app.json → expo-splash-screen imageWidth ile aynı
// anahtar deliğinin resimdeki yeri (merkeze göre)
const KX = (0.518 - 0.5) * SIZE;
const KY = (0.43 - 0.5) * SIZE;
const ZOOM = 9;
const BG = colors.bgDeep;

export function IntroSplash({ onDone }: { onDone: () => void }) {
  const t = useT();
  const { width, height } = useWindowDimensions();
  const glow = useState(() => new Animated.Value(0))[0];
  const rings = useState(() => [0, 1, 2].map(() => new Animated.Value(0)))[0];
  const whisper = useState(() => new Animated.Value(0))[0];
  const zoom = useState(() => new Animated.Value(0))[0];
  const flash = useState(() => new Animated.Value(0))[0];
  const fade = useState(() => new Animated.Value(1))[0];
  const finished = useRef(false);
  const [gone, setGone] = useState(false);

  const finish = () => {
    if (finished.current) return;
    finished.current = true;
    Animated.timing(fade, { toValue: 0, duration: 380, easing: Easing.out(Easing.quad), useNativeDriver: true }).start(() => {
      setGone(true);
      onDone();
    });
  };

  useEffect(() => {
    let stop = false;
    AccessibilityInfo.isReduceMotionEnabled()
      .catch(() => false)
      .then((reduce) => {
        if (stop) return;
        if (reduce) return setTimeout(finish, 400);

        Animated.loop(
          Animated.sequence([
            Animated.timing(glow, { toValue: 1, duration: 700, easing: Easing.inOut(Easing.sin), useNativeDriver: true }),
            Animated.timing(glow, { toValue: 0.35, duration: 700, easing: Easing.inOut(Easing.sin), useNativeDriver: true }),
          ]),
        ).start();
        rings.forEach((r, i) =>
          Animated.loop(Animated.sequence([Animated.delay(i * 450), Animated.timing(r, { toValue: 1, duration: 1350, easing: Easing.out(Easing.quad), useNativeDriver: true })])).start(),
        );

        Animated.sequence([
          Animated.delay(250),
          Animated.timing(whisper, { toValue: 1, duration: 500, useNativeDriver: true }),
          Animated.delay(800),
          Animated.parallel([
            Animated.timing(whisper, { toValue: 0, duration: 300, useNativeDriver: true }),
            Animated.timing(zoom, { toValue: 1, duration: 750, easing: Easing.in(Easing.cubic), useNativeDriver: true }),
            Animated.sequence([Animated.delay(380), Animated.timing(flash, { toValue: 1, duration: 370, useNativeDriver: true })]),
          ]),
        ]).start(() => finish());
      });
    return () => {
      stop = true;
    };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  if (gone) return null;

  const scale = zoom.interpolate({ inputRange: [0, 1], outputRange: [1, ZOOM] });
  const tx = zoom.interpolate({ inputRange: [0, 1], outputRange: [0, KX * (1 - ZOOM)] });
  const ty = zoom.interpolate({ inputRange: [0, 1], outputRange: [0, KY * (1 - ZOOM)] });
  const cx = width / 2 + KX;
  const cy = height / 2 + KY;

  return (
    <Animated.View style={[StyleSheet.absoluteFill, { backgroundColor: BG, opacity: fade, zIndex: 100 }]}>
      <Pressable style={StyleSheet.absoluteFill} onPress={finish} accessibilityRole="button" accessibilityLabel={t('intro.skip')}>
        {/* ses halkaları */}
        {rings.map((r, i) => (
          <Animated.View
            key={i}
            pointerEvents="none"
            style={{
              position: 'absolute',
              left: cx - 40,
              top: cy - 40,
              width: 80,
              height: 80,
              borderRadius: 40,
              borderWidth: 2,
              borderColor: colors.accent,
              opacity: r.interpolate({ inputRange: [0, 0.15, 1], outputRange: [0, 0.7, 0] }),
              transform: [{ scale: r.interpolate({ inputRange: [0, 1], outputRange: [0.5, 4.2] }) }],
            }}
          />
        ))}

        {/* kitap (kamera anahtar deliğine dalar) */}
        <Animated.View style={{ position: 'absolute', left: (width - SIZE) / 2, top: (height - SIZE) / 2, width: SIZE, height: SIZE, transform: [{ translateX: tx }, { translateY: ty }, { scale }] }}>
          <Animated.View
            pointerEvents="none"
            style={{
              position: 'absolute',
              left: SIZE / 2 + KX - 46,
              top: SIZE / 2 + KY - 46,
              width: 92,
              height: 92,
              borderRadius: 46,
              backgroundColor: keyhole.glow,
              opacity: glow.interpolate({ inputRange: [0, 1], outputRange: [0.1, 0.35] }),
              transform: [{ scale: glow.interpolate({ inputRange: [0, 1], outputRange: [0.85, 1.25] }) }],
            }}
          />
          <Animated.Image source={BOOK} style={{ width: SIZE, height: SIZE }} resizeMode="contain" />
        </Animated.View>

        {/* fısıltı */}
        <Animated.View pointerEvents="none" style={{ position: 'absolute', left: 0, right: 0, top: height / 2 + SIZE * 0.55, alignItems: 'center', opacity: whisper, transform: [{ translateY: whisper.interpolate({ inputRange: [0, 1], outputRange: [8, 0] }) }] }}>
          <Text style={{ fontFamily: fonts.displayMedium, fontStyle: 'italic', fontSize: 17, color: colors.accent, letterSpacing: 0.3 }}>{t('intro.whisper')}</Text>
        </Animated.View>

        {/* deliğin içinden gelen ışık */}
        <Animated.View pointerEvents="none" style={[StyleSheet.absoluteFill, { backgroundColor: keyhole.flash, opacity: flash }]}>
          <View style={[StyleSheet.absoluteFill, { backgroundColor: keyhole.flashDeep, opacity: 0.35 }]} />
        </Animated.View>
      </Pressable>
    </Animated.View>
  );
}
