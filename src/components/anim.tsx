import React, { useEffect, useId, useLayoutEffect, useRef, useState } from 'react';

const calme = () => window.matchMedia('(prefers-reduced-motion: reduce)').matches;

// Fond qui glisse d'un choix à l'autre en s'étirant : le bord de tête part vite, l'autre le rattrape.
// À poser dans un parent « relative isolate ». `memoire` : retrouve sa dernière place quand la page change.
type Cadre = { l: number; t: number; r: number; b: number };
const souvenirs = new Map<string, Cadre>();
export function Curseur({ actif, cible = '[aria-pressed="true"]', memoire, as: Tag = 'span', className = 'bg-accent rounded-full' }: {
  actif: string; cible?: string; memoire?: string; as?: 'span' | 'li'; className?: string;
}) {
  const ref = useRef<HTMLElement>(null);
  const avant = useRef<Cadre | null>(null);

  useLayoutEffect(() => {
    const el = ref.current!;
    const parent = el.parentElement!;
    const mesure = (): Cadre | null => {
      const c = parent.querySelector<HTMLElement>(cible);
      if (!c?.offsetWidth) return null;
      const p = parent.getBoundingClientRect(), k = c.getBoundingClientRect();
      return { l: k.left - p.left, t: k.top - p.top, r: p.right - k.right, b: p.bottom - k.bottom };
    };
    const pose = (c: Cadre) => { el.style.inset = `${c.t}px ${c.r}px ${c.b}px ${c.l}px`; };
    const place = (glisse: boolean) => {
      const c = mesure();
      el.style.opacity = c ? '1' : '0';
      if (!c) { avant.current = null; return; }
      const a = avant.current ?? (memoire ? souvenirs.get(memoire) : undefined);
      el.style.transition = 'none';
      if (glisse && a && !calme()) {
        pose(a);
        void el.offsetWidth;
        const vite = '.24s cubic-bezier(.3,.7,.3,1)', lent = '.5s cubic-bezier(.3,1.25,.5,1)';
        el.style.transition = `left ${c.l > a.l ? lent : vite}, right ${c.l > a.l ? vite : lent}, top ${c.t > a.t ? lent : vite}, bottom ${c.t > a.t ? vite : lent}`;
      }
      pose(c);
      avant.current = c;
      if (memoire) souvenirs.set(memoire, c);
    };
    place(true);
    // Police chargée, écran tourné : on suit sans glisser. Rien n'a bougé : on laisse le glissement se finir.
    const ro = new ResizeObserver(() => { if (JSON.stringify(mesure()) !== JSON.stringify(avant.current)) place(false); });
    ro.observe(parent);
    return () => ro.disconnect();
  }, [actif, cible, memoire]);

  return <Tag ref={ref as React.Ref<never>} aria-hidden="true" role={Tag === 'li' ? 'presentation' : undefined} className={`pointer-events-none absolute -z-10 ${className}`} style={{ opacity: 0 }} />;
}

// Nombre dont les chiffres roulent, comme un compteur
export function Compteur({ n }: { n: number }) {
  const chiffres = String(n).split('');
  return (
    <>
      <span className="sr-only">{n}</span>
      <span aria-hidden="true" className="compteur">
        {chiffres.map((c, i) => (
          <span key={chiffres.length - i} className="compteur-case"><span style={{ transform: `translateY(${-10 * Number(c)}%)` }}>{'0123456789'.split('').map((x) => <span key={x}>{x}</span>)}</span></span>
        ))}
      </span>
    </>
  );
}

// Le marque-page se remplit comme un verre, avec une vague
export function MarquePage({ plein, className = 'h-5 w-5' }: { plein: boolean; className?: string }) {
  const id = useId();
  const forme = 'm19 21-7-4-7 4V5a2 2 0 0 1 2-2h10a2 2 0 0 1 2 2v16z';
  return (
    <svg viewBox="0 0 24 24" className={className} aria-hidden="true">
      <clipPath id={id}><path d={forme} /></clipPath>
      <g clipPath={`url(#${id})`}><path className="vague" data-plein={plein} fill="currentColor" d="M-24 3q6-4 12 0t12 0 12 0 12 0 12 0 12 0V30H-24z" /></g>
      <path d={forme} fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" />
    </svg>
  );
}

