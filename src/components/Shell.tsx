import React, { useEffect, useRef, useState } from 'react';
import { Bookmark, GraduationCap, House, Lightbulb, Menu, Moon, Search, Sun, X } from 'lucide-react';
import { BRAND, OFFICIAL_PORTAL } from '../brand';
import { Link, useLocation } from '../lib/router';
import { Mark, Marches } from './ui';

const ORIENTATION = [
  { to: '/filieres', label: 'Filières' },
  { to: '/orientation/universites', label: 'Universités' },
  { to: '/ecoles-privees', label: 'Écoles privées' },
  { to: '/concours', label: 'Concours' },
  { to: '/bourses', label: 'Bourses' },
  { to: '/stages', label: 'Stages et CV' },
  { to: '/guides', label: 'Comprendre' },
  { to: '/test', label: 'Petit test' },
];
const CREATION = [
  { to: '/projets', label: 'Projets partagés' },
  { to: '/projets/idees', label: 'Idées à lancer' },
  { to: '/projets/partager', label: 'Partager un projet' },
];
const DESKTOP = [...ORIENTATION.filter((i) => i.to !== '/ecoles-privees' && i.to !== '/test'), { to: '/projets', label: 'Projets' }];

function isActive(path: string, to: string) {
  if (to === '/filieres') return path === to || path.startsWith('/orientation/filiere/');
  if (to === '/orientation/universites' && path === '/ecoles-privees') return true;
  if (to === '/') return path === '/' || path === '/accueil';
  return path === to || path.startsWith(`${to}/`);
}

function ThemeButton() {
  const [dark, setDark] = useState(document.documentElement.dataset.theme === 'dark');
  const toggle = () => {
    const theme = dark ? 'light' : 'dark';
    document.documentElement.dataset.theme = theme;
    document.querySelector<HTMLMetaElement>('meta[name="theme-color"]')!.content = dark ? '#ffffff' : '#14173f';
    try { localStorage.setItem('theme', theme); } catch { /* stockage indisponible */ }
    setDark(!dark);
  };
  const label = dark ? 'Passer en version claire' : 'Passer en version sombre';
  return (
    <button type="button" onClick={toggle} aria-label={label} title={label} className="flex h-11 w-11 items-center justify-center rounded-full hover:bg-soft">
      {!dark ? <Moon className="h-5 w-5" /> : <Sun className="h-5 w-5" />}
    </button>
  );
}

function Logo() {
  return (
    <span className="flex h-10 w-10 shrink-0 items-center justify-center rounded-xl bg-accent text-white">
      <Mark className="h-6 w-6" />
    </span>
  );
}

export function Header() {
  const { path } = useLocation();
  return (
    <header className="no-print sticky top-0 z-30 bg-bg">
      <div className="wrap flex h-18 items-center justify-between gap-4">
        <Link to="/" className="group flex min-h-11 items-center gap-3 font-display text-xl leading-none font-bold whitespace-nowrap">
          <Logo /> <span>{BRAND.court}<span className="text-accent-text">{BRAND.name.slice(BRAND.court.length)}</span></span>
        </Link>
        <nav aria-label="Navigation principale" className="hidden lg:block">
          <ul className="flex gap-1">
            {DESKTOP.map((item) => (
              <li key={item.to}>
                <Link
                  to={item.to}
                  aria-current={isActive(path, item.to) ? 'page' : undefined}
                  className="flex h-11 items-center px-2.5 font-semibold whitespace-nowrap decoration-accent decoration-[3px] underline-offset-[0.45em] hover:underline aria-[current=page]:text-accent-text aria-[current=page]:underline xl:px-3.5"
                >
                  {item.label}
                </Link>
              </li>
            ))}
          </ul>
        </nav>
        <div className="flex items-center gap-1">
          <Link to="/filieres" aria-label="Rechercher une filière" title="Rechercher une filière" className="flex h-11 w-11 items-center justify-center rounded-full hover:bg-soft lg:hidden">
            <Search className="h-5 w-5" />
          </Link>
          <Link to="/selection" aria-label="Ma sélection" title="Ma sélection" className="hidden h-11 w-11 items-center justify-center rounded-full hover:bg-soft lg:flex">
            <Bookmark className="h-5 w-5" />
          </Link>
          <ThemeButton />
        </div>
      </div>
    </header>
  );
}

