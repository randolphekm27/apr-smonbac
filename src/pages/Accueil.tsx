import React, { useState } from 'react';
import { Award, BookOpen, Briefcase, Check, GraduationCap, Search, Trophy } from 'lucide-react';
import { DomainTile, UniversityCard } from '../components/cards';
import { MoreLink, ProjectBanner, Section } from '../components/ui';
import { IDEAS } from '../content/ideas';
import { loadMajors, loadUniversities, useAsync } from '../lib/data';
import { DomaineEtude, DOMAINES_ETUDE } from '../lib/domaines';
import { loadProjects } from '../lib/projects';
import { Link, navigate, useTitle } from '../lib/router';
import { IdeaTile, ProjectTile } from './Projets';

// Exemple tiré de la fiche « Sécurité Informatique »
const MARCHES = [
  { label: 'Ton bac', value: 'Série C', width: 'w-[64%]', height: 'xl:h-[34%]', tone: 'bg-[#2a33c4]' },
  { label: 'Ton école', value: 'IFRI, à l’UAC', width: 'w-[76%]', height: 'xl:h-[54%]', tone: 'bg-[#14173f]' },
  { label: 'Ta filière', value: 'Sécurité informatique', width: 'w-[88%]', height: 'xl:h-[74%]', tone: 'bg-[#dfe1ff] text-[#14173f]' },
  { label: 'Ton métier', value: 'Expert en cybersécurité', width: 'w-full', height: 'xl:h-[94%]', tone: 'bg-safran text-[#14173f]' },
];
const FREQUENTES = ['Informatique', 'Médecine', 'Droit', 'Génie civil', 'Gestion'];
const RUBRIQUES = [
  { to: '/filieres', icon: BookOpen, title: 'Filières', text: 'Ce qu’on y étudie, et pour devenir quoi', tone: 'indigo' },
  { to: '/orientation/universites', icon: GraduationCap, title: 'Universités', text: 'Les écoles et leurs formations', tone: 'corail' },
  { to: '/concours', icon: Trophy, title: 'Concours', text: 'Les filières qui recrutent sur épreuves', tone: 'safran' },
  { to: '/bourses', icon: Award, title: 'Bourses', text: 'Qui paie quoi, et comment être classé', tone: 'emeraude' },
  { to: '/stages', icon: Briefcase, title: 'Stages et CV', text: 'Ton premier CV, prêt à imprimer', tone: 'nuit' },
];
const REPONSES = [
  ['Ce que tu vas apprendre', 'Les matières, le déroulé des années et ce que tu sauras faire à la sortie.'],
  ['Si tu peux y entrer', 'Les séries de bac acceptées, classement ou concours, et les matières qui comptent.'],
  ['Ce que ça coûte', 'Le nombre de places boursières et de places aide/FPP de la filière.'],
  ['Ce que tu peux devenir', 'Les métiers un par un, le secteur qui recrute et les études possibles ensuite.'],
];

