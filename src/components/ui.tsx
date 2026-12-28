import React, { useEffect, useId, useRef, useState } from 'react';
import { ArrowRight, ChevronDown, Facebook, Image as ImageIcon, Info, Link as LinkIcon, MessageCircle, Share2, type LucideIcon, SlidersHorizontal } from 'lucide-react';
import { Async } from '../lib/data';
import { DomaineEtude, DOMAINES_ETUDE } from '../lib/domaines';
import { Link } from '../lib/router';
import { Coche, Curseur, MarquePage } from './anim';
import { Carte } from './Carte';
import { Saved, toggleSaved, useSaved } from '../lib/storage';

// Le logo : trois marches qui montent.
export function Mark({ className = 'h-7 w-7' }: { className?: string }) {
  return (
    <svg viewBox="0 0 28 28" className={className} fill="none" stroke="currentColor" strokeWidth="3.4" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true">
      <path d="M3 22h7v-7.5h7.5V7H25" />
    </svg>
  );
}

// Le motif du site : les marches du logo, pleines, en fond
export function Marches({ className = '' }: { className?: string }) {
  return (
    <svg viewBox="0 0 400 300" preserveAspectRatio="xMaxYMax meet" className={`pointer-events-none ${className}`} fill="currentColor" aria-hidden="true">
      <path d="M0 300v-52a16 16 0 0 1 16-16h84v-52a16 16 0 0 1 16-16h84v-52a16 16 0 0 1 16-16h84V44a16 16 0 0 1 16-16h84v272z" />
    </svg>
  );
}

// L'icône du domaine, avec une teinte douce pour s'y retrouver
const TEINTES: Partial<Record<DomaineEtude, string>> = {
  sante: 'corail', agriculture: 'emeraude', environnement: 'emeraude', economie: 'safran', langues: 'corail', sport: 'safran',
};
export function DomainIcon({ domaine, className = 'h-12 w-12' }: { domaine: DomaineEtude; className?: string }) {
  const Icon = DOMAINES_ETUDE[domaine].icon;
  return (
    <span aria-hidden="true" className={`flex shrink-0 items-center justify-center rounded-2xl text-accent-text tone tone-${TEINTES[domaine] || 'indigo'} ${className}`}>
      <Icon className="h-1/2 w-1/2" strokeWidth={1.75} />
    </span>
  );
}

export function Go() {
  return <ArrowRight aria-hidden="true" className="go h-6 w-6 shrink-0 text-accent-text" strokeWidth={2.5} />;
}

export type Crumb = { label: string; to: string };

// Haut de page : le titre, et une photo. `villes` pose la carte du Bénin dans un coin de la photo.
export function PageHead({ title, intro, crumbs, domaine, photo, villes, children }: {
  title: string; intro?: React.ReactNode; crumbs?: Crumb[]; domaine?: DomaineEtude; photo?: string; villes?: string[]; children?: React.ReactNode;
}) {
  return (
    <header className="relative isolate mb-10 overflow-hidden bg-surface md:mb-14">
      {!photo && <Marches className="absolute right-0 bottom-0 -z-10 hidden h-4/5 text-soft md:block" />}
      <div className={`wrap ${photo ? 'grid md:grid-cols-[1.25fr_1fr] md:items-center md:gap-12 lg:gap-16' : ''}`}>
        <div className={`min-w-0 ${photo ? 'py-7 md:py-14' : 'py-9 md:py-16'}`}>
          {crumbs && (
            <nav aria-label="Fil d’Ariane" className="mb-3 text-base">
              <ol className="flex flex-wrap items-center gap-x-2">
                {crumbs.map((c, i) => (
                  <li key={c.to} className="flex items-center gap-2">
                    {i > 0 && <span aria-hidden="true">/</span>}
                    <Link to={c.to} className="inline-block py-1.5 underline underline-offset-4 hover:decoration-2">{c.label}</Link>
                  </li>
                ))}
              </ol>
            </nav>
          )}
          {domaine && <DomainIcon domaine={domaine} className="mb-5 h-14 w-14" />}
          <h1 className="max-w-3xl">{title}</h1>
          {intro && <div className="mt-4 max-w-2xl text-xl leading-snug">{intro}</div>}
          {children}
        </div>
        {photo && (
          <div className="relative order-first mt-4 h-48 overflow-hidden rounded-3xl min-[30rem]:h-60 md:order-none md:my-8 md:h-auto md:max-h-104 md:min-h-80 md:self-stretch md:rounded-[2rem]">
            <img src={photo} alt="" width="900" height="640" className="absolute inset-0 h-full w-full object-cover" />
            <Marches className="absolute right-0 bottom-0 h-1/3 text-accent" />
            {!!villes?.length && <div className="absolute top-3 left-3 rounded-2xl bg-bg p-2.5 md:top-4 md:left-4 md:p-3.5"><Carte villes={villes} rayon={26} className="h-20 md:h-32" /></div>}
          </div>
        )}
      </div>
    </header>
  );
}

