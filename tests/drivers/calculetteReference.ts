import { resultatAttendu } from '../domaine/oracle.ts';
import type { Calculette, Demande, Resultat } from './port.ts';

/** Implémentation en mémoire déduite des barèmes : sert à prouver que le harnais détecte et réduit un défaut. */
export class CalculetteReference implements Calculette {
  appels = 0;
  private readonly defaut: (d: Demande, r: Resultat) => Resultat;

  constructor(defaut: (d: Demande, r: Resultat) => Resultat = (_, r) => r) { this.defaut = defaut; }

  async simuler(d: Demande): Promise<Resultat> {
    this.appels += 1;
    return this.defaut(d, resultatAttendu(d));
  }

  async anneesDisponibles(): Promise<number[]> { return [2024, 2025, 2026]; }
  async baremesDisponibles(): Promise<string[]> { return []; }
  restituerMontant(montant: number): number { return montant; }
  async fermer(): Promise<void> {}
}
