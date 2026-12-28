import React, { useState } from 'react';
import { Mot } from '../components/Mot';
import { Load, Notice, PageHead, Section } from '../components/ui';
import { OFFICIAL_PORTAL } from '../brand';
import { loadMajors, MajorSummary, matches, plural, useAsync } from '../lib/data';
import { PHOTOS } from '../lib/photos';
import { Link, urls, useTitle } from '../lib/router';

export default function Concours() {
  useTitle('Concours');
  const [q, setQ] = useState('');
  const state = useAsync(loadMajors, []);
  return (
    <>
      <PageHead photo={PHOTOS.examen} title="Filières sur concours" intro={<>Pour ces filières, tu passes un <Mot m="concours">concours</Mot> : des épreuves où seuls les meilleurs sont pris.</>} />
      <div className="wrap">
        <Notice title="Où trouver les dates ?">
          Elles changent chaque année. Tu choisis tes filières sur <a className="link" href={OFFICIAL_PORTAL.url} target="_blank" rel="noreferrer">{OFFICIAL_PORTAL.label}</a>, puis tu t’inscris au concours auprès de l’établissement ou sur e-Services Bénin.
        </Notice>
        <div className="py-8">
          <Load state={state} what="les concours">
            {(majors) => {
              const groups = new Map<string, MajorSummary[]>();
              majors
                .filter((m) => m.mode_entree === 'Concours' && (!q.trim() || matches(q, m.nom, m.school?.nom, m.university?.nom)))
                .forEach((m) => groups.set(m.school?.slug || '', [...(groups.get(m.school?.slug || '') || []), m]));
              return (
                <>
                  <label className="mb-6 block max-w-xl">
                    <span className="mb-1.5 block text-[0.9375rem] font-semibold">Rechercher une école ou une filière</span>
                    <input type="search" className="field" value={q} onChange={(e) => setQ(e.target.value)} />
                  </label>
                  {!groups.size && <p role="status" className="text-muted">Aucun concours ne correspond. Essaie un autre mot.</p>}
                  {[...groups].map(([slug, list]) => (
                    <section key={slug} className="card mb-4 grid gap-x-10 gap-y-5 p-5 md:p-8 lg:grid-cols-[1fr_1.4fr]">
                      <div>
                        <h2 className="text-2xl">
                          {list[0].school ? <Link to={urls.school(list[0].university?.slug || '', slug)} className="hover:underline">{list[0].school.nom}</Link> : 'Autres filières'}
                        </h2>
                        <p className="mt-1 text-muted">{list[0].university?.nom}</p>
                      </div>
                      <ul className="grid content-start gap-2">
                        {list.map((m) => (
                          <li key={m.slug} className="relative flex flex-wrap items-center justify-between gap-x-4 rounded-2xl bg-bg px-4 py-3.5 transition-colors hover:bg-soft has-[.cover:focus-visible]:outline-3 has-[.cover:focus-visible]:outline-accent-text">
                            <Link to={urls.major(m.slug)} className="cover font-semibold">{m.nom}</Link>
                            <span className="shrink-0 text-[0.9375rem] text-muted">{m.bourse ? plural(m.bourse, 'bourse') : 'Quota à confirmer'}</span>
                          </li>
                        ))}
                      </ul>
                    </section>
                  ))}
                </>
              );
            }}
          </Load>
        </div>
        <Section title="Bien se préparer">
          <div className="card p-6 md:p-8"><div className="prose">
            <p>Rassemble tes papiers dès la publication des résultats du bac : certificat de nationalité, relevés de notes, extrait de naissance.</p>
            <p>Les dates d’épreuves et la liste des pièces sont publiées par le ministère de l’Enseignement supérieur et par chaque établissement. Ce sont les seules sources définitives.</p>
          </div></div>
        </Section>
      </div>
    </>
  );
}
