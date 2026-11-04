import assert from 'node:assert/strict';
import { Then } from '@cucumber/cucumber';
import { chargerPerception, chargerRectification, impotEnCentimes } from '../domaine/baremes.ts';
import { config } from '../support/config.ts';
import type { Monde } from '../support/monde.ts';

const DIX_MINUTES = { timeout: 600_000 };

Then('chaque tranche de perception du barème {string} en {int} correspond à la publication officielle', DIX_MINUTES, async function (this: Monde, bareme: string, annee: number) {
  const tranches = chargerPerception(annee).get(bareme)!;
  for (let i = 0; i < tranches.length; i += config.pasExhaustif) {
    const { seuilCentimes, tauxCentiemes } = tranches[i];
    const revenu = Math.ceil((seuilCentimes * 12) / 100);
    const obtenu = await this.calculette.simuler({ annee, bareme, revenuContribuable: revenu });
    assert.deepStrictEqual(obtenu, { 'revenu imposé': revenu, taux: tauxCentiemes / 100, impôt: impotEnCentimes(revenu, tauxCentiemes) / 100 });
  }
});

Then('chaque tranche de rectification du barème {string} en {int} correspond à la publication officielle', DIX_MINUTES, async function (this: Monde, bareme: string, annee: number) {
  const tranches = chargerRectification(annee).get(bareme)!;
  for (let i = 0; i < tranches.length; i += config.pasExhaustif) {
    const { seuilCentimes, tauxCentiemes } = tranches[i];
    const revenu = Math.ceil((seuilCentimes * 12) / 100);
    const obtenu = await this.calculette.simuler({ annee, bareme, revenuContribuable: revenu, revenuConjoint: 0 });
    assert.deepStrictEqual([obtenu.taux, obtenu['impôt']], [tauxCentiemes / 100, impotEnCentimes(revenu, tauxCentiemes) / 100]);
  }
});
