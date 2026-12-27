import React, { useEffect, useRef, useState } from 'react';
import type { DomaineEtude } from '../lib/domaines';

// Les dessins du site s'inspirent des toiles appliquées d'Abomey :
// des silhouettes découpées, en aplats de couleurs vives, sans contour.
const C = {
  indigo: '#3a45f0', profond: '#2a33c4', nuit: '#14173f', lilas: '#b9bdff', corail: '#f2552c', brique: '#b93a1a',
  safran: '#f5a800', emeraude: '#00875f', feuille: '#04694b', kaki: '#d8b26a', kakiOmbre: '#b98f48', craie: '#fff6e3',
  peau: '#6f3d22', peau2: '#4b2715', eau: '#5c67ff',
};

function Palmier({ x, y, s = 1, tronc = C.nuit, palme = C.feuille }: { x: number; y: number; s?: number; tronc?: string; palme?: string }) {
  return (
    <g transform={`translate(${x} ${y}) scale(${s})`}>
      <g className="mv-palmier" style={{ animationDelay: `${-(Math.abs(x) % 5)}s` }}>
      <path d="M-7 0C-4-60 2-110 14-162l12 4C14-108 9-58 9 0z" fill={tronc} />
      <g fill={palme} className="mv-palmes" style={{ transformOrigin: '20px -162px', animationDelay: `${-(Math.abs(x) % 4)}s` }}>
        <path d="M20-162c-22-34-62-40-92-18 32-4 60 4 88 26z" />
        <path d="M20-162c-36-12-70 6-84 42 24-20 50-28 86-32z" />
        <path d="M20-162c-10-38-2-66 30-84-8 28-10 52-22 86z" />
        <path d="M20-162c18-36 54-46 90-28-32 0-56 12-84 38z" />
        <path d="M20-162c36-10 68 8 82 46-24-22-48-32-86-36z" />
        <path d="M20-162c-14 20-20 44-14 74 10-26 16-44 24-70z" />
      </g>
      </g>
    </g>
  );
}

// Maison sur pilotis de la lagune
function Pilotis({ x, y, s = 1, mur = C.corail, toit = C.nuit }: { x: number; y: number; s?: number; mur?: string; toit?: string }) {
  return (
    <g transform={`translate(${x} ${y}) scale(${s})`}>
      <path d="M12-52h7v60h-7zM50-52h7v66h-7zM88-52h7v60h-7z" fill={C.nuit} />
      <path d="M6-104l96-2 2 58H4z" fill={mur} />
      <path d="M40-92l24-1 1 44H40z" fill={C.nuit} />
      <path d="M-10-98C14-126 34-142 54-158c22 16 44 34 64 58z" fill={toit} />
      <path d="M-4-50h116v8H-4z" fill={C.kaki} />
    </g>
  );
}

