# Lancer une expérience de réécriture

Chaque expérience part de versions figées : un tag de ce dépôt, un commit du template backend et, s'il est fourni, une ref du template front. Elle se rejoue à l'identique avec les mêmes versions, la même méthode et le même modèle.

| Fichier | Rôle |
|---|---|
| `brief.md` | Consignes communes, copiées en `REECRITURE.md` dans l'expérience |
| `AGENTS-racine.md` | Copié en `AGENTS.md` à la racine de l'expérience |
| `creer-experience.sh` | Crée le dépôt de l'expérience |
| `lancer.sh` | Lance la session en mode non interactif, puis le contrôle de fin |
| `verifier-fin.sh` | Contrôle de fin, indépendant de ce que l'agent affirme |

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

## 4. Lancer

```sh
cd ../calculateur-is-<methode>
spec/reecriture/lancer.sh <modèle>
```

Le script fait cinq choses :
- il active le JDK de `.sdkmanrc` ;
- il note la date, le modèle, l'identifiant de session et la version de Claude Code dans `lancements.log`, puis commite ce fichier ;
- il lance `claude -p` avec un prompt identique pour toutes les expériences, en mode `bypassPermissions` et sans validation humaine ;
- il garde la transcription dans `sessions/<session>.jsonl`, ignoré par Git ;
- à la fin de la session, il rejoue `verifier-fin.sh` de façon indépendante et commite le résultat (`verification-fin-*.log`).

Une session coupée par une erreur d'API (réseau, surcharge) est reprise automatiquement, jusqu'à 20 fois (`REPRISES_MAX`), avec une attente croissante entre deux reprises. Chaque reprise est notée dans `lancements.log`. Pour reprendre à la main une session arrêtée : `spec/reecriture/lancer.sh <modèle> --reprendre <session>`.

## 5. Comparer

Pour chaque expérience : le dernier `verification-fin-*.log`, `RAPPORT.md`, les fichiers `decisions-discutables-*.log`, `lancements.log`, l'historique git et la suite rejouée depuis `spec/`.
