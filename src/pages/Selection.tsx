import React, { useState } from 'react';
import { Trash2, X } from 'lucide-react';
import { Maintenir } from '../components/anim';
import { PageHead, Section } from '../components/ui';
import { PHOTOS } from '../lib/photos';
import { Link, urls, useTitle } from '../lib/router';
import { Saved, setSaved, toggleSaved, useSaved } from '../lib/storage';

export default function Selection() {
  useTitle('Ma sélection');
  const saved = useSaved();
  const [efface, setEfface] = useState<Saved[]>([]);
  const groups = [
    { title: 'Filières', items: saved.filter((s) => s.kind === 'filiere'), url: urls.major },
    { title: 'Projets', items: saved.filter((s) => s.kind === 'projet'), url: urls.project },
  ].filter((g) => g.items.length);
  return (
    <>
      <PageHead photo={PHOTOS.livres} title="Ma sélection" intro="Les filières et projets que tu enregistres restent sur cet appareil, sans compte." />
      <div className="wrap">
        {!saved.length && !!efface.length && (
          <p role="status" className="arrive mb-4 flex flex-wrap items-center gap-x-4 gap-y-1">Ta sélection est vidée. <button type="button" className="link min-h-11" onClick={() => { setSaved(efface); setEfface([]); }}>Annuler</button></p>
        )}
        {!saved.length && (
          <div className="card p-6 md:p-10">
            <p className="font-display text-2xl font-bold">Rien d’enregistré pour l’instant.</p>
            <p className="mt-1 mb-6 text-muted">Ouvre une filière ou un projet et appuie sur « Enregistrer » pour le retrouver ici.</p>
            <Link to="/filieres" className="btn btn-full">Parcourir les filières</Link>
          </div>
        )}
        {groups.map((g) => (
          <Section key={g.title} title={g.title}>
            <ul className="rows">
              {g.items.map((s) => (
                <li key={s.id} className="row flex items-center gap-4">
                  <div className="min-w-0 grow">
                    <h3><Link to={g.url(s.id)} className="inline-block py-1 hover:underline">{s.title}</Link></h3>
                    <p className="text-[0.9375rem] text-muted">{s.detail}</p>
                  </div>
                  <button type="button" aria-label={`Retirer ${s.title}`} onClick={() => toggleSaved(s)} className="flex h-11 w-11 shrink-0 items-center justify-center rounded-full bg-soft hover:bg-accent hover:text-white"><X className="h-5 w-5" /></button>
                </li>
              ))}
            </ul>
          </Section>
        ))}
        {saved.length > 1 && <Maintenir onFini={() => { setEfface(saved); setSaved([]); }}><Trash2 className="h-5 w-5" aria-hidden="true" />Maintenir pour tout effacer</Maintenir>}
      </div>
    </>
  );
}
