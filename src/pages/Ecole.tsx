import React from 'react';
import { MapPin } from 'lucide-react';
import { MajorRow } from '../components/cards';
import { Contacts } from '../components/Contacts';
import { Load, NotFound, PageHead, Photo, RichText, Section } from '../components/ui';
import { loadSchool, plural, useAsync } from '../lib/data';
import { urls, useTitle } from '../lib/router';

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
      >
        {university?.ville && <p className="chip mt-6 min-h-10 px-4"><MapPin className="h-4 w-4 shrink-0" aria-hidden="true" />Université basée à {university.ville}</p>}
      </PageHead>
      <div className="wrap">
        <Photo src={s.photo_couverture_url} sizes="(min-width: 1184px) 70rem, 100vw" className="h-44 w-full rounded-[2rem] md:h-72" />
        <Section title={majors.length ? plural(majors.length, 'filière') : 'Filières'}>
          {majors.length ? (
            <ul className="rows">{majors.map((m) => <MajorRow key={m.slug} major={m} as="h3" />)}</ul>
          ) : <p className="text-muted">Les filières de cette école ne sont pas encore renseignées.</p>}
        </Section>
        {s.histoire && <Section title="Histoire"><div className="card p-6 md:p-10"><RichText text={s.histoire} /></div></Section>}
        <Section title="Contact"><Contacts address={s.contact_adresse} phone={s.contact_telephone} email={s.contact_email} /></Section>
      </div>
    </>
  );
}
