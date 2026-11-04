# Conception des tests

Applique `docs/testing-rules.md` de la Unlockers Skills Library.

## Principe

Un seul jeu de scénarios Gherkin, deux pilotes derrière un même port (`tests/drivers/port.ts`) :

- `PiloteApi` appelle le REST ;
- `PiloteUi` pilote le navigateur avec Playwright.

Les scénarios décrivent le métier. Seul le pilote connaît le canal. `pilote.restituerMontant` adapte l'attendu à la précision du canal, car l'écran n'affiche que des francs.

## Tags

| Tag | Sens |
|---|---|
| (aucun) | Vrai sur les deux canaux |
| `@ui-seulement` | Saisie, navigation, restitution |
| `@api-seulement` | Contrat REST, valeurs impossibles à saisir ou à afficher |
| `@exhaustif` | Balayage des tranches |
| `@anomalie` | Comportement actuel discutable, voir `anomalies.md` |
| `@ecart-publication` | Valeur officielle dont le service existant s'écarte : exigée seulement avec `CALCULETTE_CIBLE=reecriture` |
| `@service-existant` | Caractérise un écart du service existant : ignoré avec `CALCULETTE_CIBLE=reecriture` |

## Oracle

Les attendus de calcul ne sont **pas** recopiés du service testé. Ils viennent des publications officielles : fichiers ASCII de perception et PDF de rectification, convertis dans `testdata/baremes/` (provenance dans `LISEZMOI.md`). `tools/generer-exemples.ts` en dérive `features/02` et `features/03`.

Exceptions : H0 n'est pas publié, et le contrat d'API (`09`) comme les anomalies sont des caractérisations du comportement observé.

## Partitions et valeurs limites

- Barèmes : les 30 codes, sur les 3 années.
- Revenus : 0, dernière tranche à 0 %, bornes basse et haute de tranche, tranche courante, plafond à 8 chiffres.
- Arrondi : valeurs tronquées et montants ronds.
- Bilan : −500.05, −500, −1, 0, 1, 800, 800.05, de part et d'autre de chaque seuil.
- Saisie : lettres, signes, séparateurs, longueur, formatage.
- Taux de change : veille et lendemain de changement d'année, avec horloge simulée.

## Simulateur

`page.route` simule le backend pour ce que le service réel ne permet pas de provoquer : pannes et soldes précis. On remplace la frontière réseau, pas le code du front.

Limite : ce simulateur n'est pas tenu par un contrat partagé avec le vrai backend. Sa forme de réponse est couverte indirectement par les scénarios « Forme complète » de `09`.

## Politesse envers le service public

`CALCULETTE_DELAI_MS` (250 ms par défaut) espace les appels REST. `CALCULETTE_PAS_EXHAUSTIF` (100 par défaut) n'interroge qu'une tranche sur N. Sur la réécriture : délai 0, pas 1.

## Limites connues

- Le balayage du service public est un échantillon.
- Le fichier `01` et la liste des années dépendent du calendrier : à mettre à jour à l'ouverture de 2027.
- Les textes d'aide ne sont vérifiés que par extraits.
- Les rendus visuels, l'accessibilité et les navigateurs autres que Chromium ne sont pas couverts.

## Dernière exécution sur le service public (4 novembre 2026)

| Suite | Résultat |
|---|---|
| `test:ui` | 165 scénarios sur 165 |
| `test:api` | 798 scénarios sur 798 |
| `test:exhaustif`, pas de 100 | 87 scénarios sur 87, dont 10 rejoués après correction (coupures réseau, écarts ajoutés à la liste connue) |

Les 7 exemples `@ecart-publication` sont exclus de ces résultats. Ils n'ont encore jamais été vus au vert, faute de cible conforme aux publications.