export function Section({ title, id, action, children }: {
  title: string; id?: string; action?: React.ReactNode; children: React.ReactNode;
}) {
  return (
    <section id={id} className="py-9 md:py-14">
      <div className="mb-7 flex flex-wrap items-end justify-between gap-x-8 gap-y-2">
        <h2>{title}</h2>
        {action}
      </div>
      {children}
    </section>
  );
}

export function MoreLink({ to, children }: { to: string; children: React.ReactNode }) {
  return (
    <Link to={to} className="link inline-flex min-h-11 items-center gap-2">
      {children} <ArrowRight className="h-4 w-4 shrink-0" aria-hidden="true" />
    </Link>
  );
}

export function Notice({ title, children }: { title?: string; children: React.ReactNode }) {
  return (
    <div className="flex gap-4 rounded-3xl bg-soft p-5 md:p-6">
      <Info className="mt-0.5 h-6 w-6 shrink-0 text-accent-text" aria-hidden="true" />
      <div>
        {title && <p className="mb-1 font-semibold">{title}</p>}
        <div>{children}</div>
      </div>
    </div>
  );
}

// Bandeau d'appel vers le partage de projets
export function ProjectBanner({ children }: { children: React.ReactNode }) {
  return (
    <div className="relative isolate my-10 flex flex-col items-start gap-6 overflow-hidden rounded-[1.75rem] bg-surface p-7 md:flex-row md:items-center md:justify-between md:p-10">
      <p className="max-w-xl font-display text-2xl leading-tight font-bold tracking-tight">{children}</p>
      <Link to="/projets/partager" className="btn btn-full shrink-0">Partager un projet</Link>
    </div>
  );
}

// Deux ou trois pages sœurs, en onglets
export function Tabs({ label, items }: { label: string; items: { to: string; label: string; current: boolean }[] }) {
  return (
    <nav aria-label={label} className="mb-6">
      <ul className="relative isolate inline-flex max-w-full gap-1 rounded-full bg-surface p-1.5">
        <Curseur as="li" actif={items.find((i) => i.current)?.to || ''} cible="[aria-current=page]" memoire={label} />
        {items.map((i) => (
          <li key={i.to}>
            <Link to={i.to} aria-current={i.current ? 'page' : undefined} className="flex min-h-12 items-center rounded-full px-2.5 text-[0.875rem] font-semibold whitespace-nowrap transition-colors duration-300 not-aria-[current=page]:hover:bg-soft aria-[current=page]:text-white min-[23rem]:px-4 sm:px-5 sm:text-base">
              {i.label}
            </Link>
          </li>
        ))}
      </ul>
    </nav>
  );
}

