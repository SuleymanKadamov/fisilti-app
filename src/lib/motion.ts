// "Hareketi azalt": telefonun ayarı ya da uygulamadaki "Animasyonları azalt" anahtarı.
// İkisinden biri açıksa animasyonlar sade çalışır (telefonda değişirse uygulama açıkken de anında uyar).
// Ayrıca "Bilge'yi göster" anahtarı: kapalıysa maskot kartları ve tepkileri gizlenir.
import AsyncStorage from '@react-native-async-storage/async-storage';
import { createContext, useContext, useSyncExternalStore } from 'react';
import { AccessibilityInfo } from 'react-native';

let osReduced = false;
let calm = false; // uygulama içi "Animasyonları azalt"
let mascot = true; // uygulama içi "Bilge'yi göster"
const KEY = 'motion-prefs-v1';
const subscribers = new Set<() => void>();
const emit = () => subscribers.forEach((fn) => fn());

AccessibilityInfo.isReduceMotionEnabled()
  .then((v) => {
    osReduced = v;
    emit();
  })
  .catch(() => {});
AccessibilityInfo.addEventListener('reduceMotionChanged', (v) => {
  osReduced = v;
  emit();
});
AsyncStorage.getItem(KEY)
  .then((raw) => {
    if (!raw) return;
    const j = JSON.parse(raw) as { calm?: boolean; mascot?: boolean };
    calm = !!j.calm;
    mascot = j.mascot !== false;
    emit();
  })
  .catch(() => {});

const save = () => AsyncStorage.setItem(KEY, JSON.stringify({ calm, mascot })).catch(() => {});

const subscribe = (fn: () => void) => {
  subscribers.add(fn);
  return () => {
    subscribers.delete(fn);
  };
};

/** Bileşen dışında (dokunma anı gibi) ayarı okumak için */
export const reduceMotion = () => osReduced || calm;
export const useReduceMotion = () => useSyncExternalStore(subscribe, reduceMotion, reduceMotion);

const getCalm = () => calm;
const getMascot = () => mascot;
export const useCalm = () => useSyncExternalStore(subscribe, getCalm, getCalm);
export const useMascotOn = () => useSyncExternalStore(subscribe, getMascot, getMascot);
export const mascotOn = () => mascot;
export function setCalm(v: boolean) {
  calm = v;
  save();
  emit();
}
export function setMascotOn(v: boolean) {
  mascot = v;
  save();
  emit();
}

/**
 * Ekran görünür mü? Sekme ekranları (Ana sayfa, Keşfet, Kitaplık) kendi içeriğini bununla sarar.
 * Başka sekmedeyken o ekrandaki maskotlar ve döngülü animasyonlar durur: telefon arka planda boşuna çalışmaz.
 */
export const ScreenActive = createContext(true);
export const useScreenActive = () => useContext(ScreenActive);
