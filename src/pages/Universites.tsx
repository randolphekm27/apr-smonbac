import React from 'react';
import { Mot } from '../components/Mot';
import { UniversityCard } from '../components/cards';
import { Load, PageHead } from '../components/ui';
import { EcoleTabs } from './EcolesPrivees';
import { loadUniversities, useAsync } from '../lib/data';
import { PHOTOS } from '../lib/photos';
import { useTitle } from '../lib/router';

export default function Universites() {
  useTitle('Universités');
  const state = useAsync(loadUniversities, []);
  return (
    <>
      <PageHead photo={PHOTOS.amphi} title="Universités et écoles" intro={<>Une <Mot m="universite">université</Mot> réunit plusieurs <Mot m="faculte">facultés</Mot>, <Mot m="ecole">écoles</Mot> et <Mot m="institut">instituts</Mot>. Choisis-en une pour voir ce qu’on y étudie.</>} villes={['Natitingou', 'Parakou', 'Kétou', 'Abomey', 'Lokossa', 'Abomey-Calavi', 'Sèmè-Podji']} />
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