function Eleve({ fille, debout }: { fille?: boolean; debout?: boolean }) {
  const peau = fille ? C.peau : C.peau2;
  // Origine : pied d'appui. Marche vers la droite, une jambe déjà sur la marche suivante (+92, −70).
  return (
    <g strokeLinecap="round" strokeLinejoin="round" fill="none">
      {/* bras arrière */}
      <g className="mv-souffle"><g className="mv-bras" style={{ transformOrigin: '26px -262px' }}>
        <path d="M26-262L70-214 112-236" stroke={C.kakiOmbre} strokeWidth="24" />
        <path d="M84-222L120-242" stroke={peau} strokeWidth="19" />
      </g></g>
      {/* jambes */}
      {fille ? (
        <>
          <path d="M8-130L2-66-6-12" stroke={peau} strokeWidth="24" />
          <path d={debout ? 'M40-134L48-66 44-12' : 'M40-134L92-128 84-82'} stroke={peau} strokeWidth="24" />
          <path d="M-8-20L-9-12" stroke={C.craie} strokeWidth="25" />
          <path d={debout ? 'M44-20L43-12' : 'M85-92L84-84'} stroke={C.craie} strokeWidth="25" />
        </>
      ) : (
        <>
          <path d="M10-146L2-74-6-18" stroke={C.kakiOmbre} strokeWidth="35" />
          <path d="M26-146L92-134 86-88" stroke={C.kaki} strokeWidth="35" />
        </>
      )}
      <path d="M-20-6h20c10 0 20 2 24 7H-20z" fill={C.nuit} stroke={C.nuit} strokeWidth="8" />
      <path d={debout ? 'M32-6h20c10 0 20 2 24 7H32z' : 'M72-76h20c10 0 20 2 24 7H72z'} fill={C.nuit} stroke={C.nuit} strokeWidth="8" />
      <g className="mv-souffle">
      {/* corps */}
      {fille ? (
        <path d="M-8-280C8-292 34-292 46-278L50-204C62-172 78-148 88-118 60-98 14-98-26-112-20-150-10-176-8-206z" fill={C.kaki} />
      ) : (
        <path d="M-10-282C8-294 36-294 48-278L48-140C30-130 6-130-14-138z" fill={C.kaki} />
      )}
      <path d={fille ? 'M-9-206L50-204 53-194-10-195z' : 'M-14-150L48-152 48-138-14-136z'} fill={C.brique} />
      {/* cou, tête */}
      <g className="mv-tete" style={{ transformOrigin: '24px -300px', animationDelay: fille ? '-2s' : '0s' }}>
      <path d="M22-284L25-312" stroke={peau} strokeWidth="23" />
      <path d="M4-348c0-26 18-40 38-38 18 2 28 16 28 32l8 14-9 4c0 18-8 28-26 28C20-308 4-322 4-348z" fill={peau} />
      {fille ? (
        <>
          <path d="M66-370c-8-22-34-28-54-16C-6-374-8-346 6-326c8-4 14-14 16-26 16-2 32-8 44-18z" fill={C.nuit} />
          <circle cx="-4" cy="-388" r="22" fill={C.nuit} />
          <path d="M6-380L18-394" stroke={C.corail} strokeWidth="9" />
        </>
      ) : (
        <path d="M68-368c-6-26-36-34-56-20C-4-376-4-350 6-334l12-4 4-20c16 0 34-2 46-10z" fill={C.nuit} />
      )}
      </g>
      {/* sac */}
      <g className="mv-sac" style={{ transformOrigin: '-10px -270px' }}>
      <path d="M-14-276c-32-4-46 12-48 40l-2 46c0 16 10 22 26 22h26z" fill={fille ? C.corail : C.emeraude} />
      <path d="M-62-214c14 6 32 8 50 6l0 36c-16 3-40 6-52-6z" fill={fille ? C.brique : C.feuille} />
      <path d="M0-282C14-262 14-236 2-212" stroke={fille ? C.brique : C.feuille} strokeWidth="11" />
      </g>
      {/* bras avant */}
      {fille ? (
        <>
          <path d="M16-262L22-212 66-190" stroke={C.kaki} strokeWidth="25" />
          <path d="M40-203L82-184" stroke={peau} strokeWidth="19" />
          <path d="M70-222l46 10-12 52-46-10z" fill={C.craie} /><path d="M80-208l24 5M77-197l18 4" stroke={C.indigo} strokeWidth="5" />
          <path d="M80-184L86-182" stroke={peau} strokeWidth="19" />
        </>
      ) : (
        <>
          <path d="M18-262L80-268" stroke={C.kaki} strokeWidth="27" />
          <g className="mv-coucou" style={{ transformOrigin: '82px -268px' }}>
            <path d="M82-268L112-334" stroke={peau} strokeWidth="19" />
            <path d="M112-342l2-20M118-340l12-15" stroke={peau} strokeWidth="9" />
          </g>
        </>
      )}
      </g>
    </g>
  );
}

// Un élève qui monte sa marche en arrivant, puis saute et parle quand on le touche.
function Grimpeur({ x, y, fille, saut, onClick }: { x: number; y: number; fille?: boolean; saut: number; onClick: () => void }) {
  return (
    <g transform={`translate(${x} ${y}) scale(.96)`} onClick={onClick} className="pointer-events-auto cursor-pointer">
      <g className="mv-arrive" style={{ animationDelay: fille ? '.15s' : '.45s' }}>
        <g key={saut} className={saut ? 'mv-saut' : ''}>
          <rect x="-70" y="-410" width="210" height="410" fill="transparent" />
          <Eleve fille={fille} />
        </g>
      </g>
    </g>
  );
}

