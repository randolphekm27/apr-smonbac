import React, { useEffect, useSyncExternalStore } from 'react';
import { BRAND } from '../brand';

// Routeur minimal : de vrais liens <a href>, donc ouverture dans un nouvel onglet,
// copie d'adresse et lecteurs d'écran fonctionnent normalement.
const listeners = new Set<() => void>();
const notify = () => {
  // L'adresse officielle de la page d'arrivée ne vaut plus : sans ça, « Partager » du navigateur enverrait la mauvaise page.
  document.querySelector('link[rel="canonical"]')?.remove();
  listeners.forEach((l) => l());
};
window.addEventListener('popstate', notify);

const subscribe = (l: () => void) => {
  listeners.add(l);
  return () => { listeners.delete(l); };
};

export function useLocation() {
  const key = useSyncExternalStore(subscribe, () => window.location.pathname + window.location.search);
  const [path, search = ''] = key.split('?');
  return { path: path.length > 1 ? path.replace(/\/+$/, '') : path, query: new URLSearchParams(search) };
}

export function navigate(to: string) {
  window.history.pushState(null, '', to);
  notify();
  window.scrollTo({ top: 0, behavior: 'instant' });
  // Annonce la nouvelle page aux lecteurs d'écran
  document.getElementById('contenu')?.focus({ preventScroll: true });
}

// Met à jour un filtre dans l'adresse sans empiler d'historique
export function setQuery(values: Record<string, string>) {
  const query = new URLSearchParams(window.location.search);
  for (const [k, v] of Object.entries(values)) v ? query.set(k, v) : query.delete(k);
  const qs = query.toString();
  window.history.replaceState(null, '', window.location.pathname + (qs ? `?${qs}` : ''));
  notify();
}

type LinkProps = React.AnchorHTMLAttributes<HTMLAnchorElement> & { to: string };

export function Link({ to, onClick, ...props }: LinkProps) {
  return (
    <a
      href={to}
      onClick={(e) => {
        onClick?.(e);
        if (e.defaultPrevented || e.button !== 0 || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey) return;
        e.preventDefault();
        navigate(to);
      }}
      {...props}
    />
  );
}

export function useTitle(title?: string) {
  useEffect(() => {
    document.title = title ? `${title} — ${BRAND.name}` : `${BRAND.name} — ${BRAND.tagline}`;
  }, [title]);
}

export const urls = {
  university: (slug: string) => `/orientation/universites/${slug}`,
  school: (univ: string, slug: string) => `/orientation/universites/${univ || '-'}/ecoles/${slug}`,
  major: (slug: string) => `/orientation/filiere/${slug}`,
  project: (id: string) => `/projets/${id}`,
};
