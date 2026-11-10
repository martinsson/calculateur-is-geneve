# Périmètre de la réécriture

Le comportement attendu est défini par les scénarios de `features/`, et par ceux de `contrats/` si l'API existante est conservée. Ce document ne les reprend pas. Il contient seulement ce que les scénarios ne disent pas. Les choix techniques sont dans `architecture-reecriture.md`.

## Critère d'acceptation

La suite complète passe contre la réécriture avec `CALCULETTE_CIBLE=reecriture`, `CALCULETTE_DELAI_MS=0` et `CALCULETTE_PAS_EXHAUSTIF=1`. La validation humaine n'intervient qu'ensuite, une fois l'ensemble livré et vérifié par l'agent.

Les scénarios `@anomalie` figent le comportement actuel. Avant ou pendant l'implémentation, chacun est soit conservé, soit corrigé, avec son scénario réécrit (`anomalies.md`).

## Attendu, mais non couvert par les scénarios

| Sujet | Ce qui manque |
|---|---|
| Barèmes 2018 à 2023 | Les exemples générés et le balayage ne couvrent que 2024 à 2026. Les années antérieures ne sont vues que par l'échantillon de la campagne `12` |
| « Pour le taux » porté dans le backend (A-01) | `05` est `@ui-seulement` : rien ne vérifie la règle au niveau du domaine ni de l'API |
| Écran avec une autre API que l'existante | Le simulateur de l'écran (`page.route`) vise les adresses de l'API existante |
| Textes d'aide | Vérifiés par extraits seulement |

## Données

- Barèmes de perception et de rectification de 2018 à l'année en cours. Source : les publications de l'AFC, converties dans `testdata/baremes/`.
- Pas de base de données. Mise à jour une fois par an, par ajout de fichiers.
- Cours de change annuels EUR : l'existant les obtient d'un service SOAP. Source pour la réécriture à décider.
- `tools/` a servi à produire la spécification et ne fait pas partie du livrable.

## Exploitation

- 3 environnements, un namespace chacun, avec un chart Helm.
- Déploiement par GoCD, hors du dépôt de l'application.
- Exigences d'exploitation : celles du template backend, rien de plus.

## Hors périmètre

- Formulaire de prélèvement (`/is/pdfAnnonce`, `/is/determinerBaremeAjuste`, `/bareme/determinerBareme`), à confirmer.
- Corrections de l'application existante.
- Exécution en parallèle avec l'existant en production.
- Méthode de réécriture et découpage en MR, propres à chaque expérience.

Le jeton invité est conservé dans cette phase, pour limiter les écarts avec l'existant, même s'il ne protège rien. Son retrait est une décision à prendre plus tard. `x-tab` n'est plus exigé (A-07). L'empreinte du navigateur (A-27) reste une question pour le front.

## Décisions attendues

| Sujet | Qui |
|---|---|
| Sort des anomalies (`anomalies.md`) | Métier |
| Questions ouvertes de `fonctionnel.md` | Métier, AFC |
| Source des cours de change | Métier, exploitation |
| API REST existante conservée ou libre | Équipe |
