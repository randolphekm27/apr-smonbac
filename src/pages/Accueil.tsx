import React, { useState } from 'react';
import { DomainTile } from '../components/cards';
import { Carte, Lagune, villesDe } from '../components/Dessins';
import { Escalier } from '../components/Escalier';
import { Mot } from '../components/Mot';
import { Go, MoreLink, ProjectBanner, Section } from '../components/ui';
import { BRAND, OFFICIAL_PORTAL } from '../brand';
import { ECOLES_PRIVEES } from '../content/prives';
import { IDEAS } from '../content/ideas';
import { BACS, loadMajors, loadUniversities, plural, useAsync } from '../lib/data';
import { DomaineEtude, DOMAINES_ETUDE, sigleUniversite } from '../lib/domaines';
import { loadProjects } from '../lib/projects';
import { Link, navigate, urls, useTitle } from '../lib/router';
import { Pause, Play } from 'lucide-react';
import { IdeaTile, ProjectTile } from './Projets';

// Métier → mot qui retrouve la filière dans la liste
const METIERS = [
  ['sage-femme', 'obstétricales'], ['journaliste', 'journalisme'], ['architecte', 'architecture'], ['développeur', 'génie logiciel'],
  ['pharmacienne', 'pharmacie'], ['juriste', 'droit'], ['kiné', 'kinésithérapie'], ['comptable', 'comptab'], ['forestier', 'foresterie'],
  ['banquière', 'banque'], ['cinéaste', 'cinéma'], ['infirmier', 'infirmi'], ['prof d’anglais', 'anglais'], ['statisticienne', 'statisti'],
];
const QUESTIONS = [
  ['/bourses', 'Qui a la bourse, et qui paie ?'],
  ['/concours', 'Quelles filières ont un concours ?'],
  ['/guides', 'Comment se passe le classement ?'],
  ['/stages', 'Où trouver un premier stage ?'],
];