// Barre du bas sur téléphone et tablette : les 4 gestes principaux, le reste dans Menu.
export function BottomNav() {
  const { path } = useLocation();
  const dialog = useRef<HTMLDialogElement>(null);
  useEffect(() => dialog.current?.close(), [path]);

  const tabs = [
    { to: '/', label: 'Accueil', icon: House },
    { to: '/filieres', label: 'Filières', icon: GraduationCap },
    { to: '/projets', label: 'Projets', icon: Lightbulb },
    { to: '/selection', label: 'Sélection', icon: Bookmark },
  ];
  const item = 'flex h-17 w-full flex-col items-center justify-center gap-1 text-[0.8125rem] leading-none';

  return (
    <>
      <nav aria-label="Navigation rapide" className="no-print fixed inset-x-0 bottom-0 z-30 bg-bg px-2 shadow-[0_-1px_0_var(--soft)] pb-[env(safe-area-inset-bottom)] lg:hidden">
        <ul className="mx-auto grid max-w-xl grid-cols-5">
          {tabs.map(({ to, label, icon: Icon }) => (
            <li key={to}>
              <Link to={to} aria-current={isActive(path, to) ? 'page' : undefined} className={`${item} group text-muted aria-[current=page]:font-bold aria-[current=page]:text-accent-text`}>
                <span className="flex h-7 items-center justify-center"><Icon className="h-6 w-6 group-aria-[current=page]:fill-soft" aria-hidden="true" /></span> {label}
              </Link>
            </li>
          ))}
          <li>
            <button type="button" className={`${item} text-muted`} onClick={() => dialog.current?.showModal()}>
              <span className="flex h-7 items-center"><Menu className="h-6 w-6" aria-hidden="true" /></span> Menu
            </button>
          </li>
        </ul>
      </nav>

      <dialog
        ref={dialog}
        aria-label="Menu"
        onClick={(e) => e.target === dialog.current && dialog.current?.close()}
        className="no-print mx-auto mt-auto mb-0 max-h-[90dvh] w-full max-w-xl overflow-y-auto rounded-t-[2rem] bg-bg text-fg"
      >
        <div className="p-5 pb-[calc(1.25rem+env(safe-area-inset-bottom))]">
          <div className="mb-3 flex items-center justify-between">
            <p className="font-display text-2xl font-bold">Menu</p>
            <button type="button" aria-label="Fermer le menu" onClick={() => dialog.current?.close()} className="flex h-11 w-11 items-center justify-center rounded-full bg-soft">
              <X className="h-5 w-5" />
            </button>
          </div>
          {[{ title: "S'orienter", items: ORIENTATION }, { title: 'Créer', items: CREATION }].map((group) => (
            <div key={group.title} className="mt-4">
              <p className="text-[0.9375rem] text-muted">{group.title}</p>
              <ul className="mt-2 grid grid-cols-2 gap-2.5">
                {group.items.map((l) => (
                  <li key={l.to}>
                    <Link to={l.to} onClick={() => dialog.current?.close()} className="flex min-h-13 items-center rounded-2xl bg-surface px-4 py-2 leading-tight font-semibold">{l.label}</Link>
                  </li>
                ))}
              </ul>
            </div>
          ))}
        </div>
      </dialog>
    </>
  );
}

export function Footer() {
  return (
    <footer className="no-print mt-16">
      <div className="relative isolate overflow-hidden bg-accent-deep pb-28 text-white [&_:focus-visible]:outline-white lg:pb-14">
        <Marches className="absolute right-0 bottom-0 -z-10 h-full text-white/5" />
        <div className="wrap grid gap-10 pt-12 sm:grid-cols-2 md:pt-14 lg:grid-cols-4">
          <div className="sm:col-span-2">
            <p className="flex items-center gap-3 font-display text-3xl font-bold tracking-tight"><Mark className="h-9 w-9" /> {BRAND.name}</p>
            <p className="mt-5 max-w-md">
              Site indépendant du ministère. Source : Guide d’information universitaire 2025-2026. Photos d’illustration.
              Pour faire tes vœux, va sur{' '}
              <a className="font-semibold underline underline-offset-4 hover:decoration-2" href={OFFICIAL_PORTAL.url} target="_blank" rel="noreferrer">{OFFICIAL_PORTAL.label}</a>.
            </p>
          </div>
          {[{ title: "S'orienter", items: ORIENTATION }, { title: 'Créer', items: CREATION }].map((group) => (
            <nav key={group.title} aria-label={group.title}>
              <p className="font-display text-xl font-bold">{group.title}</p>
              <ul className="mt-2">
                {group.items.map((l) => (
                  <li key={l.to}><Link to={l.to} className="inline-flex min-h-11 items-center underline-offset-4 hover:underline lg:min-h-9">{l.label}</Link></li>
                ))}
              </ul>
            </nav>
          ))}
        </div>
      </div>
    </footer>
  );
}
