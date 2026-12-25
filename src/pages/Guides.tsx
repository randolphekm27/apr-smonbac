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
        <div className="border-t border-edge">
          {GUIDES.map((g) => (
            <details key={g.slug} id={g.slug} className="border-b">
              <summary className="flex min-h-16 items-center justify-between gap-6 py-5 hover:bg-raise md:px-3">
                <h2 className="text-xl">{g.title}</h2>
                <Plus className="when-closed h-6 w-6 shrink-0" aria-hidden="true" /><Minus className="when-open h-6 w-6 shrink-0" aria-hidden="true" />
              </summary>
              <div className="prose pb-8 md:px-3">{g.body.map((p, i) => <p key={i}>{p}</p>)}</div>
            </details>
          ))}
        </div>
      </div>
    </>
  );
}
