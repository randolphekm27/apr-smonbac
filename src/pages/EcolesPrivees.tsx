import React, { useEffect, useState } from 'react';
import { BadgeCheck, ChevronDown, Search } from 'lucide-react';
import { DomainIcon, Filters, Notice, PageHead, Select, Tabs } from '../components/ui';
import { DIPLOMES, ECOLES_PRIVEES } from '../content/prives';
import { matches, plural } from '../lib/data';
import { DomaineEtude, domaineDe, DOMAINES_ETUDE } from '../lib/domaines';
import { PHOTOS } from '../lib/photos';
import { setQuery, useLocation, useTitle } from '../lib/router';

const PAGE = 20;

export function EcoleTabs({ current }: { current: 'publiques' | 'privees' }) {
  return <Tabs label="Type d’école" items={[
    { to: '/orientation/universites', label: 'Universités publiques', current: current === 'publiques' },
    { to: '/ecoles-privees', label: 'Écoles privées', current: current === 'privees' },
  ]} />;
}

// Écoles dont le nom ou une filière correspond, avec seulement les filières utiles à la recherche.
export function chercherPrive(q: string, domaine = '', agree = false) {
  return ECOLES_PRIVEES.flatMap((e) => {
    const nom = !!q.trim() && matches(q, e.nom);
    const filieres = e.filieres.filter(([f, , a]) =>
      (!q.trim() || nom || matches(q, f)) && (!domaine || domaineDe(f) === domaine) && (!agree || a));
    return filieres.length ? [{ ...e, filieres }] : [];
  });
}

export default function EcolesPrivees() {
  useTitle('Écoles privées');
  const { query } = useLocation();
  const [q, domaine, agree] = ['q', 'domaine', 'agree'].map((k) => query.get(k) || '');
  const [visible, setVisible] = useState(PAGE);
  useEffect(() => setVisible(PAGE), [q, domaine, agree]);
  const found = chercherPrive(q, domaine, agree === 'oui');
  const filtered = !!(q || domaine || agree);

  return (
    <>
      <PageHead photo={PHOTOS.classe} title="Écoles privées" intro="Toutes les écoles privées du guide officiel et leurs filières." />
      <div className="wrap pb-10">
        <EcoleTabs current="privees" />
        <form role="search" onSubmit={(e) => e.preventDefault()} className="card space-y-4 p-4 md:p-6">
          <label className="block">
            <span className="mb-1.5 block text-[0.9375rem] font-semibold">Recherche</span>
            <span className="relative block">
              <Search className="pointer-events-none absolute top-1/2 left-4 h-5 w-5 -translate-y-1/2 text-muted" aria-hidden="true" />
              <input type="search" className="field pl-12" placeholder="HECM, journalisme…" value={q} onChange={(e) => setQuery({ q: e.target.value })} />
            </span>
          </label>
          <Filters active={[domaine, agree].filter(Boolean).length} className="md:grid-cols-2">
            <Select label="Domaine" all="Tous les domaines" value={domaine} onChange={(v) => setQuery({ domaine: v })} options={(Object.keys(DOMAINES_ETUDE) as DomaineEtude[]).map((d) => [d, DOMAINES_ETUDE[d].label])} />
            <Select label="Reconnaissance" all="Toutes les filières" value={agree} onChange={(v) => setQuery({ agree: v })} options={[['oui', 'Filières agréées seulement']]} />
          </Filters>
        </form>

        <div className="mt-6 mb-2 flex min-h-12 flex-wrap items-center justify-between gap-3">
          <p role="status" className="font-display text-xl font-bold">{found.length ? plural(found.length, 'école') : 'Aucune école trouvée'}</p>
          {filtered && <button type="button" className="link min-h-11" onClick={() => setQuery({ q: '', domaine: '', agree: '' })}>Effacer les filtres</button>}
        </div>

        <ul className="rows">
          {found.slice(0, visible).map((e) => {
            const agrees = e.filieres.filter((f) => f[2]).length;
            return (
              <li key={e.slug}>
                <details className="card overflow-hidden" open={found.length <= 3 && filtered}>
                  <summary className="flex min-h-16 items-center justify-between gap-4 p-5 hover:text-accent-text md:px-7">
                    <div>
                      <h2 className="text-lg md:text-xl">{e.nom}</h2>
                      <p className="mt-1 text-[0.9375rem] text-muted">{plural(e.filieres.length, 'filière')}{agrees ? `, dont ${plural(agrees, 'agréée')}` : ''}</p>
                    </div>
                    <ChevronDown className="h-10 w-10 shrink-0 rounded-full bg-soft p-2 text-accent-text transition-transform in-open:rotate-180" aria-hidden="true" />
                  </summary>
                  <ul className="grid gap-2 px-4 pb-5 md:grid-cols-2 md:px-7 md:pb-7">
                    {e.filieres.map(([nom, diplome, agree], i) => (
                      <li key={i} className="flex items-center gap-3 rounded-2xl bg-bg p-3">
                        <DomainIcon domaine={domaineDe(nom)} className="h-12 w-12" />
                        <div className="min-w-0 grow">
                          <p className="leading-snug font-semibold">{nom}</p>
                          <p className="text-[0.875rem] text-muted">{DIPLOMES[diplome]}</p>
                        </div>
                        {!!agree && <span className="flex shrink-0 items-center gap-1 text-[0.875rem] font-semibold text-accent-text"><BadgeCheck className="h-5 w-5" aria-hidden="true" />Agréée</span>}
                      </li>
                    ))}
                  </ul>
                </details>
              </li>
            );
          })}
        </ul>
        {found.length > visible && <button type="button" className="btn mt-8 w-full" onClick={() => setVisible((n) => n + PAGE)}>Afficher plus d’écoles ({found.length - visible} restantes)</button>}

        <div className="mt-8">
          <Notice title="Avant de t’inscrire">
            « Agréée » : la filière est dans la liste des filières agréées du guide 2025-2026. Les autres sont « en régime d’ouverture ». Demande à l’école les frais, l’adresse et la valeur du diplôme.
          </Notice>
        </div>
      </div>
    </>
  );
}
