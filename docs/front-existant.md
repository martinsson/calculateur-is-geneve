# Le front existant : ce que le code contient

Relevé dans la source map publique (A-12), puis vérifié sur l'écran réel le 4 novembre 2026. Vue 2, vue-router 3, Vuex, vee-validate 2, v-tooltip, Bootstrap 3 et la charte `AelCharteCommun` de l'État.

La dernière colonne renvoie au test qui fige le comportement, ou indique « lecture » quand le constat vient seulement du code.

## Constantes métier

| Élément | Valeur | Preuve |
|---|---|---|
| Est un barème de rectification | le code commence par `Cr` | `features/06` |
| Barème de prélèvement associé | `C` + le code sans `Cr` : `Cr1` donne `C1` | `features/07` |
| Année affichée pour la rectification | année du calcul + 1 | `features/07` |
| Nombre d'années proposées | 3 (`bareme/lastPeriod/3`) | `features/01` |
| Revenu maximum | 8 chiffres, 99'999'999 CHF | `features/06` |
| Arrondi d'un barème | champ `arrondi` : **5** sur tous les barèmes de 2024. C'est la source de la troncature à 5 centimes, absente de la directive | sondage de `bareme/list/2024` |
| Domaine et libellé d'un barème | `AFC.RIMPOTSOURCE`, `A0 ICC 2024` | sondage |
| Seuil du renvoi au formulaire de prélèvement | remboursement de plus de 500 CHF | `features/07` |
| Seuil de l'invitation à provisionner | somme due de plus de 800 CHF | `features/07` |
| Taux de change | clôture (`valeurCloture`) en EUR ; année du calcul si elle est échue, sinon l'année précédente. `valeurMoyen` est reçu mais jamais utilisé | `features/06` |
| Sens du solde | `impotRemboursement` positif : affiché comme somme due, négatif : remboursement | `features/07` |

## Noms et structures

| Nom | Contenu |
|---|---|
| Routes | `routeCalculetteEtape1` (`#/calculette/etape1`), `routeCalculetteEtape2` (`#/calculette/etape2`), `/` redirige vers l'étape 1. Mode hash, le mode `history` est en commentaire |
| Champs du formulaire | `periodeFiscale`, `bareme`, `revenuContribuable`, `revenuConjoint`, `isTaux` |
| Identifiants HTML | `selPeriodeFiscale`, `selBareme`, `revenuContribuable`, `revenuConjoint`, `chkIsPourLeTaux` |
| Question au calcul (`ImpotSourceDto`) | `annee`, `codeBareme`, `revenuContribuable`, `revenuConjoint`, `revenuGlobal`, `isPourLeTaux`. Réponse : `revenuPourTaux`, `tauxContribuable`, `tauxConjoint`, `tauxGlobal`, `impotDuContribuable`, `impotDuConjoint`, `impotDuGlobal`, `impotRemboursement` |
| Barème (`BaremeDto`) | `id`, `version`, `code`, `annee`, `libelle`, `arrondi`, `domaine`, `tranches` (toujours nul dans la liste) |
| Résultat affiché (`CalculetteDto`) | `revenuImpose`, `taux`, `montantImpot`, `revenuUtilisePourLeTaux`, `tauxContribuable`, `montantImpotContribuable`, `tauxConjoint`, `montantImpotConjoint`, `montantImpotCouple`, `solde`, `isBaremeRectif`, `isTaux` |
| Textes | `testdata/front/textes-fr.json`, repris du bundle : uniquement ce que la calculette utilise |

## Subtilités de l'écran

