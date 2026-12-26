import React from 'react';
import { Award, Clock, DoorOpen, GraduationCap, HandCoins, MapPin, School as SchoolIcon, TrendingUp } from 'lucide-react';
import { Facts, Load, NotFound, PageHead, Photo, ProjectBanner, RichText, SaveButton, ShareButton } from '../components/ui';
import { loadMajor, useAsync } from '../lib/data';
import { parseDebouches } from '../lib/debouches';
import { domaineDe, sigleUniversite } from '../lib/domaines';
import { Link, urls, useTitle } from '../lib/router';

const fcfa = (min?: number | null, max?: number | null) =>
  min ? `${min.toLocaleString('fr-FR')}${max ? ` à ${max.toLocaleString('fr-FR')}` : ''} FCFA` : null;

function Block({ title, children }: { title: string; children: React.ReactNode }) {
  return <div className="mt-8 first:mt-0"><h3 className="mb-3">{title}</h3>{children}</div>;
}
const List = ({ items }: { items: string[] }) => (
  <ul className="flex flex-wrap gap-2">{items.map((v, i) => <li key={i} className="chip">{v}</li>)}</ul>
);
const Card = ({ children }: { children: React.ReactNode }) => <div className="max-w-4xl">{children}</div>;
const Pending = ({ children }: { children: React.ReactNode }) => <p className="max-w-2xl text-muted">{children}</p>;

