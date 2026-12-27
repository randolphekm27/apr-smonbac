import React, { useId } from 'react';
import { X } from 'lucide-react';
import { CleMot, MOTS } from '../content/mots';
import { Link } from '../lib/router';

// Un mot souligné de points : on le touche, il s'explique.
export function Mot({ m, children }: { m: CleMot; children?: React.ReactNode }) {
  const id = useId();
  const { mot, sens, exemple } = MOTS[m];
  return (
    <>
      <button type="button" className="mot" popoverTarget={id} aria-haspopup="dialog">{children ?? mot}<span className="sr-only"> (explication)</span></button>
      <span id={id} popover="auto" role="dialog" aria-label={mot} className="fiche-mot">
        <span className="flex items-start justify-between gap-4">
          <span className="text-2xl leading-tight font-extrabold tracking-tight">{mot}</span>
          <button type="button" popoverTarget={id} popoverTargetAction="hide" aria-label="Fermer" className="-mt-1 -mr-1 flex h-11 w-11 shrink-0 items-center justify-center rounded-full bg-[#3a45f0] text-white"><X className="h-5 w-5" aria-hidden="true" /></button>
        </span>
        <span className="mt-2 block">{sens}</span>
        {exemple && <span className="mt-3 block font-semibold">{exemple}</span>}
        <Link to="/guides" className="mt-4 inline-flex min-h-11 items-center font-semibold underline underline-offset-4">Tous les mots expliqués</Link>
      </span>
    </>
  );
}
