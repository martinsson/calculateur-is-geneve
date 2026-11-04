import type { Demande, Resultat } from '../drivers/port.ts';
import { chargerPerception, chargerRectification, impotEnCentimes, tauxPourRevenuAnnuel, type Tranche } from './baremes.ts';

const cache = new Map<string, Map<string, Tranche[]>>();
function table(type: 'perception' | 'rectification', annee: number): Map<string, Tranche[]> {
  const cle = `${type}-${annee}`;
  if (!cache.has(cle)) cache.set(cle, type === 'perception' ? chargerPerception(annee) : chargerRectification(annee));
  return cache.get(cle)!;
}

export const tranchesDe = (annee: number, bareme: string): Tranche[] =>
  table(bareme.startsWith('Cr') ? 'rectification' : 'perception', annee).get(bareme)!;

/** Ce que les publications officielles et les règles impliquent, dans la forme rendue par le port. */
export function resultatAttendu(d: Demande): Resultat {
  return d.bareme.startsWith('Cr') ? rectification(d) : perception(d);
}

function perception({ annee, bareme, revenuContribuable: revenu }: Demande): Resultat {
  const taux = tauxPourRevenuAnnuel(tranchesDe(annee, bareme), revenu);
  return { 'revenu imposé': revenu, taux: taux / 100, impôt: impotEnCentimes(revenu, taux) / 100 };
}

/** Prélèvement de chaque conjoint au barème C-n, impôt global au barème Cr-n sur le revenu cumulé. */
function rectification({ annee, bareme, revenuContribuable: a, revenuConjoint: b = 0 }: Demande): Resultat {
  const c = tranchesDe(annee, `C${bareme.slice(2)}`);
  const [tA, tB, tG] = [tauxPourRevenuAnnuel(c, a), tauxPourRevenuAnnuel(c, b), tauxPourRevenuAnnuel(tranchesDe(annee, bareme), a + b)];
  const [pA, pB, pG] = [impotEnCentimes(a, tA), impotEnCentimes(b, tB), impotEnCentimes(a + b, tG)];
  const solde = pG - pA - pB;
  return {
    'taux contribuable': tA / 100, 'prélèvement contribuable': pA / 100,
    'taux conjoint': tB / 100, 'prélèvement conjoint': pB / 100, 'total couple': (pA + pB) / 100,
    'revenu pour le taux': a + b, 'revenu imposé': a + b, taux: tG / 100, impôt: pG / 100,
    ...(solde < 0 ? { remboursement: -solde / 100 } : { 'restant dû': solde / 100 }),
  };
}
