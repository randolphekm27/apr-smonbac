import React from 'react';
import { Building2, CalendarDays, GraduationCap, Landmark, MapPin } from 'lucide-react';
import { Carte, villesDe } from '../components/Dessins';
import { Contacts } from '../components/Contacts';
import { Mot } from '../components/Mot';
import { Facts, Go, Load, NotFound, PageHead, Photo, RichText, Section } from '../components/ui';
import { loadUniversity, plural, useAsync } from '../lib/data';
import { Link, urls, useTitle } from '../lib/router';

export default function Universite({ slug }: { slug: string }) {
  const state = useAsync(() => loadUniversity(slug), [slug]);
  useTitle(state.data?.university.nom ?? 'Université');
  if (state.status !== 'ready') return <div className="wrap py-14"><Load state={state} what="cette université">{() => null}</Load></div>;
  if (!state.data) return <NotFound what="Cette université" to="/orientation/universites" label="Voir les universités" />;
  const { university: u, schools } = state.data;

  return (
    <>
      <PageHead title={u.nom} intro={u.description} crumbs={[{ label: 'Universités', to: '/orientation/universites' }]} image={<Carte villes={villesDe(u.ville)} point="#f2552c" className="h-full md:my-4 md:h-80" />} />
      <div className="wrap">
        <Photo src={u.banner_url || u.logo_url} sizes="(min-width: 1184px) 70rem, 100vw" className="mb-4 h-52 w-full rounded-[2rem] md:h-80" />
        <Facts items={[['Création', u.annee_creation, CalendarDays], ['Ville', u.ville, MapPin], ['Statut', u.statut, Landmark], ['Écoles et instituts', schools.length || null, GraduationCap], ['Campus', u.stats_campuses !== u.ville && u.stats_campuses, Building2]]} />

        <Section title="Écoles et instituts">
          <p className="-mt-3 mb-6 max-w-2xl text-xl leading-snug">Tu t’inscris dans l’une d’elles, selon ta filière. Une <Mot m="faculte">faculté</Mot>, une <Mot m="ecole">école</Mot> et un <Mot m="institut">institut</Mot> ne fonctionnent pas pareil.</p>
          {schools.length ? (
            <ul className="grid gap-4 md:grid-cols-2">
              {schools.map((s) => (
                <li key={s.id} className="card flex flex-col p-6 md:p-7">
                  <div className="mb-5">
                    <h3><Link to={urls.school(u.slug, s.slug)} className="cover">{s.nom}</Link></h3>
                    {s.description && <p className="mt-1 line-clamp-3 text-muted">{s.description}</p>}
                  </div>
                  <div className="mt-auto flex items-center justify-between gap-3">
                    <span className="font-semibold">{plural(s.filieres?.length || 0, 'filière')}</span>
                    <Go />
                  </div>
                </li>
              ))}
            </ul>
          ) : <p className="text-muted">Les écoles de cet établissement ne sont pas encore renseignées.</p>}
        </Section>

        {(u.presentation || u.histoire) && (
          <Section title="Présentation">
            <div className="card p-6 md:p-10">
            {u.presentation && <RichText text={u.presentation} />}
            {u.histoire && <><h3 className="mt-8 mb-3">Histoire</h3><RichText text={u.histoire} /></>}
            </div>
          </Section>
        )}
        <Section title="Admission et frais">
          <div className="card p-6 md:p-10">
          <RichText text={u.admission_info || "Dans les universités publiques, on entre par classement national sur le portail officiel, par concours, ou sur dossier pour une inscription payante."} />
          {u.frais_inscription_info && <><h3 className="mt-8 mb-3">Frais d’inscription</h3><RichText text={u.frais_inscription_info} /></>}
          <p className="mt-6"><Link to="/bourses" className="link">Comprendre les bourses et l’aide/FPP</Link></p>
          </div>
        </Section>
        <Section title="Contact">
          <Contacts address={[u.adresse, u.ville].filter(Boolean).join(', ')} phone={u.contact_telephone} email={u.contact_email} site={u.site_web} />
        </Section>
      </div>
    </>
  );
}