export default function Filiere({ slug }: { slug: string }) {
  const state = useAsync(() => loadMajor(slug), [slug]);
  useTitle(state.data?.major.nom ?? 'Filière');

  if (state.status !== 'ready') return <div className="wrap py-14"><Load state={state} what="cette filière">{() => null}</Load></div>;
  if (!state.data) return <NotFound what="Cette filière" to="/filieres" label="Voir toutes les filières" />;
  const { major: m, school, university } = state.data;
  const has = (list?: unknown[] | null): list is unknown[] => !!list?.length;
  const d = m.debouches ? parseDebouches(m.debouches) : null;
  const lieu = school?.ville || (university?.ville && `Université basée à ${university.ville}`);

  const sections = [
    { id: 'presentation', label: 'Présentation' },
    { id: 'debouches', label: 'Métiers' },
    { id: 'admission', label: 'Admission' },
    { id: 'programme', label: 'Programme' },
  ];

  return (
    <>
      <PageHead
        title={m.nom}
        domaine={domaineDe(m.nom)}
        crumbs={[{ label: 'Filières', to: '/filieres' }, ...(university ? [{ label: sigleUniversite(university.slug), to: urls.university(university.slug) }] : [])]}
      >
        <ul className="mt-6 space-y-2 text-xl">
          {school && (
            <li className="flex items-start gap-2.5">
              <SchoolIcon className="mt-1 h-5 w-5 shrink-0" aria-hidden="true" />
              <Link to={urls.school(university?.slug || '', school.slug)} className="font-semibold underline underline-offset-4 hover:decoration-2">{school.nom}</Link>
            </li>
          )}
          {lieu && <li className="flex items-start gap-2.5"><MapPin className="mt-1 h-5 w-5 shrink-0" aria-hidden="true" />{lieu}</li>}
        </ul>
        <div className="mt-8 flex flex-wrap gap-3">
          <SaveButton item={{ kind: 'filiere', id: m.slug, title: m.nom, detail: [school?.nom, university?.nom].filter(Boolean).join(', ') }} />
          <ShareButton title={m.nom} />
        </div>
      </PageHead>

      <div className="wrap">
        <Facts items={[
          ['Mode d’entrée', m.mode_entree, DoorOpen],
          ['Durée', m.duree_etudes, Clock],
          ['Places boursières', m.bourse?.toLocaleString('fr-FR'), Award],
          ['Places aide/FPP', m.aide_fpp?.toLocaleString('fr-FR'), HandCoins],
        ]} />
        <p className="mt-4 text-base text-muted">Quotas du Guide d’information universitaire 2025-2026.</p>
      </div>

      <nav aria-label="Dans cette page" className="sticky top-18 z-20 mt-8 bg-bg">
        <ul className="wrap noscroll flex gap-4 md:gap-7 overflow-x-auto">
          {sections.map((s) => (
            <li key={s.id}><a href={`#${s.id}`} className="flex min-h-13 items-center font-bold whitespace-nowrap decoration-accent decoration-[3px] underline-offset-[0.45em] hover:underline focus-visible:outline-offset-[-3px]">{s.label}</a></li>
          ))}
        </ul>
      </nav>

      <div className="wrap">
        <section id="presentation" className="pt-10">
          <h2 className="mb-5">Présentation</h2>
          <div className={m.photo_couverture_url || d?.pourQui ? 'grid gap-10 lg:grid-cols-[1.35fr_1fr] lg:gap-16' : ''}>
            <Card>
              {m.description ? <RichText text={m.description} fold={2} /> : <Pending>Description en cours de rédaction.</Pending>}
              {m.objectifs_pedagogiques && <Block title="Objectifs"><RichText text={m.objectifs_pedagogiques} /></Block>}
            </Card>
            <div className="flex flex-col gap-4 empty:hidden">
              <Photo src={m.photo_couverture_url} sizes="(min-width: 1024px) 23rem, 100vw" className="h-60 w-full rounded-[1.75rem]" />
              {d?.pourQui && (
                <div>
                  <h3 className="text-accent-text">Pour qui ?</h3>
                  <p className="mt-2 font-display text-2xl leading-snug font-bold tracking-tight md:text-3xl md:leading-snug">{d.pourQui}</p>
                </div>
              )}
            </div>
          </div>
        </section>

        <section id="debouches" className="pt-16">
          <h2 className="mb-5">Ce que tu peux devenir</h2>
          {!d && <Pending>Débouchés en cours de rédaction.</Pending>}
          {d && (
            <>
              {d.secteur && (
                <div className="tone tone-safran rounded-[1.75rem] p-6 md:p-10">
                  <h3>Le secteur qui recrute le plus</h3><p className="mt-2 max-w-4xl font-display text-2xl leading-snug font-bold md:text-3xl md:leading-snug">{d.secteur}</p>
                </div>
              )}
              {has(d.intro) && <div className="mt-4"><Card><RichText text={d.intro.join('\n')} /></Card></div>}
              {has(d.metiers) && (
                <ul className="mt-10 grid gap-9">
                  {d.metiers.map((x, i) => <li key={i} className="grid gap-x-12 gap-y-1 md:grid-cols-[1fr_1.5fr]"><h3 className="text-2xl font-extrabold tracking-tight text-accent-text md:text-3xl md:leading-tight">{x.titre}</h3><RichText text={x.texte} /></li>)}
                </ul>
              )}
              {has(d.suite) && (
                <div className="mt-12 grid gap-4 md:grid-cols-2">
                  {d.suite.map((x, i) => <div key={i} className="card p-6 md:p-8">{/^poursuivre/i.test(x.titre) ? <GraduationCap className="mb-4 h-7 w-7 text-accent-text" aria-hidden="true" /> : <TrendingUp className="mb-4 h-7 w-7 text-accent-text" aria-hidden="true" />}<h3 className="mb-2">{x.titre}</h3><RichText text={x.texte} /></div>)}
                </div>
              )}
            </>
          )}
          {(m.salaire_debutant_min || m.salaire_5ans_min || has(m.entreprises_cibles) || m.poursuite_etudes || m.equivalence_internationale) && (
            <div className="mt-4"><Card>
              {(m.salaire_debutant_min || m.salaire_5ans_min) && (
                <Block title="Salaires estimés">
                  <dl className="grid max-w-2xl gap-3 sm:grid-cols-2">
                    {[['En début de carrière', fcfa(m.salaire_debutant_min, m.salaire_debutant_max)], ['Après 5 ans', fcfa(m.salaire_5ans_min, m.salaire_5ans_max)]]
                      .filter(([, v]) => v)
                      .map(([label, v]) => <div key={label} className="rounded-2xl bg-bg p-4"><dt className="text-muted">{label}</dt><dd className="mt-1 font-semibold">{v}</dd></div>)}
                  </dl>
                </Block>
              )}
              {has(m.entreprises_cibles) && <Block title="Employeurs du domaine"><List items={m.entreprises_cibles} /></Block>}
              {m.poursuite_etudes && <Block title="Poursuite d’études"><RichText text={m.poursuite_etudes} /></Block>}
              {m.equivalence_internationale && <Block title="Équivalence internationale"><RichText text={m.equivalence_internationale} /></Block>}
            </Card></div>
          )}
        </section>

        <section id="admission" className="pt-16">
          <h2 className="mb-5">Comment y entrer</h2>
          <Card>
            {m.conditions_admission
              ? <RichText text={m.conditions_admission} />
              : <Pending>Les conditions détaillées sont à demander à l’établissement.</Pending>}
            {m.niveau_entree && <Block title="Niveau d’entrée"><p>{m.niveau_entree}</p></Block>}
            {has(m.bac_recommande) && <Block title="Séries de bac"><List items={m.bac_recommande} /></Block>}
            {has(m.matieres) && <Block title="Matières prises en compte"><List items={m.matieres} /></Block>}
            {m.cout_annuel_info && <Block title="Coût et financement"><RichText text={m.cout_annuel_info} /></Block>}
            <p className="mt-8"><Link to="/bourses" className="link">Comprendre bourse, aide/FPP et inscription payante</Link></p>
          </Card>
        </section>

        <section id="programme" className="pt-16">
          <h2 className="mb-5">Ce que tu vas apprendre</h2>
          <Card>
            {m.programme_resume
              ? <RichText text={m.programme_resume} fold={3} />
              : !has(m.cours_principaux) && <Pending>Le programme détaillé est à demander à l’établissement.</Pending>}
            {has(m.cours_principaux) && (
              <Block title="Cours principaux">
                <ul className="grid gap-2 sm:grid-cols-2">
                  {m.cours_principaux.map((c, i) => (
                    <li key={i} className="flex justify-between gap-4 rounded-2xl bg-bg px-4 py-3">
                      <span>{c.nom}</span>{c.semestre && <span className="shrink-0 text-muted">Semestre {c.semestre}</span>}
                    </li>
                  ))}
                </ul>
              </Block>
            )}
            {has(m.cours_optionnels) && <Block title="Options"><List items={m.cours_optionnels.map((c) => c.nom)} /></Block>}
            {m.competences_visees && <Block title="Ce que tu sauras faire"><RichText text={m.competences_visees} fold={4} /></Block>}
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
          </Card>
        </section>

        <div className="h-4" />
        <ProjectBanner>Tu étudies ce domaine et tu construis quelque chose ? Montre-le aux autres étudiants.</ProjectBanner>
      </div>
    </>
  );
}
