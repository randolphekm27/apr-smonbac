import React from 'react';
import { Carte } from '../components/Dessins';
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
      <PageHead title="Universités et écoles" intro="Choisis une université pour voir ses écoles." image={<Carte villes={['Natitingou', 'Parakou', 'Kétou', 'Abomey', 'Lokossa', 'Abomey-Calavi', 'Sèmè-Podji']} className="h-full md:my-4 md:h-80" />} />
      <div className="wrap">
        <EcoleTabs current="publiques" />
        <Load state={state} what="les universités">
          {(list) => (
            <ul className="grid gap-3 md:grid-cols-2 md:gap-4">
              {list.map((u) => <UniversityCard key={u.id} university={u} />)}
            </ul>
          )}
        </Load>
      </div>
    </>
  );
}
