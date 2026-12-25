// Dans la base, « débouchés » suit toujours la même forme :
// « Pour qui ? … », « Le secteur qui recrute le plus : … », puis un bloc « ### métier » par débouché.
export type Debouches = {
  pourQui?: string;
  secteur?: string;
  intro: string[];
  metiers: { titre: string; texte: string }[];
  suite: { titre: string; texte: string }[];
};

export function parseDebouches(text: string): Debouches {
  const [head, ...blocks] = text.split(/^###\s*/m);
  const out: Debouches = { intro: [], metiers: [], suite: [] };
  for (const line of head.split('\n').map((l) => l.trim()).filter(Boolean)) {
    const qui = /^Pour qui\s*\?\s*(.+)$/i.exec(line);
    const secteur = /^Le secteur qui recrute le plus[^:]*:\s*(.+)$/i.exec(line);
    if (qui) out.pourQui = qui[1];
    else if (secteur) out.secteur = secteur[1][0].toUpperCase() + secteur[1].slice(1);
    else out.intro.push(line);
  }
  for (const block of blocks) {
    const [titre, ...rest] = block.split('\n');
    const item = { titre: titre.trim(), texte: rest.join('\n').trim() };
    (/^(évoluer|poursuivre)/i.test(item.titre) ? out.suite : out.metiers).push(item);
  }
  return out;
}
