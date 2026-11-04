import assert from 'node:assert/strict';
import { Given, Then, When, type DataTable } from '@cucumber/cucumber';
import { CHAMP_PAR_NOM as CHAMP } from '../drivers/piloteUi.ts';
import type { Route } from 'playwright';
import type { Monde } from '../support/monde.ts';

const champ = (m: Monde, nom: string) => m.ui.champ(CHAMP[nom]);
const texte = (s: string) => s.replace(/\s+/g, ' ').trim();

Given('la calculette est ouverte', async function (this: Monde) { await this.ui.ouvrir(); });

Given('l\'année {int} et le barème {string} sont choisis', async function (this: Monde, annee: number, bareme: string) {
  await this.ui.ouvrir();
  await this.ui.choisirAnnee(annee);
  await this.ui.choisirBareme(bareme);
});

When('je choisis l\'année {int}', async function (this: Monde, annee: number) { await this.ui.choisirAnnee(annee); });
When('je choisis le barème {string}', async function (this: Monde, b: string) { await this.ui.choisirBareme(b); });
When('je tape {string} dans le champ {string}', async function (this: Monde, valeur: string, nom: string) { await champ(this, nom).pressSequentially(valeur); });
When('je quitte le champ {string}', async function (this: Monde, nom: string) { await champ(this, nom).blur(); });
When('je clique dans le champ {string}', async function (this: Monde, nom: string) { await champ(this, nom).click(); });
When('je place le focus sur le champ {string}', async function (this: Monde, nom: string) { await champ(this, nom).focus(); });
When('je survole le champ {string}', async function (this: Monde, nom: string) { await champ(this, nom).hover(); });
When('je coche {string}', async function (this: Monde, nom: string) { await champ(this, nom).check(); });
When('je lance le calcul', async function (this: Monde) { await this.ui.calculer(); });
When('je valide avec la touche Entrée dans le champ {string}', async function (this: Monde, nom: string) { await champ(this, nom).press('Enter'); });
When('je clique sur {string}', async function (this: Monde, bouton: string) { await this.ui.page.getByRole('button', { name: bouton }).click(); });
When('je recharge la page', async function (this: Monde) { await this.ui.page.reload(); });
When('j\'ouvre directement l\'étape {int}', async function (this: Monde, n: number) { await this.ui.page.goto(this.ui.urlEtape(n)); });

async function calculerPerception(m: Monde, bareme: string, annee: number, revenu: number | string) {
  await m.ui.remplir({ annee, bareme, revenuContribuable: revenu as number });
  await m.ui.calculer();
  await m.ui.attendreResultat();
}

When('je calcule le barème {string} en {int} pour {int} CHF', async function (this: Monde, bareme: string, annee: number, revenu: number) {
  await calculerPerception(this, bareme, annee, revenu);
});

When('je calcule le barème {string} en {int} pour {string} CHF', async function (this: Monde, bareme: string, annee: number, revenu: string) {
  await calculerPerception(this, bareme, annee, revenu);
});

When('je calcule la rectification {string} en {int} pour {int} CHF et {int} CHF', async function (this: Monde, bareme: string, annee: number, revenu: number, conjoint: number) {
  await this.ui.remplir({ annee, bareme, revenuContribuable: revenu, revenuConjoint: conjoint });
  await this.ui.calculer();
  await this.ui.attendreResultat();
});

Then('le champ {string} contient {string}', async function (this: Monde, nom: string, valeur: string) {
  assert.equal(await champ(this, nom).inputValue(), valeur);
});

