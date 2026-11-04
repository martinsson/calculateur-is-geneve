/** Une simulation telle que l'utilisateur la décrit, indépendamment du canal. */
export type Demande = {
  annee: number;
  bareme: string;
  revenuContribuable: number;
  revenuConjoint?: number;
  pourLeTaux?: boolean;
};

/** Clés = libellés métier des scénarios ; null = rubrique affichée sans valeur. */
export type Resultat = Record<string, number | null>;

export const CLES_MONTANT = [
  'revenu imposé', 'impôt', 'prélèvement contribuable', 'prélèvement conjoint',
  'total couple', 'revenu pour le taux', 'remboursement', 'restant dû',
];

/** Le calcul n'existe pas pour cette demande (barème ou année inconnus). Toute autre erreur est une panne. */
export class CalculRefuse extends Error {}

/** Le port : les scénarios partagés ne connaissent que cette interface. */
export interface Calculette {
  anneesDisponibles(): Promise<number[]>;
  baremesDisponibles(annee: number): Promise<string[]>;
  simuler(demande: Demande): Promise<Resultat>;
  /** Précision à laquelle ce canal restitue un montant (l'écran n'affiche que des francs). */
  restituerMontant(montant: number): number;
  fermer(): Promise<void>;
}
