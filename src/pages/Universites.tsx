import React from 'react';
import { UniversityCard } from '../components/cards';
import { Load, PageHead } from '../components/ui';
import { EcoleTabs } from './EcolesPrivees';
import { loadUniversities, useAsync } from '../lib/data';
import { useTitle } from '../lib/router';

export default function Universites() {
  useTitle('Universités');
  const state = useAsync(loadUniversities, []);
  return (
    <>
      <PageHead title="Universités et écoles" intro="Choisis une université pour voir ses écoles." />
      <div className="wrap">
        <EcoleTabs current="publiques" />
        <Load state={state} what="les universités">
          {(list) => (
            <ul className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4">
              {list.map((u, i) => <UniversityCard key={u.id} university={u} index={i} />)}
            </ul>
          )}
        </Load>
      </div>
    </>
  );
}
