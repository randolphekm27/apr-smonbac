import React from 'react';
import { MapPin } from 'lucide-react';
import { villesDe } from '../components/Carte';
import { MajorRow } from '../components/cards';
import { Contacts } from '../components/Contacts';
import { Mot } from '../components/Mot';
import { motDuLieu } from '../content/mots';
import { Load, NotFound, PageHead, RichText, Section } from '../components/ui';
import { loadSchool, plural, useAsync } from '../lib/data';
import { domaineEcole, photoDomaine } from '../lib/photos';
import { urls, useTitle } from '../lib/router';

export default function Ecole({ slug }: { slug: string }) {
  const state = useAsync(() => loadSchool(slug), [slug]);
  useTitle(state.data?.school.nom ?? 'École');
  if (state.status !== 'ready') return <div className="wrap py-6 md:py-14"><Load fiche state={state} what="cette école">{() => null}</Load></div>;
  if (!state.data) return <NotFound what="Cette école" to="/orientation/universites" label="Voir les universités" />;
  const { school: s, university } = state.data;
  const majors = [...(s.filieres || [])].sort((a, b) => a.nom.localeCompare(b.nom, 'fr'));

  return (
    <>
      <PageHead
        title={s.nom}
        intro={s.description}
        photo={s.photo_couverture_url || photoDomaine(domaineEcole(s))}
        villes={villesDe(university?.ville)}
        crumbs={[{ label: 'Universités', to: '/orientation/universites' }, ...(university ? [{ label: university.nom, to: urls.university(university.slug) }] : [])]}
      >
        {university?.ville && <p className="mt-6 flex items-center gap-2 text-xl font-semibold"><MapPin className="h-6 w-6 shrink-0" aria-hidden="true" />Université basée à {university.ville}</p>}
        <p className="mt-3"><Mot m={motDuLieu(s.nom)}>{`C’est quoi, ${{ faculte: 'une faculté', ecole: 'une école', institut: 'un institut', ufr: 'une UFR' }[motDuLieu(s.nom) as 'ecole']} ?`}</Mot></p>
      </PageHead>
      <div className="wrap">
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
