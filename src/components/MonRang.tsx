import React, { useState } from 'react';
import { Mot } from './Mot';

// « Et si j'étais classé 30e ? » : on déplace le curseur, la page répond avec les places de cette filière.
export function MonRang({ bourses, aides, concours }: { bourses: number; aides: number; concours: boolean }) {
  const max = Math.max(10, Math.ceil((bourses + aides) * 1.5));
  const [rang, setRang] = useState(Math.max(1, Math.round(max / 3)));
  const cas = rang <= bourses ? 'bourse' : rang <= bourses + aides ? 'aide' : 'payant';
  const pct = (n: number) => `${(Math.min(n, max) / max) * 100}%`;
  const ton = { bourse: 'emeraude', aide: 'safran', payant: 'corail' }[cas];
  return (
    <div className="card p-6 md:p-10">
      <h3 className="text-2xl font-extrabold md:text-3xl">Et si c’était toi ?</h3>
      <p className="mt-2 max-w-2xl">Déplace le curseur pour choisir ton rang {concours ? 'au concours' : 'au classement'}.</p>
      <label className="mt-6 block">
        <span className="font-display text-4xl font-extrabold tracking-tight">{rang === 1 ? '1er' : `${rang}e`}</span>
        <input type="range" min={1} max={max} value={rang} onChange={(e) => setRang(Number(e.target.value))} aria-label={`Ton rang ${concours ? 'au concours' : 'au classement'}`} className="rang mt-3 block w-full" />
      </label>
      <div aria-hidden="true" className="mt-2 flex h-4 overflow-hidden rounded-full bg-corail">
        <span className="bg-emeraude" style={{ width: pct(bourses) }} /><span className="bg-safran" style={{ width: pct(aides) }} />
      </div>
      <p role="status" className={`tone tone-${ton} mt-6 rounded-3xl p-5 text-xl leading-snug font-bold md:p-6`}>
        {cas === 'bourse' && 'Tu as la bourse. L’État paie tes études et te verse une allocation.'}
        {cas === 'aide' && 'Tu as l’aide. L’État paie une partie, tu paies le reste.'}
        {cas === 'payant' && 'Plus de place aidée à ce rang. S’il reste de la place, tu paies toute la scolarité.'}
      </p>
      <p className="mt-4 text-muted">Exemple basé sur les places 2025-2026 : <Mot m="bourse">{bourses} avec bourse</Mot>{aides > 0 && <>, <Mot m="fpp">{aides} avec aide</Mot></>}. Elles changent chaque année.</p>
    </div>
  );
}
