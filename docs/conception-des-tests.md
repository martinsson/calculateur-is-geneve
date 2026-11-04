# Conception des tests

Applique `docs/testing-rules.md` de la Unlockers Skills Library.

## Principe

Un seul jeu de scénarios Gherkin, deux pilotes derrière un même port (`tests/drivers/port.ts`) :

- `PiloteApi` appelle le REST ;
- `PiloteUi` pilote le navigateur avec Playwright.
- `CalculetteReference` calcule en mémoire depuis les barèmes publiés, sans réseau. `npm run test:reference` joue ainsi toutes les règles métier non liées à l'écran : un pilote qui instancie directement un service de la réécriture se branchera de la même façon.

## Deux dossiers, deux natures

| Dossier | Contenu | Vocabulaire |
|---|---|---|
| `features/` | Règles métier, partagées par tous les pilotes | Celui de l'utilisateur. Ni HTTP, ni JSON, ni nom de champ technique |
| `contrats/` | Comportement des adaptateurs existants : API REST, câblage front vers backend | HTTP et JSON assumés. À conserver seulement si la réécriture garde cette API |

Une règle qu'on ne peut pas formuler avec le port `Calculette` n'est pas une règle métier, ou bien le port est incomplet. Dans ce cas, on complète le port : c'est ce qui a été fait pour le refus d'un calcul (`CalculRefuse`).

Les codes de barème restent dans les scénarios, car ce sont les valeurs saisies et publiées. Ils sont traduits par la colonne `situation` et par `glossaire.md`. Les colonnes portent des noms complets, jamais d'abréviations.

Les scénarios décrivent le métier. Seul le pilote connaît le canal. `pilote.restituerMontant` adapte l'attendu à la précision du canal, car l'écran n'affiche que des francs.

## Tags

| Tag | Sens |
|---|---|
| (aucun) | Vrai sur tous les pilotes |
| `@ui-seulement` | Saisie, navigation, restitution |
| `@sans-ecran` | Règle métier avec des valeurs impossibles à saisir ou à afficher à l'écran |
| `@exhaustif` | Balayage des tranches |
| `@anomalie` | Comportement actuel discutable, voir `anomalies.md` |
| `@ecart-publication` | Valeur officielle dont le service existant s'écarte : exigée seulement avec `CALCULETTE_CIBLE=reecriture` |
| `@service-existant` | Caractérise un écart du service existant : ignoré avec `CALCULETTE_CIBLE=reecriture` |

## Campagne par propriétés

`features/12-proprietes.feature` génère environ 1000 cas ciblés (frontières, troncature, couples, centimes, extrêmes) à partir d'une graine, et les compare à ce que les publications impliquent. Tous les cas sont joués. Chaque écart est ensuite réduit au cas le plus simple qui échoue encore, comme le font les bibliothèques de property-based testing. Résultats : `validation-baremes.md`.

## Oracle

Les attendus de calcul ne sont **pas** recopiés du service testé. Ils viennent des publications officielles : fichiers ASCII de perception et PDF de rectification, convertis dans `testdata/baremes/` (provenance dans `LISEZMOI.md`). `tools/generer-exemples.ts` en dérive `features/02` et `features/03`.

Exceptions : `contrats/` et les anomalies sont des caractérisations du comportement observé.

## Partitions et valeurs limites

- Barèmes : les 30 codes, sur les 3 années.
- Revenus : 0, dernière tranche à 0 %, bornes basse et haute de tranche, tranche courante, plafond à 8 chiffres.
- Arrondi : valeurs tronquées et montants ronds.
- Bilan : −500.05, −500, −1, 0, 1, 800, 800.05, de part et d'autre de chaque seuil.
- Saisie : lettres, signes, séparateurs, longueur, formatage.
- Taux de change : veille et lendemain de changement d'année, avec horloge simulée.

## Ergonomie et accessibilité

`features/13` (clavier), `features/14` (adresses, historique, attente) et `features/15` (accessibilité, téléphone) décrivent ce que voit et fait l'utilisateur. Ils ne citent ni identifiant HTML ni classe de style : on retrouve les éléments par leur libellé ou leur rôle, pour pouvoir les rejouer sur la réécriture, même si elle remplace les listes natives. Sans tag, un scénario décrit une propriété à conserver. Avec `@anomalie`, il fige un défaut à corriger.

L'audit d'accessibilité compare la liste complète des règles violées. Une nouvelle violation ou une correction le fait donc échouer. Le collage insère le texte par les mêmes événements qu'un vrai collage, vérifié une fois contre le presse-papiers réel, car celui-ci serait partagé entre scénarios parallèles.

`docs/front-existant.md` recense les constantes, les noms et le code mort relevés dans le front.

## Simulateur

`page.route` simule le backend pour ce que le service réel ne permet pas de provoquer : pannes et soldes précis. On remplace la frontière réseau, pas le code du front.

Limite : ce simulateur n'est pas tenu par un contrat partagé avec le vrai backend. Sa forme de réponse est couverte indirectement par les scénarios « Forme complète » de `09`.

## Politesse envers le service public

Le service a coupé des connexions avec 4 navigateurs simultanés : le profil écran en lance 2. `CALCULETTE_DELAI_MS` (250 ms par défaut) espace les appels REST. `CALCULETTE_PAS_EXHAUSTIF` (100 par défaut) n'interroge qu'une tranche sur N. Sur la réécriture : délai 0, pas 1, et autant de navigateurs que nécessaire.

## Limites connues

- Le balayage du service public est un échantillon.
- Le fichier `01` et la liste des années dépendent du calendrier : à mettre à jour à l'ouverture de 2027.
- Les textes d'aide ne sont vérifiés que par extraits.
- Les rendus visuels et les navigateurs autres que Chromium ne sont pas couverts. L'accessibilité est couverte par les attributs et un audit automatique, pas par un vrai lecteur d'écran (voir `front-existant.md`).

## Dernière exécution sur le service public (4 novembre 2026)

| Suite | Résultat |
|---|---|
| `test:reference` | 753 scénarios sur 753, sans réseau |
| `test:ui` | 174 scénarios sur 174 |
| `test:api` | 753 scénarios sur 753 |
| `test:contrats` | 76 scénarios ; un seul a échoué au premier passage (test trop fragile, corrigé puis rejoué) |
| `test:proprietes`, deux graines | 2000 cas, voir `validation-baremes.md` |
| `test:exhaustif`, pas de 100 | 87 scénarios sur 87, dont 10 rejoués après correction (coupures réseau, écarts ajoutés à la liste connue) |

Les 7 exemples `@ecart-publication` sont exclus de ces résultats. Ils n'ont encore jamais été vus au vert, faute de cible conforme aux publications.
