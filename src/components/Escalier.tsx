import React, { useState } from 'react';
import { ArrowLeft, ArrowRight } from 'lucide-react';
import { MARCHES } from '../content/mots';
import { Parcours } from './Dessins';

// Le chemin du bac au métier, une marche à la fois
export function Escalier() {
  const [i, setI] = useState(0);
  const fin = i === MARCHES.length - 1;
  return (
    <div className="grid items-center gap-x-14 gap-y-4 lg:grid-cols-[1.1fr_1fr]">
      <Parcours marche={i} className="w-full" />
      <div>
        <ol className="flex flex-wrap gap-2">
          {MARCHES.map((m, n) => (
            <li key={m.titre}><button type="button" className="btn px-4!" aria-pressed={n === i} onClick={() => setI(n)}>{m.titre}</button></li>
          ))}
        </ol>
        <div aria-live="polite" className="mt-6 min-h-44 md:min-h-40">
          <h3 className="text-3xl font-extrabold">{i + 1}. {MARCHES[i].titre}</h3>
          <p className="mt-3 max-w-xl text-xl leading-snug">{MARCHES[i].texte}</p>
        </div>
        <div className="mt-2 flex gap-3">
          <button type="button" className="btn" disabled={!i} onClick={() => setI(i - 1)} aria-label="Marche précédente"><ArrowLeft className="h-5 w-5" aria-hidden="true" /></button>
          <button type="button" className="btn btn-full" onClick={() => setI(fin ? 0 : i + 1)}>{fin ? 'Revoir depuis le début' : 'Monter une marche'}{!fin && <ArrowRight className="h-5 w-5" aria-hidden="true" />}</button>
        </div>
      </div>
    </div>
  );
}
