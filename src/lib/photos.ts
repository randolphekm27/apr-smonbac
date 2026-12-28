import { DomaineEtude, domaineDe } from './domaines';

// Photos d'illustration (Unsplash, licence libre). « sante-1 », « sante-2 »… : plusieurs par domaine.
const FICHIERS = import.meta.glob('../images/photos/*.webp', { eager: true, query: '?url', import: 'default' }) as Record<string, string>;
export const PHOTOS = Object.fromEntries(Object.entries(FICHIERS).map(([k, v]) => [/([^/]+)\.webp$/.exec(k)![1], v]));

export function photoDomaine(d: DomaineEtude, rang = 0): string {
  const n = Object.keys(PHOTOS).filter((k) => k.startsWith(`${d}-`)).length;
  return PHOTOS[`${d}-${(rang % n) + 1}`];
}

const UNIVERSITES: Record<string, string> = {
  uac: 'amphi', up: 'cours', una: 'agriculture-3', unstim: 'ingenierie-4', uadc: 'equipe', iuep: 'agriculture-1',
  'ecoles-inter-etats': 'diplome', 'seme-city': 'numerique-2',
};
export const photoUniversite = (slug: string) => PHOTOS[UNIVERSITES[slug] || 'bibliotheque'];

type EcoleSimple = { nom: string; filieres?: { nom: string }[] | null };
// Ce qu'on y étudie le plus, d'après ses filières
export function domaineEcole(e: EcoleSimple): DomaineEtude {
  const n = new Map<DomaineEtude, number>();
  (e.filieres?.length ? e.filieres : [e]).forEach((f) => { const d = domaineDe(f.nom); n.set(d, (n.get(d) || 0) + 1); });
  return [...n].sort((a, b) => b[1] - a[1])[0][0];
}
// Dans une liste, deux écoles du même domaine n'ont pas la même photo tant qu'il en reste
export function photosEcoles(ecoles: EcoleSimple[]): string[] {
  const vus = new Map<DomaineEtude, number>();
  return ecoles.map((e) => { const d = domaineEcole(e), r = vus.get(d) || 0; vus.set(d, r + 1); return photoDomaine(d, r); });
}