export default function Accueil() {
  useTitle();
  const [query, setQueryText] = useState('');
  const majors = useAsync(loadMajors, []);
  const universities = useAsync(loadUniversities, []);
  const projects = useAsync(() => loadProjects(3), []);

  const counts = new Map<DomaineEtude, number>();
  majors.data?.forEach((m) => counts.set(m.domaine, (counts.get(m.domaine) || 0) + 1));
  const stats: [number, string][] = majors.data?.length ? [
    [majors.data.length, 'filières détaillées'],
    [new Set(majors.data.map((m) => m.school?.slug).filter(Boolean)).size, 'écoles et instituts'],
    [majors.data.filter((m) => m.mode_entree === 'Concours').length, 'filières sur concours'],
    [majors.data.reduce((n, m) => n + (m.bourse || 0), 0), 'places boursières'],
  ] : [];

  return (
    <>
      <div className="wrap pt-3">
        <section className="panel grid gap-x-10 lg:grid-cols-[1.2fr_1fr] xl:min-h-[37rem] xl:grid-cols-[1fr_1.12fr]">
          <div className="px-6 pt-10 pb-8 md:px-14 md:pt-16 lg:self-center lg:pr-0 lg:pb-16">
            <h1 className="text-[clamp(2.6rem,10vw,4.75rem)]">Ton avenir commence <span className="text-safran">après le bac.</span></h1>
            <p className="mt-6 max-w-xl text-lg md:text-xl">
              Toutes les écoles et filières du guide officiel du Bénin : ce qu’on y apprend, comment y entrer et le métier au bout.
            </p>
            <form
              role="search"
              className="mt-8 flex max-w-xl items-center gap-2 rounded-full bg-white p-2 text-[#14173f] focus-within:ring-4 focus-within:ring-safran"
              onSubmit={(e) => { e.preventDefault(); navigate(`/filieres${query.trim() ? `?q=${encodeURIComponent(query.trim())}` : ''}`); }}
            >
              <label htmlFor="recherche-accueil" className="sr-only">Rechercher une filière ou une école</label>
              <Search className="ml-3 h-5 w-5 shrink-0" aria-hidden="true" />
              <input id="recherche-accueil" type="search" className="h-12 w-full min-w-0 bg-transparent px-1 text-base outline-none placeholder:text-[#4d5278]" placeholder="Informatique, droit, EPAC…" value={query} onChange={(e) => setQueryText(e.target.value)} />
              <button type="submit" aria-label="Trouver ma filière" className="flex h-12 shrink-0 items-center gap-2 rounded-full bg-[#3a45f0] px-4 font-semibold text-white hover:bg-[#14173f] sm:px-6">
                <Search className="h-5 w-5 sm:hidden" aria-hidden="true" /><span className="hidden sm:inline">Trouver ma filière</span>
              </button>
            </form>
            <ul aria-label="Recherches fréquentes" className="mt-5 flex flex-wrap gap-2">
              {FREQUENTES.map((f) => <li key={f}><Link to={`/filieres?q=${encodeURIComponent(f)}`} className="chip min-h-10 px-4 hover:bg-white hover:text-[#14173f]">{f}</Link></li>)}
            </ul>
          </div>

          {/* Les marches du logo, du bac au métier */}
          <ol aria-label="Exemple de parcours" className="flex flex-col gap-2 px-6 pb-8 md:px-14 lg:self-center lg:pl-0 lg:py-10 xl:flex-row xl:items-end xl:self-stretch xl:pt-10 xl:pr-8 xl:pb-0">
            {MARCHES.map((m, i) => (
              <li key={m.label} style={{ '--i': i } as React.CSSProperties} className={`monte rounded-2xl px-4 py-3 xl:w-1/4 xl:rounded-3xl xl:rounded-b-none xl:px-3.5 xl:pt-5 ${m.width} ${m.height} ${m.tone}`}>
                <p className="text-[0.9375rem]">{m.label}</p>
                <p className="font-display text-lg leading-tight font-bold xl:mt-1 xl:text-[1.0625rem]">{m.value}</p>
              </li>
            ))}
          </ol>
        </section>

        {!!stats.length && (
          <dl className="mt-3 grid grid-cols-2 gap-3 lg:grid-cols-4">
            {stats.map(([n, label]) => (
              <div key={label} className="card flex flex-col-reverse justify-end p-5 md:p-7">
                <dt className="text-muted">{label}</dt>
                <dd className="font-display text-4xl leading-none font-extrabold text-accent-text md:text-5xl">{n.toLocaleString('fr-FR')}</dd>
              </div>
            ))}
          </dl>
        )}
      </div>

      <div className="wrap">
        <Section title="Que recherches-tu ?">
          <ul className="grid grid-cols-2 gap-3 md:grid-cols-3 md:gap-4 lg:grid-cols-5">
            {RUBRIQUES.map(({ to, icon: Icon, title, text, tone }) => (
              <li key={to} className="card p-5 last:col-span-2 md:p-6 md:last:col-span-1">
                <span aria-hidden="true" className={`tone tone-${tone} mb-6 flex h-14 w-14 items-center justify-center rounded-2xl`}><Icon className="h-7 w-7" strokeWidth={2.2} /></span>
                <h3><Link to={to} className="cover">{title}</Link></h3>
                <p className="mt-1.5 text-[0.9375rem] leading-snug text-muted">{text}</p>
              </li>
            ))}
          </ul>
        </Section>

        {!!counts.size && (
          <Section title="Choisis un domaine qui te parle" action={<MoreLink to="/filieres">Toutes les filières</MoreLink>}>
            <ul className="grid gap-3 sm:grid-cols-2 md:gap-4 lg:grid-cols-3">
              {(Object.keys(DOMAINES_ETUDE) as DomaineEtude[]).filter((d) => counts.has(d)).sort((a, b) => counts.get(b)! - counts.get(a)!)
                .map((d) => <DomainTile key={d} domaine={d} count={counts.get(d)!} />)}
            </ul>
          </Section>
        )}

        <section className="panel panel-nuit my-8 grid gap-10 px-6 py-10 md:p-14 lg:grid-cols-[1fr_1.25fr] lg:gap-16">
          <div>
            <h2 className="text-[clamp(2rem,4.4vw,3.25rem)]">Chaque fiche répond à tes vraies questions</h2>
            <Link to="/filieres" className="btn btn-full mt-7">Voir les filières</Link>
          </div>
          <ul className="grid gap-x-8 gap-y-7 sm:grid-cols-2">
            {REPONSES.map(([title, text]) => (
              <li key={title}>
                <span aria-hidden="true" className="mb-3 flex h-8 w-8 items-center justify-center rounded-full bg-safran text-[#14173f]"><Check className="h-5 w-5" strokeWidth={3} /></span>
                <h3>{title}</h3>
                <p className="mt-1.5">{text}</p>
              </li>
            ))}
          </ul>
        </section>

        {!!universities.data?.length && (
          <Section title="Où étudier au Bénin" action={<MoreLink to="/orientation/universites">Toutes les universités</MoreLink>}>
            <ul className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
              {['uac', 'up', 'unstim', 'una'].map((s) => universities.data!.find((u) => u.slug === s)).filter((u) => !!u)
                .map((u, i) => <UniversityCard key={u.id} university={u} index={i} as="h3" />)}
            </ul>
          </Section>
        )}

        {projects.data?.length ? (
          <Section title="Des étudiants se lancent" action={<MoreLink to="/projets">Tous les projets</MoreLink>}>
            <div className="grid gap-4 md:grid-cols-3">{projects.data.map((p) => <ProjectTile key={p.id} project={p} />)}</div>
          </Section>
        ) : (
          <Section title="Et pendant tes études, lance une idée" action={<MoreLink to="/projets/idees">Toutes les idées</MoreLink>}>
            <div className="grid gap-4 md:grid-cols-3">{IDEAS.slice(0, 3).map((idea) => <IdeaTile key={idea.slug} idea={idea} />)}</div>
          </Section>
        )}
        <ProjectBanner>Tu as une idée ou un projet en route ? Présente-le en quelques minutes, sans créer de compte.</ProjectBanner>
      </div>
    </>
  );
}
