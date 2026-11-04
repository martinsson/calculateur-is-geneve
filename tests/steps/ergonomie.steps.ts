import assert from 'node:assert/strict';
import { AxeBuilder } from '@axe-core/playwright';
import { Given, Then, When, type DataTable } from '@cucumber/cucumber';
import type { Page } from 'playwright';
import { CHAMP_PAR_NOM } from '../drivers/piloteUi.ts';
import { config } from '../support/config.ts';
import type { Monde } from '../support/monde.ts';

const TOUCHES: Record<string, string> = { Tab: 'Tab', 'Maj+Tab': 'Shift+Tab', Entrée: 'Enter', Espace: 'Space', Échap: 'Escape' };
const NIVEAUX_AUDITES = ['wcag2a', 'wcag2aa', 'wcag21a', 'wcag21aa', 'best-practice'];

const champ = (m: Monde, nom: string) => m.ui.champ(CHAMP_PAR_NOM[nom]);
const bouton = (m: Monde, nom: string) => m.ui.page.getByRole('button', { name: nom });
const lien = (m: Monde, nom: string) => m.ui.page.locator('a').filter({ hasText: new RegExp(`^\\s*${nom}\\s*$`) }).first();
const infobulle = (m: Monde) => m.ui.page.getByRole('tooltip');

/** Le nom que l'utilisateur voit sur l'élément qui a le focus : libellé du champ, ou texte du bouton et du lien. */
const nomDuFocus = (page: Page) => page.evaluate(() => {
  const el = document.activeElement as HTMLInputElement | null;
  if (!el || el === document.body) return '(aucun)';
  return el.labels?.[0]?.innerText.trim() || (el as HTMLElement).innerText?.trim() || '(sans nom)';
});

async function attendre(condition: () => boolean | Promise<boolean>, description: string): Promise<void> {
  for (let essai = 0; essai < 100; essai++) {
    if (await condition()) return;
    await new Promise((suite) => setTimeout(suite, 50));
  }
  throw new Error(`Condition jamais atteinte : ${description}`);
}

async function parcoursDuFocus(m: Monde, depart: string, touche: string, attendu: string[]): Promise<void> {
  await champ(m, depart).focus();
  const parcours: string[] = [];
  for (const _ of attendu) {
    await m.ui.page.keyboard.press(touche);
    parcours.push(await nomDuFocus(m.ui.page));
  }
  assert.deepStrictEqual(parcours, attendu);
}

// --- Clavier
Then('en tabulant depuis le champ {string}, le focus parcourt :', async function (this: Monde, depart: string, table: DataTable) {
  await parcoursDuFocus(this, depart, 'Tab', table.raw().map(([nom]) => nom));
});

Then('en tabulant à rebours depuis le champ {string}, le focus parcourt :', async function (this: Monde, depart: string, table: DataTable) {
  await parcoursDuFocus(this, depart, 'Shift+Tab', table.raw().map(([nom]) => nom));
});

When('j\'appuie sur la touche {string}', async function (this: Monde, touche: string) { await this.ui.page.keyboard.press(TOUCHES[touche]); });
When('je tape au clavier {string}', async function (this: Monde, texte: string) { await this.ui.page.keyboard.type(texte); });
When('je place le focus sur le bouton {string}', async function (this: Monde, nom: string) { await bouton(this, nom).focus(); });
When('j\'efface le dernier caractère', async function (this: Monde) { await this.ui.page.keyboard.press('Backspace'); });
When('je déplace le curseur de {int} caractères vers la gauche', async function (this: Monde, nombre: number) {
  for (let i = 0; i < nombre; i++) await this.ui.page.keyboard.press('ArrowLeft');
});

// Insère le texte comme un collage (mêmes événements), sans partager le presse-papiers entre scénarios parallèles.
When('je colle {string} dans le champ {string}', async function (this: Monde, texte: string, nom: string) {
  await champ(this, nom).click();
  await this.ui.page.evaluate((t) => document.execCommand('insertText', false, t), texte);
});

Then('le focus est sur {string}', async function (this: Monde, attendu: string) { assert.equal(await nomDuFocus(this.ui.page), attendu); });
Then('le focus n\'est sur aucun élément', async function (this: Monde) {
  await attendre(async () => (await nomDuFocus(this.ui.page)) === '(aucun)', 'focus sur la page');
});

