import { Tabs } from 'expo-router/tabs';
import React from 'react';
import { type ColorValue, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import { MiniPlayer } from '@/components/MiniPlayer';
import { Icon, type IconName } from '@/components/ui';
import { useT } from '@/i18n';
import { colors, fonts } from '@/theme';

const tab = (title: string, icon: IconName, iconActive: IconName) => ({
  title,
  tabBarIcon: ({ color, focused }: { color: ColorValue; focused: boolean }) => <Icon name={focused ? iconActive : icon} size={23} color={color as string} />,
});

export default function TabsLayout() {
  const insets = useSafeAreaInsets();
  const t = useT();
  const barHeight = 60 + insets.bottom;
  return (
    <View style={{ flex: 1, backgroundColor: colors.bg }}>
      <Tabs
        screenOptions={{
          headerShown: false,
          freezeOnBlur: true, // görünmeyen sekmeler arka planda yeniden çizilmez
          tabBarActiveTintColor: colors.accent,
          tabBarInactiveTintColor: colors.textMuted,
          tabBarLabelStyle: { fontFamily: fonts.bodyMedium, fontSize: 11 },
          tabBarAllowFontScaling: false,
          tabBarStyle: { backgroundColor: colors.bgDeep, borderTopColor: colors.borderSubtle, height: barHeight, paddingTop: 6 },
          sceneStyle: { backgroundColor: colors.bg },
        }}
      >
        <Tabs.Screen name="index" options={tab(t('tabs.home'), 'home-outline', 'home')} />
        <Tabs.Screen name="explore" options={tab(t('tabs.explore'), 'search-outline', 'search')} />
        <Tabs.Screen name="library" options={tab(t('tabs.library'), 'library-outline', 'library')} />
        <Tabs.Screen name="profile" options={tab(t('tabs.profile'), 'person-outline', 'person')} />
      </Tabs>
      <MiniPlayer bottom={barHeight + 8} />
    </View>
  );
}
