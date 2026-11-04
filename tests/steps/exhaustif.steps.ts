import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { Then } from '@cucumber/cucumber';
import { chargerPerception, chargerRectification, impotEnCentimes, type Tranche } from '../domaine/baremes.ts';
import { config } from '../support/config.ts';
import type { Monde } from '../support/monde.ts';

const DIX_MINUTES = { timeout: 600_000 };
const annuel = (t: Tranche) => Math.ceil((t.seuilCentimes * 12) / 100);

/** Écarts déjà constatés (A-14, A-15), tolérés sur l'existant seulement : tout nouvel écart fait échouer le balayage. */
const ECARTS_CONNUS = new Set(readFileSync(new URL('../../testdata/baremes/ecarts-service-existant.csv', import.meta.url), 'utf8').trim().split('\n').slice(1));
const nouveauxEcarts = (ecarts: Ecart[], annee: number, bareme: string) =>
  process.env.CALCULETTE_CIBLE === 'reecriture' ? ecarts : ecarts.filter((e) => !ECARTS_CONNUS.has(`${annee},${bareme},${e.revenu}`));

type Ecart = { revenu: number; attendu: [number, number]; obtenu: [unknown, unknown] };

/** Bas et haut de chaque tranche échantillonnée. Tous les écarts sont listés, le premier n'arrête pas le balayage. */
async function balayer(tranches: Tranche[], simuler: (revenu: number) => Promise<Record<string, unknown>>): Promise<Ecart[]> {
  const ecarts: Ecart[] = [];
  for (let i = 0; i < tranches.length; i += config.pasExhaustif) {
    const { tauxCentiemes } = tranches[i];
    const bas = annuel(tranches[i]);
    const revenus = tranches[i + 1] ? [bas, annuel(tranches[i + 1]) - 1] : [bas];
    for (const revenu of revenus) {
      const obtenu = await simuler(revenu);
      const attendu: [number, number] = [tauxCentiemes / 100, impotEnCentimes(revenu, tauxCentiemes) / 100];
      if (obtenu.taux !== attendu[0] || obtenu['impôt'] !== attendu[1]) ecarts.push({ revenu, attendu, obtenu: [obtenu.taux, obtenu['impôt']] });
    }
  }
  return ecarts;
}

Then('chaque tranche de perception du barème {string} en {int} correspond à la publication officielle', DIX_MINUTES, async function (this: Monde, bareme: string, annee: number) {
  const ecarts = await balayer(chargerPerception(annee).get(bareme)!, (revenu) => this.calculette.simuler({ annee, bareme, revenuContribuable: revenu }));
  assert.deepStrictEqual(nouveauxEcarts(ecarts, annee, bareme), []);
});

Then('chaque tranche de rectification du barème {string} en {int} correspond à la publication officielle', DIX_MINUTES, async function (this: Monde, bareme: string, annee: number) {
  const ecarts = await balayer(chargerRectification(annee).get(bareme)!, (revenu) => this.calculette.simuler({ annee, bareme, revenuContribuable: revenu, revenuConjoint: 0 }));
  assert.deepStrictEqual(nouveauxEcarts(ecarts, annee, bareme), []);
});
