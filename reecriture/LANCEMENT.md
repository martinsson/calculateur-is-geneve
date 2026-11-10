# Lancer une expérience de réécriture

Chaque expérience part de versions figées : un tag de ce dépôt, un commit du template backend et, s'il est fourni, une ref du template front. Elle se rejoue à l'identique avec les mêmes versions, la même méthode et le même modèle.

| Fichier | Rôle |
|---|---|
| `brief.md` | Consignes communes, copiées en `REECRITURE.md` dans l'expérience |
| `AGENTS-racine.md` | Copié en `AGENTS.md` à la racine de l'expérience |
| `creer-experience.sh` | Crée le dépôt de l'expérience |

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
sdk env
claude --model <modèle>
```

Compléter la ligne « Modèle » de `EXPERIENCE.md` et la commiter. Le mode de permission est à choisir : sans validation humaine intermédiaire, il faut un mode qui ne bloque pas sur les demandes d'autorisation.

Prompt de lancement, identique pour toutes les expériences :

```text
Lis AGENTS.md, REECRITURE.md et METHODE.md. Mène la réécriture jusqu'au critère de fin de REECRITURE.md, sans attendre de validation humaine, en tenant le journal des décisions discutables de ta session. Termine par RAPPORT.md.
```

## 5. Comparer

Pour chaque expérience : `RAPPORT.md`, les fichiers `decisions-discutables-*.log`, l'historique git et la suite rejouée depuis `spec/`.
