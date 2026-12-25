import React from 'react';
import { Check } from 'lucide-react';
import { OFFICIAL_PORTAL } from '../brand';
import { MoreLink, Notice, PageHead, Section } from '../components/ui';
import { useTitle } from '../lib/router';

const REGIMES = [
  { title: 'Bourse', who: 'Les mieux classés de la filière, dans la limite du quota.', pays: 'Études gratuites, plus une allocation versée par l’État.' },
  { title: 'Aide / FPP', who: 'Les candidats classés juste après les boursiers.', pays: 'Formation partiellement payante : l’État prend en charge une partie de la scolarité.' },
  { title: 'Titre payant', who: 'Les candidats au-delà des deux quotas, s’il reste des places.', pays: 'Tu paies les frais fixés par l’établissement.' },
];
const ETAPES = [
  'Après le bac, tu choisis trois filières sur le portail officiel.',
  'Tu es classé automatiquement, filière par filière, selon ta moyenne et les coefficients de ta série.',
  'Le résultat est publié sur le portail, puis tu t’inscris à l’université concernée.',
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
      <PageHead title="Bourses et aides aux études" intro="Au Bénin, les bourses publiques sont attribuées par classement national après le bac, filière par filière. Il n’y a pas de dossier séparé à déposer." />
      <div className="wrap">
        <div className="grid gap-4 md:grid-cols-3">
          {REGIMES.map((r, i) => (
            <div key={r.title} className="card p-6 md:p-8">
              <h2 className={`tone tone-${['emeraude', 'safran', 'corail'][i]} -mx-2 -mt-2 inline-block rounded-full px-5 py-2 text-2xl md:-mx-3`}>{r.title}</h2>
              <p className="mt-4 text-muted">Qui l’obtient</p><p>{r.who}</p>
              <p className="mt-4 text-muted">Ce que tu paies</p><p>{r.pays}</p>
            </div>
          ))}
        </div>

        <Section title="Comment ça se passe" action={<MoreLink to="/filieres">Voir les quotas par filière</MoreLink>}>
          <ol className="grid gap-4 md:grid-cols-3">
            {ETAPES.map((e, i) => <li key={i} className="card p-6"><span className="mb-4 flex h-10 w-10 items-center justify-center rounded-full bg-accent font-display text-lg font-bold text-white">{i + 1}</span>{e}</li>)}
          </ol>
          <div className="mt-4">
            <Notice title="Changer de filière fait perdre la bourse">
              D’après le guide officiel, tout changement de filière après le classement entraîne la perte de la bourse ou de l’aide/FPP. Les dates d’ouverture sont annoncées sur <a className="link" href={OFFICIAL_PORTAL.url} target="_blank" rel="noreferrer">{OFFICIAL_PORTAL.label}</a>.
            </Notice>
          </div>
        </Section>

        <Section title="Papiers à préparer">
          <p className="mb-4 max-w-2xl text-muted">La liste exacte est à confirmer avec l’université, mais ces pièces sont presque toujours demandées.</p>
          <ul className="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">{PIECES.map((p) => <li key={p} className="card flex items-center gap-3 p-4"><Check className="h-6 w-6 shrink-0 rounded-full bg-soft p-1 text-accent-text" strokeWidth={3} aria-hidden="true" />{p}</li>)}</ul>
        </Section>

        <Section title="Étudier à l’étranger">
          <p className="mb-4 max-w-2xl text-muted">Le Bénin a des accords de coopération avec plusieurs pays. Les places et les conditions changent chaque année.</p>
          <dl className="grid gap-4 md:grid-cols-3">
            {COOPERATION.map(([pays, detail]) => <div key={pays} className="card p-6"><dt className="font-display text-xl font-bold">{pays}</dt><dd className="text-muted">{detail}</dd></div>)}
          </dl>
          <p className="mt-6 max-w-2xl">Pour les modalités à jour, contacte la Direction des Bourses et Aides Universitaires (DBAU) du MESRS ou l’ambassade du pays.</p>
        </Section>
      </div>
    </>
  );
}
