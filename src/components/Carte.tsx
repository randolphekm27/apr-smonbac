import React from 'react';

// Contour du Bénin : Natural Earth (domaine public). Villes placées d'après leurs coordonnées.
const VILLES: Record<string, [number, number]> = {
  Natitingou: [62, 215], Parakou: [186, 311], Kétou: [183, 509], Abomey: [122, 527], Lokossa: [95, 581],
  'Abomey-Calavi': [158, 600], 'Sèmè-Podji': [185, 607],
};
export const villesDe = (texte?: string | null) =>
  (texte || '').split('/').map((v) => v.trim()).filter((v) => VILLES[v]);

export function Carte({ villes, actives = [], className = '', sol = 'var(--accent)', point = '#f5a800', rayon = 13 }: { villes: string[]; actives?: string[]; className?: string; sol?: string; point?: string; rayon?: number }) {
  return (
    <svg viewBox="-10 0 325 632" aria-hidden="true" className={`pointer-events-none ${className}`}>
      <path d="M281 75L272 89L268 101L287 131L292 138L295 145L296 154L294 163L297 169L303 175L305 182L301 193L300 201L290 201L284 204L281 212L280 221L287 228L287 235L281 248L274 259L267 260L256 264L253 271L255 280L246 282L240 294L235 302L237 310L236 318L231 332L220 339L212 337L199 339L199 348L199 355L198 364L197 392L195 400L193 407L193 415L196 424L193 431L193 439L191 452L192 460L194 479L194 486L199 494L201 501L199 529L196 535L200 541L194 547L195 554L195 563L199 569L200 576L195 583L194 595L193 602L154 612L146 614L112 617L86 624L100 617L100 610L98 602L92 597L90 590L84 585L81 578L84 570L82 562L80 555L77 546L85 546L86 531L86 516L86 501L86 491L86 483L86 461L86 445L86 429L86 418L85 409L88 397L85 390L84 373L84 364L84 353L84 340L81 331L75 325L66 317L63 309L62 299L57 293L59 285L59 276L59 268L59 257L59 250L47 238L33 229L24 223L9 213L2 208L2 194L4 185L3 176L10 167L13 158L15 146L20 140L27 139L34 140L33 132L39 128L38 120L44 118L51 120L57 115L58 108L63 103L68 98L81 100L84 106L92 104L100 102L108 100L118 103L138 89L145 83L152 78L157 68L162 55L165 48L163 40L160 31L159 23L166 20L172 17L181 16L189 16L194 10L200 7L207 5L214 10L218 16L224 20L228 26L245 41L248 48L252 55L260 56L266 59L275 67L279 73z" fill={sol} stroke={sol} strokeWidth="6" strokeLinejoin="round" />
      {[...new Set(villes)].map((v, i) => {
        const [x, y] = VILLES[v];
        const o = { transformOrigin: `${x}px ${y}px` };
        return (
          <g key={v} className={actives.includes(v) ? 'ville ville-active' : 'ville'} style={o}>
            <circle cx={x} cy={y} r={rayon} fill={point} stroke={sol} strokeWidth="5" />
          </g>
        );
      })}
    </svg>
  );
}
