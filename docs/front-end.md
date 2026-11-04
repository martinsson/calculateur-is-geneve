# Front-end existant

SPA Vue 2 (vuex, vee-validate, keep-alive, axios), routage par hash : `#/calculette/etape1`, `#/calculette/etape2`.
La source map publique (`assets/js/app.b38b5329.js.map`) a permis de relire les sources. Elles ne sont pas versionnées ici.

## Chargement

- Au montage de l'étape 1 : `GET /bareme/lastPeriod/3`, puis `GET /bareme/list/{1re année}`.
- Au changement d'année : `GET /bareme/list/{année}`, puis `GET /titre/coursAnnuel/{année de change}/EUR`.
- Tant qu'aucune année n'est choisie, le champ Barème reste désactivé.

## Construction de la requête de calcul

| Barème | `revenuContribuable` | `revenuConjoint` | `revenuGlobal` |
|---|---|---|---|
| A, B, C, H | texte | absent | texte, égal au revenu |
| Cr | nombre | nombre | somme des deux, ou revenu du contribuable si « Pour le taux » |

## Sélecteurs

Les tests ciblent les éléments par libellé, pour rester valables sur la réécriture. La logique d'accès est isolée dans `tests/drivers/piloteUi.ts`.

## Erreurs

- Échec du calcul : reste à l'étape 1 avec « Le formulaire rencontre une erreur technique. Vous pouvez réessayer plus tard ou contacter l'assistance. »
- Échec de la liste des années : anomalie A-04.

## Liens

| Libellé | Cible |
|---|---|
| Plus d'informations | https://www.ge.ch/impot-source/baremes-perception-calculette-impot-source |
| Administration fiscale cantonale | https://ge.ch/organisation/administration-fiscale-cantonale |
| Protection des données | https://ge.ch/protection-donnees |
| Annuaire | https://ge.ch/annuaireofficiel_public/welcome/ |
| barème de prélèvement | https://www.ge.ch/document/baremes-{année}-perception-impot-source |
| barème de rectification | https://www.ge.ch/document/bareme-c-rectification-impot-source-{année} |
| formulaire de prélèvement | https://ge.ch/afcael2pub/formulaire-prelevement |
| bulletins de versement | https://www.ge.ch/contacter-afc |
