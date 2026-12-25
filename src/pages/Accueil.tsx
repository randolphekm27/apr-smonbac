import React, { useState } from 'react';
import { ArrowRight, Search } from 'lucide-react';
import { BRAND } from '../brand';
import { MoreLink, Photo, Section } from '../components/ui';
import { IDEAS } from '../content/ideas';
import { loadMajors, loadUniversities, plural, useAsync } from '../lib/data';
import { loadProjects } from '../lib/projects';
import { Link, navigate, urls, useTitle } from '../lib/router';
import { IdeaTile, ProjectTile } from './Projets';

const MARCHES = [
  { to: '/filieres', title: 'Choisir', text: 'Compare les filières selon ta série de bac, le mode d’entrée et les places.', cta: 'Voir les filières', offset: 'lg:mt-36 bg-sauge text-encre' },
  { to: '/bourses', title: 'Financer', text: 'Comprends la bourse, l’aide/FPP et l’inscription payante avant de faire tes vœux.', cta: 'Voir les bourses', offset: 'lg:mt-24 bg-terre text-clair' },
  { to: '/stages', title: 'Pratiquer', text: 'Prépare ton premier CV et trouve où demander un stage.', cta: 'Préparer un stage', offset: 'lg:mt-12 bg-encre text-clair' },
  { to: '/projets', title: 'Créer', text: 'Partage ce que tu construis, trouve des équipiers ou pars d’une idée déjà prête.', cta: 'Voir les projets', offset: 'bg-accent text-on-accent' },
];

export default function Accueil() {
  useTitle();
  const [query, setQueryText] = useState('');
  const majors = useAsync(loadMajors, []);
  const universities = useAsync(loadUniversities, []);
  const projects = useAsync(() => loadProjects(3), []);

  return (
    <>
      <section className="wrap pt-12 pb-14 md:pt-20 md:pb-20">
        <h1 className="max-w-4xl text-[clamp(2.4rem,9vw,5.5rem)]"><span className="block">Choisis ta voie. </span><span className="block">Lance ton projet.</span></h1>
        <p className="mt-6 max-w-2xl text-lg text-muted md:text-xl">
          {BRAND.name} aide les élèves et les étudiants du Bénin à trouver leur filière, à la financer, puis à construire quelque chose avec ce qu’ils apprennent.
        </p>
        <form
          role="search"
          className="mt-9 flex max-w-2xl flex-col gap-3 sm:flex-row"
          onSubmit={(e) => { e.preventDefault(); navigate(`/filieres${query.trim() ? `?q=${encodeURIComponent(query.trim())}` : ''}`); }}
        >
          <label htmlFor="recherche-accueil" className="sr-only">Rechercher une filière ou une école</label>
          <div className="relative grow">
            <Search className="pointer-events-none absolute top-1/2 left-4 h-5 w-5 -translate-y-1/2 text-muted" aria-hidden="true" />
            <input id="recherche-accueil" type="search" className="field h-14 pl-12" placeholder="Informatique, droit, EPAC…" value={query} onChange={(e) => setQueryText(e.target.value)} />
          </div>
          <button type="submit" className="btn btn-full h-14 px-7">Trouver ma filière</button>
        </form>
      </section>

      {/* Les quatre marches montent vers la droite : c'est le tremplin */}
      <section aria-label="Les quatre étapes" className="wrap pb-16 md:pb-24">
        <ol className="grid lg:grid-cols-4">
          {MARCHES.map((m, i) => (
            <li key={m.to} className={`relative lg:flex lg:flex-col ${m.offset}`}>
              <div className="flex h-full flex-col p-6">
                <h2 className="text-2xl"><span className="mr-3">{i + 1}</span>{m.title}</h2>
                <p className="mt-2 mb-5">{m.text}</p>
                <Link to={m.to} className="cover link mt-auto inline-flex items-center gap-2 font-semibold">
                  {m.cta} <ArrowRight className="h-4 w-4" aria-hidden="true" />
                </Link>
              </div>
            </li>
          ))}
        </ol>
      </section>

      <div className="wrap">
        {projects.data?.length ? (
          <Section title="Ils se lancent" action={<MoreLink to="/projets">Tous les projets</MoreLink>}>
            <div className="cells md:grid-cols-3">{projects.data.map((p) => <ProjectTile key={p.id} project={p} />)}</div>
          </Section>
        ) : (
          <Section title="Des idées à lancer près de chez toi" action={<MoreLink to="/projets/idees">Toutes les idées</MoreLink>}>
            <div className="cells md:grid-cols-3">{IDEAS.slice(0, 3).map((idea) => <IdeaTile key={idea.slug} idea={idea} />)}</div>
          </Section>
        )}
        <div className="mb-14 flex flex-col items-start justify-between gap-5 bg-accent p-6 text-on-accent md:flex-row md:items-center md:p-8">
          <p className="max-w-xl text-lg">Tu as une idée ou un projet en route ? Présente-le en quelques minutes, sans créer de compte.</p>
          <Link to="/projets/partager" className="btn shrink-0 border-encre bg-encre text-clair hover:border-clair hover:bg-clair hover:text-encre">Partager un projet</Link>
        </div>

        {!!universities.data?.length && (
          <Section title="Où étudier" action={<MoreLink to="/orientation/universites">Toutes les universités</MoreLink>}>
            <ul className="grid gap-x-6 sm:grid-cols-2 lg:grid-cols-4">
              {universities.data.slice(0, 4).map((u) => (
                <li key={u.id} className="relative border-t border-edge pt-3 pb-3">
                  <Photo src={u.banner_url || u.logo_url} sizes="(min-width: 1024px) 18rem, (min-width: 640px) 50vw, 100vw" className="aspect-[4/3] w-full" />
                  <h3 className="py-3"><Link to={urls.university(u.slug)} className="cover hover:underline">{u.nom}</Link></h3>
                </li>
              ))}
            </ul>
          </Section>
        )}

        <Section title="D’où viennent les informations">
          <p className="max-w-3xl text-lg text-muted">
            {majors.data?.length ? `Les ${plural(majors.data.length, 'fiche')} filière ` : 'Les fiches filière '}
            s’appuient sur le Guide d’information universitaire 2025-2026 du ministère : conditions d’entrée, quotas de bourses et places aide/FPP. Les projets sont relus avant d’être publiés.
          </p>
        </Section>
      </div>
    </>
  );
}
