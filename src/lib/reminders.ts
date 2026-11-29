// Hatırlatma bildirimleri (telefonun kendi bildirimleri — sunucu gerekmez)
// • Günlük: seçilen saatte, önümüzdeki 7 gün için tek tek planlanır. O gün hedef tamamsa o günün bildirimi atlanır.
// • Haftalık: önümüzdeki pazar 19:00'da haftanın özeti.
// Uygulama her arka plana geçtiğinde yeniden planlanır, böylece bildirimdeki rakamlar hep güncel olur.
import * as Notifications from 'expo-notifications';
import { Platform } from 'react-native';
import { getBook } from '@/data/books';
import { translate } from '@/i18n';
import { OWNER_PROFILE, streakDays, today, useApp, weekSeconds } from '@/store';

const PREFIX = 'rem-';
const CHANNEL = 'reminders';
export const remindersSupported = Platform.OS !== 'web';

// uygulama açıkken hatırlatma göstermeye gerek yok (zaten kullanıyor)
if (remindersSupported) {
  Notifications.setNotificationHandler({
    handleNotification: async (n) => {
      const test = n.request.identifier === `${PREFIX}test`; // test bildirimi uygulama açıkken de görünsün
      return { shouldShowBanner: test, shouldShowList: true, shouldPlaySound: test, shouldSetBadge: false };
    },
  });
}

/** İzin ister. true = bildirim gönderebiliriz */
export async function ensurePermission() {
  if (!remindersSupported) return false;
  if (Platform.OS === 'android') {
    await Notifications.setNotificationChannelAsync(CHANNEL, { name: 'Hatırlatmalar', importance: 5 /* AndroidImportance.DEFAULT */ });
  }
  const cur = await Notifications.getPermissionsAsync();
  if (cur.granted) return true;
  if (!cur.canAskAgain) return false;
  const req = await Notifications.requestPermissionsAsync();
  return req.granted;
}

async function cancelOurs() {
  const all = await Notifications.getAllScheduledNotificationsAsync();
  await Promise.all(all.filter((n) => n.identifier.startsWith(PREFIX)).map((n) => Notifications.cancelScheduledNotificationAsync(n.identifier)));
}

let running: Promise<void> | null = null;

/** Bütün hatırlatmaları güncel bilgilerle yeniden planlar */
export function rescheduleReminders() {
  if (!remindersSupported) return Promise.resolve();
  // aynı anda iki kez çalışıp bildirimleri çiftlemesin
  running = (running ?? Promise.resolve()).then(doSchedule).catch(() => {});
  return running;
}

async function doSchedule() {
  const s = useApp.getState();
  await cancelOurs();
  const { daily, hour, minute, weekly } = s.reminders;
  const trialEnd = s.subscription.trialEndsAt && s.subscription.willRenew ? s.subscription.trialEndsAt : null;
  if (!daily && !weekly && !trialEnd) return;
  const perm = await Notifications.getPermissionsAsync();
  if (!perm.granted) return;

  const lang = s.uiLang;

  // ücretsiz deneme bitmeden 24 saat önce: söz verdiğimiz hatırlatma (diğer hatırlatmalar kapalı olsa da)
  if (trialEnd) {
    const at = new Date(trialEnd - 24 * 3600 * 1000);
    if (at.getTime() > Date.now() + 60_000) {
      await Notifications.scheduleNotificationAsync({
        identifier: `${PREFIX}trial`,
        content: { title: translate(lang, 'rem.n.trialTitle'), body: translate(lang, 'rem.n.trialBody'), sound: 'default', data: { url: '/subscription' } },
        trigger: { type: Notifications.SchedulableTriggerInputTypes.DATE, date: at, channelId: CHANNEL },
      });
    }
  }
  const pid = OWNER_PROFILE; // hatırlatmalar hesap sahibinin istatistiklerine göre
  const days = s.activity[pid];
  const streak = streakDays(days);
  const now = new Date();

  if (daily) {
    // en son okunan/dinlenen kitap
    const recent = Object.entries(s.progress[pid] ?? {}).sort((a, b) => b[1].updatedAt - a[1].updatedAt)[0];
    const book = recent ? getBook(recent[0]) : undefined;
    const bookTitle = book ? (book.editions[recent![1].lang]?.title ?? book.title) : null;
    const goalSec = s.dailyGoalMin * 60;
    for (let d = 0; d < 7; d++) {
      const at = new Date(now);
      at.setDate(now.getDate() + d);
      at.setHours(hour, minute, 0, 0);
      if (at.getTime() <= now.getTime() + 60_000) continue; // geçmiş saat
      if (d === 0 && (days?.[today(now)] ?? 0) >= goalSec) continue; // bugün hedef tamam
      const body = d === 0 && streak > 0 ? translate(lang, 'rem.n.streak', { n: streak }) : bookTitle ? translate(lang, 'rem.n.continue', { book: bookTitle }) : translate(lang, 'rem.n.start');
      await Notifications.scheduleNotificationAsync({
        identifier: `${PREFIX}daily-${d}`,
        content: { title: translate(lang, 'rem.n.dailyTitle', { n: s.dailyGoalMin }), body, sound: 'default', data: { url: '/' } },
        trigger: { type: Notifications.SchedulableTriggerInputTypes.DATE, date: at, channelId: CHANNEL },
      });
    }
  }

  if (weekly) {
    const at = new Date(now);
    at.setDate(now.getDate() + ((7 - now.getDay()) % 7)); // bu pazar (bugün pazarsa bugün)
    at.setHours(19, 0, 0, 0);
    if (at.getTime() <= now.getTime()) at.setDate(at.getDate() + 7);
    const min = Math.round(weekSeconds(days) / 60);
    const time = min >= 60 ? translate(lang, 'common.hm', { h: Math.floor(min / 60), m: min % 60 }) : translate(lang, 'common.min', { n: min });
    const weekAgo = Date.now() - 7 * 86400000;
    const q = s.quotes.filter((x) => x.profileId === pid && x.createdAt >= weekAgo).length;
    await Notifications.scheduleNotificationAsync({
      identifier: `${PREFIX}weekly`,
      content: { title: translate(lang, 'rem.n.weekTitle'), body: min > 0 ? translate(lang, 'rem.n.weekBody', { time, q, s: streak }) : translate(lang, 'rem.n.weekZero'), sound: 'default', data: { url: '/(tabs)/profile' } },
      trigger: { type: Notifications.SchedulableTriggerInputTypes.DATE, date: at, channelId: CHANNEL },
    });
  }
}

/** Sadece geliştirme sırasında: 5 saniye sonra örnek bir hatırlatma gösterir */
export async function sendTestReminder() {
  if (!remindersSupported || !(await ensurePermission())) return false;
  const s = useApp.getState();
  await Notifications.scheduleNotificationAsync({
    identifier: `${PREFIX}test`,
    content: { title: translate(s.uiLang, 'rem.n.dailyTitle', { n: s.dailyGoalMin }), body: translate(s.uiLang, 'rem.n.start'), sound: 'default' },
    trigger: { type: Notifications.SchedulableTriggerInputTypes.TIME_INTERVAL, seconds: 5, channelId: CHANNEL },
  });
  return true;
}
