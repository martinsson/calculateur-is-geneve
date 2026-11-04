import assert from 'node:assert/strict';
import { Then, When, type DataTable } from '@cucumber/cucumber';
import { CalculRefuse, CLES_MONTANT, type Resultat } from '../drivers/port.ts';
import type { Monde } from '../support/monde.ts';

/** Traduit les libellés du tableau en objet attendu, à la précision du canal testé. */
function attendu(monde: Monde, table: DataTable): Resultat {
  const res: Resultat = {};
  for (const [cle, valeur] of Object.entries(table.rowsHash())) {
    if (valeur === '-') { res[cle] = null; continue; }
    const nombre = Number(valeur);
    res[cle] = CLES_MONTANT.includes(cle) ? monde.calculette.restituerMontant(nombre) : nombre;
  }
  return res;
}

When('je simule le barème {string} en {int} avec un revenu de {int} CHF', async function (this: Monde, bareme: string, annee: number, revenu: number) {
  this.resultat = await this.calculette.simuler({ annee, bareme, revenuContribuable: revenu });
});

When('je simule la rectification {string} en {int} avec des revenus de {int} CHF et {int} CHF pour le conjoint', async function (this: Monde, bareme: string, annee: number, revenu: number, conjoint: number) {
  this.resultat = await this.calculette.simuler({ annee, bareme, revenuContribuable: revenu, revenuConjoint: conjoint });
});

When('je simule la rectification {string} en {int} « pour le taux » avec des revenus de {int} CHF et {int} CHF pour le conjoint', async function (this: Monde, bareme: string, annee: number, revenu: number, conjoint: number) {
  this.resultat = await this.calculette.simuler({ annee, bareme, revenuContribuable: revenu, revenuConjoint: conjoint, pourLeTaux: true });
});

When('je tente de simuler le barème {string} en {int} avec un revenu de {int} CHF', async function (this: Monde, bareme: string, annee: number, revenu: number) {
  this.erreur = await this.calculette.simuler({ annee, bareme, revenuContribuable: revenu }).then(() => undefined, (e: unknown) => e);
});

Then('le calcul est refusé', function (this: Monde) {
  assert.ok(this.erreur instanceof CalculRefuse, `Refus attendu, obtenu : ${String(this.erreur)}`);
});

Then('le résultat est :', function (this: Monde, table: DataTable) {
  assert.deepStrictEqual(this.resultat, attendu(this, table));
});

When('je demande les années disponibles', async function (this: Monde) {
  this.liste = await this.calculette.anneesDisponibles();
});

When('je demande les barèmes de {int}', async function (this: Monde, annee: number) {
  this.liste = await this.calculette.baremesDisponibles(annee);
});

Then('la liste est {string}', function (this: Monde, attendue: string) {
  assert.equal(this.liste!.join(' '), attendue);
});