| Comportement | Cause dans le code | Preuve |
|---|---|---|
| Un formulaire de perception s'envoie avec Entrée, pas un formulaire de rectification | Le bouton Calculer est hors du `<form>`, en `type="button"`. Sans bouton d'envoi, le navigateur n'envoie au clavier qu'un formulaire à un seul champ texte | A-18 |
| Le séparateur disparaît au clic et à Tab, sans être géré au focus | `setInputFilter` écoute `mousedown` et `keyup`, et restaure la dernière valeur composée de chiffres | `features/06` |
| `maxlength` varie entre 8 et 8 + le nombre d'apostrophes | `onBlur` et `onFocus` de `SectionRevenuMask` | lecture |
| Le champ affiché et la valeur envoyée peuvent différer | Le champ n'est pas lié à `v-model` en lecture : `value` n'est pas une prop déclarée, seuls `input` et le DOM comptent | A-20, A-21 |
| Taper la lettre `A` dans une liste sans sélection donne `A1` sous Chromium | Recherche du navigateur après l'option courante. `A0` tapé en entier donne bien `A0` | sondage |
| Une frappe pendant le remplacement de la liste peut être perdue | Les options sont clés par `id`, différent selon l'année : toutes sont recréées à la réception. Choisir un barème avant la réponse reste correct, seul le remplacement entre deux touches efface la sélection | sondage, non reproductible à coup sûr |
| Les résultats survivent à « Autre simulation » | `keep-alive` autour du `router-view` | `features/14` |
| La progression reste à 2/2 | Le `mounted` ne se rejoue pas à cause du `keep-alive` | A-02 |
| Revenir à l'étape 2 par l'historique casse la page | Le résultat passe par des `params` non conservés dans l'adresse | A-19 |
| L'erreur technique est définitive | `ErrorBoundary` ne remet jamais `erreur` à zéro | A-19 |
| Le pourcentage s'affiche `0%` ou `12.50%` | `taux` vaut `0` s'il est nul, sinon `toFixed(2)` | `features/07` |
| `isTaux` : le montant est recalculé à l'écran | « Workaround temporaire pour que ce soit ISO fonctionnel » | A-01 |
| Infobulle à droite au-dessus de 960 px, en dessous sinon | `TooltipUtils`, avec un déclencheur `focus` seulement | `features/06` |
| Le message d'attente prend le focus de la première tabulation pendant un chargement | `tabindex="1"` dans `loading.vue` | audit `tabindex`, sondage |

## Technique, à ne reproduire que si l'API reste la même

| Élément | Valeur | Preuve |
|---|---|---|
| Base de l'API | `/afcael2pub/backend/rest` | `contrats/` |
| Stockage de l'onglet | `x-tab`, `x-jwt-ael`, `x-fingerprint` | `contrats/front-vers-backend` |
| Stockage durable | `x-browserid` | idem |
| En-têtes envoyés | les trois premiers, plus `x-parent` s'il existe (jamais observé) | idem |
| Session périmée | statuts 406 et 409 : nouveau jeton sur `/auth`, une seule nouvelle tentative | idem |
| Durée du jeton | 20 minutes observées ; le front le juge expiré 30 secondes avant | sondage, lecture |
| `/auth/refreshUser` | jamais appelé en pratique : `isNotValidToken()` sans argument répond toujours vrai | lecture, sondage |
| `Access-Control-Expose-Headers` | envoyé comme en-tête de requête, où il n'a aucun effet | `contrats/front-vers-backend` |

## Code mort : ne pas reporter

Ces éléments appartiennent à l'application voisine `formulaire-prelevement` et ont été copiés ici. Rien ne les atteint depuis la calculette.

- Barème ajusté : `isBaremeAjuste` vaut toujours `false`, donc toutes ses branches d'affichage et les textes `sommeReclame2`, `sommeRembourse`, `provisionnerCompteAjuste`.
- Revenus en euros : `revenuContribuableEUR`, `revenuConjointEUR`, `getMontant`. Les champs ne sont jamais remplis.
- Appels : `determinerBareme`, `lastPeriodPrelevement`, `determinerBaremeAjuste`, `pdfAnnonce`, et `PdfUtils`.
- `SimulationDto`, `validations.js` hors `periodeFiscale`, `bareme`, `revenuContribuable`, `revenuConjoint`, et les listes `typeResident`, `etatCivil`, `sourceRevenu`, `typeFonctInt` des textes `Bareme.*`.
- Le module Vuex `system`, avec `title: 'fgoWiki'` et une détection de WeChat, repris d'un autre projet ; le mixin `InfiniteScroll` ; le filtre `date` ; `flagIcon` ; `en.json`, qui n'a que 3 clés.
- Valeurs par défaut du store `progress-bar` : « Formulaire Prélévement », « Impression de la déclaration de prélèvement ». Remplacées au montage.
- Prothèses pour Internet Explorer : `es6-promise`, `url-polyfill`, `string.prototype.startswith`, `msSaveOrOpenBlob`, FastClick.

## Coquilles dans les textes conservés

À reprendre ou non avec l'AFC, les scénarios les figent telles quelles :

- « en francs suisses.Avec » et « maladie,accident » dans les infobulles ;
- « Toggle navigation », en anglais, sur le bouton de la liste des étapes.

## Non couvert

- Firefox et Safari : les tests ne tournent que sous Chromium. La recherche par frappe dans une liste et la gestion de Tab dépendent du navigateur.
- Les flèches dans les listes : sur macOS, elles ouvrent la liste au lieu de changer la sélection.
- La restitution réelle par un lecteur d'écran : les scénarios vérifient les attributs, pas l'annonce vocale.
- Le zoom et les préférences système (contraste élevé, animations réduites).
