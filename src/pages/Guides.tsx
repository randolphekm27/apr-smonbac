import React from 'react';
import { Minus, Plus } from 'lucide-react';
import { PageHead } from '../components/ui';
import { GUIDES } from '../content/guides';
import { useTitle } from '../lib/router';

export default function Guides() {
  useTitle('Guides');
  return (
    <>
      <PageHead title="Comprendre l’orientation" intro="Des réponses courtes, tirées du guide officiel du ministère, sur le classement, les bourses et les concours." />
      <div className="wrap">
        <div className="rows">
          {GUIDES.map((g) => (
            <details key={g.slug} id={g.slug} className="card overflow-hidden">
              <summary className="flex min-h-16 items-center justify-between gap-6 p-5 hover:text-accent-text md:px-8 md:py-6">
                <h2 className="text-xl">{g.title}</h2>
                <Plus className="when-closed h-10 w-10 shrink-0 rounded-full bg-soft p-2.5 text-accent-text" aria-hidden="true" /><Minus className="when-open h-10 w-10 shrink-0 rounded-full bg-accent p-2.5 text-white" aria-hidden="true" />
              </summary>
              <div className="prose px-5 pb-7 md:px-8 md:pb-9">{g.body.map((p, i) => <p key={i}>{p}</p>)}</div>
            </details>
          ))}
        </div>
      </div>
    </>
  );
}
