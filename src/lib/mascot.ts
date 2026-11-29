// Bilge'nin merkezi tepki sistemi: uygulamanın her yerinden "kutla / sevin / üzül" denir,
// tepkiler sıraya girer ve üst üste binmeden tek tek gösterilir (MascotHost çizer).
import { create } from 'zustand';
import type { BuddyMood, BuddyName } from '@/components/Crew';
import type { OwlMood } from '@/components/LiveOwl';
import { mascotOn } from './motion';

export type Cheer = { id: number; mood: OwlMood; title: string; sub?: string; confetti?: boolean; crew?: Partial<Record<BuddyName, BuddyMood>> };

type MascotState = { queue: Cheer[]; push: (c: Omit<Cheer, 'id'>) => void; shift: () => void };

let seq = 0;
export const useMascot = create<MascotState>()((set) => ({
  queue: [],
  push: (c) =>
    set((s) => {
      if (s.queue.some((x) => x.title === c.title)) return s; // aynı tepki iki kez sıraya girmesin
      return { queue: [...s.queue, { ...c, id: ++seq }].slice(-4) };
    }),
  shift: () => set((s) => ({ queue: s.queue.slice(1) })),
}));

/** Bilge'den bir tepki iste (Bilge kapalıysa sessizce geçer) */
export function cheer(c: Omit<Cheer, 'id'>) {
  if (!mascotOn()) return;
  useMascot.getState().push(c);
}
