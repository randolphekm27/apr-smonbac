import React, { useEffect, useMemo, useState } from 'react';
import { Search } from 'lucide-react';
import { MajorRow } from '../components/cards';
import { Filters, Load, PageHead, Select } from '../components/ui';
import { BACS, loadMajors, MajorSummary, matches, plural, useAsync } from '../lib/data';
import { DomaineEtude, DOMAINES_ETUDE } from '../lib/domaines';
import { setQuery, useLocation, useTitle } from '../lib/router';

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
  const [q, bac, mode, univ, domaine] = ['q', 'bac', 'entree', 'universite', 'domaine'].map((k) => query.get(k) || '');
  const [visible, setVisible] = useState(PAGE);
  useEffect(() => setVisible(PAGE), [q, bac, mode, univ, domaine]);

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
      (!q.trim() || matches(q, m.nom, m.school?.nom, m.university?.nom, m.university?.slug)) &&
      (!bac || m.bacs.includes(bac)) &&
      (!mode || m.mode_entree === mode) &&
      (!domaine || m.domaine === domaine) &&
      (!univ || m.university?.slug === univ),
  );
  const filtered = !!(q || bac || mode || univ || domaine);

  return (
    <>
      <form role="search" onSubmit={(e) => e.preventDefault()} className="card space-y-4 p-4 md:p-6">
        <label className="block">
          <span className="mb-1.5 block text-[0.9375rem] font-semibold">Recherche</span>
          <span className="relative block">
            <Search className="pointer-events-none absolute top-1/2 left-4 h-5 w-5 -translate-y-1/2 text-muted" aria-hidden="true" />
            <input type="search" className="field pl-12" placeholder="Informatique, droit, EPAC…" value={q} onChange={(e) => setQuery({ q: e.target.value })} />
          </span>
        </label>
        <Filters active={[bac, mode, univ, domaine].filter(Boolean).length} className="md:grid-cols-2 lg:grid-cols-4">
        <Select label="Domaine" all="Tous les domaines" value={domaine} onChange={(v) => setQuery({ domaine: v })} options={(Object.keys(DOMAINES_ETUDE) as DomaineEtude[]).map((d) => [d, DOMAINES_ETUDE[d].label])} />
        <Select label="Série de bac" all="Toutes les séries" value={bac} onChange={(v) => setQuery({ bac: v })} options={options.bacs} />
        <Select label="Mode d’entrée" all="Classement et concours" value={mode} onChange={(v) => setQuery({ entree: v })} options={options.modes} />
        <Select label="Université" all="Toutes les universités" value={univ} onChange={(v) => setQuery({ universite: v })} options={options.universities} />
        </Filters>
      </form>

      <div className="mt-6 mb-2 flex min-h-12 flex-wrap items-center justify-between gap-3">
        <p role="status" className="font-display text-xl font-bold">{found.length ? plural(found.length, 'filière') : 'Aucune filière trouvée'}</p>
        {filtered && (
          <button type="button" className="link min-h-11" onClick={() => setQuery({ q: '', bac: '', entree: '', universite: '', domaine: '' })}>Effacer les filtres</button>
        )}
      </div>

      {found.length === 0 && <p className="py-8 text-muted">Essaie un mot plus court ou retire un filtre.</p>}
      <ul className="rows">
        {found.slice(0, visible).map((m) => <MajorRow key={m.slug} major={m} />)}
      </ul>
      {found.length > visible && (
        <button type="button" className="btn mt-8 w-full" onClick={() => setVisible((n) => n + PAGE)}>
          Afficher plus de filières ({found.length - visible} restantes)
        </button>
      )}
    </>
  );
}