// Affiche chargement, panne (avec bouton réessayer) ou contenu.
// Pendant l'attente, on montre la silhouette de ce qui arrive : une liste, ou une fiche.
export function Load<T>({ state, what, fiche, children }: { state: Async<T>; what: string; fiche?: boolean; children: (data: T) => React.ReactNode }) {
  const debut = useRef(Date.now());
  if (state.status === 'loading') {
    return (
      <div role="status" className="attente">
        <span className="sr-only">Chargement…</span>
        {fiche ? (
          <div className="grid gap-8 md:grid-cols-[1.25fr_1fr] md:gap-16">
            <div className="os h-48 rounded-3xl! md:order-last md:h-80" />
            <div className="space-y-4 md:py-8"><div className="os h-5 w-32" /><div className="os h-12 w-4/5" /><div className="os h-6 w-full" /><div className="os h-6 w-2/3" /><div className="flex gap-3 pt-4"><div className="os h-12 w-36 rounded-full!" /><div className="os h-12 w-32 rounded-full!" /></div></div>
          </div>
        ) : (
          <div className="space-y-7 py-6">
            {[60, 45, 70, 50, 65].map((l, i) => <div key={i} className="flex items-center gap-5"><div className="os h-14 w-14 shrink-0 rounded-2xl!" /><div className="grow space-y-2.5"><div className="os h-6" style={{ width: `${l}%` }} /><div className="os h-4 w-1/3" /></div></div>)}
          </div>
        )}
      </div>
    );
  }
  if (state.status === 'error') {
    return (
      <div role="alert" className="card p-6 md:p-8">
        <p className="font-semibold">Impossible de charger {what}.</p>
        <p className="mt-1 mb-5 text-muted">Vérifie ta connexion puis réessaie. Si ça continue, le service est peut-être en pause.</p>
        <button type="button" className="btn btn-full" onClick={state.retry}>Réessayer</button>
      </div>
    );
  }
  // Déjà en mémoire : le contenu s'affiche tout de suite, sans effet
  return <Arrivee lent={Date.now() - debut.current > 150}>{children(state.data as T)}</Arrivee>;
}

function Arrivee({ lent, children }: { lent: boolean; children: React.ReactNode }) {
  const [effet] = useState(lent);
  return <div className={effet ? 'arrive' : undefined}>{children}</div>;
}

export function NotFound({ what = 'Cette page', to = '/', label = "Revenir à l'accueil" }: { what?: string; to?: string; label?: string }) {
  return (
    <div className="wrap py-20">
      <h1>{what} n’existe pas</h1>
      <p className="mt-4 mb-8 max-w-xl text-muted">L’adresse est peut-être incomplète, ou le contenu a été retiré.</p>
      <Link to={to} className="btn btn-full">{label}</Link>
    </div>
  );
}

// Les photos Unsplash sont demandées à la bonne taille : un téléphone ne télécharge pas l'image d'un grand écran.
function srcSet(src: string) {
  if (!src.startsWith('https://images.unsplash.com/')) return undefined;
  return [480, 800, 1200, 1600]
    .map((w) => {
      const url = new URL(src);
      url.searchParams.set('w', String(w));
      return `${url} ${w}w`;
    })
    .join(', ');
}

export function Photo({ src, sizes, className = '' }: { src?: string | null; sizes: string; className?: string }) {
  const [failed, setFailed] = useState(false);
  useEffect(() => setFailed(false), [src]);
  if (!src) return null;
  if (failed) {
    return (
      <div aria-hidden="true" className={`flex items-center justify-center bg-soft text-accent-text ${className}`}>
        <ImageIcon className="h-8 w-8" strokeWidth={1} />
      </div>
    );
  }
  return (
    <img
      src={src} srcSet={srcSet(src)} sizes={sizes} alt="" loading="lazy" decoding="async"
      referrerPolicy="no-referrer" onError={() => setFailed(true)} className={`object-cover ${className}`}
    />
  );
}

const sentences = (text: string) => text.split(/(?<=[a-zà-ÿ0-9)»%]{2}[.!?])\s+(?=[A-ZÀ-Ý«])/);

