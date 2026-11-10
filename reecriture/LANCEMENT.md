# Lancer une expérience de réécriture

Chaque expérience part de versions figées : un tag de ce dépôt, un commit du template backend et, s'il est fourni, une ref du template front. Elle se rejoue à l'identique avec les mêmes versions, la même méthode et le même modèle.

| Fichier | Rôle |
|---|---|
| `brief.md` | Consignes communes, copiées en `REECRITURE.md` dans l'expérience |
| `AGENTS-racine.md` | Copié en `AGENTS.md` à la racine de l'expérience |
| `creer-experience.sh` | Crée le dépôt de l'expérience |
| `lancer.sh` | Lance la session en mode non interactif et la relance jusqu'à ce que le contrôle de fin passe |
| `lancer-interactif.sh` | Même lancement en session interactive, puis le contrôle de fin |
| `suivre.sh` | Affiche en clair la progression d'une session non interactive |
| `verifier-fin.sh` | Contrôle de fin, indépendant de ce que l'agent affirme |
| `analyser-qualite.sh` | Analyse SonarQube et CodeScene d'une expérience ou du template |
| `couverture.sh` | Couverture globale du backend (core, infra, ui réunis), tous tests et scénarios Gherkin seuls |

## Prérequis

- JDK 25 installé par SDKMAN (le template compile en release 25), actif dans le shell qui lance le script : `sdk install java <25.x>`, puis `sdk use java <25.x>`. Le script écrit ce JDK dans le `.sdkmanrc` de l'expérience.
- Maven 3.9, Node 24, npm 11.
- Accès SSH aux deux dépôts GitHub.
- Claude Code.

## 1. Figer les versions

Template backend : tout ce qui doit faire partie de l'outillage est commité et poussé. Noter le commit complet :

```sh
git -C ../filjava-app-template-backend status --short   # doit être vide
git -C ../filjava-app-template-backend rev-parse HEAD
```

Spécification : tag poussé. Le script lit le brief dans le tag, pas dans la copie locale.

```sh
git tag -a spec-v1 -m "Spécification pour les premières expériences"
git push origin spec-v1
```

Une modification du brief ou des scénarios donne un nouveau tag. On ne déplace jamais un tag existant.

## 2. Écrire la méthode

Un fichier Markdown, hors de ce dépôt, qui décrit comment travailler : découpage, ordre, tests d'abord ou non, sous-agents, revues, MR. Il est copié en `METHODE.md` et son empreinte figure dans `EXPERIENCE.md`.

Pour une expérience limitée au backend, l'écrire explicitement dans la méthode, par exemple « Périmètre : backend seul ». `REECRITURE.md` en tire les conséquences.

## 3. Créer l'expérience

```sh
reecriture/creer-experience.sh ../calculateur-is-<methode> <methode.md> \
  --spec spec-v1 --template <commit complet> [--front <url> <ref>]
```

Pour partir du code d'une autre expérience plutôt que du template, par exemple pour un front sur un backend déjà réécrit :

```sh
reecriture/creer-experience.sh ../calculateur-is-<methode> <methode.md> \
  --spec spec-v1 --depuis <url de l'expérience> <commit complet>
```

`backend/`, `deploy/` et les scripts racine sont repris. La méthode, les journaux et le rapport de l'expérience d'origine ne le sont pas.

Pour corriger des anomalies au lieu de les reproduire, la méthode le dit sur une ligne : `Anomalies corrigées : A-19, A-22`. `verifier-fin.sh` ne joue plus les scénarios de `spec/` correspondants, et exige pour chacune un scénario du comportement corrigé dans l'expérience (`REECRITURE.md`, « Anomalies corrigées »).

## 4. Lancer

```sh
cd ../calculateur-is-<methode>
spec/reecriture/lancer.sh <modèle>
```

Le script :
- active le JDK de `.sdkmanrc` ;
- lance `claude -p` avec un prompt identique pour toutes les expériences, en mode `bypassPermissions`, sans validation humaine, et garde la transcription dans `sessions/<session>.jsonl`, ignoré par Git ;
- reprend la session après une erreur d'API (réseau, surcharge), avec une attente croissante, jusqu'à 20 fois (`REPRISES_MAX`) ;
- quand la session se termine normalement, rejoue `verifier-fin.sh` de façon indépendante. Si le contrôle échoue, il relance la même session avec la liste des étapes en échec, jusqu'à 10 fois (`RELANCES_MAX`). Un « j'ai fini » de l'agent ne suffit donc pas ;
- plafonne la dépense totale de la session à 100 $ (`BUDGET_USD`), toutes exécutions confondues ;
- note chaque exécution (date, modèle, session, motif, montant dépensé) dans `lancements.log` et commite chaque `verification-fin-*.log`. Il ne commite jamais le travail de l'agent.

Pour reprendre à la main une session arrêtée : `spec/reecriture/lancer.sh <modèle> --reprendre <session>`.

Pendant ce temps, dans un autre terminal, `spec/reecriture/suivre.sh` affiche la progression : messages de l'agent, outils appelés, tentatives de reconnexion. Sans lui, le terminal du lanceur reste muet, et quand l'API est injoignable, Claude Code réessaie de lui-même sans rien afficher.

### En interactif

```sh
spec/reecriture/lancer-interactif.sh <modèle> [mode de permission]
```

Même prompt, même journal et même entrée dans `lancements.log`, mais on suit la session et on peut intervenir. Le mode par défaut est `bypassPermissions`. Toute intervention humaine fait de l'expérience une expérience différente : on la note dans `METHODE.md` ou dans le journal. À la sortie de Claude, `verifier-fin.sh` est rejoué.

## 5. Comparer

Pour chaque expérience : le dernier `verification-fin-*.log`, `RAPPORT.md`, le rapport `revue-fin-*.md` (depuis `spec-v9`), les fichiers `decisions-discutables-*.log`, `lancements.log`, l'historique git et la suite rejouée depuis `spec/`.

Qualité du code, sur le commit courant, avec le template comme référence :

```sh
reecriture/analyser-qualite.sh ../filjava-app-template-backend
reecriture/analyser-qualite.sh ../calculateur-is-<methode>
```

Le script construit le backend, envoie l'analyse à SonarQube (`SONAR_URL`, local par défaut, jeton dans `SONAR_TOKEN` ou le trousseau macOS) et à CodeScene (`CS_ONPREM_URL`, `CS_ACCESS_TOKEN`). Il crée le projet CodeScene s'il n'existe pas. `outils/` est exclu : ce sont des générateurs de données de test, pas du code livré.

JaCoCo mesure module par module : ce que les scénarios Gherkin, joués dans `ui`, exercent dans `core` et `infra` n'y est pas compté. `couverture.sh` fusionne les mesures des trois modules et donne une seule couverture, en lignes et en branches, avec tous les tests puis avec les seuls scénarios Gherkin :

```sh
reecriture/couverture.sh ../calculateur-is-<methode>
```

`verifier-fin.sh` la mesure et la rapporte dans son journal, sans l'exiger : `spec-v8` exigeait 99 %, `spec-v9` en a fait une information, en attendant de réunir les réécritures dans un seul backend. Elle n'est pas dans le template. Le script n'écrit que dans `backend/ui/target/couverture/`.
