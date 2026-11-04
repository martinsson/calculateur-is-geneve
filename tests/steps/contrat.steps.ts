import assert from 'node:assert/strict';
import { Given, Then, When, type DataTable } from '@cucumber/cucumber';
import type { Monde } from '../support/monde.ts';

const estObjet = (v: unknown): v is Record<string, unknown> => typeof v === 'object' && v !== null;

When('j\'appelle sans jeton {word} {string}', async function (this: Monde, methode: string, chemin: string) {
  this.reponse = await this.rest.brut(methode, chemin, undefined, '');
});

When('j\'appelle avec le jeton {string} {word} {string}', async function (this: Monde, jeton: string, methode: string, chemin: string) {
  this.reponse = await this.rest.brut(methode, chemin, undefined, jeton);
});

When('j\'appelle {word} {string}', async function (this: Monde, methode: string, chemin: string) {
  this.reponse = await this.rest.appeler(methode, chemin);
});

When('j\'envoie à {string} le corps :', async function (this: Monde, chemin: string, corps: string) {
  this.reponse = await this.rest.appeler('POST', chemin, JSON.parse(corps));
});

Then('le statut HTTP est {int}', function (this: Monde, statut: number) {
  assert.equal(this.reponse!.statut, statut, this.reponse!.texte);
});

Then('le corps JSON est :', function (this: Monde, attendu: string) {
  assert.deepStrictEqual(this.reponse!.corps, JSON.parse(attendu));
});

Then('le corps JSON contient :', function (this: Monde, attendu: string) {
  const reel = this.reponse!.corps;
  assert.ok(estObjet(reel), this.reponse!.texte);
  const sousEnsemble = Object.fromEntries(Object.keys(JSON.parse(attendu)).map((k) => [k, reel[k]]));
  assert.deepStrictEqual(sousEnsemble, JSON.parse(attendu));
});

Then('le corps texte est {string}', function (this: Monde, attendu: string) {
  assert.equal(this.reponse!.corps, attendu);
});

Then('le corps est vide', function (this: Monde) {
  assert.equal(this.reponse!.texte, '');
});

Then('le corps texte contient {string}', function (this: Monde, attendu: string) {
  assert.match(this.reponse!.texte, new RegExp(attendu.replace(/[.*+?^${}()|[\]\\]/g, '\\$&')));
});

Then('le corps est un tableau de {int} barèmes de {int}', function (this: Monde, nombre: number, annee: number) {
  const liste = this.reponse!.corps as { annee: number; arrondi: number; domaine: string; libelle: string; code: string; tranches: null }[];
  assert.equal(liste.length, nombre);
  for (const b of liste) {
    assert.deepStrictEqual(
      { annee: b.annee, arrondi: b.arrondi, domaine: b.domaine, libelle: b.libelle, tranches: b.tranches },
      { annee, arrondi: 5, domaine: 'AFC.RIMPOTSOURCE', libelle: `${b.code} ICC ${annee}`, tranches: null },
    );
  }
});

Then('le jeton reçu est un jeton invité valable {int} minutes', function (this: Monde, minutes: number) {
  const { jwtToken, groupes } = this.reponse!.corps as { jwtToken: string; groupes: string[] };
  const charge = JSON.parse(Buffer.from(jwtToken.split('.')[1], 'base64url').toString());
  assert.deepStrictEqual(
    { groupes, sub: charge.sub, iss: charge.iss, duree: charge.exp - charge.iat },
    { groupes: ['PUBLIC'], sub: 'GUEST', iss: 'afcael2pub_backend-is', duree: minutes * 60 },
  );
});

Then('les en-têtes de réponse comprennent :', function (this: Monde, table: DataTable) {
  const attendus = table.rowsHash();
  const reels = Object.fromEntries(Object.keys(attendus).map((k) => [k, this.reponse!.entetes.get(k)]));
  assert.deepStrictEqual(reels, attendus);
});

Given('un jeton invité obtenu via {string}', async function (this: Monde, chemin: string) {
  this.reponse = await this.rest.brut('GET', chemin, undefined, '');
  assert.equal(this.reponse.statut, 200);
});

When('j\'utilise ce jeton sur {word} {string}', async function (this: Monde, methode: string, chemin: string) {
  const { jwtToken } = this.reponse!.corps as { jwtToken: string };
  this.reponse = await this.rest.brut(methode, chemin, undefined, jwtToken);
});

When('j\'utilise ce jeton sans en-tête x-tab sur {word} {string}', async function (this: Monde, methode: string, chemin: string) {
  const { jwtToken } = this.reponse!.corps as { jwtToken: string };
  this.reponse = await this.rest.brut(methode, chemin, undefined, jwtToken, {});
});
