#!/usr/bin/env bash
# Lance la réécriture en mode non interactif et la relance jusqu'à ce que le contrôle de fin
# indépendant passe. Se lance depuis la racine de l'expérience :
#
#   spec/reecriture/lancer.sh <modèle>                        nouvelle session
#   spec/reecriture/lancer.sh <modèle> --reprendre <session>  reprend une session arrêtée
#
# Après chaque exécution de claude -p :
#   - coupée par une erreur d'API (réseau, surcharge) : reprise après une attente croissante,
#     jusqu'à REPRISES_MAX fois ;
#   - terminée normalement : verifier-fin.sh est rejoué ; s'il échoue, la session est relancée
#     avec les étapes en échec, jusqu'à RELANCES_MAX fois.
# BUDGET_USD plafonne la dépense totale de la session, toutes exécutions confondues.
#
# Écrit dans lancements.log une ligne par exécution, ajoute la transcription à
# sessions/<session>.jsonl (ignoré par Git) et commite chaque verification-fin-*.log.
set -uo pipefail

modele=${1:?usage : spec/reecriture/lancer.sh <modèle> [--reprendre <session>]}
session=""
[ "${2:-}" = --reprendre ] && session=${3:?identifiant de session attendu après --reprendre}
budget=${BUDGET_USD:-100}
reprises_max=${REPRISES_MAX:-20}
relances_max=${RELANCES_MAX:-10}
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
reprise_msg="La session a été interrompue par une erreur technique. Reprends exactement là où tu t'étais arrêté, sans refaire ce qui est déjà fait, jusqu'au critère de fin de REECRITURE.md. Continue d'écrire dans le journal des décisions discutables de cette session."

mkdir -p sessions
for motif in sessions/ .nwave/; do grep -qxF "$motif" .gitignore || echo "$motif" >> .gitignore; done

noter() { # <action>
  printf '%s | %s | %s | %s | dépensé %s $ | %s\n' "$(date '+%Y-%m-%d %H:%M %z')" "$modele" "$session" "$1" \
    "$(depense)" "$(claude --version)" >> lancements.log
  git add .gitignore lancements.log && git commit -q -m "$1, session $session ($modele)" -- .gitignore lancements.log
}

resultats() { { grep -h '"type":"result"' "sessions/$session.jsonl" 2>/dev/null || true; } | jq -s '.'; }
depense() { resultats | jq '[.[].total_cost_usd // 0] | add // 0 | . * 100 | round / 100'; }
reste() { resultats | jq --argjson b "$budget" '$b - ([.[].total_cost_usd // 0] | add // 0) | . * 100 | floor / 100'; }
budget_epuise() { [ "$(reste | jq '. < 1')" = true ]; }
# Vrai si la dernière exécution s'est terminée sur une erreur d'API, à reprendre.
coupee() { [ "$(resultats | jq 'last | (.is_error == true and .api_error != null)')" = true ]; }

executer() { # <message> <options de claude…>
  local message=$1
  shift
  claude -p "$message" "$@" --model "$modele" --permission-mode bypassPermissions \
    --max-budget-usd "$(reste)" --output-format stream-json --verbose >> "sessions/$session.jsonl"
  echo "Exécution terminée (code $?), dépensé au total : $(depense) $ sur $budget $."
}

verifier() { # rejoue le contrôle de fin et commite son journal ; code retour du contrôle
  local code
  spec/reecriture/verifier-fin.sh
  code=$?
  git add -f verification-fin-*.log && git commit -q -m "Contrôle de fin, session $session" -- 'verification-fin-*.log'
  return $code
}

if [ -z "$session" ]; then
  session=$(uuidgen | tr '[:upper:]' '[:lower:]')
  noter "Lancement"
  echo "Session $session, transcription : sessions/$session.jsonl"
  executer "$prompt" --session-id "$session"
else
  noter "Reprise manuelle"
  executer "$reprise_msg" --resume "$session"
fi

reprises=0 relances=0 code=1 verifie=non
while :; do
  verifie=non
  if budget_epuise; then
    echo "Budget de $budget $ atteint."
    break
  fi
  if coupee; then
    [ $reprises -lt "$reprises_max" ] || { echo "Toujours coupée après $reprises_max reprises."; break; }
    reprises=$((reprises + 1))
    attente=$((reprises < 10 ? reprises * 60 : 600))
    echo "Coupée par une erreur d'API. Reprise $reprises/$reprises_max dans ${attente}s."
    sleep "$attente"
    noter "Reprise $reprises après erreur d'API"
    executer "$reprise_msg" --resume "$session"
    continue
  fi
  echo "Contrôle de fin indépendant :"
  verifier && code=0 || code=$?
  verifie=oui
  [ $code -eq 0 ] && break
  [ $relances -lt "$relances_max" ] || { echo "Contrôle toujours en échec après $relances_max relances."; break; }
  relances=$((relances + 1))
  dernier=$(find . -maxdepth 1 -name 'verification-fin-*.log' | sort | tail -1)
  echecs=$(grep -E 'ÉCHEC|doivent exister' "$dernier" | grep -v '^ÉCHEC, détail' | tr '\n' ';')
  noter "Relance $relances après contrôle de fin en échec"
  executer "Le contrôle de fin indépendant (spec/reecriture/verifier-fin.sh) échoue : ${echecs} Résumé dans ${dernier#./}, détail dans ${dernier#./}.detail. La réécriture n'est pas terminée : continue jusqu'à ce que ce contrôle passe, puis écris ou mets à jour RAPPORT.md." --resume "$session"
done

if [ $verifie = non ]; then
  echo "Contrôle de fin indépendant :"
  verifier && code=0 || code=$?
fi
echo "Fin : contrôle $([ $code -eq 0 ] && echo vert || echo "en échec"), $(depense) $ dépensés. Reprendre : spec/reecriture/lancer.sh $modele --reprendre $session"
exit $code