const PAROLES = [
  ['Une filière, c’est', 'ce que tu étudies.'], ['Une licence dure', 'trois ans.'], ['Bien classé ?', 'Tu as la bourse.'],
  ['Tu fais trois choix', 'après le bac.'], ['Un débouché, c’est un', 'métier possible après.'], ['Pas sûr de toi ?', 'Fais le petit test.'],
];

// Scène d'accueil : deux élèves en kaki montent les marches de terre rouge, face à la lagune.
// L'échelle suit la hauteur : le décor déborde à gauche autant qu'il faut.
export function Lagune({ className = '' }: { className?: string }) {
  const [parle, setParle] = useState({ n: 0, fille: true });
  const dire = (fille: boolean) => () => setParle((p) => ({ n: p.n + 1, fille }));
  const mots = PAROLES[(parle.n - 1 + PAROLES.length) % PAROLES.length];
  return (
    <svg viewBox="0 0 1440 760" overflow="visible" aria-hidden="true" className={`pointer-events-none ${className}`}>
      <circle cx="1040" cy="318" r="226" fill={C.safran} className="mv-soleil" style={{ transformOrigin: '1040px 540px' }} />
      <path className="mv-nuage" d="M1240 120c30-20 70-14 86 4 30-10 64 0 74 20h-190c2-12 12-22 30-24z" fill={C.eau} />
      {/* rive lointaine */}
      <path d="M-1400 600v-84c300-26 520 14 760-6 240-20 420 18 640 10v80z" fill={C.profond} />
      <path d="M0 520c120-30 230-22 340-34 130-14 220 10 340-2 150-14 260-4 380-14 140-12 260 4 380-6v80H0z" fill={C.profond} />
      <Palmier x={735} y={500} s={0.8} palme={C.emeraude} />
      <Palmier x={796} y={506} s={0.56} palme={C.feuille} />
      {/* eau */}
      <path d="M-1400 534c420-14 900 8 1401-4v230h-1401z" fill={C.eau} />
      <path d="M0 530c200-14 420 6 640-4 280-12 540 6 800-6v240H0z" fill={C.eau} />
      <path className="mv-reflet" d="M860 548h330v9H860zM900 572h240v8H900zM845 596h150v8H845z" fill={C.safran} />
      <path className="mv-vagues" d="M-420 600h200v7h-200zM-240 670h140v7h-140zM-760 640h180v7h-180zM-980 580h130v7h-130zM120 580h170v7H120zM330 650h110v7H330zM60 690h210v7H60zM520 704h160v7H520zM640 660h90v7h-90z" fill={C.lilas} />
      <Pilotis x={545} y={618} s={0.92} />
      <Pilotis x={662} y={600} s={0.62} mur={C.craie} toit={C.brique} />
      <Pilotis x={-300} y={560} s={0.8} mur={C.craie} toit={C.brique} />
      <Palmier x={-150} y={520} s={0.7} palme={C.emeraude} />
      <Pilotis x={420} y={594} s={0.62} mur={C.safran} />
      {/* pirogue */}
      <g transform="translate(230 690)"><g className="mv-pirogue"><g className="mv-tangage" style={{ transformOrigin: '72px 10px' }}>
        <path d="M118-128L88 34" stroke={C.kaki} strokeWidth="7" strokeLinecap="round" />
        <path d="M66-20c-2-34 2-60 20-66 18 2 24 30 24 66z" fill={C.corail} />
        <path d="M84-74l22 8 6-28" stroke={C.peau2} strokeWidth="11" fill="none" strokeLinecap="round" strokeLinejoin="round" />
        <circle cx="86" cy="-102" r="14" fill={C.peau2} />
        <path d="M58-106c10-14 44-16 58 0-18 6-40 6-58 0zM74-112c4-12 20-12 26 0z" fill={C.kaki} />
        <path d="M-60-24C0-6 130-6 204-30c-14 32-40 46-70 46H10C-24 16-46 4-60-24z" fill={C.nuit} />
      </g></g></g>
      {/* deux aigrettes */}
      <g className="mv-oiseau" fill="none" stroke={C.craie} strokeWidth="9" strokeLinecap="round" strokeLinejoin="round">
        <path className="mv-ailes" style={{ transformOrigin: '780px 168px' }} d="M748 152q18-4 32 16 14-20 32-16" />
        <path className="mv-ailes" style={{ transformOrigin: '716px 208px', animationDelay: '-.3s' }} d="M692 196q14-3 24 12 10-15 24-12" />
      </g>
      {/* marches de terre rouge */}
      <path d="M770 770V716H862V646H954V576H1046V646zM770 716h92v-70h92v-70h142v-70h92v-70h92v-70h180v414H770z" fill={C.corail} />
      <path d="M770 716h92v12h-92zM862 646h92v12h-92zM954 576h142v12H954zM1096 506h92v12h-92zM1188 436h92v12h-92zM1280 366h170v12h-170z" fill="#ff7a52" />
      <path d="M862 658h14v112h-14zM954 588h14v182h-14zM1096 518h14v252h-14zM1188 448h14v322h-14zM1280 378h14v392h-14z" fill={C.brique} />
      <Palmier x={1392} y={370} s={1.5} palme={C.emeraude} />
      <Grimpeur x={1016} y={576} fille saut={parle.fille ? parle.n : 0} onClick={dire(true)} />
      <Grimpeur x={794} y={716} saut={parle.fille ? 0 : parle.n} onClick={dire(false)} />
      {!!parle.n && (
        <g key={parle.n} className="mv-bulle" style={{ transformOrigin: parle.fille ? '1010px 180px' : '920px 640px' }}>
          <g transform={parle.fille ? 'translate(690 88)' : 'translate(944 612)'}>
            <path d="M28 0h374a28 28 0 0 1 28 28v40a28 28 0 0 1-28 28H28A28 28 0 0 1 0 68V28A28 28 0 0 1 28 0z" fill="#fff" />
            <path d={parle.fille ? 'M296 92l44 24 14-24z' : 'M4 30l-40 14 40 22z'} fill="#fff" />
            <text textAnchor="middle" fontSize="35" fontWeight="700" fill={C.nuit}><tspan x="215" y="42">{mots[0]}</tspan><tspan x="215" y="80">{mots[1]}</tspan></text>
          </g>
        </g>
      )}
    </svg>
  );
}

