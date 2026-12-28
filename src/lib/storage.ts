import { useSyncExternalStore } from 'react';

// localStorage peut être bloqué (navigation privée) : on n'interrompt jamais la page pour ça.
export function readStore<T>(key: string, fallback: T): T {
  try {
    const raw = localStorage.getItem(key);
    return raw ? (JSON.parse(raw) as T) : fallback;
  } catch {
    return fallback;
  }
}
export function writeStore(key: string, value: unknown) {
  try {
    value === undefined ? localStorage.removeItem(key) : localStorage.setItem(key, JSON.stringify(value));
  } catch { /* stockage indisponible */ }
}

export type Saved = { kind: 'filiere' | 'projet'; id: string; title: string; detail: string };

let saved: Saved[] = readStore<Saved[]>('selection', []);
const listeners = new Set<() => void>();

export function toggleSaved(item: Saved) {
  const exists = saved.some((s) => s.kind === item.kind && s.id === item.id);
  saved = exists ? saved.filter((s) => !(s.kind === item.kind && s.id === item.id)) : [item, ...saved];
  writeStore('selection', saved);
  listeners.forEach((l) => l());
}

export function setSaved(liste: Saved[]) {
  saved = liste;
  writeStore('selection', saved);
  listeners.forEach((l) => l());
}

export function useSaved() {
  return useSyncExternalStore((l) => { listeners.add(l); return () => { listeners.delete(l); }; }, () => saved);
}
