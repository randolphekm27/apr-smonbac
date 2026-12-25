import React from 'react';
import { Facts, Load, NotFound, PageHead, Photo, RichText, SaveButton, ShareButton } from '../components/ui';
import { loadMajor, useAsync } from '../lib/data';
import { getDomainImage } from '../lib/domainImages';
import { Link, urls, useTitle } from '../lib/router';

const fcfa = (min?: number | null, max?: number | null) =>
  min ? `${min.toLocaleString('fr-FR')}${max ? ` à ${max.toLocaleString('fr-FR')}` : ''} FCFA` : null;

function Block({ title, children }: { title: string; children: React.ReactNode }) {
  return <div className="mt-8"><h3 className="mb-3">{title}</h3>{children}</div>;
}
const List = ({ items }: { items: string[] }) => (
  <ul className="flex flex-wrap gap-2">{items.map((v, i) => <li key={i} className="chip">{v}</li>)}</ul>
);
const Pending = ({ children }: { children: React.ReactNode }) => <p className="max-w-2xl text-muted">{children}</p>;

export default function Filiere({ slug }: { slug: string }) {
  const state = useAsync(() => loadMajor(slug), [slug]);
  useTitle(state.data?.major.nom ?? 'Filière');

  if (state.status !== 'ready') return <div className="wrap py-14"><Load state={state} what="cette filière">{() => null}</Load></div>;
  if (!state.data) return <NotFound what="Cette filière" to="/filieres" label="Voir toutes les filières" />;
  const { major: m, school, university } = state.data;
  const photo = m.photo_couverture_url || getDomainImage(school?.theme_color);
  const has = (list?: unknown[] | null): list is unknown[] => !!list?.length;

  const sections = [
    { id: 'presentation', label: 'Présentation' },
    { id: 'admission', label: 'Admission' },
    { id: 'programme', label: 'Programme' },
    { id: 'debouches', label: 'Débouchés' },
  ];
  const section = 'border-t py-10 md:py-12';

  return (
    <>
      <PageHead
        title={m.nom}
        crumbs={[
          { label: 'Filières', to: '/filieres' },
          ...(university ? [{ label: university.nom, to: urls.university(university.slug) }] : []),
          ...(school ? [{ label: school.nom, to: urls.school(university?.slug || '', school.slug) }] : []),
        ]}
      >
        <div className="mt-7 flex flex-wrap gap-3">
          <SaveButton item={{ kind: 'filiere', id: m.slug, title: m.nom, detail: [school?.nom, university?.nom].filter(Boolean).join(', ') }} />
          <ShareButton title={m.nom} />
        </div>
      </PageHead>

      <div className="wrap">
        <Facts items={[
          ['Mode d’entrée', m.mode_entree],
          ['Durée', m.duree_etudes],
          ['Places boursières', m.bourse?.toLocaleString('fr-FR')],
          ['Places aide/FPP', m.aide_fpp?.toLocaleString('fr-FR')],
        ]} />
        <p className="mt-3 text-[0.9375rem] text-muted">Quotas du Guide d’information universitaire 2025-2026.</p>
      </div>

      <nav aria-label="Dans cette page" className="sticky top-16 z-20 mt-8 border-y bg-bg">
        <ul className="wrap flex gap-6 overflow-x-auto">
          {sections.map((s) => (
            <li key={s.id}><a href={`#${s.id}`} className="flex min-h-12 items-center whitespace-nowrap hover:underline">{s.label}</a></li>
          ))}
        </ul>
      </nav>

      <div className="wrap">
        <section id="presentation" className={`grid gap-10 py-10 md:py-12 ${photo ? 'lg:grid-cols-[1fr_20rem]' : ''}`}>
          <div>
            <h2 className="mb-5">Présentation</h2>
            {m.description ? <RichText text={m.description} /> : <Pending>Description en cours de rédaction.</Pending>}
            {m.objectifs_pedagogiques && <Block title="Objectifs"><RichText text={m.objectifs_pedagogiques} /></Block>}
          </div>
          <Photo src={photo} sizes="(min-width: 1024px) 20rem, 100vw" className="aspect-[3/2] w-full self-start lg:aspect-[4/5]" />
        </section>

        <section id="admission" className={section}>
          <h2 className="mb-5">Admission</h2>
          {m.conditions_admission
            ? <RichText text={m.conditions_admission} />
            : <Pending>Les conditions détaillées sont à demander à l’établissement.</Pending>}
          {m.niveau_entree && <Block title="Niveau d’entrée"><p>{m.niveau_entree}</p></Block>}
          {has(m.bac_recommande) && <Block title="Séries de bac"><List items={m.bac_recommande} /></Block>}
          {has(m.matieres) && <Block title="Matières prises en compte"><List items={m.matieres} /></Block>}
          {m.cout_annuel_info && <Block title="Coût et financement"><RichText text={m.cout_annuel_info} /></Block>}
          <p className="mt-8"><Link to="/bourses" className="link">Comprendre bourse, aide/FPP et inscription payante</Link></p>
        </section>

        <section id="programme" className={section}>
          <h2 className="mb-5">Programme</h2>
          {m.programme_resume
            ? <RichText text={m.programme_resume} />
            : !has(m.cours_principaux) && <Pending>Le programme détaillé est à demander à l’établissement.</Pending>}
          {has(m.cours_principaux) && (
            <Block title="Cours principaux">
              <ul className="grid border-t sm:grid-cols-2 sm:gap-x-10">
                {m.cours_principaux.map((c, i) => (
                  <li key={i} className="flex justify-between gap-4 border-b py-3">
                    <span>{c.nom}</span>{c.semestre && <span className="shrink-0 text-muted">Semestre {c.semestre}</span>}
                  </li>
                ))}
              </ul>
            </Block>
          )}
          {has(m.cours_optionnels) && <Block title="Options"><List items={m.cours_optionnels.map((c) => c.nom)} /></Block>}
          {m.competences_visees && <Block title="Compétences visées"><RichText text={m.competences_visees} /></Block>}
          {has(m.projets_typiques) && (
            <Block title="Projets réalisés pendant la formation">
              <ul className="prose list-disc pl-5">{m.projets_typiques.map((p, i) => <li key={i}>{p}</li>)}</ul>
            </Block>
          )}
          {(m.stage_obligatoire || m.stage_duree || m.stages_possibles) && (
            <Block title="Stages">
              <p className="max-w-2xl">{[m.stage_obligatoire && 'Stage obligatoire.', m.stage_duree, m.stages_possibles].filter(Boolean).join(' ')}</p>
            </Block>
          )}
        </section>

        <section id="debouches" className={section}>
          <h2 className="mb-5">Débouchés</h2>
          {m.debouches ? <RichText text={m.debouches} /> : <Pending>Débouchés en cours de rédaction.</Pending>}
          {(m.salaire_debutant_min || m.salaire_5ans_min) && (
            <Block title="Salaires estimés">
              <dl className="cells max-w-2xl sm:grid-cols-2">
                {[['En début de carrière', fcfa(m.salaire_debutant_min, m.salaire_debutant_max)], ['Après 5 ans', fcfa(m.salaire_5ans_min, m.salaire_5ans_max)]]
                  .filter(([, v]) => v)
                  .map(([label, v]) => <div key={label} className="tile p-4"><dt className="text-muted">{label}</dt><dd className="mt-1 font-semibold">{v}</dd></div>)}
              </dl>
            </Block>
          )}
          {has(m.entreprises_cibles) && <Block title="Employeurs du domaine"><List items={m.entreprises_cibles} /></Block>}
          {m.poursuite_etudes && <Block title="Poursuite d’études"><RichText text={m.poursuite_etudes} /></Block>}
          {m.equivalence_internationale && <Block title="Équivalence internationale"><RichText text={m.equivalence_internationale} /></Block>}
        </section>

        <div className="mb-6 flex flex-col items-start justify-between gap-5 bg-accent p-6 text-on-accent md:flex-row md:items-center md:p-8">
          <p className="max-w-xl text-lg">Tu étudies ce domaine et tu construis quelque chose ? Montre-le aux autres étudiants.</p>
          <Link to="/projets/partager" className="btn shrink-0 border-encre bg-encre text-clair hover:border-clair hover:bg-clair hover:text-encre">Partager un projet</Link>
        </div>
      </div>
    </>
  );
}
