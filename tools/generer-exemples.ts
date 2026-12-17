/**
 * Génère features/02 et features/03 : les valeurs attendues viennent des publications officielles
 * (testdata/baremes), jamais de l'application testée. Relancer après ajout d'une année.
 */
import { writeFileSync } from 'node:fs';
import { situation } from '../tests/domaine/situations.ts';
import { chargerPerception, chargerRectification, impotEnCentimes, tauxPourRevenuAnnuel, type Tranche } from '../tests/domaine/baremes.ts';

const ANNEES = [2025, 2026, 2027];
const PERCEPTION = [...['A', 'B', 'C'].flatMap((f) => [0, 1, 2, 3, 4, 5].map((n) => `${f}${n}`)), ...[0, 1, 2, 3, 4, 5].map((n) => `H${n}`)];
const REVENU_MAX = 99_999_999;

/** Les années pour lesquelles les publications de rectification (Cr0-Cr5) et H0 sont disponibles.
 *  À étendre dès que l'AFC publie les barèmes de rectification 2027. */
const ANNEES_RECTIFICATION = [2025, 2026];

const annuel = (t: Tranche) => Math.ceil((t.seuilCentimes * 12) / 100);
const chf = (centimes: number) => (centimes / 100).toFixed(2);
const pct = (taux: number) => (taux / 100).toFixed(2);

/** Partitions : zéro, dernier franc sans impôt, premier franc imposé, bornes d'une tranche médiane, dernière tranche, plafond de saisie. */
function revenusLimites(tranches: Tranche[]): [string, number][] {
  const premiere = tranches.findIndex((t) => t.tauxCentiemes > 0);
  const milieu = premiere + Math.floor((tranches.length - premiere) / 2);
  return [
    ['revenu nul', 0],
    ['dernier franc sans impôt', annuel(tranches[premiere]) - 1],
    ['premier franc imposé', annuel(tranches[premiere])],
    ['bas de tranche médiane', annuel(tranches[milieu])],
    ['haut de tranche médiane', annuel(tranches[milieu + 1]) - 1],
    ['bas de dernière tranche', annuel(tranches.at(-1)!)],
    ['plafond de saisie', REVENU_MAX],
  ];
}

/**
 * Écarts constatés entre le service existant et les publications (A-14, A-15).
 * L'attendu reste la valeur officielle : ces exemples sont exclus sur l'existant et exigés sur la réécriture.
 */
const ECARTS_PUBLICATION = [/\| H1 \| 2024 \| (880200|882599) \|/, /\| Cr[0-4] \| 2024 \|.*couple sous le seuil/];
const estEcart = (l: string) => ECARTS_PUBLICATION.some((e) => e.test(l));
const blocEcarts = (entete: string, lignes: string[]) => lignes.length === 0 ? '' : `
    @sans-ecran @ecart-publication
    Exemples: écarts entre le service existant et la publication officielle
${entete}
${lignes.join('\n')}
`;

const ligne = (cellules: (string | number)[]) => `      | ${cellules.join(' | ')} |`;

function exemplePerception(annee: number, code: string, cas: string, revenu: number, tranches: Tranche[]) {
  const taux = tauxPourRevenuAnnuel(tranches, revenu);
  return ligne([code, annee, revenu, pct(taux), chf(impotEnCentimes(revenu, taux)), cas, situation(code)]);
}

function fichierPerception(): string {
  const partages: string[] = [];
  const limites: string[] = [];
  for (const annee of ANNEES) {
    const table = chargerPerception(annee);
    for (const code of PERCEPTION) {
      const tranches = table.get(code);
      if (!tranches) continue; // H0 2027 : en attente de la publication de rectification
      partages.push(exemplePerception(annee, code, 'revenu courant', 95000, tranches));
      for (const [cas, revenu] of revenusLimites(tranches)) limites.push(exemplePerception(annee, code, cas, revenu, tranches));
    }
  }
  const entete = ligne(['barème', 'année', 'revenu', 'taux', 'impôt', 'cas', 'situation']);
  return `# language: fr
# FICHIER GÉNÉRÉ par tools/generer-exemples.ts : ne pas modifier à la main.
Fonctionnalité: Taux et impôt prélevés sur le salaire (barèmes A, B, C et H, voir docs/glossaire.md)
  Oracle : fichiers ASCII officiels de l'AFC. Le revenu annuel est ramené au mois pour trouver
  la tranche, et l'impôt (revenu × taux) est tronqué au multiple de 5 centimes inférieur.

  Plan du scénario: <barème> <année> - <situation> - <cas>
    Quand je simule le barème "<barème>" en <année> avec un revenu de <revenu> CHF
    Alors le résultat est :
      | revenu imposé | <revenu> |
      | taux          | <taux>   |
      | impôt         | <impôt>  |

    Exemples: chaque barème pour un revenu courant
${entete}
${partages.join('\n')}

    @sans-ecran
    Exemples: valeurs limites de chaque barème
${entete}
${limites.filter((l) => !estEcart(l)).join('\n')}
${blocEcarts(entete, limites.filter(estEcart))}`;
}

