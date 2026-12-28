import React from 'react';
import { Aimant } from './components/anim';
import { BottomNav, Footer, Header } from './components/Shell';
import { NotFound } from './components/ui';
import { useLocation } from './lib/router';
import Accueil from './pages/Accueil';
import Bourses from './pages/Bourses';
import Concours from './pages/Concours';
import Ecole from './pages/Ecole';
import EcolesPrivees from './pages/EcolesPrivees';
import Filiere from './pages/Filiere';
import Filieres from './pages/Filieres';
import Guides from './pages/Guides';
import { Idees, PartagerProjet, Projet, Projets } from './pages/Projets';
import Selection from './pages/Selection';
import Stages from './pages/Stages';
import Test from './pages/Test';
import Universite from './pages/Universite';
import Universites from './pages/Universites';

function route(path: string): React.ReactNode {
  const [a, b, c, d, e] = path.split('/').slice(1);
  switch (path) {
    case '/':
    case '/accueil': return <Accueil />;
    case '/filieres': return <Filieres />;
    case '/orientation/universites': return <Universites />;
    case '/ecoles-privees': return <EcolesPrivees />;
    case '/test': return <Test />;
    case '/concours': return <Concours />;
    case '/bourses': return <Bourses />;
    case '/stages': return <Stages />;
    case '/guides':
    case '/actualites': return <Guides />; // ancienne adresse conservée
    case '/projets': return <Projets />;
    case '/projets/idees': return <Idees />;
    case '/projets/partager': return <PartagerProjet />;
    case '/selection': return <Selection />;
  }
  if (a === 'orientation' && b === 'universites' && c) {
    if (!d) return <Universite slug={c} />;
    if (d === 'ecoles' && e) return <Ecole slug={e} />;
  }
  if (a === 'orientation' && b === 'filiere' && c && !d) return <Filiere slug={c} />;
  if (a === 'projets' && b && !c) return <Projet id={b} />;
  return <NotFound />;
}

export default function App() {
  const { path } = useLocation();
  return (
    <div className="flex min-h-dvh flex-col">
      <a href="#contenu" className="sr-only focus:not-sr-only focus:fixed focus:top-3 focus:left-3 focus:z-50 focus:rounded-full focus:bg-fg focus:px-4 focus:py-3 focus:font-semibold focus:text-bg">
        Aller au contenu
      </a>
      <Header />
      <main id="contenu" tabIndex={-1} className="grow outline-none" key={path}>{route(path)}</main>
      <Footer />
      <BottomNav />
      <Aimant />
    </div>
  );
}