const cauri = (x: number, y: number, r: number, c: string) => (
  <g transform={`translate(${x} ${y}) rotate(${r})`}>
    <path d="M0-46C30-44 40-16 36 10 32 36 16 46 0 46S-32 36-36 10C-40-16-30-44 0-46z" fill={c} />
    <path d="M0-37C12-18 12 18 0 37-12 18-12-18 0-37z" fill={C.nuit} />
    <path d="M9-19H1M10-7H2M10 5H2M9 17H1M-9-13h7M-10-1h7M-9 11h7" stroke={c} strokeWidth="4" strokeLinecap="round" />
  </g>
);

// Un objet par domaine d'études, sur la couleur du domaine.
export const DOMAINE_FOND: Record<DomaineEtude, { fond: string; texte: string }> = {
  sante: { fond: C.corail, texte: C.nuit }, numerique: { fond: C.indigo, texte: '#fff' }, ingenierie: { fond: C.safran, texte: C.nuit },
  agriculture: { fond: C.emeraude, texte: '#fff' }, economie: { fond: C.nuit, texte: '#fff' }, droit: { fond: C.lilas, texte: C.nuit },
  langues: { fond: '#ffb39c', texte: C.nuit }, humaines: { fond: C.kaki, texte: C.nuit }, sciences: { fond: C.profond, texte: '#fff' },
  environnement: { fond: '#8fd6e6', texte: C.nuit }, sport: { fond: C.safran, texte: C.nuit },
};

