import React, { useState } from 'react';
import { ArrowDown, ArrowRight } from 'lucide-react';
import { Carte, villesDe } from '../components/Carte';
import { Compteur, Curseur } from '../components/anim';
import { DomainTile } from '../components/cards';
import { Mot } from '../components/Mot';
import { DomainIcon, Go, MoreLink } from '../components/ui';
import { BRAND, OFFICIAL_PORTAL } from '../brand';
import { METIERS } from '../content/metiers';
import { ECOLES_PRIVEES } from '../content/prives';
import fondHaut from '../images/accueil-haut.webp';
import fondLarge from '../images/accueil-large.webp';
import btp from '../images/btp.webp';
import journaliste from '../images/journaliste.webp';
import poissons from '../images/poissons.webp';
import sageFemme from '../images/sage-femme.webp';
import { BACS, loadMajors, loadUniversities, plural, useAsync } from '../lib/data';
import { DomaineEtude, DOMAINES_ETUDE, sigleUniversite } from '../lib/domaines';
import { PHOTOS } from '../lib/photos';
import { Link, navigate, urls, useTitle } from '../lib/router';

const DOMAINES = Object.keys(DOMAINES_ETUDE) as DomaineEtude[];
const chercher = (mot: string) => `/filieres?q=${encodeURIComponent(mot)}`;

const QUESTIONS = [
  ['filieres', 'Quelles filières existent ?'],
  ['debouches', 'Quels sont les débouchés ?'],
  ['mon-bac', 'Que faire avec mon bac ?'],
  ['entrer', 'Comment on entre ?'],
  ['cout', 'Combien ça coûte ?'],
  ['ou', 'Où étudier ?'],
];
const PORTRAITS = [
  [sageFemme, 'Sage-femme', 'Sciences obstétricales', 'obstétricales'],
  [btp, 'Cheffe de chantier', 'Génie civil', 'génie civil'],
  [journaliste, 'Journaliste', 'Journalisme', 'journalisme'],
  [poissons, 'Producteur de poissons', 'Aquaculture', 'aquaculture'],
];
const COUTS = [
  ['emeraude', 'Bourse', 'Tu ne paies rien', 'Pour les mieux classés. L’État te verse aussi une allocation.'],
  ['safran', 'Aide / FPP', 'Tu paies une partie', 'Pour ceux classés juste après. L’État paie le reste.'],
  ['corail', 'Titre payant', 'Tu paies tout', 'Pour les suivants, s’il reste des places.'],
];

// Une question d'étudiant, sa réponse courte, puis le détail
function Question({ id, titre, reponse, lien, fond, children }: { id: string; titre: string; reponse: React.ReactNode; lien?: React.ReactNode; fond?: boolean; children: React.ReactNode }) {
  return (
    <section id={id} className={`-scroll-mt-22 py-14 md:py-20 ${fond ? 'bg-surface' : ''}`}>
      <div className="wrap">
        <div className="mb-8 max-w-3xl md:mb-10">
          <h2>{titre}</h2>
          <p className="mt-3 text-xl leading-snug text-muted">{reponse}</p>
        </div>
        {children}
        {lien && <div className="mt-7">{lien}</div>}
      </div>
    </section>
  );
}