export default function Accueil() {
  useTitle();
  const [q, setQ] = useState('');
  const [bac, setBac] = useState('');
  const [pause, setPause] = useState('pause' in document.documentElement.dataset);
  const [survol, setSurvol] = useState('');
  const majors = useAsync(loadMajors, []);
  const universities = useAsync(loadUniversities, []);
  const projects = useAsync(() => loadProjects(3), []);

  const counts = new Map<DomaineEtude, number>();
  majors.data?.forEach((m) => counts.set(m.domaine, (counts.get(m.domaine) || 0) + 1));
  const domaines = (Object.keys(DOMAINES_ETUDE) as DomaineEtude[]).filter((d) => counts.has(d))
    .sort((a, b) => Number(b === 'agriculture') - Number(a === 'agriculture')); // la grande tuile ouvre la grille
  const places = (universities.data || []).filter((u) => villesDe(u.ville).length);

  return (
    <>
      <section className="bande flex flex-col lg:h-[40rem] xl:h-[47.5rem] xl:max-h-[max(40rem,calc(100dvh-4.5rem))]">
        <div className="wrap pointer-events-none relative z-10 pt-9 md:pt-16">
          <div className="pointer-events-auto max-w-[33rem]">
            <h1 className="text-[clamp(2.9rem,13vw,4.75rem)] leading-[0.95]">Tu as ton bac. Et après ?</h1>
            <p className="mt-5 max-w-md text-xl leading-snug">Bienvenue sur {BRAND.court}. Trouve ta <Mot m="filiere">filière</Mot>, l’école où l’apprendre et le métier au bout.</p>
            <form
              role="search"
              className="mt-7 grid gap-2 rounded-[1.75rem] bg-white p-2.5 text-[#14173f] sm:grid-cols-[9.5rem_1fr]"
              onSubmit={(e) => {
                e.preventDefault();
                const p = new URLSearchParams({ ...(q.trim() && { q: q.trim() }), ...(bac && { bac }) });
                navigate(`/filieres${p.size ? `?${p}` : ''}`);
              }}
            >
              <label className="rounded-2xl px-3 pt-2 focus-within:bg-[#dfe1ff] focus-within:outline-2 focus-within:outline-[#3a45f0] hover:bg-[#f0f1fd]">
                <span className="block text-base leading-none">J’ai un bac</span>
                <select value={bac} onChange={(e) => setBac(e.target.value)} className="h-10 w-full bg-transparent text-xl font-bold outline-none">
                  <option value="">Tous</option>
                  {BACS.map((b) => <option key={b}>{b}</option>)}
                </select>
              </label>
              <label className="rounded-2xl px-3 pt-2 focus-within:bg-[#dfe1ff] focus-within:outline-2 focus-within:outline-[#3a45f0] hover:bg-[#f0f1fd]">
                <span className="block text-base leading-none">Je m’intéresse à</span>
                <input id="recherche-accueil" type="search" className="h-10 w-full bg-transparent text-xl font-bold outline-none placeholder:font-medium placeholder:text-[#4d5278]" placeholder="droit, santé, EPAC…" value={q} onChange={(e) => setQ(e.target.value)} />
              </label>
              <button type="submit" className="h-14 rounded-[1.25rem] bg-[#14173f] text-lg font-bold text-white transition-colors hover:bg-[#2a33c4] sm:col-span-2">Trouver ma filière</button>
            </form>
          </div>
        </div>
        <div className="relative -mt-10 h-[23rem] sm:h-[28rem] lg:absolute lg:inset-0 lg:mt-0 lg:h-auto">
          <Lagune className="absolute right-0 bottom-0 h-full lg:h-[76%] xl:h-full w-auto max-w-none" />
          <button
            type="button" aria-pressed={pause} className="btn absolute bottom-3 left-4 z-10 h-12 w-12 p-0! motion-reduce:hidden md:left-8" aria-label="Arrêter les animations" title={pause ? 'Relancer les animations' : 'Arrêter les animations'}
            onClick={() => {
              document.documentElement.toggleAttribute('data-pause', !pause);
              try { pause ? localStorage.removeItem('pause') : localStorage.setItem('pause', '1'); } catch { /* stockage indisponible */ }
              setPause(!pause);
            }}
          >{pause ? <Play className="h-5 w-5" aria-hidden="true" /> : <Pause className="h-5 w-5" aria-hidden="true" />}</button>
        </div>
      </section>

      <div className="wrap">
        <p className="mt-6 rounded-2xl bg-soft px-5 py-4 md:mt-8">
          <strong>{BRAND.court} est un site indépendant du ministère.</strong> Ici, tu te renseignes. Pour faire tes vœux, va sur{' '}
          <a className="font-semibold underline underline-offset-4 hover:decoration-2" href={OFFICIAL_PORTAL.url} target="_blank" rel="noreferrer">{OFFICIAL_PORTAL.label}</a>, le site officiel.
        </p>
        {!!domaines.length && (
          <Section title="Qu’est-ce qui t’attire ?" action={<MoreLink to="/filieres">{`Voir les ${majors.data!.length} filières`}</MoreLink>}>
            <ul className="grid grid-cols-2 gap-3 md:grid-cols-3 md:gap-4 lg:grid-cols-4">
              {domaines.map((d) => <DomainTile key={d} domaine={d} count={counts.get(d)!} large={d === 'agriculture'} />)}
            </ul>
            <Link to="/test" className="btn btn-full mt-6 w-full sm:w-auto">Je ne sais pas encore : faire le petit test</Link>
          </Section>
        )}

        <Section title="Du bac au métier" action={<MoreLink to="/guides">Tous les mots expliqués</MoreLink>}><Escalier /></Section>

        <Section title="Tu veux devenir…">
          <ul className="flex flex-wrap gap-x-5 gap-y-1 font-display text-[clamp(1.75rem,4.6vw,3.5rem)] leading-tight font-extrabold tracking-tight md:gap-x-8">
            {METIERS.map(([metier, mot]) => (
              <li key={metier}><Link to={`/filieres?q=${encodeURIComponent(mot)}`} className="text-accent-text decoration-[0.09em] underline-offset-[0.14em] hover:underline">{metier}</Link></li>
            ))}
          </ul>
        </Section>
      </div>

      {!!places.length && (
        <section className="bande mt-10" style={{ '--fond': '#8fd6e6', '--encre': '#14173f', '--fond-texte': '#fff' } as React.CSSProperties}>
          <div className="wrap grid gap-x-16 pt-12 md:grid-cols-[1.25fr_1fr] md:pt-16">
            <div className="pb-8 md:pb-16">
              <h2>Où étudier au Bénin</h2>
              <ul className="mt-6">
                {places.map((u) => (
                  <li key={u.id} onPointerEnter={() => setSurvol(u.ville || '')} onPointerLeave={() => setSurvol('')} onFocus={() => setSurvol(u.ville || '')} onBlur={() => setSurvol('')} className="relative -mx-3 flex items-center justify-between gap-4 rounded-2xl px-3 py-3 transition-colors hover:bg-white/45 has-[.cover:focus-visible]:outline-3">
                    <div>
                      <h3 className="text-2xl font-extrabold md:text-3xl"><Link to={urls.university(u.slug)} className="cover">{sigleUniversite(u.slug)}<span className="sr-only">, {u.nom}</span></Link></h3>
                      <p>{u.ville?.replace(/ \/ /g, ', ')}</p>
                    </div>
                    <span className="shrink-0 font-semibold">{Number(u.stats_ecoles) ? plural(Number(u.stats_ecoles), 'école') : ''}</span>
                  </li>
                ))}
              </ul>
              <Link to="/ecoles-privees" className="btn mt-6">{ECOLES_PRIVEES.length} écoles privées</Link>
            </div>
            <Carte actives={villesDe(survol)} villes={places.flatMap((u) => villesDe(u.ville))} className="mx-auto mb-10 h-100 self-center md:h-136" />
          </div>
        </section>
      )}

      <div className="wrap">
        <Section title="Avant de choisir">
          <ul className="grid gap-x-12 md:grid-cols-2">
            {QUESTIONS.map(([to, question]) => (
              <li key={to} className="row flex items-center justify-between gap-4 py-4">
                <h3 className="text-2xl md:text-3xl"><Link to={to} className="cover">{question}</Link></h3><Go />
              </li>
            ))}
          </ul>
        </Section>

        {projects.data?.length ? (
          <Section title="Des étudiants se lancent" action={<MoreLink to="/projets">Tous les projets</MoreLink>}>
            <div className="grid gap-4 md:grid-cols-3">{projects.data.map((p) => <ProjectTile key={p.id} project={p} />)}</div>
          </Section>
        ) : (
          <Section title="Une idée à lancer pendant tes études" action={<MoreLink to="/projets/idees">Toutes les idées</MoreLink>}>
            <div className="grid gap-4 md:grid-cols-3">{IDEAS.slice(0, 3).map((idea) => <IdeaTile key={idea.slug} idea={idea} />)}</div>
          </Section>
        )}
        <ProjectBanner>Tu as un projet ? Montre-le, sans créer de compte.</ProjectBanner>
      </div>
    </>
  );
}