// Textes de la base : lignes « ### titre », puces et paragraphes.
// Les longs paragraphes sont affichés phrase par phrase, pour se lire vite.
// `fold` : ne montre que les premières phrases, le reste s'ouvre d'un appui.
export function RichText({ text, fold = 0 }: { text: string; fold?: number }) {
  const blocks: React.ReactNode[] = [];
  let bullets: string[] = [];
  const flush = () => {
    if (!bullets.length) return;
    blocks.push(<ul key={blocks.length} className="list-disc space-y-2 pl-5 marker:text-accent-text">{bullets.map((b, i) => <li key={i}>{b}</li>)}</ul>);
    bullets = [];
  };
  for (const raw of text.split('\n')) {
    const line = raw.trim();
    if (!line) continue;
    if (/^[-*•]\s+/.test(line)) { bullets.push(line.replace(/^[-*•]\s+/, '')); continue; }
    flush();
    if (line.startsWith('###')) blocks.push(<h3 key={blocks.length}>{line.replace(/^#+\s*/, '')}</h3>);
    else (line.length > 200 ? sentences(line) : [line]).forEach((p) => blocks.push(<p key={blocks.length}>{p}</p>));
  }
  flush();
  if (!fold || blocks.length <= fold + 1) return <div className="prose">{blocks}</div>;
  return (
    <>
      <div className="prose">{blocks.slice(0, fold)}</div>
      <details className="mt-3 flex flex-col">
        <summary className="link inline-flex min-h-11 items-center gap-2">
          <span className="when-closed">Lire la suite</span><span className="when-open">Réduire</span>
          <ChevronDown className="h-5 w-5 transition-transform in-open:rotate-180" aria-hidden="true" />
        </summary>
        <div className="prose mt-2">{blocks.slice(fold)}</div>
      </details>
    </>
  );
}

export function Facts({ items }: { items: [React.ReactNode, React.ReactNode, LucideIcon][] }) {
  const known = items.filter(([, value]) => value !== null && value !== undefined && value !== false && value !== '');
  if (!known.length) return null;
  return (
    <dl className={`grid grid-cols-2 gap-x-6 gap-y-7 ${known.length === 5 ? 'lg:grid-cols-5' : 'lg:grid-cols-4'}`}>
      {known.map(([label, value, Icon], i) => (
        <div key={i}>
          <dt className="flex items-center gap-2 text-muted"><Icon className="h-5 w-5 shrink-0" aria-hidden="true" />{label}</dt>
          <dd className="mt-1 font-display text-2xl leading-tight font-bold tracking-tight md:text-3xl">{value}</dd>
        </div>
      ))}
    </dl>
  );
}

export function SaveButton({ item }: { item: Saved }) {
  const isSaved = useSaved().some((s) => s.kind === item.kind && s.id === item.id);
  const [eclat, setEclat] = useState(0);
  return (
    <button type="button" className="btn relative" aria-pressed={isSaved} onClick={() => { if (!isSaved) setEclat((n) => n + 1); toggleSaved(item); }}>
      <span className="relative">
        <MarquePage plein={isSaved} />
        {isSaved && !!eclat && <span key={eclat} aria-hidden="true" className="eclat">{[0, 60, 120, 180, 240, 300].map((a) => <i key={a} style={{ '--a': `${a}deg` } as React.CSSProperties} />)}</span>}
      </span>
      {isSaved ? 'Enregistré' : 'Enregistrer'}
    </button>
  );
}

// Le menu de partage sort du bouton. WhatsApp d'abord : c'est là que les élèves s'envoient les liens.
export function ShareButton({ title }: { title: string }) {
  const [message, setMessage] = useState('');
  const id = useId();
  const menu = useRef<HTMLDivElement>(null);
  const bouton = useRef<HTMLButtonElement>(null);
  const timer = useRef<number>(undefined);
  useEffect(() => {
    const ferme = () => menu.current?.matches(':popover-open') && menu.current.hidePopover();
    window.addEventListener('scroll', ferme, { passive: true });
    window.addEventListener('resize', ferme);
    return () => { window.clearTimeout(timer.current); window.removeEventListener('scroll', ferme); window.removeEventListener('resize', ferme); };
  }, []);
  const url = window.location.origin + window.location.pathname;
  const ferme = () => menu.current?.hidePopover();
  const copier = async () => {
    ferme();
    try { await navigator.clipboard.writeText(url); setMessage('Lien copié'); } catch { setMessage('Copie le lien dans la barre d’adresse'); }
    window.clearTimeout(timer.current);
    timer.current = window.setTimeout(() => setMessage(''), 4000);
  };
  const place = () => {
    const b = bouton.current!.getBoundingClientRect(), m = menu.current!;
    const sous = b.bottom + 8 + 230 < window.innerHeight;
    m.style.left = `${Math.max(12, Math.min(b.left, window.innerWidth - 276))}px`;
    m.style.top = sous ? `${b.bottom + 8}px` : 'auto';
    m.style.bottom = sous ? 'auto' : `${window.innerHeight - b.top + 8}px`;
  };
  const entrees: [string, LucideIcon, string | (() => void)][] = [
    ['WhatsApp', MessageCircle, `https://wa.me/?text=${encodeURIComponent(`${title} : ${url}`)}`],
    ['Facebook', Facebook, `https://www.facebook.com/sharer/sharer.php?u=${encodeURIComponent(url)}`],
    ['Copier le lien', LinkIcon, copier],
    ...('share' in navigator ? [['Autre application', Share2, () => { ferme(); navigator.share({ title, url }).catch(() => { /* fermé sans partager */ }); }] as [string, LucideIcon, () => void]] : []),
  ];
  return (
    <>
      <button ref={bouton} type="button" className="btn" popoverTarget={id}>
        {message ? <Coche /> : <Share2 className="h-5 w-5" aria-hidden="true" />}
        <span aria-live="polite">{message || 'Partager'}</span>
      </button>
      <div ref={menu} id={id} popover="auto" className="menu" aria-label="Partager" onBeforeToggle={(e) => e.newState === 'open' && place()}>
        <ul>
          {entrees.map(([nom, Icon, action], i) => (
            <li key={nom} style={{ '--i': i } as React.CSSProperties}>
              {typeof action === 'string'
                ? <a href={action} target="_blank" rel="noreferrer" onClick={ferme}><Icon className="h-5 w-5 text-accent-text" aria-hidden="true" />{nom}</a>
                : <button type="button" onClick={action}><Icon className="h-5 w-5 text-accent-text" aria-hidden="true" />{nom}</button>}
            </li>
          ))}
        </ul>
      </div>
    </>
  );
}

export function Select({ label, value, onChange, options, all }: {
  label: string; value: string; onChange: (v: string) => void; options: [string, string][]; all: string;
}) {
  return (
    <label className="block min-w-0">
      <span className="mb-1.5 block text-[0.9375rem] font-semibold">{label}</span>
      <select className="field" value={value} onChange={(e) => onChange(e.target.value)}>
        <option value="">{all}</option>
        {options.map(([v, l]) => <option key={v} value={v}>{l}</option>)}
      </select>
    </label>
  );
}

// Sur téléphone, les filtres se replient pour laisser les résultats visibles tout de suite.
export function Filters({ active, className, children }: { active: number; className: string; children: React.ReactNode }) {
  const [open, setOpen] = useState(false);
  return (
    <>
      <button type="button" className="btn w-full md:hidden" aria-expanded={open} onClick={() => setOpen(!open)}>
        <SlidersHorizontal className="h-5 w-5" aria-hidden="true" />
        {open ? 'Masquer les filtres' : `Filtrer${active ? ` (${active})` : ''}`}
      </button>
      <div className={`gap-4 md:grid ${open ? 'grid' : 'hidden'} ${className}`}>{children}</div>
    </>
  );
}
