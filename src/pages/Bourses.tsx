import React from 'react';
import { Check } from 'lucide-react';
import { OFFICIAL_PORTAL } from '../brand';
import { Mot } from '../components/Mot';
import { MoreLink, Notice, PageHead, Section } from '../components/ui';
import { PHOTOS } from '../lib/photos';
import { useTitle } from '../lib/router';

const REGIMES = [
  { title: 'Bourse', who: 'Les mieux classés de la filière.', pays: 'Rien. L’État te verse aussi une allocation.' },
  { title: 'Aide / FPP', who: 'Ceux classés juste après.', pays: 'Une partie. L’État paie le reste.' },
  { title: 'Titre payant', who: 'Les suivants, s’il reste des places.', pays: 'Tous les frais de l’école.' },
];
const ETAPES = [
  'Choisis trois filières sur le portail officiel.',
  'Tu es classé dans chaque filière selon ta moyenne.',
  'Regarde ton résultat, puis inscris-toi à l’université.',
];
const PIECES = ['Certificat de nationalité béninoise', 'Extrait d’acte de naissance', 'Attestation et relevé de notes du bac', 'Photos d’identité récentes', 'Certificat médical d’aptitude', 'Justificatif de domicile des parents ou tuteurs'];
const COOPERATION = [
  ['Maroc', 'Filières scientifiques, médicales et d’ingénierie'],
  ['Algérie', 'Filières scientifiques et technologiques'],
  ['Chine (bourses CSC)', 'Toutes disciplines'],
];

export default function Bourses() {
  useTitle('Bourses');
  return (
    <>
      <PageHead photo={PHOTOS.diplomes} title="Bourses et aides aux études" intro={<>La <Mot m="bourse">bourse</Mot> va aux mieux <Mot m="classement">classés</Mot> de chaque filière. Pas de dossier à déposer.</>} />
      <div className="wrap">
        <div className="grid gap-4 md:grid-cols-3">
          {REGIMES.map((r, i) => (
            <div key={r.title} className={`tone tone-${['emeraude', 'safran', 'corail'][i]} rounded-[1.75rem] p-6 md:p-8`}>
              <h2 className="text-3xl">{r.title}</h2>
              <p className="mt-5 font-bold">Qui l’obtient</p><p>{r.who}</p>
              <p className="mt-4 font-bold">Ce que tu paies</p><p>{r.pays}</p>
            </div>
          ))}
        </div>

        <Section title="Comment ça se passe" action={<MoreLink to="/filieres">Voir les places par filière</MoreLink>}>
          <ol className="grid gap-4 md:grid-cols-3">
            {ETAPES.map((e, i) => <li key={i} className="flex gap-4 text-xl leading-snug md:block"><span className="block font-display text-6xl leading-none font-bold text-accent-text md:mb-3">{i + 1}</span>{e}</li>)}
          </ol>
          <div className="mt-4">
            <Notice title="Changer de filière fait perdre la bourse">
              Après le classement, un changement de filière te fait perdre ta bourse ou ton aide. Les dates sont sur <a className="link" href={OFFICIAL_PORTAL.url} target="_blank" rel="noreferrer">{OFFICIAL_PORTAL.label}</a>.
            </Notice>
          </div>
        </Section>

        <Section title="Papiers à préparer">
          <p className="mb-4 max-w-2xl text-muted">Demandés presque partout. Vérifie la liste avec ton université.</p>
          <ul className="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">{PIECES.map((p) => <li key={p} className="flex items-start gap-3 py-1.5"><Check className="mt-0.5 h-6 w-6 shrink-0 text-accent-text" strokeWidth={3} aria-hidden="true" />{p}</li>)}</ul>
        </Section>

        <Section title="Étudier à l’étranger">
          <p className="mb-4 max-w-2xl text-muted">Le Bénin a des accords avec ces pays. Les places changent chaque année.</p>
          <dl className="grid gap-4 md:grid-cols-3">
            {COOPERATION.map(([pays, detail]) => <div key={pays}><dt className="font-display text-2xl font-bold">{pays}</dt><dd className="text-muted">{detail}</dd></div>)}
          </dl>
          <p className="mt-6 max-w-2xl">Pour t’informer, contacte la Direction des Bourses (DBAU) ou l’ambassade du pays.</p>
        </Section>
      </div>
    </>
  );
}
