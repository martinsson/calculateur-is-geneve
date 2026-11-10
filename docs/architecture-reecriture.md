# Choix d'architecture de la réécriture

Chaque choix porte un statut : **décidé**, **proposé** (à confirmer) ou **ouvert**. Le périmètre est dans `perimetre-reecriture.md`.

## 1. Dépôts — proposé

```
calculateur-is-geneve          spécification exécutable, sans lien avec une implémentation
calculateur-is-<méthode>       une expérience : backend/ + frontend/ + deploy/
```

- On veut comparer plusieurs méthodes de réécriture. Une méthode s'applique à toute l'application, donc une expérience = un dépôt.
- La spécification reste à part : elle juge toutes les expériences de la même façon. Elle vise déjà n'importe quelle cible par `CALCULETTE_URL_API`, `CALCULETTE_URL_FRONT` et `CALCULETTE_CIBLE`.
- Le back et le front ne sont pas séparés : une tranche fonctionnelle touche souvent les deux, et séparer doublerait les dépôts sans rien apporter.
- Réversible : `git subtree` permet de fusionner plus tard en gardant l'historique. La question de ce qu'acceptent la CI GitLab, Sonar et le catalogue portaildev pour un dépôt à deux composants reste ouverte et ne bloque rien.

## 2. Accès d'une expérience à la spécification — proposé

Sous-module git dans chaque expérience (`spec/`), épinglé sur un commit de ce dépôt. On sait ainsi quelle version de la spécification une expérience satisfait. Une mise à jour de la spécification devient un changement explicite dans l'expérience.

## 3. Backend — décidé

- Template `filjava-app-template-backend`, branche `feature/outillage-agents`, outillage repris tel quel : `./verify`, ArchUnit, Checkstyle, PMD, Error Prone, NullAway, PIT, skills `.agents/`.
- Java 25, Spring Boot, modules `core`, `infra`, `ui`.

Proposé :
- Pas de base de données : on retire JPA d'`infra`. Un adaptateur d'`infra` lit les barèmes et implémente un port de `core`.
- Pas d'authentification d'utilisateur : la calculette est publique. Le jeton invité de l'existant (`/auth`, `x-jwt-ael`, 406 sans jeton) est toutefois conservé dans cette phase, pour limiter les écarts avec l'existant. Il ne protège rien, et son retrait sera une décision à part. Le starter OAuth du template est à confronter à ce jeton maison et aux règles ArchUnit, qui imposent l'utilisateur issu du contexte de sécurité.

## 4. Barèmes — proposé

- CSV dans le dépôt de l'expérience, embarqués dans l'image, chargés en mémoire au démarrage. Aucun volume, aucune base.
- Format repris de `testdata/baremes/` : `code`, `seuil_mensuel_centimes`, `taux_centiemes_pct`, un fichier par année et par nature.
- Mise à jour annuelle : une MR ajoute deux fichiers. La suite tourne, puis on publie une release. Le changement est versionné, testé et visible dans l'historique.
- L'implémentation et l'oracle de test lisent les mêmes tables. Les tests vérifient donc les règles, pas les données. Les données ont été validées en amont, par recoupement de trois publications indépendantes (`validation-baremes.md`).

Écarté : fichiers montés (ConfigMap, volume, stockage objet). Cela permettrait une mise à jour sans release, mais une mise à jour par an ne le justifie pas, et ces données échapperaient aux tests.

## 5. Cours de change — ouvert

L'existant les obtient d'un service SOAP. Il en faut un par année (clôture EUR). Options : fichier statique mis à jour comme les barèmes, ou appel au service existant (dépendance externe, panne à gérer, A-09, A-26).

## 6. API REST — ouvert

- Conserver le contrat existant (`contrats/rest-existant.feature`) permet de rejouer `contrats/` tel quel et de brancher l'ancien front sur le nouveau backend.
- Une API libre permet de corriger A-06, A-07 et A-08 sans contorsion. Dans ce cas, `contrats/` est retiré pour la réécriture, et seul `features/` fait foi.