Then('le champ {string} est visible', async function (this: Monde, nom: string) { await champ(this, nom).waitFor({ state: 'visible' }); });
Then('le champ {string} est absent', async function (this: Monde, nom: string) { await champ(this, nom).waitFor({ state: 'detached' }); });
Then('le champ {string} est désactivé', async function (this: Monde, nom: string) { assert.equal(await champ(this, nom).isDisabled(), true); });
Then('le champ {string} est activé', async function (this: Monde, nom: string) {
  await this.ui.page.waitForFunction((l) => {
    const label = [...document.querySelectorAll('label')].find((x) => x.textContent?.trim() === l);
    const el = label && document.getElementById(label.htmlFor) as HTMLSelectElement | null;
    return el && !el.disabled;
  }, CHAMP[nom]);
});
Then('la case {string} est cochée', async function (this: Monde, nom: string) { assert.equal(await champ(this, nom).isChecked(), true); });
Then('la case {string} est décochée', async function (this: Monde, nom: string) { assert.equal(await champ(this, nom).isChecked(), false); });

Then('{int} message(s) {string} est/sont affiché(s)', async function (this: Monde, nombre: number, message: string) {
  const messages = this.ui.page.locator('.text-danger', { hasText: message });
  await messages.nth(nombre - 1).waitFor();
  assert.equal(await messages.count(), nombre);
});

Then('aucun message {string} n\'est affiché', async function (this: Monde, message: string) {
  await this.ui.page.locator('.text-danger', { hasText: message }).first().waitFor({ state: 'detached' });
});

Then('le message {string} n\'est pas affiché', async function (this: Monde, message: string) {
  assert.equal(await this.ui.page.getByText(message).count(), 0);
});

Then('la page affiche {string}', async function (this: Monde, attendu: string) {
  // innerText plutôt que getByText : A-04 affiche son message dans un <select>, jamais « visible » pour Playwright.
  await this.ui.page.waitForFunction((t) => document.body.innerText.replace(/\s+/g, ' ').includes(t), attendu);
});

Then('la page n\'affiche pas {string}', async function (this: Monde, attendu: string) {
  await this.ui.page.getByRole('button').first().waitFor();
  assert.equal(await this.ui.page.getByText(attendu, { exact: false }).count(), 0);
});

Then('l\'infobulle affiche :', async function (this: Monde, attendu: string) {
  const bulle = this.ui.page.getByRole('tooltip');
  await bulle.waitFor();
  assert.equal(texte(await bulle.innerText()), texte(attendu));
});

Then('je suis à l\'étape {int}', async function (this: Monde, n: number) {
  await this.ui.page.waitForURL(new RegExp(`etape${n}$`));
});

Then('la progression indique {string}', async function (this: Monde, attendu: string) {
  await this.ui.page.locator('.progression', { hasText: attendu }).waitFor();
});

Then('les étapes affichées sont {string} avec {string} active', async function (this: Monde, etapes: string, active: string) {
  const liste = await this.ui.page.locator('span.etape').allInnerTexts();
  assert.equal(liste.map(texte).join(', '), etapes);
  assert.equal(texte(await this.ui.page.locator('span.etape.active').innerText()), active);
});

Then('les données en entrée sont :', async function (this: Monde, table: DataTable) {
  const legende = this.ui.page.locator('table', { hasText: 'Données en entrée' });
  await legende.waitFor();
  const lignes = await legende.locator('tbody tr').evaluateAll((trs) =>
    trs.map((tr) => [...tr.querySelectorAll('td')].map((td) => (td as HTMLElement).innerText.trim())));
  assert.deepStrictEqual(lignes, table.raw());
});

Then('les légendes des tableaux sont :', async function (this: Monde, table: DataTable) {
  const legendes = await this.ui.page.locator('table caption').allInnerTexts();
  assert.deepStrictEqual(legendes.map(texte), table.raw().map(([l]) => l));
});

Then('le lien {string} pointe vers {string}', async function (this: Monde, nom: string, url: string) {
  const lien = this.ui.page.locator('a').filter({ hasText: new RegExp(`^\\s*${nom}\\s*$`) }).first();
  assert.equal(await lien.getAttribute('href'), url);
});

Then('le titre de l\'onglet est {string}', async function (this: Monde, titre: string) {
  assert.equal(await this.ui.page.title(), titre);
});

