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

/** Le revenu annuel est ramené au mois (revenu / 12) pour trouver la tranche. */
export function tauxPourRevenuAnnuel(tranches: Tranche[], revenuAnnuel: number): number {
  const mensuelCentimes = (revenuAnnuel * 100) / 12;
  let taux = 0;
  for (const t of tranches) {
    if (t.seuilCentimes > mensuelCentimes) break;
    taux = t.tauxCentiemes;
  }
  return taux;
}

/** Impôt = revenu × taux, tronqué au multiple de 5 centimes inférieur. */
export function impotEnCentimes(revenuAnnuel: number, tauxCentiemes: number): number {
  const centimes = Math.round(revenuAnnuel * tauxCentiemes) / 100;
  return Math.floor(centimes / 5 + 1e-9) * 5;
}
