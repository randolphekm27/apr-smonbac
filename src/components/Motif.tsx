import React from 'react';
import type { DomaineEtude } from '../lib/domaines';

// L'identité visuelle du site : des carreaux géométriques dérivés des marches du logo.
// Chaque domaine d'études a sa forme ; assemblées, elles composent la mosaïque.
const FORMES = {
  marche: <path d="M0 64V43h21V21h22V0h21v64z" />,
  croix: <path d="M22 6h20v16h16v20H42v16H22V42H6V22h16z" />,
  pixels: <path d="M0 0h32v32H0zM32 32h32v32H32z" />,
  feuille: <path d="M0 64V32A32 32 0 0 1 32 0h32v32a32 32 0 0 1-32 32z" />,
  barres: <path d="M2 40h16v24H2zM24 22h16v42H24zM46 4h16v60H46z" />,
  arche: <path d="M0 64V32a32 32 0 0 1 64 0v32H46V32a14 14 0 0 0-28 0v32z" />,
  bulle: <path d="M32 4a28 28 0 1 1 0 56H4V32A28 28 0 0 1 32 4z" />,
  duo: <path d="M0 32a32 32 0 0 1 64 0zM0 64a32 32 0 0 1 64 0z" />,
  orbite: <path fillRule="evenodd" d="M32 2a30 30 0 1 1 0 60 30 30 0 0 1 0-60zm0 16a14 14 0 1 0 0 28 14 14 0 0 0 0-28z" />,
  onde: <path fillRule="evenodd" d="M0 0a64 64 0 0 1 64 64H46A46 46 0 0 0 0 18zM0 34a30 30 0 0 1 30 30H0z" />,
  losange: <path d="M32 0l32 32-32 32L0 32z" />,
};
export type Forme = keyof typeof FORMES;
const TOUTES = Object.keys(FORMES) as Forme[];

export const FORME_DOMAINE: Record<DomaineEtude, Forme> = {
  sante: 'croix', numerique: 'pixels', ingenierie: 'marche', agriculture: 'feuille', economie: 'barres', droit: 'arche',
  langues: 'bulle', humaines: 'duo', sciences: 'orbite', environnement: 'onde', sport: 'losange',
};

// [fond, forme] : posés sur l'indigo, le bleu nuit ou une couleur vive
const COULEURS: Record<string, [string, string][]> = {
  indigo: [['#2a33c4', '#ffffff'], ['#14173f', '#f5a800'], ['#dfe1ff', '#3a45f0'], ['#f5a800', '#14173f'], ['#f2552c', '#ffffff'], ['#2a33c4', '#aeb4ff'], ['#00875f', '#dfe1ff'], ['#14173f', '#aeb4ff']],
  nuit: [['#3a45f0', '#ffffff'], ['#2a33c4', '#f5a800'], ['#dfe1ff', '#14173f'], ['#f5a800', '#14173f'], ['#f2552c', '#14173f'], ['#3a45f0', '#dfe1ff']],
};

function suite(seed: string) {
  let h = 2166136261;
  for (const c of seed) h = Math.imul(h ^ c.charCodeAt(0), 16777619);
  return () => {
    h = Math.imul(h ^ (h >>> 15), 2246822507) + 0x9e3779b9 | 0;
    return ((h ^ (h >>> 13)) >>> 0) / 4294967296;
  };
}

// Une mosaïque toujours identique pour un même `seed` : chaque page a la sienne.
export function Mosaique({ seed, cols, rows, sur = 'indigo', forme, className = '' }: {
  seed: string; cols: number; rows: number; sur?: 'indigo' | 'nuit'; forme?: Forme; className?: string;
}) {
  const r = suite(seed);
  let last = '';
  const tiles = Array.from({ length: cols * rows }, (_, i) => {
    let f = r() < (forme ? 0.5 : 0) ? forme! : TOUTES[Math.floor(r() * TOUTES.length)];
    if (f === last && !forme) f = TOUTES[(TOUTES.indexOf(f) + 3) % TOUTES.length];
    last = f;
    const [bg, fg] = COULEURS[sur][Math.floor(r() * COULEURS[sur].length)];
    const turn = f === 'feuille' || f === 'onde' || f === 'arche' ? Math.floor(r() * 4) * 90 : 0;
    return { f, bg, fg, turn, x: (i % cols) * 80, y: Math.floor(i / cols) * 80 };
  });
  return (
    <svg viewBox={`0 0 ${cols * 80} ${rows * 80}`} aria-hidden="true" className={`pointer-events-none ${className}`}>
      {tiles.map((t, i) => (
        <g key={i} transform={`translate(${t.x} ${t.y})`}>
          <rect width="80.5" height="80.5" fill={t.bg} />
          <g fill={t.fg} transform={`translate(8 8) rotate(${t.turn} 32 32)`}>{FORMES[t.f]}</g>
        </g>
      ))}
    </svg>
  );
}

// Un seul carreau, pour marquer un domaine ou une université.
export function Carreau({ forme, className = '' }: { forme: Forme; className?: string }) {
  return <svg viewBox="0 0 64 64" aria-hidden="true" className={`pointer-events-none ${className}`} fill="currentColor">{FORMES[forme]}</svg>;
}
export const formeDe = (seed: string): Forme => TOUTES[Math.floor(suite(seed)() * TOUTES.length)];