// Coche qui se dessine
export function Coche({ className = 'h-5 w-5' }: { className?: string }) {
  return <svg viewBox="0 0 24 24" className={className} fill="none" stroke="currentColor" strokeWidth="3" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true"><path className="coche" pathLength="1" d="M4 12.5l5.5 5.5L20 7" /></svg>;
}

// Bouton à maintenir appuyé, pour ne rien effacer par accident. Au clavier : Entrée ou Espace, maintenu.
const DUREE = 900;
export function Maintenir({ children, onFini }: { children: React.ReactNode; onFini: () => void }) {
  const [appui, setAppui] = useState(false);
  const [aide, setAide] = useState(false);
  const minuteur = useRef<number>(undefined);
  const tenu = useRef(false);
  useEffect(() => () => window.clearTimeout(minuteur.current), []);
  const debut = () => {
    tenu.current = true;
    setAppui(true); setAide(false);
    window.clearTimeout(minuteur.current);
    minuteur.current = window.setTimeout(() => { setAppui(false); onFini(); }, DUREE);
  };
  const fin = () => { if (appui) { window.clearTimeout(minuteur.current); setAppui(false); setAide(true); } };
  const touche = (e: React.KeyboardEvent) => e.key === 'Enter' || e.key === ' ';
  return (
    <div className="flex flex-wrap items-center gap-x-4 gap-y-2">
      <button
        type="button" className="btn maintenir" data-appui={appui}
        onPointerDown={(e) => e.button === 0 && debut()} onPointerUp={fin} onPointerLeave={fin} onPointerCancel={fin} onBlur={fin}
        onKeyDown={(e) => { if (touche(e)) { e.preventDefault(); if (!e.repeat) debut(); } }}
        onKeyUp={(e) => { if (touche(e)) { e.preventDefault(); fin(); } }}
        // Un lecteur d'écran déclenche un clic seul, sans appui : on l'accepte, l'effacement s'annule d'un geste.
        onClick={() => { if (!tenu.current) onFini(); tenu.current = false; }}
        onContextMenu={(e) => e.preventDefault()}
      >
        {children}
        <span aria-hidden="true" className="maintenir-plein" style={{ transitionDuration: appui ? `${DUREE}ms` : '.25s' }}>{children}</span>
      </button>
      <span role="status" className="text-muted">{aide && 'Garde le bouton appuyé jusqu’au bout.'}</span>
    </div>
  );
}

// À la souris seulement : les boutons principaux sont légèrement attirés par le curseur
export function Aimant() {
  useEffect(() => {
    if (!window.matchMedia('(hover: hover) and (pointer: fine)').matches || calme()) return;
    let aimant: HTMLElement | null = null;
    const lache = () => { if (aimant) aimant.style.translate = ''; aimant = null; };
    const bouge = (e: PointerEvent) => {
      const b = (e.target as HTMLElement).closest<HTMLElement>('.btn-full');
      if (b !== aimant) lache();
      if (!b || b.offsetWidth > 340) return;
      const r = b.getBoundingClientRect(), t = (getComputedStyle(b).translate.match(/-?[\d.]+/g) || []).map(Number);
      aimant = b;
      b.style.translate = `${(e.clientX - (r.left - (t[0] || 0) + r.width / 2)) * .12}px ${(e.clientY - (r.top - (t[1] || 0) + r.height / 2)) * .2}px`;
    };
    window.addEventListener('pointermove', bouge, { passive: true });
    window.addEventListener('click', lache);
    document.documentElement.addEventListener('pointerleave', lache);
    return () => {
      window.removeEventListener('pointermove', bouge);
      window.removeEventListener('click', lache);
      document.documentElement.removeEventListener('pointerleave', lache);
    };
  }, []);
  return null;
}