When('la liste des barèmes de {int} est chargée', async function (this: Monde, annee: number) { await this.ui.attendreListeBaremes(annee); });

// --- Navigation
When('j\'ouvre la racine de l\'application', async function (this: Monde) { await this.ui.page.goto(config.urlFront); });
When('j\'ouvre l\'adresse {string}', async function (this: Monde, ancre: string) { await this.ui.page.goto(`${config.urlFront}${ancre}`); });
When('j\'ouvre l\'étape 1 avec les paramètres {string}', async function (this: Monde, parametres: string) {
  await this.ui.page.goto(`${this.ui.urlEtape(1)}?${parametres}`);
  await champ(this, 'année').locator('option').first().waitFor({ state: 'attached' });
});
When('je reviens en arrière dans le navigateur', async function (this: Monde) { await this.ui.page.goBack(); });
When('je vais en avant dans le navigateur', async function (this: Monde) { await this.ui.page.goForward(); });
When('je fais défiler la page jusqu\'en bas', async function (this: Monde) { await this.ui.page.evaluate(() => window.scrollTo(0, document.body.scrollHeight)); });
When('je clique sur le lien sans nom de l\'en-tête', async function (this: Monde) { await this.ui.page.locator('header a').last().click(); });

Given('l\'écran mesure {int} pixels de large et {int} de haut', async function (this: Monde, width: number, height: number) {
  await this.ui.page.setViewportSize({ width, height });
});

Then('l\'adresse de la page se termine par {string}', async function (this: Monde, fin: string) {
  await attendre(() => this.ui.page.url().endsWith(fin), `adresse finissant par ${fin}`);
});

Then('la page est tout en haut', async function (this: Monde) {
  await attendre(() => this.ui.page.evaluate(() => window.scrollY === 0), 'page en haut');
});

Then('la zone de contenu est vide', async function (this: Monde) {
  await this.ui.page.locator('#texte_bordure').waitFor({ state: 'attached' });
  assert.equal((await this.ui.page.locator('#texte_bordure').innerText()).trim(), '');
});

Then('le champ {string} est visible dans la fenêtre', async function (this: Monde, nom: string) {
  const element = await champ(this, nom).elementHandle();
  await attendre(() => this.ui.page.evaluate((e) => {
    const { top, bottom } = (e as Element).getBoundingClientRect();
    return top >= 0 && bottom <= window.innerHeight;
  }, element), `champ ${nom} dans la fenêtre`);
});

Then('le lien {string} s\'ouvre dans un nouvel onglet', async function (this: Monde, nom: string) {
  assert.equal(await lien(this, nom).getAttribute('target'), '_blank');
});

// --- Attente d'une réponse : le simulateur retient la réponse jusqu'à ce que le scénario la libère.
Given('le calcul met du temps à répondre', async function (this: Monde) {
  const liberation = new Promise<void>((liberer) => { this.libererCalcul = liberer; });
  await this.ui.page.route('**/is/calculImpotSalarie', async (r) => { await liberation; await r.continue().catch(() => {}); });
});

When('la réponse du calcul arrive', function (this: Monde) { this.libererCalcul?.(); });

Then('le message d\'attente {string} est affiché', async function (this: Monde, message: string) {
  await this.ui.page.getByText(message).first().waitFor();
});
Then('le message d\'attente {string} n\'est plus affiché', async function (this: Monde, message: string) {
  await this.ui.page.getByText(message).first().waitFor({ state: 'detached' });
});
Then('le bouton {string} ne peut pas être cliqué', async function (this: Monde, nom: string) {
  await assert.rejects(bouton(this, nom).click({ trial: true, timeout: 500 }));
});

Then('le calcul a été demandé {int} fois', async function (this: Monde, nombre: number) {
  await attendre(() => this.requetes.length >= nombre, `${nombre} demandes de calcul`);
  assert.equal(this.requetes.length, nombre);
});