const OBJETS: Record<DomaineEtude, React.ReactNode> = {
  sante: (
    <g fill="none" strokeLinecap="round" strokeLinejoin="round">
      <path d="M46 34c-14 2-18 10-16 26 4 34 16 54 42 56 26-2 38-22 42-56 2-16-2-24-16-26" stroke={C.nuit} strokeWidth="13" />
      <path d="M72 116c-2 40 14 62 44 60 30-2 42-24 42-56" stroke={C.nuit} strokeWidth="13" />
      <path d="M44 34h10M90 34h10" stroke={C.craie} strokeWidth="17" />
      <circle cx="158" cy="102" r="27" fill={C.craie} /><circle cx="158" cy="102" r="14" fill={C.safran} />
      <path className="ob ob-coeur" style={{ transformOrigin: '150px 40px' }} d="M150 28c-4-12-24-12-24 4 0 14 14 20 24 30 10-10 24-16 24-30 0-16-20-16-24-4z" fill={C.craie} />
    </g>
  ),
  numerique: (
    <>
      <path d="M38 40c40-6 86-6 126 0 6 32 6 62 0 94-42 4-84 4-126 0-6-32-6-62 0-94z" fill={C.nuit} />
      <path d="M50 53c34-4 68-4 102 0 4 22 4 46 0 68-34 3-68 3-102 0-4-22-4-46 0-68z" fill={C.craie} />
      <path className="ob ob-trace" pathLength={1} d="M66 108h22V92h22V76h26" stroke={C.corail} strokeWidth="11" fill="none" strokeLinecap="round" strokeLinejoin="round" />
      <path d="M34 140h134l24 28c-60 6-122 6-182 0z" fill={C.safran} />
      <path d="M52 148h98l5 8H46zM80 160h42l3 5H78z" fill={C.nuit} />
    </>
  ),
  ingenierie: (
    <>
      <path d="M52 188l4-150h20l4 150z" fill={C.nuit} />
      <path d="M56 70l22 26M78 70L56 96M55 106l24 26M79 106l-24 26M54 144l26 28M80 144l-26 28" stroke={C.safran} strokeWidth="5" />
      <path d="M22 40l162-4v16L22 54zM60 10h12l6 28H54z" fill={C.nuit} />
      <path d="M66 14l106 24M66 14L28 42" stroke={C.nuit} strokeWidth="4" />
      <path d="M24 52h26v26H26z" fill={C.corail} />
      <g className="ob ob-grue">
        <path d="M150 20v64" stroke={C.nuit} strokeWidth="5" />
        <path d="M126 84h48l2 22h-52z" fill={C.indigo} />
      </g>
      <path d="M130 38l54-2v16l-54 1z" fill={C.nuit} />
      <path d="M108 136h40v24h-40zM152 136h38v24h-38zM96 164h42v24H96zM142 164h48v24h-48z" fill={C.corail} />
    </>
  ),
  agriculture: (
    <g className="ob ob-balance" style={{ transformOrigin: '100px 190px' }}>
      <path d="M100 78C92 50 72 36 46 32c16 12 22 26 28 46zM100 78c8-28 28-42 54-46-16 12-22 26-28 46zM100 80C86 56 84 30 100 4c16 26 14 52 0 76zM100 82c-20-8-40-6-56 8 22-2 38 0 56 8zM100 82c20-8 40-6 56 8-22-2-38 0-56 8z" fill="#7fd08a" />
      <path d="M100 78c34 0 48 26 46 58-2 34-20 54-46 54s-44-20-46-54c-2-32 12-58 46-58z" fill={C.safran} />
      <path d="M66 94l68 74M56 122l58 62M90 80l56 60M134 94l-68 74M144 122l-58 62M110 80l-56 60" stroke={C.brique} strokeWidth="5" />
    </g>
  ),
  economie: (
    <>
      <g className="ob ob-saute">{cauri(66, 70, -18, C.craie)}</g>
      <g className="ob ob-saute" style={{ animationDelay: '.18s' }}>{cauri(136, 92, 24, C.safran)}</g>
      <g className="ob ob-saute" style={{ animationDelay: '.36s' }}>{cauri(76, 146, 68, C.corail)}</g>
    </>
  ),
  droit: (
    <>
      <path d="M94 34h12l4 132H90zM62 166c24-8 52-8 76 0l6 18H56z" fill={C.nuit} />
      <circle cx="100" cy="28" r="14" fill={C.corail} />
      <g className="ob ob-penche" style={{ transformOrigin: '100px 50px' }}>
      <path d="M32 62C70 40 130 40 168 62" stroke={C.nuit} strokeWidth="10" fill="none" strokeLinecap="round" />
      <path d="M36 62l-20 58M36 62l22 58M164 62l-22 46M164 62l20 46" stroke={C.nuit} strokeWidth="4" />
      <path d="M8 118h58c-2 24-14 34-29 34S10 142 8 118z" fill={C.indigo} /><path d="M134 106h58c-2 24-14 34-29 34s-27-10-29-34z" fill={C.safran} />
      </g>
    </>
  ),
  langues: (
    <>
      <path d="M52 46C54 90 78 92 80 104c0 14-26 18-28 60h96c-2-42-28-46-28-60 2-12 26-14 28-58z" fill={C.brique} />
      <path d="M56 48l26 56-26 58M76 50l14 54-14 58M100 50v112M124 50l-14 54 14 58M144 48l-26 56 26 58" stroke={C.craie} strokeWidth="4.5" fill="none" />
      <path d="M44 44c0-18 24-26 56-26s56 8 56 26-24 24-56 24-56-6-56-24z" fill={C.nuit} />
      <path d="M58 42c0-9 18-13 42-13s42 4 42 13-18 13-42 13-42-4-42-13z" fill={C.craie} />
      <path d="M46 162c16 14 92 14 108 0l2 16c-18 14-94 14-112 0z" fill={C.nuit} />
      <g className="ob ob-frappe" style={{ transformOrigin: '176px 92px' }}><path d="M176 92L128 36" stroke={C.indigo} strokeWidth="10" strokeLinecap="round" /><circle cx="126" cy="34" r="11" fill={C.indigo} /></g>
    </>
  ),
  humaines: (
    <>
      <path d="M86 184c8-30 8-56-10-84l14-8 12 24 14-30 14 6c-14 34-14 62-4 92z" fill={C.brique} />
      <path d="M100 14c26-8 46 4 52 20 26 0 40 20 32 40-2 26-28 34-46 26-20 14-46 12-58 0-26 10-56 2-60-24-8-22 8-42 30-42 8-18 28-26 50-20z" fill={C.emeraude} />
      <path d="M22 72c6 22 34 32 62 26 12 12 38 12 56-2 20 8 42 2 46-24 2 34-24 44-46 36-20 14-46 12-58 0-28 10-58 0-60-36z" fill={C.feuille} /><circle cx="70" cy="48" r="7" fill={C.safran} /><circle cx="112" cy="36" r="7" fill={C.safran} /><circle cx="144" cy="62" r="7" fill={C.safran} /><circle cx="98" cy="72" r="7" fill={C.safran} />
      <g className="ob ob-saute"><path d="M22 186c0-26 6-36 18-38 14 2 20 14 20 38z" fill={C.indigo} /><circle cx="40" cy="134" r="13" fill={C.peau2} /></g>
      <g className="ob ob-saute" style={{ animationDelay: '.5s' }}><path d="M144 186c0-26 6-36 20-38 12 2 18 14 18 38z" fill={C.corail} /><circle cx="163" cy="134" r="13" fill={C.peau2} /></g>
    </>
  ),
  sciences: (
    <>
      <path d="M78 26h44v44l44 88c6 16-2 26-18 26H52c-16 0-24-10-18-26l44-88z" fill={C.craie} />
      <path d="M64 116c18-10 36 8 54 0 8-4 14-4 20 0l20 42c4 10 0 16-10 16H52c-10 0-14-6-10-16z" fill={C.corail} />
      <path d="M70 16h60v16H70z" fill={C.safran} />
      {[[82, 146, 10, C.safran], [112, 136, 7, C.craie], [122, 158, 8, C.safran], [150, 54, 9, C.safran], [168, 30, 6, C.corail]].map(([x, y, r, c], i) => <circle key={i} className="ob ob-bulle" style={{ animationDelay: `${i * 0.22}s` }} cx={x} cy={y} r={r} fill={c as string} />)}
    </>
  ),
  environnement: (
    <>
      <circle className="ob ob-coeur" style={{ transformOrigin: '142px 56px' }} cx="142" cy="56" r="34" fill={C.safran} />
      <path d="M80 100l12-2 8 70H86z" fill={C.nuit} /><path d="M36 118L58 40c26 4 52 10 76 18l-14 76z" fill={C.nuit} /><path d="M49 104l7-26 22 4-6 26zM78 110l6-26 22 5-6 26zM58 70l5-18 22 4-5 18zM86 76l5-18 24 6-5 17z" fill={C.indigo} />
      <path className="ob ob-vague" d="M-24 142c22-18 42-18 62 0s42 18 62 0 42-18 62 0 42 18 62 0v44H-24z" fill={C.indigo} />
      <path className="ob ob-vague" style={{ animationDirection: 'reverse' }} d="M-24 164c22-14 42-14 62 0s42 14 62 0 42-14 62 0 42 14 62 0v24H-24z" fill={C.profond} />
    </>
  ),
  sport: (
    <>
      <path d="M14 176c50-14 120-14 172 0l-4 12c-54 6-112 6-164 0z" fill={C.corail} />
      <g className="ob ob-ballon" style={{ transformOrigin: '100px 98px' }}>
      <circle cx="100" cy="98" r="76" fill={C.craie} />
      <path d="M100 70l28 20-10 32H82L72 90zM82 24l18 12 18-12c10 2 18 6 26 12l-6 20-22 0-16-12-16 12H62l-6-20c8-6 16-10 26-12zM26 82l20 12 6 26-14 18c-10-16-14-34-12-56zM174 82l-20 12-6 26 14 18c10-16 14-34 12-56zM76 138h48l8 26c-20 12-44 12-64 0z" fill={C.nuit} />
      </g>
    </>
  ),
};

