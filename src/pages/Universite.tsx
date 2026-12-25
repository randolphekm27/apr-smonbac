import React from 'react';
import { ArrowRight } from 'lucide-react';
import { Contacts } from '../components/Contacts';
import { Facts, Load, NotFound, PageHead, Photo, RichText, Section } from '../components/ui';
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
      <PageHead title={u.nom} intro={u.description} crumbs={[{ label: 'Universités', to: '/orientation/universites' }]} />
      <div className="wrap">
        <Photo src={u.banner_url || u.logo_url} sizes="(min-width: 1184px) 70rem, 100vw" className="mb-8 h-52 w-full md:h-80" />
        <Facts items={[['Création', u.annee_creation], ['Statut', u.statut], ['Écoles et instituts', schools.length || null], ['Campus', u.stats_campuses]]} />
        <div className="h-12" />

        <Section title="Écoles et instituts">
          {schools.length ? (
            <ul className="border-t">
              {schools.map((s) => (
                <li key={s.id} className="row grid items-center gap-x-6 gap-y-1 py-4 md:grid-cols-[1fr_auto_1.25rem] md:px-3">
                  <div className="min-w-0">
                    <h3><Link to={urls.school(u.slug, s.slug)} className="cover">{s.nom}</Link></h3>
                    {s.description && <p className="mt-1 line-clamp-2 max-w-3xl text-muted">{s.description}</p>}
                  </div>
                  <p className="text-[0.9375rem]">{plural(s.filieres?.length || 0, 'filière')}</p>
                  <ArrowRight className="hidden h-5 w-5 text-muted md:block" aria-hidden="true" />
                </li>
              ))}
            </ul>
          ) : <p className="text-muted">Les écoles de cet établissement ne sont pas encore renseignées.</p>}
        </Section>

        {(u.presentation || u.histoire) && (
          <Section title="Présentation">
            {u.presentation && <RichText text={u.presentation} />}
            {u.histoire && <><h3 className="mt-8 mb-3">Histoire</h3><RichText text={u.histoire} /></>}
          </Section>
        )}
        <Section title="Admission et frais">
          <RichText text={u.admission_info || "Dans les universités publiques, on entre par classement national sur le portail officiel, par concours, ou sur dossier pour une inscription payante."} />
          {u.frais_inscription_info && <><h3 className="mt-8 mb-3">Frais d’inscription</h3><RichText text={u.frais_inscription_info} /></>}
          <p className="mt-6"><Link to="/bourses" className="link">Comprendre les bourses et l’aide/FPP</Link></p>
        </Section>
        <Section title="Contact">
          <Contacts address={[u.adresse, u.ville].filter(Boolean).join(', ')} phone={u.contact_telephone} email={u.contact_email} site={u.site_web} />
        </Section>
      </div>
    </>
  );
}
