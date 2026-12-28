import React from 'react';
import { MARCHES } from '../content/mots';

// Le chemin du bac au métier, en cinq étapes
export function Escalier() {
  return (
    <ol className="grid gap-x-8 gap-y-7 md:grid-cols-3 lg:grid-cols-5">
      {MARCHES.map((m, i) => (
        <li key={m.titre} className="grid grid-cols-[3rem_1fr] md:block">
          <span className="flex h-9 w-9 items-center justify-center rounded-full bg-accent font-display font-bold text-white md:mb-4" aria-hidden="true">{i + 1}</span>
          <div><h3>{m.titre}</h3><p className="mt-1.5 text-muted">{m.texte}</p></div>
        </li>
      ))}
    </ol>
  );
}
