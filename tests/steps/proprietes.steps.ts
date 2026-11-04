import assert from 'node:assert/strict';
import { appendFileSync, mkdirSync, readFileSync } from 'node:fs';
import { Given, Then, When } from '@cucumber/cucumber';
import { CalculetteReference } from '../drivers/calculetteReference.ts';
import type { Demande, Resultat } from '../drivers/port.ts';
import { tranchesDe } from '../domaine/oracle.ts';
import { Budget, lancer, type Bilan, type Echec } from '../proprietes/campagne.ts';
import { config } from '../support/config.ts';
import type { Monde } from '../support/monde.ts';

type MondeCampagne = Monde & { bilan?: Bilan; reference?: CalculetteReference };

const UNE_HEURE = { timeout: 3_600_000 };
const budget = new Budget(config.budgetReduction);
const dejaVues = new Set<string>();

/** Écarts déjà signalés en issues : tolérés sur l'existant seulement, tout nouvel écart fait échouer la campagne. */
const CONNUS = new Set(readFileSync(new URL('../../testdata/baremes/ecarts-campagne-service-existant.csv', import.meta.url), 'utf8').trim().split('\n').slice(1).map((l) => l.split(',').slice(0, 3).join(',')));

/** A-14 touche toutes les tranches concernées, donc une règle plutôt qu'une liste : Cr0-Cr4 2024, dernier franc d'une tranche. */
function estDernierFrancCr2024({ initial: d }: Echec): boolean {
  if (d.annee !== 2024 || !/^Cr[0-4]$/.test(d.bareme)) return false;
  const cumul = d.revenuContribuable + (d.revenuConjoint ?? 0);
  const suivante = tranchesDe(d.annee, d.bareme).find((t) => t.seuilCentimes * 12 > cumul * 100);
  return suivante?.seuilCentimes === ((cumul + 1) * 100) / 12;
}

const nouveaux = (b: Bilan) => (process.env.CALCULETTE_CIBLE === 'reecriture' ? b.echecs : b.echecs.filter((e) => !CONNUS.has(e.signature) && !estDernierFrancCr2024(e)));

/** Graine dérivée de la catégorie : ajouter une catégorie ne change pas les cas des autres. */
const graineDe = (categorie: string) => [...categorie].reduce((h, c) => (Math.imul(h, 31) + c.charCodeAt(0)) >>> 0, config.graine);

When('je joue {int} cas {string}', UNE_HEURE, async function (this: MondeCampagne, nombre: number, categorie: string) {
  const total = Math.ceil(nombre * config.multiplicateurCas);
  this.bilan = await lancer(this.calculette, categorie, total, graineDe(categorie), budget, dejaVues);
  mkdirSync('reports', { recursive: true });
  appendFileSync('reports/proprietes.jsonl', `${JSON.stringify({ categorie, ...this.bilan })}\n`);
});

Then('le service correspond aux publications, hors écarts déjà signalés', function (this: MondeCampagne) {
  assert.deepStrictEqual(nouveaux(this.bilan!).map(({ minimal, ecarts, etendue, signature }) => ({ signature, minimal, etendue, ecarts })), []);
});

// --- Preuve que le harnais fonctionne : aucune requête réseau.
const avecTaux = (r: Resultat, taux: number): Resultat => ({ ...r, taux });

Given('une calculette de référence dont la tranche de {int} CHF par mois du barème {string} en {int} a un taux faux', function (this: MondeCampagne, mensuel: number, bareme: string, annee: number) {
  this.reference = new CalculetteReference((d: Demande, r: Resultat) => {
    const dansTranche = d.bareme === bareme && d.annee === annee && d.revenuContribuable >= mensuel * 12 && d.revenuContribuable < (mensuel + 200) * 12;
    return dansTranche ? avecTaux(r, 1) : r;
  });
});

Given('une calculette de référence dont le dernier franc de {int} CHF annuels du barème {string} en {int} est faux', function (this: MondeCampagne, revenu: number, bareme: string, annee: number) {
  this.reference = new CalculetteReference((d: Demande, r: Resultat) => (d.bareme === bareme && d.annee === annee && d.revenuContribuable + (d.revenuConjoint ?? 0) === revenu ? avecTaux(r, 1) : r));
});

Given('une calculette de référence sans défaut', function (this: MondeCampagne) { this.reference = new CalculetteReference(); });

When('la campagne joue {int} cas {string} sur cette calculette', UNE_HEURE, async function (this: MondeCampagne, nombre: number, categorie: string) {
  this.bilan = await lancer(this.reference!, categorie, nombre, config.graine, new Budget(1000));
});

Then('aucun échec n\'est signalé', function (this: MondeCampagne) { assert.deepStrictEqual(this.bilan!.echecs, []); });

Then('un échec est réduit au revenu de {int} CHF, étendue {string}', function (this: MondeCampagne, revenu: number, etendue: string) {
  const reduits = this.bilan!.echecs.filter((e) => e.etendue !== 'non mesurée');
  assert.deepStrictEqual(reduits.map((e) => [e.minimal.revenuContribuable, e.etendue]), [[revenu, etendue]]);
});

When('la campagne réduit le couple {int} et {int} du barème {string} en {int}', UNE_HEURE, async function (this: MondeCampagne, a: number, b: number, bareme: string, annee: number) {
  const { CATEGORIES } = await import('../proprietes/generateur.ts');
  CATEGORIES['couple imposé'] = () => ({ annee, bareme, revenuContribuable: a, revenuConjoint: b });
  this.bilan = await lancer(this.reference!, 'couple imposé', 1, config.graine, new Budget(100));
  delete CATEGORIES['couple imposé'];
});

Then('le cas minimal est le revenu de {int} CHF et {int} CHF pour le conjoint', function (this: MondeCampagne, a: number, b: number) {
  const { minimal } = this.bilan!.echecs[0];
  assert.deepStrictEqual([minimal.revenuContribuable, minimal.revenuConjoint], [a, b]);
});
