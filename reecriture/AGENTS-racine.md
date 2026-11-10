# Instructions pour les agents

Expérience de réécriture du calculateur d'impôt à la source de Genève. La mission, le critère de fin et les règles sont dans `REECRITURE.md`, la méthode dans `METHODE.md`.

## Carte

| Chemin | Harnais | Consignes |
|---|---|---|
| `backend/` | `backend/verify` | `backend/AGENTS.md` |
| `frontend/` | `frontend/verify` | `frontend/AGENTS.md` |
| `spec/` | Suite Gherkin (`npm run test:*`) | Lecture seule |
| `deploy/` | À définir | |

Chaque sous-projet garde son harnais propre et utilisable seul. Le `./verify` racine, à créer, lance les `verify` concernés par les fichiers modifiés depuis `origin/main`, ou depuis le premier commit s'il n'y a pas de remote, puis la suite d'acceptation. Un changement de `spec/` ou de `deploy/` relance tout.

## Journal

Le chemin `reviews/questionable-decisions.log` cité par `backend/AGENTS.md` désigne ici le fichier de la session à la racine : `decisions-discutables-<AAAA-MM-JJ>-$CLAUDE_CODE_SESSION_ID.log`. Ce fichier est versionné. Son nom et son format sont décrits dans `REECRITURE.md`.

## Java

Le JDK est fixé par `.sdkmanrc` : lancer `sdk env` avant le premier `verify`.
