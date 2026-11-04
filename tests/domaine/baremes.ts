import { readFileSync } from 'node:fs';

/** Tables officielles publiées par l'AFC (voir testdata/baremes/LISEZMOI.md). */
export type Tranche = { seuilCentimes: number; tauxCentiemes: number };
type Table = Map<string, Tranche[]>;

function charger(fichier: string): Table {
  const table: Table = new Map();
  const lignes = readFileSync(new URL(`../../testdata/baremes/${fichier}`, import.meta.url), 'utf8').trim().split('\n').slice(1);
  for (const ligne of lignes) {
    const [code, seuil, taux] = ligne.split(',');
    if (!table.has(code)) table.set(code, []);
    table.get(code)!.push({ seuilCentimes: Number(seuil), tauxCentiemes: Number(taux) });
  }
  return table;
}

export const chargerPerception = (annee: number): Table => charger(`perception-${annee}.csv`);
export const chargerRectification = (annee: number): Table => charger(`rectification-${annee}.csv`);

const enCentimes = (chf: number) => Math.round(chf * 100);

/**
 * Le revenu annuel est ramené au mois pour trouver la tranche, après arrondi au franc supérieur : les publications
 * bornent les tranches en francs entiers et ne disent rien des centimes. Règle constatée sur le service (API seule,
 * l'écran n'envoie que des francs), voir docs/validation-baremes.md. Calcul entier : aucune erreur de flottant.
 */
export function trancheDuRevenu(tranches: Tranche[], revenuAnnuel: number): Tranche | undefined {
  const annuelCentimes = Math.ceil(enCentimes(revenuAnnuel) / 100) * 100;
  let trouvee: Tranche | undefined;
  for (const t of tranches) {
    if (t.seuilCentimes * 12 > annuelCentimes) break;
    trouvee = t;
  }
  return trouvee;
}

export const tauxPourRevenuAnnuel = (tranches: Tranche[], revenuAnnuel: number): number =>
  trancheDuRevenu(tranches, revenuAnnuel)?.tauxCentiemes ?? 0;

/** Impôt = revenu × taux, tronqué au multiple de 5 centimes inférieur. Calcul entier. */
export function impotEnCentimes(revenuAnnuel: number, tauxCentiemes: number): number {
  return Math.floor((enCentimes(revenuAnnuel) * tauxCentiemes) / 50_000) * 5;
}

/** Premier revenu annuel entier de la tranche. */
export const revenuAnnuelMinimal = (t: Tranche): number => Math.ceil((t.seuilCentimes * 12) / 100);