Then('la question de calcul a été envoyée avec :', function (this: Monde, attendu: string) {
  const derniere = this.requetes.at(-1);
  assert.deepStrictEqual(derniere?.corps, JSON.parse(attendu));
});

const CHAMPS_DE_LA_DEMANDE: Record<string, string> = { année: 'annee', barème: 'codeBareme', 'revenu contribuable': 'revenuContribuable', 'revenu conjoint': 'revenuConjoint' };

Then('le calcul a été demandé pour :', function (this: Monde, table: DataTable) {
  const corps = this.requetes.at(-1)?.corps as Record<string, unknown>;
  const demande = Object.fromEntries(Object.keys(table.rowsHash()).map((champ) => [champ, String(corps[CHAMPS_DE_LA_DEMANDE[champ]])]));
  assert.deepStrictEqual(demande, table.rowsHash());
});

Given('j\'observe les appels au calcul', async function (this: Monde) {
  this.ui.page.on('request', (r) => {
    if (r.method() === 'POST' && r.url().includes('/is/calculImpotSalarie')) this.requetes.push({ url: r.url(), corps: r.postDataJSON() });
  });
});

Then('l\'année de taux de change demandée est {int}', async function (this: Monde, annee: number) {
  assert.deepStrictEqual(this.ui.coursRecus.map((u) => u.split('/titre/coursAnnuel/')[1]), [`${annee}/EUR`]);
});

Given('la date du jour est le {string}', async function (this: Monde, date: string) {
  await this.ui.page.clock.setFixedTime(new Date(date));
});

When('j\'attends le taux de change de {int}', async function (this: Monde, annee: number) {
  await this.ui.attendreCours(annee);
});

// --- Simulateur de backend : pour les situations impossibles à provoquer sur le service réel.
Given('le backend répond sans jeton aux listes et au taux de change', async function (this: Monde) {
  const json = (r: Route, corps: unknown) => r.fulfill({ status: 200, contentType: 'application/json', body: JSON.stringify(corps) });
  await this.ui.page.route('**/bareme/lastPeriod/**', (r) => json(r, [2024, 2025, 2026]));
  await this.ui.page.route('**/bareme/list/**', (r) => json(r, [{ id: 1, code: 'A0' }]));
  await this.ui.page.route('**/titre/coursAnnuel/**', (r) => json(r, { valeurMoyen: 1, valeurCloture: 1 }));
});

Given('le backend répond {int} au calcul', async function (this: Monde, statut: number) {
  await this.ui.page.route('**/is/calculImpotSalarie', (r) => r.fulfill({ status: statut, contentType: 'application/json', body: '{"error":"simulé","description":"simulé"}' }));
});

Given('le backend répond {int} à la liste des années', async function (this: Monde, statut: number) {
  await this.ui.page.route('**/bareme/lastPeriod/**', (r) => r.fulfill({ status: statut, contentType: 'application/json', body: '{"error":"simulé"}' }));
});

Given('le backend répond {int} à la liste des barèmes de {int}', async function (this: Monde, statut: number, annee: number) {
  await this.ui.page.route(`**/bareme/list/${annee}`, (r) => r.fulfill({ status: statut, contentType: 'application/json', body: '{"error":"simulé"}' }));
});

Given('le backend calcule un solde de rectification de {float} CHF', async function (this: Monde, solde: number) {
  await this.ui.page.route('**/is/calculImpotSalarie', (r) => r.fulfill({
    status: 200, contentType: 'application/json',
    body: JSON.stringify({
      annee: 2026, codeBareme: 'Cr0', revenuContribuable: 100000, revenuConjoint: 0, revenuGlobal: 100000,
      tauxContribuable: 0.1, tauxConjoint: 0, tauxGlobal: 0.1, impotDuContribuable: 10000, impotDuConjoint: null,
      impotDuGlobal: 10000, impotRemboursement: solde, pourLeTaux: false,
    }),
  }));
});
