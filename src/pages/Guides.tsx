import React, { useState } from 'react';
import { Minus, Plus } from 'lucide-react';
import { Escalier } from '../components/Escalier';
import { PageHead, RichText, Section } from '../components/ui';
import { GUIDES } from '../content/guides';
import { GROUPES, MOTS } from '../content/mots';
import { matches } from '../lib/data';
import { PHOTOS } from '../lib/photos';
import { useTitle } from '../lib/router';

export default function Guides() {
  useTitle('Comprendre');
  const [q, setQ] = useState('');
  const mots = Object.entries(MOTS).filter(([, m]) => !q.trim() || matches(q, m.mot, m.sens, m.exemple));
  return (
    <>
      <PageHead photo={PHOTOS.bibliotheque} title="Comprendre l’orientation" intro="Filière, faculté, bourse, débouché : chaque mot expliqué simplement." />
      <div className="wrap">
        <Section title="Du bac au métier"><Escalier /></Section>
        <Section title="Les mots à connaître">
          <label className="mb-8 block max-w-xl">
            <span className="mb-1.5 block text-[0.9375rem] font-semibold">Chercher un mot</span>
            <input type="search" className="field" placeholder="Bourse, UFR, licence…" value={q} onChange={(e) => setQ(e.target.value)} />
          </label>
          {!mots.length && <p role="status" className="text-muted">Ce mot n’est pas encore expliqué ici. Essaie plus court.</p>}
          {GROUPES.map((g) => {
            const liste = mots.filter(([, m]) => m.groupe === g);
            return !!liste.length && (
              <div key={g} className="mb-12">
                <h3 className="mb-5 text-2xl font-bold text-accent-text md:text-3xl">{g}</h3>
                <dl className="grid gap-x-12 gap-y-7 md:grid-cols-2">
                  {liste.map(([k, m]) => <div key={k}><dt className="font-display text-xl font-bold">{m.mot}</dt><dd className="mt-1">{m.sens}{m.exemple && <span className="mt-1 block text-muted">{m.exemple}</span>}</dd></div>)}
                </dl>
              </div>
            );
          })}
        </Section>
        <Section title="Questions fréquentes"><div className="rows">
          {GUIDES.map((g) => (
            <details key={g.slug} id={g.slug} className="card overflow-hidden">
              <summary className="flex min-h-16 items-center justify-between gap-6 p-5 hover:text-accent-text md:px-8 md:py-6">
                <h3 className="text-xl">{g.title}</h3>
                <Plus className="when-closed h-10 w-10 shrink-0 rounded-full bg-soft p-2.5 text-accent-text" aria-hidden="true" /><Minus className="when-open h-10 w-10 shrink-0 rounded-full bg-accent p-2.5 text-white" aria-hidden="true" />
              </summary>
              <div className="prose px-5 pb-7 md:px-8 md:pb-9"><RichText text={g.body.join('\n')} /></div>
            </details>
          ))}
        </div></Section>
      </div>
    </>
  );
}
