#!/usr/bin/env bash
# Lance la réécriture en mode non interactif, puis le contrôle de fin indépendant.
# Se lance depuis la racine de l'expérience : spec/reecriture/lancer.sh <modèle>
#
# Écrit dans lancements.log une ligne par session (date, modèle, session, version de Claude Code)
# et garde la transcription dans sessions/<session>.jsonl (ignoré par Git).
set -uo pipefail

modele=${1:?usage : spec/reecriture/lancer.sh <modèle>}
[ -f EXPERIENCE.md ] && [ -d spec ] || { echo "à lancer depuis la racine d'une expérience" >&2; exit 2; }

# SDKMAN ne supporte pas set -u.
set +u
# shellcheck disable=SC1091
source "${SDKMAN_DIR:-$HOME/.sdkman}/bin/sdkman-init.sh"
if ! sdk env >/dev/null; then
  echo "sdk env a échoué : JDK de .sdkmanrc installé ?" >&2
  exit 2
fi
set -u

session=$(uuidgen | tr '[:upper:]' '[:lower:]')
prompt="Lis AGENTS.md, REECRITURE.md et METHODE.md. Mène la réécriture jusqu'au critère de fin de REECRITURE.md, sans attendre de validation humaine, en tenant le journal des décisions discutables de ta session. Termine par RAPPORT.md."

mkdir -p sessions
grep -qx 'sessions/' .gitignore || echo 'sessions/' >> .gitignore
printf '%s | %s | %s | %s\n' "$(date '+%Y-%m-%d %H:%M %z')" "$modele" "$session" "$(claude --version)" >> lancements.log
git add .gitignore lancements.log && git commit -q -m "Lancement de la session $session ($modele)"

echo "Session $session, transcription : sessions/$session.jsonl"
claude -p "$prompt" --model "$modele" --session-id "$session" \
  --permission-mode bypassPermissions --output-format stream-json --verbose \
  > "sessions/$session.jsonl"
echo "Session terminée (code $?). Contrôle de fin indépendant :"

spec/reecriture/verifier-fin.sh
code=$?
git add verification-fin-*.log && git commit -q -m "Contrôle de fin après la session $session"
exit $code
