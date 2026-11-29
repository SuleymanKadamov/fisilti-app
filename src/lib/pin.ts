// Ebeveyn PIN'i asla düz metin saklanmaz: rastgele "tuz" + SHA-256 özeti tutulur.
// Yanlış denemelerde giderek uzayan bekleme süresi uygulanır (kaba kuvvet saldırısına karşı).
import * as Crypto from 'expo-crypto';

export const MAX_TRIES = 5;

export async function hashPin(pin: string, salt: string) {
  return Crypto.digestStringAsync(Crypto.CryptoDigestAlgorithm.SHA256, `${salt}:${pin}`);
}

export const newSalt = () => Crypto.randomUUID();

/** 5 yanlıştan sonra 30 sn, sonra 60, 120… (en fazla 1 saat) */
export function lockoutMs(fails: number) {
  if (fails < MAX_TRIES) return 0;
  return Math.min(3600_000, 30_000 * 2 ** (fails - MAX_TRIES));
}
