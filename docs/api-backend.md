# API backend déduite des appels

Base : `https://ge.ch/afcael2pub/backend/rest`. Backend Java/Spring. Le contrat exécutable est `contrats/rest-existant.feature`. Il reste en place tant que l'API existante sert de référence, et pourra être retiré sans difficulté ensuite.

## Authentification

- `GET /auth` (ou `/auth/refreshUser`) sans jeton : renvoie `{"jwtToken": ...}`, jeton invité (`sub` GUEST, groupe PUBLIC, 20 minutes).
- Chaque requête porte `x-jwt-ael: <jeton>` et `x-tab: <identifiant d'onglet>`. Le front envoie aussi `x-fingerprint` s'il en a un.
- Sans jeton ou jeton invalide : 406, texte « Accès refusé ! Token exigé… ». Le front demande alors un jeton et rejoue.
- Jeton **sans** `x-tab` : 500 avec trace Java (`JwtService.getBrowserSessionId`, anomalie A-07).

## Endpoints utilisés par la calculette

| Appel | Réponse |
|---|---|
| `GET /bareme/lastPeriod/{n}` | n de 1 à 5 : tableau d'années. Autre entier : 200 et message d'erreur. Non numérique : 500. |
| `GET /bareme/list/{annee}` | 2018-2026 : 30 barèmes (`id`, `version`, `code`, `annee`, `libelle`, `arrondi`, `domaine`, `tranches: null`). Avant : 200 et message. Après : 200 vide. |
| `GET /titre/coursAnnuel/{annee}/{devise}` | `{valeurMoyen, valeurCloture}`. Année sans cours : dernier cours connu. Introuvable : 400 `error.soap`. |
| `POST /is/calculImpotSalarie` | Voir ci-dessous. |

## `POST /is/calculImpotSalarie`

Entrée : `annee`, `codeBareme`, `revenuContribuable`, `revenuConjoint`, `revenuGlobal`, `pourLeTaux`. Le front envoie `isPourLeTaux`, ignoré (A-01).

Sortie : `id`, `version`, `annee`, `codeBareme`, `revenuContribuable`, `revenuConjoint`, `revenuGlobal`, `tauxContribuable`, `tauxConjoint`, `tauxGlobal`, `impotDuContribuable`, `impotDuConjoint`, `impotDuGlobal`, `impotRemboursement`, `pourLeTaux`.

Erreurs : barème ou année inconnus, 400 « Barème ICC pas trouvé ! Année:… code:… ». Corps incomplet ou revenu non numérique, 500.

## Hors périmètre, non testés

`POST /is/pdfAnnonce`, `POST /is/determinerBaremeAjuste`, `POST /bareme/determinerBareme` : présents dans le bundle, utilisés par l'application liée `formulaire-prelevement`. `GET /bareme/lastPeriodPrelevement` est seulement caractérisé.
