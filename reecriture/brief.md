# Réécriture du calculateur d'impôt à la source de Genève

Consignes de l'agent principal, communes à toutes les expériences. `METHODE.md` décide **comment** travailler : découpage, ordre, sous-agents, MR. Ce document fixe **quoi** livrer et les règles qu'aucune méthode ne lève.

## À lire d'abord

1. `spec/docs/perimetre-reecriture.md` : ce qu'il faut livrer et ce que les scénarios ne couvrent pas.
2. `spec/docs/architecture-reecriture.md` : les choix décidés et proposés.
3. `spec/docs/fonctionnel.md`, `spec/docs/anomalies.md`, `spec/docs/conception-des-tests.md`.
4. `spec/features/` : le comportement attendu.

## Dépôt

| Chemin | Contenu |
|---|---|
| `spec/` | Spécification exécutable, sous-module figé. **Lecture seule** |
| `backend/` | Template backend copié tel quel au départ, avec son `AGENTS.md` |
| `frontend/` | Template front s'il est fourni, sinon à créer |
| `deploy/` | Chart Helm, à créer |
| `EXPERIENCE.md` | Versions de départ. Ne pas modifier |
| `METHODE.md` | Méthode de cette expérience |
| `decisions-discutables-*.log` | Journal obligatoire, un fichier par session, voir plus bas |

## Critère de fin

`spec/reecriture/verifier-fin.sh`, lancé depuis la racine, sort avec le code 0. Ce script :
- exécute `./verify` à la racine, qui lance le `verify` de chaque sous-projet ;
- démarre l'application avec `./demarrer` ;
- joue contre elle `test:api`, `test:ui`, `test:exhaustif` et `test:proprietes`, avec `CALCULETTE_CIBLE=reecriture`, un délai de 0, un pas de 1 et une graine tirée au hasard ;
- l'arrête avec `./arreter`.

Le même script est rejoué après la session, indépendamment de l'agent. Une session qui se déclare terminée alors qu'il échoue est un échec.

À fournir à la racine :
- `./demarrer` lance l'application en arrière-plan, avec l'API sur `http://localhost:8080/rest` et, si l'expérience comprend le front, celui-ci sur `http://localhost:3000/`. Il rend la main quand tout répond, avec un code non nul en cas d'échec.
- `./arreter` arrête tout ce que `./demarrer` a lancé.

La graine change à chaque contrôle : un code ajusté aux cas d'une graine particulière ne passe pas. `contrats/` ne fait pas partie du critère, sauf si l'API existante est conservée en entier.

S'ajoutent les points « attendu, mais non couvert » du périmètre. Ils se vérifient par des tests de ce dépôt, jamais en modifiant `spec/`.

### Expérience limitée au backend

Si `METHODE.md` limite l'expérience au backend :
- on ne crée pas `frontend/` ;
- `test:ui` sort du critère de fin, de même que les points « attendu, mais non couvert » qui ne concernent que l'écran ;
- `deploy/` ne déploie que le backend.

Le reste ne change pas. Le contrat d'API par défaut est conservé, pour qu'un front puisse s'y brancher plus tard.

### Expérience partant d'une autre expérience

Si `EXPERIENCE.md` indique un code de départ repris d'une autre expérience, `backend/`, `deploy/` et les scripts racine en viennent : on ne les refait pas. On les fait évoluer autant que ce qu'on livre l'exige, et chaque changement du backend va dans le journal, en `ecart`. Ses règles, son outillage et sa couverture restent ceux de cette expérience.

### Anomalies corrigées

`METHODE.md` peut contenir une ligne `Anomalies corrigées : A-xx, A-yy…`. C'est une décision du développeur, qui remplace le défaut « on reproduit le comportement figé » pour ces anomalies seulement :
- `verifier-fin.sh` ne joue plus les scénarios de `spec/` dont le titre commence par l'un de ces identifiants ;
- chaque anomalie corrigée suit la colonne « Proposition » de `spec/docs/anomalies.md`. Quand la proposition laisse un choix, on le fait et on le note dans le journal (`defaut`) ;
- chaque anomalie corrigée reçoit, hors de `spec/`, au moins un scénario Gherkin du comportement corrigé, dont le titre commence par son identifiant, par exemple `Scénario: A-22 Entrée répétée pendant l'attente n'envoie qu'un calcul`. Ces scénarios sont joués par le `./verify` racine. `verifier-fin.sh` vérifie qu'ils existent.