// --- Validation et infobulle
Then('le champ {string} est marqué invalide', async function (this: Monde, nom: string) {
  await attendre(async () => (await champ(this, nom).getAttribute('aria-invalid')) === 'true', `${nom} invalide`);
});
Then('le champ {string} n\'est pas marqué invalide', async function (this: Monde, nom: string) {
  assert.notEqual(await champ(this, nom).getAttribute('aria-invalid'), 'true');
});
Then('l\'infobulle est affichée', async function (this: Monde) { await infobulle(this).waitFor(); });
Then('l\'infobulle n\'est pas affichée', async function (this: Monde) { await infobulle(this).waitFor({ state: 'hidden' }); });
Then('l\'infobulle contient {string}', async function (this: Monde, texte: string) {
  await this.ui.page.getByRole('tooltip').filter({ hasText: texte }).waitFor();
});
Then('l\'infobulle s\'affiche à droite du champ {string}', async function (this: Monde, nom: string) {
  await infobulle(this).waitFor();
  await attendre(async () => (await infobulle(this).boundingBox())!.x >= (await boite(this, nom)).x + (await boite(this, nom)).width - 1, 'infobulle à droite');
});
Then('l\'infobulle s\'affiche en dessous du champ {string}', async function (this: Monde, nom: string) {
  await infobulle(this).waitFor();
  await attendre(async () => (await infobulle(this).boundingBox())!.y >= (await boite(this, nom)).y + (await boite(this, nom)).height - 1, 'infobulle en dessous');
});
const boite = async (m: Monde, nom: string) => (await champ(m, nom).boundingBox())!;

// --- Accessibilité
Then('la langue de la page est {string}', async function (this: Monde, langue: string) {
  assert.equal(await this.ui.page.locator('html').getAttribute('lang'), langue);
});

Then('un champ porte le libellé {string} et est annoncé comme obligatoire', async function (this: Monde, libelle: string) {
  assert.equal(await this.ui.page.getByLabel(libelle, { exact: true }).getAttribute('aria-required'), 'true');
});

Then('une case est annoncée avec un nom commençant par {string}', async function (this: Monde, debut: string) {
  await this.ui.page.getByRole('checkbox', { name: new RegExp(`^\\s*${debut}`) }).waitFor();
});

Then('la barre de progression vaut {int} sur 100', async function (this: Monde, valeur: number) {
  const barre = this.ui.page.locator('nav').getByRole('progressbar');
  await attendre(async () => (await barre.getAttribute('aria-valuenow')) === String(valeur), `progression ${valeur}`);
  assert.equal(await barre.getAttribute('aria-valuemax'), '100');
});

Then('chaque tableau a une légende et {int} en-têtes de colonne', async function (this: Monde, nombre: number) {
  const tableaux = await this.ui.page.locator('table').evaluateAll((liste) => liste.map((t) => [!!t.querySelector('caption'), t.querySelectorAll('th[scope=col]').length]));
  assert.deepStrictEqual(tableaux, tableaux.map(() => [true, nombre]));
});

Then('une alerte annonce {string}', async function (this: Monde, message: string) {
  await this.ui.page.getByRole('alert').filter({ hasText: message }).first().waitFor();
});

Then('le style de {string} change quand il reçoit le focus', async function (this: Monde, nom: string) {
  const element = this.ui.page.getByLabel(nom, { exact: true }).or(this.ui.page.getByRole('button', { name: nom, exact: true })).or(this.ui.page.getByRole('link', { name: nom, exact: true })).first();
  const style = () => element.evaluate((e) => { const s = getComputedStyle(e); return [s.outlineStyle, s.boxShadow, s.borderColor].join('|'); });
  const avant = await style();
  await element.focus();
  await attendre(async () => (await style()) !== avant, `style de ${nom} au focus`);
});

Then('l\'infobulle est reliée au champ {string}', async function (this: Monde, nom: string) {
  await infobulle(this).waitFor();
  assert.equal(await champ(this, nom).getAttribute('aria-describedby'), await infobulle(this).getAttribute('id'));
});

Then('le champ {string} n\'est relié à aucun message', async function (this: Monde, nom: string) {
  assert.equal(await champ(this, nom).getAttribute('aria-describedby'), null);
});

