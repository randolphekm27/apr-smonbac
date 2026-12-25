import React from 'react';
import { ArrowRight } from 'lucide-react';
import { Contacts } from '../components/Contacts';
import { Load, NotFound, PageHead, Photo, RichText, Section } from '../components/ui';
import { loadSchool, plural, useAsync } from '../lib/data';
import { getDomainImage } from '../lib/domainImages';
import { Link, urls, useTitle } from '../lib/router';

export default function Ecole({ slug }: { slug: string }) {
  const state = useAsync(() => loadSchool(slug), [slug]);
  useTitle(state.data?.school.nom ?? 'École');
  if (state.status !== 'ready') return <div className="wrap py-14"><Load state={state} what="cette école">{() => null}</Load></div>;
  if (!state.data) return <NotFound what="Cette école" to="/orientation/universites" label="Voir les universités" />;
  const { school: s, university } = state.data;
  const majors = [...(s.filieres || [])].sort((a, b) => a.nom.localeCompare(b.nom, 'fr'));

  return (
    <>
      <PageHead
        title={s.nom}
        intro={s.description}
        crumbs={[{ label: 'Universités', to: '/orientation/universites' }, ...(university ? [{ label: university.nom, to: urls.university(university.slug) }] : [])]}
      />
      <div className="wrap">
        <Photo src={s.photo_couverture_url || getDomainImage(s.theme_color)} sizes="(min-width: 1184px) 70rem, 100vw" className="mb-12 h-44 w-full md:h-64" />
        <Section title={majors.length ? plural(majors.length, 'filière') : 'Filières'}>
          {majors.length ? (
            <ul className="border-t">
              {majors.map((m) => (
                <li key={m.slug} className="row grid items-center gap-x-6 gap-y-2 py-4 md:grid-cols-[1fr_auto_1.25rem] md:px-3">
                  <h3><Link to={urls.major(m.slug)} className="cover">{m.nom}</Link></h3>
                  <ul className="flex flex-wrap gap-2">
                    {m.duree_etudes && <li className="chip">{m.duree_etudes}</li>}
                    {m.mode_entree && <li className="chip">{m.mode_entree}</li>}
                    {!!m.bourse && <li className="chip">{plural(m.bourse, 'bourse')}</li>}
                  </ul>
                  <ArrowRight className="hidden h-5 w-5 text-muted md:block" aria-hidden="true" />
                </li>
              ))}
            </ul>
          ) : <p className="text-muted">Les filières de cette école ne sont pas encore renseignées.</p>}
        </Section>
        {s.histoire && <Section title="Histoire"><RichText text={s.histoire} /></Section>}
        <Section title="Contact"><Contacts address={s.contact_adresse} phone={s.contact_telephone} email={s.contact_email} /></Section>
      </div>
    </>
  );
}