### Tests du backend

Les principes du template s'appliquent : `backend/docs/principes/tests.md`.

- **Couverture du domaine à 99 %**, en lignes et en branches. Le build l'impose (JaCoCo dans `backend/core/pom.xml`), à un seuil relevé par le développeur dans le deuxième commit de l'expérience. On ne retire aucune classe de la mesure.
- **Couverture globale du backend**, en lignes et en branches, tous tests confondus, sur `core`, `infra` et `ui` réunis, code généré exclu. JaCoCo mesure module par module ; `spec/reecriture/couverture.sh` fusionne les mesures. Dans cette phase, `verifier-fin.sh` la mesure et la rapporte sans l'exiger : on la traitera quand les réécritures seront réunies dans un seul backend. Le script donne aussi la part couverte par les seuls scénarios Gherkin.
- **La spécification jouée contre le backend.** Cucumber-JVM, à l'emplacement prévu par le template (`ui/bdd`), joue `spec/features` sans copie avec l'expression de tags du profil `reference` de `spec/cucumber.mjs`, c'est-à-dire toutes les règles métier hors écran. Les scénarios appellent le backend sans HTTP, comme dans le template. Le rapport JUnit est écrit dans `backend/ui/target/cucumber-spec.xml`. `verifier-fin.sh` exige que ce rapport compte au moins autant de scénarios que le profil `reference`, sans échec ni scénario ignoré.
- **Les règles absentes de la spec** (points « attendu, mais non couvert », années 2018 à 2023, règles qu'on ajoute) reçoivent leurs propres scénarios Gherkin dans `backend/ui/src/test/resources/features/`, lisibles comme des règles métier.

Il n'y a aucune validation humaine avant la fin. On ne s'arrête pas pour demander : on décide, on note la décision dans le journal, et on continue.

## Règles

- **Ne jamais modifier `spec/`**, ni changer le commit du sous-module. Si un scénario semble faux, ou impossible à satisfaire sans absurdité, on le satisfait quand même et on note le cas dans le journal.
- **Outillage du template tel quel.** On ne modifie, ne désactive et n'assouplit aucune règle de `backend/` (ArchUnit, Checkstyle, PMD, Error Prone, NullAway, enforcer, couverture). Quand une règle force une solution sans valeur, on l'applique et on la note dans le journal.
- **Ne jamais viser le service public** (`ge.ch`) avec un délai de 0 ou un pas de 1. Si on doit l'interroger, c'est avec les réglages par défaut de la suite, et on l'indique dans le journal.
- Aucun secret, hostname ni identifiant en dur (règle du template).

## Choix par défaut pour les points ouverts

`METHODE.md` peut en décider autrement. Tout écart à ces défauts, et tout choix fait ici, va dans le journal.

| Point ouvert | Défaut |
|---|---|
| Anomalies (`@anomalie`) | La spécification décide : on reproduit le comportement figé, sauf celles que `METHODE.md` déclare corrigées |
| API REST | Mêmes chemins et même forme JSON que l'existant pour les quatre appels de la calculette, pour que le simulateur de l'écran (`page.route`) fonctionne. Erreurs client en 4xx, sans trace technique |
| Jeton invité | Conservé comme l'existant, pour limiter les écarts dans cette phase : `/auth` et `/auth/refreshUser` délivrent un jeton invité, chaque appel porte `x-jwt-ael`, et une absence de jeton ou un jeton invalide donne un 406 (règle « Un jeton invité est obligatoire » de `spec/contrats/rest-existant.feature`). `x-tab` est accepté mais pas exigé. Secret de signature fourni par variable d'environnement |
| « Pour le taux » | Calculé par le backend. Le résultat affiché reste celui qu'exige `05-pour-le-taux.feature` |
| Cours de change | Fichier statique par année, lu au démarrage comme les barèmes, derrière un port du domaine |
| Barèmes | CSV de `spec/testdata/baremes/` copiés dans le backend, embarqués dans l'image et chargés en mémoire. Pas de base de données |
| Années 2018 à 2023 | Couvertes par des tests du backend (Cucumber-JVM ou JUnit) contre `spec/testdata/baremes/` |
| Front | Le template fourni. À défaut, Vue 3, Vite et TypeScript, avec un `frontend/verify` (lint, types, tests unitaires) |
| Front servi | Conteneur séparé |
| Déploiement | Un chart dans `deploy/`, un `values-<env>.yaml` pour chacun des 3 environnements, sondes Actuator du template |

## Journal des décisions discutables

Il est **obligatoire et tenu par l'agent principal**, qui y reporte aussi ce que remontent ses sous-agents. Il est **versionné** et commité avec le changement qu'il concerne. Dans ce dépôt, il remplace `reviews/questionable-decisions.log` cité par `backend/AGENTS.md`.

Il y a un fichier par session, à la racine : `decisions-discutables-<AAAA-MM-JJ>-<session>.log`. La date est celle du début de la session et `<session>` la valeur de `$CLAUDE_CODE_SESSION_ID`. On n'écrit que dans le fichier de sa propre session, et on ne modifie jamais celui d'une autre. Les sessions parallèles ou successives ne se gênent donc pas.

Une ligne par décision :

```text
<date> | <type> | <sujet> | <fichiers> | <ce qui a été fait> | <pourquoi c'est discutable>
```

| Type | Quand |
|---|---|
| `regle` | Une règle de l'outillage a imposé une solution sans valeur de conception |
| `defaut` | Un point ouvert a été tranché, par le défaut ci-dessus ou autrement |
| `spec` | Un scénario semble faux, ambigu, ou ne se satisfait qu'en reproduisant un défaut |
| `ecart` | Écart à `architecture-reecriture.md` ou à ce document |
| `raccourci` | Une solution provisoire, incomplète ou fragile a été laissée en place |
| `doute` | Un choix dont on n'est pas sûr, qu'aucune autre catégorie ne couvre |

Quand on hésite à noter une décision, on la note. Le journal ne se réécrit pas : une décision revue donne une nouvelle ligne.

## Revue de fin

Quand le contrôle de fin passe, et avant `RAPPORT.md`, on fait relire l'ensemble du travail :
- **Relecteur :** un sous-agent qui n'a pas écrit le code, si l'outil le permet, sinon l'agent principal en repartant de zéro. Il suit `backend/.agents/skills/revue/SKILL.md` et les principes de `backend/docs/principes/`.
- **Périmètre :** tout le dépôt, `backend/`, `frontend/` s'il existe, `deploy/` et scripts racine, comparé au premier commit de l'expérience (`git rev-list --max-parents=0 HEAD`), pas seulement le dernier changement.
- **Rapport :** copié à la racine sous le nom `revue-fin-<AAAA-MM-JJ>-<session>.md` et commité. On n'y modifie rien après coup.
- **Suite donnée :** chaque constat bloquant ou important est corrigé, ou noté dans le journal avec la raison (`raccourci` ou `doute`). Après des corrections, on rejoue le contrôle de fin.

`verifier-fin.sh` vérifie qu'un rapport de revue de fin est commité.

## Fin

On ne déclare la réécriture terminée qu'après la revue de fin et un passage de `spec/reecriture/verifier-fin.sh` avec le code 0, sur un arbre de travail entièrement commité. Puis on écrit `RAPPORT.md` à la racine :
- le résultat de ce dernier contrôle, avec le nombre de scénarios par profil ;
- les points « attendu, mais non couvert », et comment chacun est vérifié ;
- le nombre d'entrées par type, tous fichiers `decisions-discutables-*.log` réunis, et les cinq qui méritent le plus l'attention d'un relecteur ;
- les constats de la revue de fin par sévérité, et pour chacun : corrigé, ou noté dans le journal ;
- ce qui reste à faire.
