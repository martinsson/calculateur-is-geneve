import type { Browser, Page } from 'playwright';
import { config } from '../support/config.ts';
import type { Calculette, Demande, Resultat } from './port.ts';

const LIBELLES: Record<string, string> = {
  'Revenu imposé': 'revenu imposé',
  Taux: 'taux',
  'Montant impôt (en CHF)': 'impôt',
  'Taux prélèvement Contribuable': 'taux contribuable',
  'Montant prélèvement Contribuable': 'prélèvement contribuable',
  'Taux prélèvement Conjoint': 'taux conjoint',
  'Montant prélèvement Conjoint': 'prélèvement conjoint',
  'Total prélèvement Couple (en CHF)': 'total couple',
  'Revenu utilisé pour déterminer le taux': 'revenu pour le taux',
  "Remboursement par l'AFC": 'remboursement',
  'Somme restant due par le contribuable (en CHF)': 'restant dû',
};

export const CHAMPS = {
  annee: 'Année fiscale',
  bareme: 'Barème',
  revenuContribuable: 'Revenu annuel contribuable (en CHF)',
  revenuConjoint: 'Revenu annuel conjoint (en CHF)',
  pourLeTaux: 'Pour le taux',
};

/** Noms des champs dans les scénarios, vers leur libellé à l'écran. */
export const CHAMP_PAR_NOM: Record<string, string> = {
  année: CHAMPS.annee, barème: CHAMPS.bareme, 'revenu contribuable': CHAMPS.revenuContribuable,
  'revenu conjoint': CHAMPS.revenuConjoint, 'pour le taux': CHAMPS.pourLeTaux,
};

export class PiloteUi implements Calculette {
  readonly page: Page;

  /** Cours de change reçus par le front : mémorisés pour qu'une réponse rapide ne soit jamais manquée. */
  readonly coursRecus: string[] = [];

  /** Listes de barèmes reçues, pour la même raison. */
  readonly listesRecues: string[] = [];

  private constructor(page: Page) {
    this.page = page;
    page.on('response', (r) => {
      if (r.url().includes('/titre/coursAnnuel/')) this.coursRecus.push(r.url());
      if (r.url().includes('/bareme/list/')) this.listesRecues.push(r.url());
    });
  }

  static async creer(navigateur: Browser): Promise<PiloteUi> {
    const contexte = await navigateur.newContext({ viewport: { width: 1280, height: 1000 }, locale: 'fr-CH' });
    return new PiloteUi(await contexte.newPage());
  }

  urlEtape(n: number): string { return `${config.urlFront}#/calculette/etape${n}`; }

  async ouvrir(): Promise<void> {
    await this.page.goto(this.urlEtape(1));
    await this.page.getByLabel(CHAMPS.annee).locator('option').first().waitFor({ state: 'attached' });
  }

  /** La case porte un aria-labelledby vers un long texte qui remplace son libellé : on la cible par son rôle. */
  champ(libelle: string) {
    return libelle === CHAMPS.pourLeTaux ? this.page.getByRole('checkbox') : this.page.getByLabel(libelle, { exact: true });
  }

  async attendreCours(annee: number): Promise<void> {
    const chemin = `/titre/coursAnnuel/${annee}/EUR`;
    if (this.coursRecus.some((u) => u.includes(chemin))) return;
    await this.page.waitForResponse((r) => r.url().includes(chemin));
  }

  /** Attend que la liste de l'année soit reçue et affichée : l'écran remplace toutes les options à ce moment-là. */
  async attendreListeBaremes(annee: number): Promise<void> {
    const chemin = `/bareme/list/${annee}`;
    if (!this.listesRecues.some((u) => u.endsWith(chemin))) await this.page.waitForResponse((r) => r.url().endsWith(chemin));
    await this.page.evaluate(() => new Promise((suite) => requestAnimationFrame(suite)));
  }

  async choisirAnnee(annee: number): Promise<void> { await this.champ(CHAMPS.annee).selectOption(String(annee)); }
  async choisirBareme(code: string): Promise<void> { await this.champ(CHAMPS.bareme).selectOption(code); }
  async saisir(libelle: string, valeur: string | number): Promise<void> { await this.champ(libelle).pressSequentially(String(valeur)); }
  async calculer(): Promise<void> { await this.page.getByRole('button', { name: 'Calculer' }).click(); }

  async anneesDisponibles(): Promise<number[]> {
    await this.ouvrir();
    return (await this.champ(CHAMPS.annee).locator('option').allInnerTexts()).map((t) => Number(t.trim()));
  }

  async baremesDisponibles(annee: number): Promise<string[]> {
    await this.ouvrir();
    const reponseBaremes = this.page.waitForResponse((r) => r.url().includes(`/bareme/list/${annee}`));
    await this.choisirAnnee(annee);
    await reponseBaremes;
    return (await this.champ(CHAMPS.bareme).locator('option').allInnerTexts()).map((t) => t.trim());
  }

  async remplir(d: Demande): Promise<void> {
    await this.ouvrir();
    await this.choisirAnnee(d.annee);
    await this.choisirBareme(d.bareme);
    await this.saisir(CHAMPS.revenuContribuable, d.revenuContribuable);
    if (d.revenuConjoint !== undefined) await this.saisir(CHAMPS.revenuConjoint, d.revenuConjoint);
    if (d.pourLeTaux) await this.champ(CHAMPS.pourLeTaux).check();
  }

  async simuler(d: Demande): Promise<Resultat> {
    await this.remplir(d);
    await this.calculer();
    await this.attendreResultat();
    return this.lireResultat();
  }

  async attendreResultat(): Promise<void> {
    await this.page.getByRole('heading', { name: /Calcul de l'Impôt à la source selon barème/ }).waitFor();
  }

  async lireResultat(): Promise<Resultat> {
    const lignes = await this.page.locator('table tbody tr').evaluateAll((trs) =>
      trs.map((tr) => [...tr.querySelectorAll('td')].map((td) => (td as HTMLElement).innerText.trim())));
    const resultat: Resultat = {};
    for (const [libelle, valeur] of lignes) {
      const cle = LIBELLES[libelle];
      if (cle) resultat[cle] = valeur === '' ? null : Number(valeur.replace(/['%\s]|CHF/g, ''));
    }
    return resultat;
  }

  /** L'écran arrondit au franc, arrondi commercial (anomalie A-10). */
  restituerMontant(montant: number): number { return Math.floor(montant + 0.5); }

  async fermer(): Promise<void> { await this.page.context().close(); }
}
