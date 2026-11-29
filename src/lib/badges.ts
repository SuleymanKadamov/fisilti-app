// Rozetler: hem İstatistikler ekranı hem de "yeni rozet kazandın" tepkisi aynı hesabı kullanır.
// Hepsi bu profile özel; telefondaki veriden hesaplanır.
import type { IconName } from '@/components/ui';
import type { TKey } from '@/i18n';
import { type State, streakDays } from '@/store';

export type Badge = { id: string; icon: IconName; title: TKey; desc: TKey; done: boolean };

/** Tüm zamanların en uzun serisi (günde en az 1 dk) */
export function bestStreak(days: Record<string, number> | undefined) {
  if (!days) return 0;
  const on = Object.keys(days)
    .filter((d) => days[d] >= 60)
    .sort();
  let best = 0;
  let run = 0;
  let prev: number | null = null;
  for (const d of on) {
    const ms = new Date(`${d}T12:00:00`).getTime();
    run = prev !== null && Math.round((ms - prev) / 86400000) === 1 ? run + 1 : 1;
    best = Math.max(best, run);
    prev = ms;
  }
  return best;
}

export function computeBadges(s: State, pid: string, year = new Date().getFullYear()): Badge[] {
  const days = s.activity[pid];
  const doneList = Object.values(s.finished[pid] ?? {});
  const doneYear = doneList.filter((f) => new Date(f.at).getFullYear() === year).length;
  const totalSec = Object.values(days ?? {}).reduce((a, b) => a + b, 0);
  const best = Math.max(bestStreak(days), streakDays(days));
  const myQuotes = s.quotes.filter((q) => q.profileId === pid).length;
  const langs = new Set(Object.values(s.progress[pid] ?? {}).map((p) => p.lang)).size;
  const goal = s.yearGoal[pid] ?? 0;
  const pages = Object.values(s.pages?.[pid] ?? {}).reduce((a, b) => a + b, 0);
  const halfway = Object.values(s.progress[pid] ?? {}).some((p) => (p.ms ?? 0) >= 2);
  return [
    { id: 'first', icon: 'book', title: 'badge.first', desc: 'badge.firstDesc', done: doneList.length >= 1 },
    { id: 'five', icon: 'library', title: 'badge.five', desc: 'badge.fiveDesc', done: doneList.length >= 5 },
    { id: 'ten', icon: 'trophy', title: 'badge.ten', desc: 'badge.tenDesc', done: doneList.length >= 10 },
    { id: 'week', icon: 'flame', title: 'badge.week', desc: 'badge.weekDesc', done: best >= 7 },
    { id: 'month', icon: 'bonfire', title: 'badge.month', desc: 'badge.monthDesc', done: best >= 30 },
    { id: 'hours', icon: 'time', title: 'badge.hours', desc: 'badge.hoursDesc', done: totalSec >= 10 * 3600 },
    { id: 'quotes', icon: 'bookmark', title: 'badge.quotes', desc: 'badge.quotesDesc', done: myQuotes >= 10 },
    { id: 'langs', icon: 'globe', title: 'badge.langs', desc: 'badge.langsDesc', done: langs >= 2 },
    { id: 'half', icon: 'flag', title: 'badge.half', desc: 'badge.halfDesc', done: halfway || doneList.length >= 1 },
    { id: 'pages100', icon: 'document-text', title: 'badge.pages100', desc: 'badge.pages100Desc', done: pages >= 100 },
    { id: 'pages1000', icon: 'documents', title: 'badge.pages1000', desc: 'badge.pages1000Desc', done: pages >= 1000 },
    { id: 'goal', icon: 'ribbon', title: 'badge.goal', desc: 'badge.goalDesc', done: goal > 0 && doneYear >= goal },
  ];
}

/** Kazanılan rozetlerin kimlikleri, virgülle (seçici olarak kullanılır: değişmedikçe yeniden çizim yok) */
export const earnedKey = (s: State, pid: string) =>
  computeBadges(s, pid)
    .filter((b) => b.done)
    .map((b) => b.id)
    .join(',');