// `anime` : l'objet bouge tant qu'il est à l'écran. Sinon, seulement au survol.
export function Objet({ domaine, anime, className = '' }: { domaine: DomaineEtude; anime?: boolean; className?: string }) {
  const ref = useRef<SVGSVGElement>(null);
  useEffect(() => {
    const el = ref.current;
    if (!anime || !el || !('IntersectionObserver' in window)) return;
    const io = new IntersectionObserver(([e]) => el.classList.toggle('vu', e.isIntersecting), { threshold: 0.5 });
    io.observe(el);
    return () => io.disconnect();
  }, [anime]);
  return <svg ref={ref} viewBox="0 0 200 200" aria-hidden="true" className={`objet pointer-events-none ${className}`}>{OBJETS[domaine]}</svg>;
}

// Le rivage, au-dessus du pied de page
export function Rivage({ className = '' }: { className?: string }) {
  return (
    <svg viewBox="0 -45 1440 195" preserveAspectRatio="xMidYMax slice" aria-hidden="true" className={`pointer-events-none block w-full ${className}`}>
      <Palmier x={150} y={140} s={0.62} tronc={C.profond} palme={C.emeraude} />
      <Palmier x={212} y={142} s={0.42} tronc={C.profond} palme={C.profond} />
      <Pilotis x={560} y={136} s={0.72} toit={C.profond} />
      <Pilotis x={660} y={136} s={0.5} mur={C.safran} toit={C.brique} />
      <Palmier x={760} y={140} s={0.72} tronc={C.profond} palme={C.emeraude} />
      <Pilotis x={1120} y={136} s={0.6} mur={C.kaki} toit={C.profond} />
      <Palmier x={1240} y={142} s={0.5} tronc={C.profond} palme={C.profond} />
      <Palmier x={1290} y={140} s={0.68} tronc={C.profond} palme={C.emeraude} />
      <path d="M0 132c240-14 480 8 720-2 260-10 480 8 720-4v26H0z" fill={C.profond} />
    </svg>
  );
}

