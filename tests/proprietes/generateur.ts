import { revenuAnnuelMinimal, type Tranche } from '../domaine/baremes.ts';
import { resultatAttendu, tranchesDe } from '../domaine/oracle.ts';
import type { Demande } from '../drivers/port.ts';

/** Générateur pseudo-aléatoire à graine (mulberry32) : un échec se rejoue à l'identique. */
export class Hasard {
  private etat: number;
  constructor(graine: number) { this.etat = graine >>> 0; }
  reel(): number {
    this.etat = (this.etat + 0x6d2b79f5) >>> 0;
    let t = this.etat;
    t = Math.imul(t ^ (t >>> 15), t | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  }
  entier(min: number, max: number): number { return min + Math.floor(this.reel() * (max - min + 1)); }
  parmi<T>(liste: readonly T[]): T { return liste[this.entier(0, liste.length - 1)]; }
}

const REVENU_MAX = 99_999_999;
const PERCEPTION = ['A', 'B', 'C', 'H'].flatMap((f) => [0, 1, 2, 3, 4, 5].map((n) => `${f}${n}`));
const RECTIFICATION = [0, 1, 2, 3, 4, 5].map((n) => `Cr${n}`);

/** Années où les publications de rectification (Cr0-Cr5) et H0 sont disponibles.
 *  À étendre dès que l'AFC publie les barèmes de rectification 2027. */
const ANNEES_RECTIFICATION = [2018, 2019, 2020, 2021, 2022, 2023, 2024, 2025, 2026];

/** 80 % sur les années de l'écran, 20 % sur celles que seule l'API expose. */
const annee = (h: Hasard) => (h.reel() < 0.8 ? h.parmi([2025, 2026, 2027]) : h.parmi([2018, 2019, 2020, 2021, 2022, 2023, 2024]));
const anneeRectification = (h: Hasard) => h.parmi(ANNEES_RECTIFICATION);
const perception = (h: Hasard): Demande => {
  const a = annee(h);
  const bareme = h.parmi(PERCEPTION);
  // H0 2027 : en attente de la publication de rectification
  if (bareme === 'H0' && !ANNEES_RECTIFICATION.includes(a)) return { ...perception(h) };
  return { annee: a, bareme, revenuContribuable: 0 };
};
const taxees = (tranches: Tranche[]) => tranches.slice(tranches.findIndex((t) => t.tauxCentiemes > 0));
const borne = (r: number) => Math.min(REVENU_MAX, Math.max(0, r));

/** Les tables montent à 8 M CHF par mois : sans ce biais, presque aucun cas ne tomberait sur un salaire courant. */
const SALAIRE_COURANT_CENTIMES = 2_500_000;
function trancheCiblee(h: Hasard, tranches: Tranche[]): Tranche {
  const courantes = tranches.filter((t) => t.seuilCentimes < SALAIRE_COURANT_CENTIMES);
  return h.parmi(h.reel() < 0.7 && courantes.length > 0 ? courantes : tranches);
}

function repartir(h: Hasard, total: number): [number, number] {
  const a = h.parmi([total, 0, Math.floor(total / 2), Math.ceil(total / 2), 1, total - 1, h.entier(0, total)]);
  return [borne(a), borne(total - a)];
}

function frontiere(h: Hasard): Demande {
  const d = perception(h);
  const t = trancheCiblee(h, tranchesDe(d.annee, d.bareme).slice(1));
  return { ...d, revenuContribuable: borne(revenuAnnuelMinimal(t) + h.entier(-1, 1)) };
}

function entreeDansImpot(h: Hasard): Demande {
  const d = perception(h);
  const premiere = taxees(tranchesDe(d.annee, d.bareme))[0];
  return { ...d, revenuContribuable: revenuAnnuelMinimal(premiere) + h.entier(-2, 1) };
}

/** Tranches dont le taux rompt la progression régulière : c'est là qu'une saisie ou une génération déraperait. */
function tauxIrregulier(h: Hasard): Demande {
  const d = perception(h);
  const t = tranchesDe(d.annee, d.bareme);
  const irregulieres = t.slice(2, -1).filter((x, i) => {
    const [avant, apres] = [x.tauxCentiemes - t[i + 1].tauxCentiemes, t[i + 3].tauxCentiemes - x.tauxCentiemes];
    return t[i + 1].tauxCentiemes > 0 && (avant <= 0 || apres <= 0 || Math.abs(avant - apres) >= 2);
  });
  const x = trancheCiblee(h, irregulieres.length > 0 ? irregulieres : t.slice(1));
  return { ...d, revenuContribuable: revenuAnnuelMinimal(x) };
}

/** Revenu dont l'impôt tombe pile sur 5 centimes ou juste à côté : le piège classique des calculs en flottant. */
function troncature(h: Hasard): Demande {
  const d = perception(h);
  const t = taxees(tranchesDe(d.annee, d.bareme));
  const i = t.indexOf(trancheCiblee(h, t.slice(0, -1)));
  const [min, max] = [revenuAnnuelMinimal(t[i]), revenuAnnuelMinimal(t[i + 1]) - 1];
  const part = (r: number) => (r * 100 * t[i].tauxCentiemes) % 50_000;
  const proches: number[] = [];
  for (let r = min; r <= max && r < min + 3000; r += 1) {
    const reste = part(r);
    if (reste <= 100 || reste >= 49_900) proches.push(r);
  }
  return { ...d, revenuContribuable: proches.length > 0 ? h.parmi(proches) : min };
}

function coupleSurLaFrontiere(h: Hasard): Demande {
  const [a, bareme] = [anneeRectification(h), h.parmi(RECTIFICATION)];
  const t = h.reel() < 0.3 ? h.parmi(taxees(tranchesDe(a, bareme)).slice(0, 5)) : trancheCiblee(h, tranchesDe(a, bareme).slice(1));
  const [contribuable, conjoint] = repartir(h, revenuAnnuelMinimal(t) + h.entier(-1, 1));
  return { annee: a, bareme, revenuContribuable: contribuable, revenuConjoint: conjoint };
}

function coupleSurPrelevement(h: Hasard): Demande {
  const [a, bareme] = [anneeRectification(h), h.parmi(RECTIFICATION)];
  const t = trancheCiblee(h, tranchesDe(a, `C${bareme.slice(2)}`).slice(1));
  return { annee: a, bareme, revenuContribuable: borne(revenuAnnuelMinimal(t) + h.entier(-1, 0)), revenuConjoint: h.entier(0, 300_000) };
}

/** Couples dont le solde frôle 0 : le signe du bilan y bascule. Le choix se fait sur l'oracle, sans appel. */
function soldeProcheDeZero(h: Hasard): Demande {
  const [a, bareme] = [anneeRectification(h), h.parmi(RECTIFICATION)];
  const candidats = Array.from({ length: 40 }, (): Demande => {
    const base = h.entier(30_000, 150_000);
    return { annee: a, bareme, revenuContribuable: base, revenuConjoint: base + h.entier(-500, 500) };
  });
  const ecart = (d: Demande) => {
    const r = resultatAttendu(d);
    return Math.abs(r.remboursement ?? r['restant dû'] ?? 0);
  };
  return candidats.reduce((m, c) => (ecart(c) < ecart(m) ? c : m));
}

function extreme(h: Hasard): Demande {
  const d = h.reel() < 0.3 ? { annee: anneeRectification(h), bareme: h.parmi(RECTIFICATION), revenuConjoint: h.parmi([0, 1, REVENU_MAX]) } : perception(h);
  const derniere = tranchesDe(d.annee, d.bareme).at(-1)!;
  return { ...d, revenuContribuable: h.parmi([0, 1, 2, 11, 12, 13, REVENU_MAX, REVENU_MAX - 1, revenuAnnuelMinimal(derniere), revenuAnnuelMinimal(derniere) - 1]) };
}

/** L'écran n'envoie que des francs, mais l'API accepte les décimales. */
function decimal(h: Hasard): Demande {
  const d = perception(h);
  const t = trancheCiblee(h, tranchesDe(d.annee, d.bareme).slice(1));
  const centimes = h.parmi([0.01, 0.05, 0.25, 0.5, 0.95, 0.99]);
  return { ...d, revenuContribuable: Number((revenuAnnuelMinimal(t) - h.entier(0, 1) + centimes).toFixed(2)) };
}

function quelconque(h: Hasard): Demande {
  const d = h.reel() < 0.3 ? { annee: anneeRectification(h), bareme: h.parmi(RECTIFICATION), revenuConjoint: Math.floor(10 ** (h.reel() * 6)) } : perception(h);
  return { ...d, revenuContribuable: Math.floor(10 ** (h.reel() * 7.99)) };
}

export const CATEGORIES: Record<string, (h: Hasard) => Demande> = {
  'frontière de tranche': frontiere,
  "entrée dans l'impôt": entreeDansImpot,
  'taux irrégulier': tauxIrregulier,
  'troncature à 5 centimes': troncature,
  'couple sur la frontière Cr': coupleSurLaFrontiere,
  'couple sur la frontière C': coupleSurPrelevement,
  'solde proche de zéro': soldeProcheDeZero,
  'valeur extrême': extreme,
  'revenu décimal': decimal,
  'revenu quelconque': quelconque,
};

