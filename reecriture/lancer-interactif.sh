#!/usr/bin/env bash
# Lance la réécriture dans une session interactive : même prompt, même journal, même contrôle
# de fin que lancer.sh, mais on suit et on peut intervenir. Depuis la racine de l'expérience :
#
#   spec/reecriture/lancer-interactif.sh <modèle> [mode de permission]
#
# Le mode de permission vaut bypassPermissions par défaut (aucune question).
# À la sortie de Claude, verifier-fin.sh est rejoué et son journal commité.
# Pour reprendre plus tard : claude --resume <session>, puis spec/reecriture/verifier-fin.sh.
set -uo pipefail

modele=${1:?usage : spec/reecriture/lancer-interactif.sh <modèle> [mode de permission]}
mode=${2:-bypassPermissions}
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

for motif in sessions/ .nwave/; do grep -qxF "$motif" .gitignore || echo "$motif" >> .gitignore; done
printf '%s | %s | %s | %s | %s\n' "$(date '+%Y-%m-%d %H:%M %z')" "$modele" "$session" "Lancement interactif ($mode)" \
  "$(claude --version)" >> lancements.log
git add .gitignore lancements.log && git commit -q -m "Lancement interactif, session $session ($modele)" -- .gitignore lancements.log

echo "Session $session. Pour reprendre plus tard : claude --resume $session"
claude "$prompt" --session-id "$session" --model "$modele" --permission-mode "$mode"

echo "Claude terminé. Contrôle de fin indépendant :"
spec/reecriture/verifier-fin.sh
code=$?
git add -f verification-fin-*.log && git commit -q -m "Contrôle de fin, session $session" -- 'verification-fin-*.log'
exit $code
