import React, { useEffect, useMemo, useState } from 'react';
import { ArrowRight, Search } from 'lucide-react';
import { Filters, Load, PageHead, Select } from '../components/ui';
import { BACS, loadMajors, MajorSummary, matches, plural, useAsync } from '../lib/data';
import { Link, setQuery, urls, useLocation, useTitle } from '../lib/router';

const PAGE = 30;

export default function Filieres() {
  useTitle('Filières');
  const majors = useAsync(loadMajors, []);
  return (
    <>
      <PageHead title="Trouve ta filière" intro="Cherche par nom, école ou université, puis affine avec ta série de bac." />
      <div className="wrap pb-10"><Load state={majors} what="les filières">{(data) => <Results majors={data} />}</Load></div>
    </>
  );
}

function Results({ majors }: { majors: MajorSummary[] }) {
  const { query } = useLocation();
  const [q, bac, mode, univ] = ['q', 'bac', 'entree', 'universite'].map((k) => query.get(k) || '');
  const [visible, setVisible] = useState(PAGE);
  useEffect(() => setVisible(PAGE), [q, bac, mode, univ]);

  const options = useMemo(() => {
    const sort = (values: string[]) => [...new Set(values)].sort((a, b) => a.localeCompare(b, 'fr')).map((v) => [v, v] as [string, string]);
    const universities = new Map(majors.filter((m) => m.university).map((m) => [m.university!.slug, m.university!.nom]));
    return {
      bacs: BACS.filter((b) => majors.some((m) => m.bacs.includes(b))).map((b) => [b, b] as [string, string]),
      modes: sort(majors.flatMap((m) => (m.mode_entree ? [m.mode_entree] : []))),
      universities: [...universities].sort((a, b) => a[1].localeCompare(b[1], 'fr')),
    };
  }, [majors]);

  const found = majors.filter(
    (m) =>
      (!q.trim() || matches(q, m.nom, m.school?.nom, m.university?.nom)) &&
      (!bac || m.bacs.includes(bac)) &&
      (!mode || m.mode_entree === mode) &&
      (!univ || m.university?.slug === univ),
  );
  const filtered = !!(q || bac || mode || univ);

  return (
    <>
      <form role="search" onSubmit={(e) => e.preventDefault()} className="space-y-4">
        <label className="block">
          <span className="mb-1.5 block text-[0.9375rem] font-semibold">Recherche</span>
          <span className="relative block">
            <Search className="pointer-events-none absolute top-1/2 left-4 h-5 w-5 -translate-y-1/2 text-muted" aria-hidden="true" />
            <input type="search" className="field pl-12" placeholder="Informatique, droit, EPAC…" value={q} onChange={(e) => setQuery({ q: e.target.value })} />
          </span>
        </label>
        <Filters active={[bac, mode, univ].filter(Boolean).length} className="md:grid-cols-3">
        <Select label="Série de bac" all="Toutes les séries" value={bac} onChange={(v) => setQuery({ bac: v })} options={options.bacs} />
        <Select label="Mode d’entrée" all="Classement et concours" value={mode} onChange={(v) => setQuery({ entree: v })} options={options.modes} />
        <Select label="Université" all="Toutes les universités" value={univ} onChange={(v) => setQuery({ universite: v })} options={options.universities} />
        </Filters>
      </form>

      <div className="mt-8 flex min-h-12 flex-wrap items-center justify-between gap-3 border-b border-edge pb-3">
        <p role="status" className="font-semibold">{found.length ? plural(found.length, 'filière') : 'Aucune filière trouvée'}</p>
        {filtered && (
          <button type="button" className="link min-h-11" onClick={() => setQuery({ q: '', bac: '', entree: '', universite: '' })}>Effacer les filtres</button>
        )}
      </div>

      {found.length === 0 && <p className="py-8 text-muted">Essaie un mot plus court ou retire un filtre.</p>}
      <ul>
        {found.slice(0, visible).map((m) => (
          <li key={m.slug} className="row grid items-center gap-x-6 gap-y-2 py-4 md:grid-cols-[1fr_auto_1.25rem] md:px-3">
            <div className="min-w-0">
              <h2 className="text-lg leading-snug tracking-normal"><Link to={urls.major(m.slug)} className="cover">{m.nom}</Link></h2>
              <p className="mt-0.5 text-[0.9375rem] text-muted">{[m.school?.nom, m.university?.nom].filter(Boolean).join(', ')}</p>
            </div>
            <ul className="flex flex-wrap gap-2 md:justify-end">
              {m.mode_entree && <li className="chip">{m.mode_entree}</li>}
              {!!m.bourse && <li className="chip">{plural(m.bourse, 'bourse')}</li>}
            </ul>
            <ArrowRight className="hidden h-5 w-5 text-muted md:block" aria-hidden="true" />
          </li>
        ))}
      </ul>
      {found.length > visible && (
        <button type="button" className="btn mt-8 w-full" onClick={() => setVisible((n) => n + PAGE)}>
          Afficher plus de filières ({found.length - visible} restantes)
        </button>
      )}
    </>
  );
}
