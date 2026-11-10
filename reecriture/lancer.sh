#!/usr/bin/env bash
# Lance la réécriture en mode non interactif, puis le contrôle de fin indépendant.
# Se lance depuis la racine de l'expérience :
#
#   spec/reecriture/lancer.sh <modèle>                        nouvelle session
#   spec/reecriture/lancer.sh <modèle> --reprendre <session>  reprend une session interrompue
#
# Une session coupée par une erreur d'API (réseau, surcharge) est reprise automatiquement,
# jusqu'à REPRISES_MAX fois, avec une attente croissante entre deux reprises.
# Écrit dans lancements.log une ligne par lancement ou reprise, et ajoute la transcription
# à sessions/<session>.jsonl (ignoré par Git).
set -uo pipefail

modele=${1:?usage : spec/reecriture/lancer.sh <modèle> [--reprendre <session>]}
session=""
[ "${2:-}" = --reprendre ] && session=${3:?identifiant de session attendu après --reprendre}
reprises_max=${REPRISES_MAX:-20}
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

prompt="Lis AGENTS.md, REECRITURE.md et METHODE.md. Mène la réécriture jusqu'au critère de fin de REECRITURE.md, sans attendre de validation humaine, en tenant le journal des décisions discutables de ta session. Termine par RAPPORT.md."
relance="La session a été interrompue par une erreur technique. Reprends exactement là où tu t'étais arrêté, sans refaire ce qui est déjà fait, jusqu'au critère de fin de REECRITURE.md. Continue d'écrire dans le journal des décisions discutables de cette session."

mkdir -p sessions
for motif in sessions/ .nwave/; do grep -qxF "$motif" .gitignore || echo "$motif" >> .gitignore; done

noter() { # <action>
  printf '%s | %s | %s | %s | %s\n' "$(date '+%Y-%m-%d %H:%M %z')" "$modele" "$session" "$1" "$(claude --version)" >> lancements.log
  git add .gitignore lancements.log && git commit -q -m "$1 de la session $session ($modele)" -- .gitignore lancements.log
}

# Vrai si la dernière exécution s'est terminée sur une erreur d'API, à reprendre.
coupee() {
  tail -n 50 "sessions/$session.jsonl" | jq -rs 'map(select(.type == "result")) | last | (.is_error == true and .api_error != null)' 2>/dev/null | grep -qx true
}

executer() { # <options de claude…>
  claude -p "$@" --model "$modele" --permission-mode bypassPermissions \
    --output-format stream-json --verbose >> "sessions/$session.jsonl"
  echo "Exécution terminée (code $?)."
}

if [ -z "$session" ]; then
  session=$(uuidgen | tr '[:upper:]' '[:lower:]')
  noter "Lancement"
  echo "Session $session, transcription : sessions/$session.jsonl"
  executer "$prompt" --session-id "$session"
else
  noter "Reprise manuelle"
  executer "$relance" --resume "$session"
fi

reprise=0
while coupee && [ $reprise -lt "$reprises_max" ]; do
  reprise=$((reprise + 1))
  attente=$((reprise < 10 ? reprise * 60 : 600))
  echo "Session coupée par une erreur d'API. Reprise $reprise/$reprises_max dans ${attente}s."
  sleep "$attente"
  noter "Reprise automatique $reprise"
  executer "$relance" --resume "$session"
done
coupee && echo "Toujours coupée après $reprises_max reprises : spec/reecriture/lancer.sh $modele --reprendre $session"

echo "Contrôle de fin indépendant :"
spec/reecriture/verifier-fin.sh
code=$?
git add verification-fin-*.log && git commit -q -m "Contrôle de fin après la session $session" -- 'verification-fin-*.log'
exit $code