Then('le message {string} n\'est pas annoncé comme une alerte', async function (this: Monde, message: string) {
  assert.equal(await this.ui.page.getByRole('alert').filter({ hasText: message }).count(), 0);
});

Then('l\'audit d\'accessibilité relève exactement :', async function (this: Monde, table: DataTable) {
  await this.ui.page.getByText('Attendez svp...').first().waitFor({ state: 'detached' });
  const { violations } = await new AxeBuilder({ page: this.ui.page }).withTags(NIVEAUX_AUDITES).analyze();
  assert.deepStrictEqual(violations.map((v) => v.id).sort(), table.raw().map(([regle]) => regle).sort());
});

Then('la page ne défile pas horizontalement', async function (this: Monde) {
  await this.ui.page.locator('form, table').first().waitFor();
  const { largeurContenu, largeurFenetre } = await this.ui.page.evaluate(() => ({ largeurContenu: document.documentElement.scrollWidth, largeurFenetre: document.documentElement.clientWidth }));
  assert.equal(largeurContenu, largeurFenetre);
});

Then('l\'étape {string} est masquée', async function (this: Monde, nom: string) {
  await this.ui.page.locator('span.etape', { hasText: nom }).waitFor({ state: 'hidden' });
});
Then('l\'étape {string} est visible', async function (this: Monde, nom: string) {
  await this.ui.page.locator('span.etape', { hasText: nom }).waitFor();
});

Then('le champ {string} ne demande pas de clavier numérique', async function (this: Monde, nom: string) {
  const { type, mode } = await champ(this, nom).evaluate((e) => ({ type: (e as HTMLInputElement).type, mode: (e as HTMLInputElement).inputMode }));
  assert.deepStrictEqual({ type, mode }, { type: 'text', mode: '' });
});

Then('le tableau de résultat affiche :', async function (this: Monde, table: DataTable) {
  const lignes = await this.ui.page.locator('table', { has: this.ui.page.locator('caption', { hasText: /^\s*Résultat\s*$/ }) }).locator('tbody tr').evaluateAll((trs) =>
    trs.map((tr) => [...tr.querySelectorAll('td')].map((td) => (td as HTMLElement).innerText.trim())));
  assert.deepStrictEqual(lignes, table.raw());
});

// --- Contrat technique du front existant
Given('le backend répond {int} au taux de change', async function (this: Monde, statut: number) {
  await this.ui.page.route('**/titre/coursAnnuel/**', (r) => r.fulfill({ status: statut, contentType: 'application/json', body: '{"error":"simulé"}' }));
});

Given('le backend répond {int} une seule fois au calcul', async function (this: Monde, statut: number) {
  let dejaRepondu = false;
  await this.ui.page.route('**/is/calculImpotSalarie', (r) => {
    if (dejaRepondu) return r.continue();
    dejaRepondu = true;
    return r.fulfill({ status: statut, contentType: 'application/json', body: '{}' });
  });
});

Given('j\'observe les demandes de jeton', function (this: Monde) {
  this.ui.page.on('request', (r) => { if (r.url().endsWith('/auth')) this.demandesDeJeton += 1; });
});

Then('un jeton a été demandé {int} fois', function (this: Monde, nombre: number) { assert.equal(this.demandesDeJeton, nombre); });

Given('j\'observe les en-têtes envoyés au backend', function (this: Monde) {
  this.ui.page.on('request', (r) => { if (r.url().includes('/backend/rest/')) this.entetes = Object.keys(r.headers()).filter((e) => e.startsWith('x-') || e.startsWith('access-control')).sort(); });
});

Then('le stockage de l\'onglet contient {string}', async function (this: Monde, attendu: string) {
  await attendre(async () => (await this.ui.page.evaluate(() => Object.keys(sessionStorage).sort().join(', '))) === attendu, `stockage ${attendu}`);
});
Then('le stockage durable du navigateur contient {string}', async function (this: Monde, attendu: string) {
  assert.equal(await this.ui.page.evaluate(() => Object.keys(localStorage).sort().join(', ')), attendu);
});
Then('le dernier appel au backend porte les en-têtes {string}', async function (this: Monde, attendu: string) {
  await attendre(() => this.entetes.join(', ') === attendu, `en-têtes ${attendu}`);
});
