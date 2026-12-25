import React, { useEffect, useRef, useState } from 'react';
import { ArrowRight, Bookmark, Check, Image as ImageIcon, Share2, SlidersHorizontal } from 'lucide-react';
import { Async } from '../lib/data';
import { Link } from '../lib/router';
import { Saved, toggleSaved, useSaved } from '../lib/storage';

export function Mark({ className = 'h-7 w-7' }: { className?: string }) {
  return (
    <svg viewBox="0 0 28 28" className={className} fill="none" stroke="currentColor" strokeWidth="2" aria-hidden="true">
      <path d="M2 24h8v-8h8V8h8" />
    </svg>
  );
}

export type Crumb = { label: string; to: string };

export function PageHead({ title, intro, crumbs, children }: {
  title: string; intro?: React.ReactNode; crumbs?: Crumb[]; children?: React.ReactNode;
}) {
  return (
    <header className="wrap pt-8 pb-8 md:pt-14 md:pb-12">
      {crumbs && (
        <nav aria-label="Fil d’Ariane" className="mb-5 text-[0.9375rem] text-muted">
          <ol className="flex flex-wrap items-center gap-x-2">
            {crumbs.map((c, i) => (
              <li key={c.to} className="flex items-center gap-2">
                {i > 0 && <span aria-hidden="true">/</span>}
                <Link to={c.to} className="link inline-block py-1.5">{c.label}</Link>
              </li>
            ))}
          </ol>
        </nav>
      )}
      <h1 className="max-w-4xl">{title}</h1>
      {intro && <div className="mt-5 max-w-2xl text-lg text-muted">{intro}</div>}
      {children}
    </header>
  );
}

export function Section({ title, id, action, children }: {
  title: string; id?: string; action?: React.ReactNode; children: React.ReactNode;
}) {
  return (
    <section id={id} className="border-t py-10 md:py-14">
      <div className="mb-6 flex flex-wrap items-end justify-between gap-x-8 gap-y-3">
        <h2>{title}</h2>
        {action}
      </div>
      {children}
    </section>
  );
}

export function MoreLink({ to, children }: { to: string; children: React.ReactNode }) {
  return (
    <Link to={to} className="link inline-flex min-h-11 items-center gap-2 font-semibold">
      {children} <ArrowRight className="h-4 w-4 shrink-0" aria-hidden="true" />
    </Link>
  );
}

export function Notice({ title, children }: { title?: string; children: React.ReactNode }) {
  return (
    <div className="border p-5 md:p-6">
      {title && <p className="mb-1.5 font-semibold">{title}</p>}
      <div className="text-muted">{children}</div>
    </div>
  );
}

// Affiche chargement, panne (avec bouton réessayer) ou contenu.
export function Load<T>({ state, what, children }: { state: Async<T>; what: string; children: (data: T) => React.ReactNode }) {
  if (state.status === 'loading') {
    return <p role="status" className="py-12 text-muted">Chargement…</p>;
  }
  if (state.status === 'error') {
    return (
      <div role="alert" className="border p-6">
        <p className="font-semibold">Impossible de charger {what}.</p>
        <p className="mt-1 mb-5 text-muted">Vérifie ta connexion puis réessaie. Si ça continue, le service est peut-être en pause.</p>
        <button type="button" className="btn" onClick={state.retry}>Réessayer</button>
      </div>
    );
  }
  return <>{children(state.data as T)}</>;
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
      <div aria-hidden="true" className={`flex items-center justify-center bg-raise text-edge ${className}`}>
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

// Textes de la base : lignes « ### titre », puces et paragraphes.
export function RichText({ text }: { text: string }) {
  const blocks: React.ReactNode[] = [];
  let bullets: string[] = [];
  const flush = () => {
    if (!bullets.length) return;
    blocks.push(<ul key={blocks.length} className="list-disc space-y-1.5 pl-5">{bullets.map((b, i) => <li key={i}>{b}</li>)}</ul>);
    bullets = [];
  };
  for (const raw of text.split('\n')) {
    const line = raw.trim();
    if (!line) continue;
    if (/^[-*•]\s+/.test(line)) { bullets.push(line.replace(/^[-*•]\s+/, '')); continue; }
    flush();
    blocks.push(line.startsWith('###')
      ? <h3 key={blocks.length}>{line.replace(/^#+\s*/, '')}</h3>
      : <p key={blocks.length}>{line}</p>);
  }
  flush();
  return <div className="prose">{blocks}</div>;
}

export function Facts({ items }: { items: [string, React.ReactNode][] }) {
  const known = items.filter(([, value]) => value !== null && value !== undefined && value !== '');
  if (!known.length) return null;
  return (
    <dl className="cells grid-cols-2 lg:grid-cols-4">
      {known.map(([label, value]) => (
        <div key={label} className="tile grow p-4 md:p-5">
          <dt className="text-[0.9375rem] text-muted">{label}</dt>
          <dd className="mt-1 text-lg font-semibold leading-snug">{value}</dd>
        </div>
      ))}
      {/* Complète la dernière rangée pour que la grille reste pleine */}
      {Array.from({ length: (4 - (known.length % 4)) % 4 }).map((_, i) => (
        <div key={i} role="presentation" className={`tile ${known.length % 2 && i === 0 ? '' : 'hidden lg:block'}`} />
      ))}
    </dl>
  );
}

export function SaveButton({ item }: { item: Saved }) {
  const isSaved = useSaved().some((s) => s.kind === item.kind && s.id === item.id);
  return (
    <button type="button" className="btn" aria-pressed={isSaved} onClick={() => toggleSaved(item)}>
      <Bookmark className="h-5 w-5" fill={isSaved ? 'currentColor' : 'none'} aria-hidden="true" />
      {isSaved ? 'Enregistré' : 'Enregistrer'}
    </button>
  );
}

export function ShareButton({ title }: { title: string }) {
  const [message, setMessage] = useState('');
  const timer = useRef<number>(undefined);
  useEffect(() => () => window.clearTimeout(timer.current), []);
  const share = async () => {
    const url = window.location.origin + window.location.pathname;
    try {
      if (navigator.share) { await navigator.share({ title, url }); return; }
      await navigator.clipboard.writeText(url);
      setMessage('Lien copié');
    } catch (err) {
      if ((err as Error).name === 'AbortError') return;
      setMessage('Copie le lien dans la barre d’adresse');
    }
    timer.current = window.setTimeout(() => setMessage(''), 4000);
  };
  return (
    <button type="button" className="btn" onClick={share}>
      {message ? <Check className="h-5 w-5" aria-hidden="true" /> : <Share2 className="h-5 w-5" aria-hidden="true" />}
      <span aria-live="polite">{message || 'Partager'}</span>
    </button>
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
