import React from 'react';
import { MapPin } from 'lucide-react';
import { Carte, villesDe } from '../components/Dessins';
import { MajorRow } from '../components/cards';
import { Contacts } from '../components/Contacts';
import { Mot } from '../components/Mot';
import { motDuLieu } from '../content/mots';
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
        image={<Carte villes={villesDe(university?.ville)} point="#f2552c" className="h-full md:my-4 md:h-80" />}
        crumbs={[{ label: 'Universités', to: '/orientation/universites' }, ...(university ? [{ label: university.nom, to: urls.university(university.slug) }] : [])]}
      >
        {university?.ville && <p className="mt-6 flex items-center gap-2 text-xl font-semibold"><MapPin className="h-6 w-6 shrink-0" aria-hidden="true" />Université basée à {university.ville}</p>}
        <p className="mt-3"><Mot m={motDuLieu(s.nom)}>{`C’est quoi, ${{ faculte: 'une faculté', ecole: 'une école', institut: 'un institut', ufr: 'une UFR' }[motDuLieu(s.nom) as 'ecole']} ?`}</Mot></p>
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
