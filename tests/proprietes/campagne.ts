import { trancheDuRevenu } from '../domaine/baremes.ts';
import { resultatAttendu, tranchesDe } from '../domaine/oracle.ts';
import type { Calculette, Demande, Resultat } from '../drivers/port.ts';
import { CATEGORIES, Hasard } from './generateur.ts';

export type Ecart = { champ: string; attendu: number | null | undefined; obtenu: number | null | undefined };
export type Echec = {
  categorie: string;
  initial: Demande;
  minimal: Demande;
  ecarts: Ecart[];
  etendue: 'tranche entière' | 'borne de tranche' | 'non mesurée';
  signature: string;
};

const auCentime = (v: number | null | undefined) => (typeof v === 'number' ? Math.round(v * 100) / 100 : v);

/** Compare au centime : le bruit de flottant de la réponse n'est pas un écart métier. */
export function comparer(attendu: Resultat, obtenu: Resultat): Ecart[] {
  return [...new Set([...Object.keys(attendu), ...Object.keys(obtenu)])]
    .filter((c) => auCentime(attendu[c]) !== auCentime(obtenu[c]))
    .map((champ) => ({ champ, attendu: attendu[champ], obtenu: obtenu[champ] }));
}

/** Budget d'appels partagé entre les réductions d'une campagne. */
export class Budget {
  private restant: number;
  constructor(appels: number) { this.restant = appels; }
  consommer(): boolean { this.restant -= 1; return this.restant >= 0; }
}

/** Candidats plus simples, du plus simple au moins simple. */
function simplifications(d: Demande): Demande[] {
  const conjoint = d.revenuConjoint ?? 0;
  const candidats: Demande[] = [];
  if (conjoint !== 0) candidats.push({ ...d, revenuContribuable: d.revenuContribuable + conjoint, revenuConjoint: 0 }, { ...d, revenuConjoint: 0 });
  if (d.revenuContribuable !== 0 && d.revenuConjoint !== undefined) candidats.push({ ...d, revenuContribuable: 0 });
  for (const pas of [100_000, 10_000, 1000, 100, 10, 1]) {
    const arrondi = Math.floor(d.revenuContribuable / pas) * pas;
    if (arrondi !== d.revenuContribuable && arrondi > 0) candidats.push({ ...d, revenuContribuable: arrondi });
  }
  return candidats;
}

/** Un refus du service est un écart comme un autre : il ne doit pas interrompre la campagne. */
const observer = (cal: Calculette, d: Demande): Promise<Resultat> =>
  cal.simuler(d).catch((e: Error) => ({ [`refus : ${e.message.slice(0, 120)}`]: 1 }));

const memeEchec = (cal: Calculette, d: Demande) => observer(cal, d).then((o) => comparer(resultatAttendu(d), o).length > 0);

/** Réduction gloutonne, façon QuickCheck : on garde tout candidat plus simple qui échoue encore. */
async function reduire(cal: Calculette, initial: Demande, budget: Budget): Promise<Demande> {
  let courant = initial;
  for (let progres = true; progres;) {
    progres = false;
    for (const candidat of simplifications(courant)) {
      if (!budget.consommer()) return courant;
      if (await memeEchec(cal, candidat)) { courant = candidat; progres = true; break; }
    }
  }
  return courant;
}

/** La tranche fautive est celle qui fixe le résultat : Cr-n sur le cumul, sinon le barème de la demande. */
const trancheFautive = (d: Demande) => trancheDuRevenu(tranchesDe(d.annee, d.bareme), d.revenuContribuable + (d.revenuConjoint ?? 0));

export const signatureDe = (d: Demande): string => `${d.annee},${d.bareme},${trancheFautive(d)?.seuilCentimes ?? 0}`;

/** Le bas et le haut de la tranche échouent-ils aussi ? Distingue un taux faux d'un problème de borne. */
async function mesurerEtendue(cal: Calculette, d: Demande, budget: Budget): Promise<Echec['etendue']> {
  const t = tranchesDe(d.annee, d.bareme);
  const i = t.indexOf(trancheFautive(d)!);
  if (i < 0 || !t[i + 1] || (d.revenuConjoint ?? 0) !== 0) return 'non mesurée';
  const bas = Math.ceil((t[i].seuilCentimes * 12) / 100);
  const haut = Math.ceil((t[i + 1].seuilCentimes * 12) / 100) - 1;
  const milieu = Math.floor((bas + haut) / 2);
  const resultats: boolean[] = [];
  for (const revenuContribuable of [bas, milieu]) {
    if (!budget.consommer()) return 'non mesurée';
    resultats.push(await memeEchec(cal, { ...d, revenuContribuable }));
  }
  return resultats.every(Boolean) ? 'tranche entière' : 'borne de tranche';
}

export type Bilan = { executes: number; echecs: Echec[] };

/** Tous les cas sont joués : un échec n'arrête pas la campagne. Une tranche déjà réduite ne l'est pas deux fois. */
export async function lancer(cal: Calculette, categorie: string, nombre: number, graine: number, budget: Budget, dejaVues: Set<string> = new Set()): Promise<Bilan> {
  const hasard = new Hasard(graine);
  const generer = CATEGORIES[categorie];
  const echecs: Echec[] = [];
  for (let i = 0; i < nombre; i += 1) {
    const initial = generer(hasard);
    const ecarts = comparer(resultatAttendu(initial), await observer(cal, initial));
    if (ecarts.length === 0) continue;
    const tranche = signatureDe(initial);
    if (dejaVues.has(tranche)) { echecs.push({ categorie, initial, minimal: initial, ecarts, etendue: 'non mesurée', signature: tranche }); continue; }
    dejaVues.add(tranche);
    const minimal = await reduire(cal, initial, budget);
    const etendue = await mesurerEtendue(cal, minimal, budget);
    const ecartsMinimaux = comparer(resultatAttendu(minimal), await observer(cal, minimal));
    echecs.push({ categorie, initial, minimal, ecarts: ecartsMinimaux, etendue, signature: signatureDe(minimal) });
  }
  return { executes: nombre, echecs };
}
