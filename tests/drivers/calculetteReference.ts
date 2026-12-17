import { resultatAttendu } from '../domaine/oracle.ts';
import { CalculRefuse, type Calculette, type Demande, type Resultat } from './port.ts';

const ANNEES = [2025, 2026, 2027];
const ANNEES_API = [2018, 2019, 2020, 2021, 2022, 2023, 2024, ...ANNEES];
const BAREMES = ['A', 'B', 'C', 'H', 'Cr'].flatMap((f) => [0, 1, 2, 3, 4, 5].map((n) => `${f}${n}`));

/**
 * Implémentation en mémoire déduite des barèmes. Sert à prouver que le harnais détecte et réduit un défaut,
 * et que les scénarios de features/ tournent sans HTTP ni écran, comme le ferait un appel direct à un service.
 */
export class CalculetteReference implements Calculette {
  appels = 0;
  private readonly defaut: (d: Demande, r: Resultat) => Resultat;

  constructor(defaut: (d: Demande, r: Resultat) => Resultat = (_, r) => r) { this.defaut = defaut; }

  async simuler(d: Demande): Promise<Resultat> {
    this.appels += 1;
    if (!ANNEES_API.includes(d.annee) || !BAREMES.includes(d.bareme)) throw new CalculRefuse(`${d.bareme} ${d.annee}`);
    return this.defaut(d, resultatAttendu(d));
  }

  async anneesDisponibles(): Promise<number[]> { return ANNEES; }
  async baremesDisponibles(): Promise<string[]> { return BAREMES; }
  restituerMontant(montant: number): number { return montant; }
  async fermer(): Promise<void> {}
}
