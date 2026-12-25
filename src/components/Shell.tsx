import React, { useEffect, useRef, useState } from 'react';
import { Bookmark, GraduationCap, House, Lightbulb, Menu, Moon, Search, Sun, X } from 'lucide-react';
import { BRAND, OFFICIAL_PORTAL } from '../brand';
import { Link, useLocation } from '../lib/router';
import { Mark } from './ui';

const ORIENTATION = [
  { to: '/filieres', label: 'Filières' },
  { to: '/orientation/universites', label: 'Universités' },
  { to: '/concours', label: 'Concours' },
  { to: '/bourses', label: 'Bourses' },
  { to: '/stages', label: 'Stages et CV' },
  { to: '/guides', label: 'Guides' },
];
const CREATION = [
  { to: '/projets', label: 'Projets partagés' },
  { to: '/projets/idees', label: 'Idées à lancer' },
  { to: '/projets/partager', label: 'Partager un projet' },
];
const DESKTOP = [...ORIENTATION, { to: '/projets', label: 'Projets' }];

function isActive(path: string, to: string) {
  if (to === '/filieres') return path === to || path.startsWith('/orientation/filiere/');
  if (to === '/') return path === '/' || path === '/accueil';
  return path === to || path.startsWith(`${to}/`);
}

function ThemeButton() {
  const [dark, setDark] = useState(document.documentElement.dataset.theme === 'dark');
  const toggle = () => {
    const theme = dark ? 'light' : 'dark';
    document.documentElement.dataset.theme = theme;
    document.querySelector<HTMLMetaElement>('meta[name="theme-color"]')!.content = dark ? '#dde7df' : '#16241f';
    try { localStorage.setItem('theme', theme); } catch { /* stockage indisponible */ }
    setDark(!dark);
  };
  const label = dark ? 'Passer en version claire' : 'Passer en version sombre';
  return (
    <button type="button" onClick={toggle} aria-label={label} title={label} className="flex h-11 w-11 items-center justify-center rounded hover:bg-raise">
      {!dark ? <Moon className="h-5 w-5" /> : <Sun className="h-5 w-5" />}
    </button>
  );
}

export function Header() {
  const { path } = useLocation();
  return (
    <header className="no-print sticky top-0 z-30 border-b bg-bg">
      <div className="wrap flex h-16 items-center justify-between gap-4">
        <Link to="/" className="flex min-h-11 items-center gap-2.5 text-xl font-extrabold tracking-tight">
          <Mark className="h-7 w-7 text-accent-text" /> {BRAND.name}
        </Link>
        <nav aria-label="Navigation principale" className="hidden h-full lg:block">
          <ul className="flex h-full">
            {DESKTOP.map((item) => (
              <li key={item.to}>
                <Link
                  to={item.to}
                  aria-current={isActive(path, item.to) ? 'page' : undefined}
                  className="flex h-full items-center border-b-2 border-transparent px-3 text-base hover:border-edge aria-[current=page]:border-accent-text aria-[current=page]:font-semibold"
                >
                  {item.label}
                </Link>
              </li>
            ))}
          </ul>
        </nav>
        <div className="flex items-center gap-1">
          <Link to="/filieres" aria-label="Rechercher une filière" title="Rechercher une filière" className="flex h-11 w-11 items-center justify-center rounded hover:bg-raise lg:hidden">
            <Search className="h-5 w-5" />
          </Link>
          <Link to="/selection" aria-label="Ma sélection" title="Ma sélection" className="hidden h-11 w-11 items-center justify-center rounded hover:bg-raise lg:flex">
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
  const item = 'flex h-16 w-full flex-col items-center justify-center gap-1 text-[0.8125rem] leading-none';

  return (
    <>
      <nav aria-label="Navigation rapide" className="no-print fixed inset-x-0 bottom-0 z-30 border-t bg-bg pb-[env(safe-area-inset-bottom)] lg:hidden">
        <ul className="mx-auto grid max-w-xl grid-cols-5">
          {tabs.map(({ to, label, icon: Icon }) => (
            <li key={to}>
              <Link to={to} aria-current={isActive(path, to) ? 'page' : undefined} className={`${item} text-muted aria-[current=page]:bg-accent aria-[current=page]:font-semibold aria-[current=page]:text-on-accent`}>
                <Icon className="h-5 w-5" aria-hidden="true" /> {label}
              </Link>
            </li>
          ))}
          <li>
            <button type="button" className={`${item} text-muted`} onClick={() => dialog.current?.showModal()}>
              <Menu className="h-5 w-5" aria-hidden="true" /> Menu
            </button>
          </li>
        </ul>
      </nav>

      <dialog
        ref={dialog}
        aria-label="Menu"
        onClick={(e) => e.target === dialog.current && dialog.current?.close()}
        className="no-print mx-auto mt-auto mb-0 max-h-[90dvh] w-full max-w-xl overflow-y-auto border border-b-0 border-edge bg-bg text-fg"
      >
        <div className="p-5 pb-[calc(1.25rem+env(safe-area-inset-bottom))]">
          <div className="mb-3 flex items-center justify-between">
            <p className="text-xl font-semibold">Menu</p>
            <button type="button" aria-label="Fermer le menu" onClick={() => dialog.current?.close()} className="flex h-11 w-11 items-center justify-center border border-edge">
              <X className="h-5 w-5" />
            </button>
          </div>
          {[{ title: "S'orienter", items: ORIENTATION }, { title: 'Créer', items: CREATION }].map((group) => (
            <div key={group.title} className="mt-4">
              <p className="text-[0.9375rem] text-muted">{group.title}</p>
              <ul className="mt-1 grid grid-cols-2 gap-x-6">
                {group.items.map((l) => (
                  <li key={l.to}>
                    <Link to={l.to} onClick={() => dialog.current?.close()} className="flex min-h-12 items-center border-b py-2 font-semibold leading-tight">{l.label}</Link>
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
    <footer data-theme="dark" className="no-print mt-16 bg-encre pb-24 text-clair lg:pb-0">
      <div className="wrap grid gap-10 py-12 sm:grid-cols-2 lg:grid-cols-4">
        <div className="sm:col-span-2">
          <p className="flex items-center gap-2.5 text-xl font-semibold"><Mark /> {BRAND.name}</p>
          <p className="mt-4 max-w-md text-muted">
            Les informations sur les filières viennent du Guide d’information universitaire 2025-2026 du MESRS.
            Pour tes vœux et le calendrier, la référence reste le portail officiel{' '}
            <a className="link text-fg" href={OFFICIAL_PORTAL.url} target="_blank" rel="noreferrer">{OFFICIAL_PORTAL.label}</a>.
          </p>
        </div>
        {[{ title: "S'orienter", items: ORIENTATION }, { title: 'Créer', items: CREATION }].map((group) => (
          <nav key={group.title} aria-label={group.title}>
            <p className="font-semibold">{group.title}</p>
            <ul className="mt-2">
              {group.items.map((l) => (
                <li key={l.to}><Link to={l.to} className="inline-flex min-h-11 items-center text-muted hover:text-fg hover:underline lg:min-h-9">{l.label}</Link></li>
              ))}
            </ul>
          </nav>
        ))}
      </div>
    </footer>
  );
}
