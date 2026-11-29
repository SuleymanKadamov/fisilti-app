// Alt sekmelerin üstünde duran küçük oynatıcı
import { router } from 'expo-router';
import React from 'react';
import { Pressable, Text, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import { getBook } from '@/data/books';
import { useT } from '@/i18n';
import { chapterDuration, useApp } from '@/store';
import { colors, fonts } from '@/theme';
import { BookCover } from './BookCover';
import { IconButton, Progress } from './ui';

export function MiniPlayer({ bottom }: { bottom: number }) {
  const t = useT();
  const insets = useSafeAreaInsets();
  const player = useApp((s) => s.player);
  const togglePlay = useApp((s) => s.togglePlay);
  const downloads = useApp((s) => s.downloads);
  const book = player.bookId ? getBook(player.bookId) : undefined;
  if (!book) return null;
  const ch = book.editions[player.lang]?.chapters[player.chapter];
  const offline = downloads.includes(`${book.id}:${player.lang}`);

  return (
    <View style={{ position: 'absolute', left: Math.max(12, insets.left), right: Math.max(12, insets.right), bottom, alignItems: 'center' }} pointerEvents="box-none">
      <View
        style={{
          width: '100%',
          maxWidth: 640,
          minHeight: 64,
          borderRadius: 20,
          backgroundColor: colors.surfaceHigh,
          borderWidth: 1,
          borderColor: colors.border,
          flexDirection: 'row',
          alignItems: 'center',
          gap: 12,
          paddingHorizontal: 10,
          overflow: 'hidden',
        }}
      >
        <Pressable accessibilityRole="button" accessibilityLabel={t('player.open')} onPress={() => router.push('/player')} style={{ flex: 1, flexDirection: 'row', alignItems: 'center', gap: 12, alignSelf: 'stretch' }}>
        <BookCover book={book} width={34} />
        <View style={{ flex: 1 }}>
          <Text numberOfLines={1} style={{ fontFamily: fonts.bodySemi, fontSize: 13, color: colors.text }}>
            {book.editions[player.lang]?.title ?? book.title}
          </Text>
          <Text numberOfLines={1} style={{ fontFamily: fonts.body, fontSize: 11, color: colors.textMuted }}>
            {ch?.title}
            {offline ? ` · ${t('book.downloaded')}` : ''}
            {player.sleep.kind !== 'off' ? ` · ${t('player.sleepOn')}` : ''}
          </Text>
        </View>
        </Pressable>
        <IconButton name={player.playing ? 'pause' : 'play'} label={player.playing ? t('player.pause') : t('player.play')} bg="transparent" onPress={togglePlay} />
        <View style={{ position: 'absolute', left: 0, right: 0, bottom: 0 }}>
          <Progress value={ch ? player.position / (chapterDuration(player) || 1) : 0} height={2} track="transparent" />
        </View>
      </View>
    </View>
  );
}