// Contour du Bénin : Natural Earth (domaine public). Villes placées d'après leurs coordonnées.
const VILLES: Record<string, [number, number]> = {
  Natitingou: [62, 215], Parakou: [186, 311], Kétou: [183, 509], Abomey: [122, 527], Lokossa: [95, 581],
  'Abomey-Calavi': [158, 600], 'Sèmè-Podji': [185, 607],
};
export const villesDe = (texte?: string | null) =>
  (texte || '').split('/').map((v) => v.trim()).filter((v) => VILLES[v]);

export function Carte({ villes, actives = [], className = '', sol = C.craie, point = C.corail }: { villes: string[]; actives?: string[]; className?: string; sol?: string; point?: string }) {
  return (
    <svg viewBox="-10 0 325 632" aria-hidden="true" className={`pointer-events-none ${className}`}>
      <path d="M281 75L272 89L268 101L287 131L292 138L295 145L296 154L294 163L297 169L303 175L305 182L301 193L300 201L290 201L284 204L281 212L280 221L287 228L287 235L281 248L274 259L267 260L256 264L253 271L255 280L246 282L240 294L235 302L237 310L236 318L231 332L220 339L212 337L199 339L199 348L199 355L198 364L197 392L195 400L193 407L193 415L196 424L193 431L193 439L191 452L192 460L194 479L194 486L199 494L201 501L199 529L196 535L200 541L194 547L195 554L195 563L199 569L200 576L195 583L194 595L193 602L154 612L146 614L112 617L86 624L100 617L100 610L98 602L92 597L90 590L84 585L81 578L84 570L82 562L80 555L77 546L85 546L86 531L86 516L86 501L86 491L86 483L86 461L86 445L86 429L86 418L85 409L88 397L85 390L84 373L84 364L84 353L84 340L81 331L75 325L66 317L63 309L62 299L57 293L59 285L59 276L59 268L59 257L59 250L47 238L33 229L24 223L9 213L2 208L2 194L4 185L3 176L10 167L13 158L15 146L20 140L27 139L34 140L33 132L39 128L38 120L44 118L51 120L57 115L58 108L63 103L68 98L81 100L84 106L92 104L100 102L108 100L118 103L138 89L145 83L152 78L157 68L162 55L165 48L163 40L160 31L159 23L166 20L172 17L181 16L189 16L194 10L200 7L207 5L214 10L218 16L224 20L228 26L245 41L248 48L252 55L260 56L266 59L275 67L279 73z" fill={sol} stroke={sol} strokeWidth="6" strokeLinejoin="round" />
      {[...new Set(villes)].map((v, i) => {
        const [x, y] = VILLES[v];
        const o = { transformOrigin: `${x}px ${y}px` };
        return (
          <g key={v} className={actives.includes(v) ? 'ville ville-active' : 'ville'} style={o}>
            <circle className="mv-onde" style={{ ...o, animationDelay: `${i * 0.35}s` }} cx={x} cy={y} r="13" fill={point} />
            <circle cx={x} cy={y} r="13" fill={point} stroke={C.nuit} strokeWidth="5" />
          </g>
        );
      })}
    </svg>
  );
}

// Cinq marches, du bac au métier : l'élève se tient sur la marche choisie.
export function Parcours({ marche, className = '' }: { marche: number; className?: string }) {
  return (
    <svg viewBox="0 0 640 470" aria-hidden="true" className={`pointer-events-none ${className}`}>
      <circle cx="520" cy="150" r="96" fill={C.safran} className="mv-soleil" style={{ transformOrigin: '520px 246px' }} />
      {[0, 1, 2, 3, 4].map((i) => (
        <g key={i}>
          <path d={`M${20 + i * 120} ${410 - i * 42}h120V470h-120z`} fill={i === marche ? C.corail : i % 2 ? '#c9ccff' : C.lilas} className="transition-[fill] duration-300" />
          <text x={80 + i * 120} y={450 - i * 42} textAnchor="middle" fontSize="32" fontWeight="800" fill={C.nuit}>{i + 1}</text>
        </g>
      ))}
      <g className="transition-transform duration-500 ease-out-expo" style={{ transform: `translate(${64 + marche * 120}px, ${409 - marche * 42}px)` }}>
        <g key={marche} className="mv-saut"><g transform="scale(.42)"><Eleve fille debout /></g></g>
      </g>
    </svg>
  );
}