/** Le prélèvement suit le barème C du même rang ; la rectification, le barème Cr sur le revenu cumulé. */
function exempleRectification(annee: number, n: number, cas: string, a: number, b: number) {
  const C = chargerPerception(annee).get(`C${n}`)!;
  const Cr = chargerRectification(annee).get(`Cr${n}`)!;
  const [tA, tB, tG] = [tauxPourRevenuAnnuel(C, a), tauxPourRevenuAnnuel(C, b), tauxPourRevenuAnnuel(Cr, a + b)];
  const [pA, pB, pG] = [impotEnCentimes(a, tA), impotEnCentimes(b, tB), impotEnCentimes(a + b, tG)];
  const solde = pG - pA - pB;
  return ligne([`Cr${n}`, annee, a, b, pct(tA), chf(pA), pct(tB), chf(pB), chf(pA + pB), a + b, pct(tG), chf(pG),
    solde < 0 ? chf(-solde) : 'non', solde >= 0 ? chf(solde) : 'non', cas, situation(`Cr${n}`)]);
}

function couples(annee: number, n: number): [string, number, number][] {
  const Cr = chargerRectification(annee).get(`Cr${n}`)!;
  const premiere = annuel(Cr[Cr.findIndex((t) => t.tauxCentiemes > 0)]);
  const moitie = Math.floor(premiere / 2);
  return [
    ['revenus nuls', 0, 0],
    ['couple sous le seuil du barème', moitie, premiere - 1 - moitie],
    ['couple au seuil du barème', moitie, premiere - moitie],
    ['conjoint sans revenu', 80000, 0],
    ['contribuable sans revenu', 0, 80000],
    ['revenus inégaux', 120000, 45000],
    ['revenus égaux élevés', 250000, 250000],
    ['plafond de saisie', REVENU_MAX, REVENU_MAX],
  ];
}

/** Une ligne « somme restant due » a « non » dans la colonne remboursement. */
const DU = /\| non \| [\d.]+ \|/;

function fichierRectification(): string {
  const partages: string[] = [];
  const limites: string[] = [];
  for (const annee of ANNEES_RECTIFICATION) {
    for (const n of [0, 1, 2, 3, 4, 5]) {
      partages.push(exempleRectification(annee, n, 'couple courant', 95000, 60000));
      for (const [cas, a, b] of couples(annee, n)) limites.push(exempleRectification(annee, n, cas, a, b));
    }
  }
  const entete = ligne(['barème', 'année', 'revenu', 'conjoint', 'taux contribuable', 'prélèvement contribuable', 'taux conjoint', 'prélèvement conjoint', 'total couple', 'revenu cumulé', 'taux du couple', 'impôt', 'remboursement', 'restant dû', 'cas', 'situation']);
  return `# language: fr
# FICHIER GÉNÉRÉ par tools/generer-exemples.ts : ne pas modifier à la main.
Fonctionnalité: Rectification de l'impôt d'un couple à deux revenus (barèmes Cr0 à Cr5, le chiffre compte les enfants)
  Oracle : barèmes C (prélèvement de chaque conjoint) et barèmes Cr (revenu cumulé) publiés par l'AFC.
  Le bilan compare l'impôt rectifié à ce que les employeurs ont prélevé.

  Plan du scénario: <barème> <année> - <situation> - <cas> - remboursement
    Quand je simule la rectification "<barème>" en <année> avec des revenus de <revenu> CHF et <conjoint> CHF pour le conjoint
    Alors le résultat est :
      | taux contribuable        | <taux contribuable> |
      | prélèvement contribuable | <prélèvement contribuable> |
      | taux conjoint            | <taux conjoint> |
      | prélèvement conjoint     | <prélèvement conjoint> |
      | total couple             | <total couple> |
      | revenu pour le taux      | <revenu cumulé> |
      | revenu imposé            | <revenu cumulé> |
      | taux                     | <taux du couple> |
      | impôt                    | <impôt>     |
      | remboursement            | <remboursement> |

    Exemples: couple courant
${entete}
${partages.filter((l) => !DU.test(l)).join('\n')}

    @sans-ecran
    Exemples: situations limites
${entete}
${limites.filter((l) => !DU.test(l) && !estEcart(l)).join('\n')}
${blocEcarts(entete, limites.filter((l) => !DU.test(l) && estEcart(l)))}
  Plan du scénario: <barème> <année> - <situation> - <cas> - somme restant due
    Quand je simule la rectification "<barème>" en <année> avec des revenus de <revenu> CHF et <conjoint> CHF pour le conjoint
    Alors le résultat est :
      | taux contribuable        | <taux contribuable> |
      | prélèvement contribuable | <prélèvement contribuable> |
      | taux conjoint            | <taux conjoint> |
      | prélèvement conjoint     | <prélèvement conjoint> |
      | total couple             | <total couple> |
      | revenu pour le taux      | <revenu cumulé> |
      | revenu imposé            | <revenu cumulé> |
      | taux                     | <taux du couple> |
      | impôt                    | <impôt>  |
      | restant dû               | <restant dû> |

    Exemples: couple courant
${entete}
${partages.filter((l) => DU.test(l)).join('\n')}

    @sans-ecran
    Exemples: situations limites
${entete}
${limites.filter((l) => DU.test(l) && !estEcart(l)).join('\n')}
${blocEcarts(entete, limites.filter((l) => DU.test(l) && estEcart(l)))}`;
}

writeFileSync(new URL('../features/02-perception.feature', import.meta.url), fichierPerception());
writeFileSync(new URL('../features/03-rectification.feature', import.meta.url), fichierRectification());