## 7. Frontend — ouvert

- Vue, template à venir.
- Front servi par son propre conteneur (nginx), ou embarqué dans le jar Spring (un seul déployable, un seul chart simple) : à décider à l'arrivée du template.

## 8. Déploiement — proposé

- Chart Helm dans `deploy/` de l'expérience, un fichier `values-<env>.yaml` par environnement, un namespace par environnement.
- GoCD déploie depuis un autre dépôt. Ouvert : GoCD applique-t-il le chart publié par l'expérience, ou le chart vit-il dans le dépôt de déploiement ?
- Exploitation limitée à ce que le template fournit : sondes et métriques Actuator.

## 9. Tests et harnais — proposé

Un seul jeu de scénarios (`features/` de la spécification), joué à plusieurs niveaux, du plus rapide au plus lent :

| Niveau | Comment | Où | Durée visée |
|---|---|---|---|
| Domaine | Cucumber-JVM lit `spec/features/` et des étapes Java appellent `core` directement, comme `calculetteReference.ts` en mémoire | `backend/./verify` | secondes |
| Unitaire, mutation | JUnit et PIT du template | `backend/./verify` | secondes, PIT à côté |
| API | Suite TS `api`, `exhaustif`, `proprietes` contre le backend lancé localement (`spring-boot:run`), délai 0, pas 1 | `verify` racine | minute |
| Écran | Suite TS `ui` (Playwright) contre le front de dev et le backend lancé | `verify` racine | minutes |
| Conteneur | Toute la suite contre l'image construite | CI et environnements | une fois, en fin de chaîne |

- Les étapes Java dupliquent les étapes TS pour le domaine. C'est le prix d'une exécution en mémoire, sans réseau. Le port `Calculette` (`tests/drivers/port.ts`) fixe ce que ces étapes doivent savoir faire.
- Les tags filtrent ce qui n'a pas de sens au niveau domaine (`@ui-seulement`).

### Harnais dans un dépôt back + front

Chaque sous-projet garde son harnais complet et utilisable seul :

```
backend/verify        mvn clean verify, règles du template
frontend/verify       lint, types, tests unitaires du template Vue
verify                à la racine : lance les verify concernés, puis la suite d'acceptation
AGENTS.md             à la racine : carte du dépôt, quel verify selon les fichiers touchés
backend/AGENTS.md     celui du template, inchangé
frontend/AGENTS.md    celui du template Vue
```

- Le `verify` racine choisit les sous-projets selon les fichiers modifiés depuis `origin/main` (`git diff --name-only`). Un changement limité à `frontend/` ne relance pas Maven. Un changement de `spec/` ou de `deploy/` relance tout.
- Les agents lisent l'`AGENTS.md` le plus proche du fichier qu'ils modifient. Chaque template garde ses règles sans les fusionner.
- Hook `pre-push`, s'il est retenu : un seul hook à la racine, qui appelle `./verify` racine. Ce sont les fichiers modifiés qui déterminent quoi lancer, pas le hook. Le template backend n'en définit pas aujourd'hui : la CI et les agents appellent `verify` directement.
- En CI : un job par sous-projet, déclenché par `rules: changes:` sur son dossier, puis un job d'acceptation sur l'image.

## 10. Processus — décidé

- Aucune validation humaine avant que l'ensemble soit livré et que l'agent ait passé ses vérifications.
- Le découpage en MR successives est un choix de l'agent principal ou de la méthode testée.
- L'agent principal tient un journal des décisions discutables (`decisions-discutables-<date>-<session>.log`), versionné à la racine de l'expérience, un fichier par session. Il étend celui du template à toutes les décisions : règles appliquées sans conviction, points ouverts tranchés, scénarios douteux, écarts à ce document, raccourcis. Format et catégories : `reecriture/brief.md`.
- Lancement et reproductibilité : `reecriture/LANCEMENT.md`.