export default function Accueil() {
  useTitle();
  const [q, setQ] = useState('');
  const [bac, setBac] = useState('');
  const [serie, setSerie] = useState('D');
  const [domaine, setDomaine] = useState<DomaineEtude>('sante');
  const majors = useAsync(loadMajors, []);
  const universities = useAsync(loadUniversities, []);

  const compter = (liste = majors.data || []) => {
    const n = new Map<DomaineEtude, number>();
    liste.forEach((m) => n.set(m.domaine, (n.get(m.domaine) || 0) + 1));
    return n;
  };
  const total = majors.data?.length;
  const counts = compter();
  const ouvertes = majors.data?.filter((m) => m.bacs.includes(serie)) || [];
  const parDomaine = [...compter(ouvertes)].sort((a, b) => b[1] - a[1]);
  const concours = majors.data?.filter((m) => m.mode_entree === 'Concours').length;
  const places = (universities.data || []).filter((u) => villesDe(u.ville).length)
    .map((u) => ({ ...u, filieres: majors.data?.filter((m) => m.university?.slug === u.slug).length || 0 }))
    .sort((a, b) => b.filieres - a.filieres);

  return (
    <>
      <section className="relative isolate overflow-hidden bg-accent text-white [&_:focus-visible]:outline-white">
        <picture>
          <source media="(min-width: 64rem)" srcSet={fondLarge} width="3172" height="941" />
          <img src={fondHaut} alt="" width="941" height="1672" fetchPriority="high" className="fond-accueil absolute inset-0 -z-10 h-full w-full object-cover object-[50%_29%] sm:object-center lg:object-[100%_25%]" />
        </picture>
        <div className="wrap h-[125vw] pt-9 sm:h-[92vw] sm:pt-12 lg:flex lg:h-[clamp(34rem,47vw,46rem)] lg:flex-col lg:justify-center lg:pt-0 lg:pb-24">
          <h1 className="lg:max-w-[min(32vw,34rem)]">Quelle filière après le BAC ?</h1>
          <p className="mt-4 max-w-xl text-xl leading-snug lg:mt-5 lg:max-w-[min(29vw,28rem)]">
            On t’explique les <Mot m="debouche">débouchés</Mot> des filières au Bénin : ce que tu apprends, comment tu entres, et ce que tu peux devenir.
          </p>
        </div>
      </section>
      <div className="wrap relative -mt-14 mb-10 md:mb-14 lg:-mt-18">
        <form
          role="search"
          className="grid grid-cols-[8.5rem_1fr] items-end gap-3 rounded-[1.75rem] bg-bg p-4 in-data-[theme=dark]:bg-surface shadow-[0_20px_50px_-20px_rgb(20_23_63/.4)] sm:gap-4 md:p-6 lg:grid-cols-[13rem_1fr_auto]"
          onSubmit={(e) => {
            e.preventDefault();
            const p = new URLSearchParams({ ...(q.trim() && { q: q.trim() }), ...(bac && { bac }) });
            navigate(`/filieres${p.size ? `?${p}` : ''}`);
          }}
        >
          <label>
            <span className="mb-1.5 block font-semibold">Ton bac</span>
            <select value={bac} onChange={(e) => setBac(e.target.value)} className="field">
              <option value="">Tous</option>
              {BACS.map((b) => <option key={b}>{b}</option>)}
            </select>
          </label>
          <label>
            <span className="mb-1.5 block font-semibold">Ce qui t’intéresse</span>
            <input id="recherche-accueil" type="search" className="field" placeholder="Droit, santé…" value={q} onChange={(e) => setQ(e.target.value)} />
          </label>
          <button type="submit" className="btn btn-full col-span-2 min-h-13! lg:col-span-1 lg:px-10!">Voir les filières</button>
        </form>
      </div>

      <nav aria-label="Les questions de cette page" className="wrap pb-6 md:pb-10">
        <p className="mb-3 font-display text-xl font-bold">Va droit à ta question</p>
        <ul className="grid gap-2.5 sm:grid-cols-2 lg:grid-cols-3">
          {QUESTIONS.map(([id, question]) => (
            <li key={id}><a href={`#${id}`} className="group flex min-h-14 items-center justify-between gap-3 rounded-2xl bg-surface px-5 font-semibold transition-colors hover:bg-soft">{question}<ArrowDown className="h-5 w-5 shrink-0 text-accent-text transition-transform duration-300 ease-out-expo group-hover:translate-y-1" aria-hidden="true" /></a></li>
          ))}
        </ul>
      </nav>

      <Question
        id="filieres" titre="Quelles filières existent ?"
        reponse={<>{total ? `Il y a ${total} filières dans le public, ` : 'Les filières du public sont '}rangées ici en {DOMAINES.length} domaines. Commence par celui qui t’attire.</>}
        lien={<Link to="/test" className="btn">Tu ne sais pas encore ? Fais le petit test</Link>}
      >
        <ul className="grid grid-cols-2 gap-3 md:gap-4 lg:grid-cols-4">
          {DOMAINES.map((d) => <DomainTile key={d} domaine={d} count={counts.get(d)}>{METIERS[d].apprend}</DomainTile>)}
          <li className="card flex flex-col bg-accent! p-5 text-white md:p-6">
            <h3><Link to="/filieres" className="cover">Voir toutes les filières</Link></h3>
            <p className="mt-1.5 hidden sm:block">Cherche par bac, par université ou par mode d’entrée.</p>
            <ArrowRight className="go mt-auto h-6 w-6" aria-hidden="true" />
          </li>
        </ul>
      </Question>

      <Question
        id="debouches" fond titre="Quels sont les débouchés ?"
        reponse="Un débouché, c’est un métier possible après tes études. Choisis un domaine et regarde où mène chaque filière."
        lien={<MoreLink to={`/filieres?domaine=${domaine}`}>{`Toutes les filières : ${DOMAINES_ETUDE[domaine].label}`}</MoreLink>}
      >
        <ul className="mb-10 grid grid-cols-2 gap-3 md:gap-4 lg:grid-cols-4">
          {PORTRAITS.map(([img, metier, filiere, mot]) => (
            <li key={metier} className="card relative overflow-hidden bg-bg! has-[.cover:focus-visible]:outline-3 has-[.cover:focus-visible]:outline-accent-text">
              <div className="overflow-hidden"><img src={img} alt="" width="640" height="798" loading="lazy" className="zoom aspect-square w-full object-cover object-[50%_12%]" /></div>
              <div className="p-4 md:p-5">
                <h3 className="leading-tight hyphens-auto">{metier}</h3>
                <p className="mt-1 text-muted">Filière : <Link to={chercher(mot)} className="cover text-accent-text underline underline-offset-4">{filiere}</Link></p>
              </div>
            </li>
          ))}
        </ul>
        <div className="grid items-start gap-5 lg:grid-cols-[20rem_1fr] lg:gap-8">
          <label className="lg:hidden">
            <span className="mb-1.5 block font-semibold">Choisis un domaine</span>
            <select className="field" value={domaine} onChange={(e) => setDomaine(e.target.value as DomaineEtude)}>
              {DOMAINES.map((d) => <option key={d} value={d}>{DOMAINES_ETUDE[d].label}</option>)}
            </select>
          </label>
          <ul className="relative isolate hidden gap-1 lg:grid">
            <Curseur as="li" actif={domaine} className="rounded-2xl bg-accent" />
            {DOMAINES.map((d) => (
              <li key={d}><button type="button" aria-pressed={d === domaine} onClick={() => setDomaine(d)} className="min-h-12 w-full rounded-2xl px-4 text-left font-semibold transition-colors duration-300 not-aria-pressed:hover:bg-soft aria-pressed:text-white">{DOMAINES_ETUDE[d].label}</button></li>
            ))}
          </ul>
          <div aria-live="polite" className="rounded-3xl bg-bg p-5 md:p-9">
            <div key={domaine} className="arrive">
            <div className="flex items-center gap-4">
              <DomainIcon domaine={domaine} />
              <div><h3 className="text-2xl">{DOMAINES_ETUDE[domaine].label}</h3><p className="text-muted">{METIERS[domaine].apprend}</p></div>
            </div>
            <ul className="mt-6 grid gap-1">
              {METIERS[domaine].exemples.map(([filiere, mot, metiers]) => (
                <li key={filiere} className="row grid items-center gap-x-6 py-3 md:grid-cols-[1fr_1.35fr_auto]">
                  <p className="font-display text-lg leading-snug font-bold"><Link to={chercher(mot)} className="cover">{filiere}</Link></p>
                  <p><span className="text-muted">Tu peux devenir </span>{metiers}</p>
                  <span className="hidden md:block"><Go /></span>
                </li>
              ))}
            </ul>
            </div>
          </div>
        </div>
      </Question>

      <Question id="mon-bac" titre="Que faire avec mon bac ?" reponse="Chaque filière accepte certaines séries. Touche la tienne.">
        <div className="relative isolate grid grid-cols-5 gap-1 rounded-[2rem] bg-surface p-2 sm:flex sm:flex-wrap" role="group" aria-label="Série de bac">
          <Curseur actif={serie} />
          {BACS.map((b) => <button key={b} type="button" className="btn min-w-14 justify-center bg-transparent! max-sm:px-1! max-sm:nth-[n+16]:col-span-full transition-colors! duration-300! not-aria-pressed:hover:text-accent-text!" aria-pressed={b === serie} onClick={() => setSerie(b)}>{b}</button>)}
        </div>
        {majors.status === 'error' && <p role="alert" className="mt-8">La liste ne se charge pas. <button type="button" className="link" onClick={majors.retry}>Réessayer</button></p>}
        {majors.status === 'loading' && <p role="status" className="mt-8 text-muted">Chargement…</p>}
        {!!total && (
          <div aria-live="polite" className="mt-9 grid gap-x-14 gap-y-7 lg:grid-cols-[20rem_1fr]">
            <div>
              <p className="font-display text-7xl leading-none font-bold tracking-tight text-accent-text"><Compteur n={ouvertes.length} /></p>
              <p className="mt-2 text-xl leading-snug">{ouvertes.length > 1 ? 'filières ouvertes' : 'filière ouverte'} avec {serie.startsWith("DEAT") ? "un DEAT" : serie.startsWith("DT") ? "un DT ou un autre bac technique" : `un bac ${serie}`}</p>
              <Link to={`/filieres?bac=${encodeURIComponent(serie)}`} className="btn btn-full mt-5">Voir ces filières</Link>
            </div>
            <ul className="grid content-start gap-x-10 sm:grid-cols-2">
              {parDomaine.map(([d, n]) => (
                <li key={d} className="row flex items-center gap-3 py-2">
                  <DomainIcon domaine={d} className="h-10 w-10 rounded-xl!" />
                  <Link to={`/filieres?${new URLSearchParams({ bac: serie, domaine: d })}`} className="cover grow font-semibold">{DOMAINES_ETUDE[d].label}</Link>
                  <span className="pr-3 font-display text-xl font-bold">{n}</span>
                </li>
              ))}
            </ul>
          </div>
        )}
      </Question>

      <Question
        id="entrer" fond titre="Comment on entre ?" reponse="Il y a deux chemins. Regarde lequel concerne ta filière avant de choisir."
        lien={<p className="max-w-3xl">Dans les deux cas, tu choisis tes filières sur <a className="link" href={OFFICIAL_PORTAL.url} target="_blank" rel="noreferrer">{OFFICIAL_PORTAL.label}</a>, le site officiel. {BRAND.court} est indépendant du ministère : ici, tu te renseignes.</p>}
      >
        <div className="grid gap-4 md:grid-cols-2">
          {([
            ['Par classement', total && concours && total - concours, 'Tes notes du bac décident. Les meilleures notes passent d’abord.', 'Tu n’as pas d’épreuve à passer.', '/guides', 'Comprendre le classement', PHOTOS.livres],
            ['Par concours', concours, 'Tu passes des épreuves. Il faut faire mieux que les autres, car les places sont comptées.', 'Tu t’inscris en plus auprès de l’école.', '/concours', 'Voir les filières sur concours', PHOTOS.examen],
          ] as const).map(([titre, n, texte, detail, to, lien, photo]) => (
            <div key={titre} className="overflow-hidden rounded-3xl bg-bg">
              <img src={photo} alt="" width="900" height="640" loading="lazy" className="h-44 w-full object-cover md:h-56" />
              <div className="flex flex-col items-start p-6 md:p-8">
              <h3 className="text-2xl">{titre}</h3>
              {!!n && <p className="mt-1 font-semibold text-accent-text">{plural(n, 'filière')}</p>}
              <p className="mt-4">{texte}</p><p className="mt-1 mb-4">{detail}</p>
              <MoreLink to={to}>{lien}</MoreLink>
              </div>
            </div>
          ))}
        </div>
      </Question>

      <Question id="cout" titre="Combien ça coûte ?" reponse="Dans le public, ça dépend de ton rang dans la filière. Il y a trois cas." lien={<MoreLink to="/bourses">Tout comprendre sur les bourses</MoreLink>}>
        <ul className="grid gap-4 md:grid-cols-3">
          {COUTS.map(([ton, nom, paie, qui]) => (
            <li key={nom} className={`tone tone-${ton} rounded-3xl p-6 md:p-8`}>
              <p className="font-semibold">{nom}</p>
              <h3 className="mt-1 text-2xl">{paie}</h3>
              <p className="mt-3">{qui}</p>
            </li>
          ))}
        </ul>
      </Question>

      <Question id="ou" fond titre="Où étudier ?" reponse="Dans une université publique, ou dans une école privée." lien={<MoreLink to="/orientation/universites">Toutes les universités et leurs écoles</MoreLink>}>
        <div className="grid items-center gap-x-16 gap-y-8 md:grid-cols-[1fr_auto]">
          <ul className="grid gap-1">
            {places.map((u) => (
              <li key={u.id} className="row flex items-center justify-between gap-4 py-3.5 hover:bg-soft!">
                <div className="min-w-0">
                  <h3><Link to={urls.university(u.slug)} className="cover">{u.nom}</Link></h3>
                  <p className="text-muted">{sigleUniversite(u.slug) !== u.nom && `${sigleUniversite(u.slug)}, `}{u.ville?.replace(/ \/ /g, ', ')}</p>
                </div>
                <span className="shrink-0 font-semibold">{!!u.filieres && plural(u.filieres, 'filière')}</span>
              </li>
            ))}
            <li className="row flex items-center justify-between gap-4 py-3.5 hover:bg-soft!">
              <div><h3><Link to="/ecoles-privees" className="cover">Les écoles privées</Link></h3><p className="text-muted">Tu t’inscris directement auprès d’elles, et tu paies ta scolarité.</p></div>
              <span className="shrink-0 font-semibold">{plural(ECOLES_PRIVEES.length, 'école')}</span>
            </li>
          </ul>
          {!!places.length && <Carte villes={places.flatMap((u) => villesDe(u.ville))} className="mx-auto hidden h-120 md:block" />}
        </div>
      </Question>

      <div className="wrap grid gap-4 pt-14 md:grid-cols-2 md:pt-20">
        {[['/guides', 'Un mot te bloque ?', 'Licence, UFR, quota, FPP : chaque mot est expliqué simplement.', PHOTOS.bibliotheque], ['/projets', 'Tu as une idée de projet ?', 'Trouve une idée à lancer pendant tes études, ou présente la tienne.', PHOTOS.equipe]].map(([to, titre, texte, photo]) => (
          <div key={to} className="card flex items-center gap-4 overflow-hidden pr-5 md:gap-6 md:pr-8"><img src={photo} alt="" width="900" height="640" loading="lazy" className="h-full min-h-36 w-28 shrink-0 object-cover md:w-44" /><div className="grow py-5"><h3><Link to={to} className="cover">{titre}</Link></h3><p className="mt-1 text-muted">{texte}</p></div><Go /></div>
        ))}
      </div>
    </>
  );
}
