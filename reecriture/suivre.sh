#!/usr/bin/env bash
# Suit une session non interactive en clair : messages de l'agent, outils appelés, tentatives
# de reconnexion, fins d'exécution. Se lance depuis la racine de l'expérience :
#
#   spec/reecriture/suivre.sh            dernière session de lancements.log
#   spec/reecriture/suivre.sh <session>
set -uo pipefail

session=${1:-$(tail -1 lancements.log 2>/dev/null | cut -d'|' -f3 | tr -d ' ')}
fichier=sessions/$session.jsonl
[ -f "$fichier" ] || { echo "transcription introuvable : $fichier" >&2; exit 2; }
echo "Session $session ($(grep -c '' "$fichier") lignes). Ctrl-C pour quitter."

tail -n 200 -f "$fichier" | jq --unbuffered -r '
  def heure: (.timestamp // "" | .[11:19]);
  if .type == "assistant" then
    .message.content[]? |
    if .type == "text" then "💬 " + (.text | gsub("\n"; " ") | .[0:300])
    elif .type == "tool_use" then "🔧 " + .name + " " + ((.input.description // .input.command // .input.file_path // .input.pattern // "") | tostring | gsub("\n"; " ") | .[0:160])
    else empty end
  elif .type == "system" and .subtype == "api_retry" then "⏳ API injoignable, nouvelle tentative"
  elif .type == "result" then "🏁 fin d'"'"'exécution : " + (if .is_error then (.result // "erreur") else "normale" end) + ", " + ((.total_cost_usd // 0) * 100 | round / 100 | tostring) + " $"
  else empty end' 2>/dev/null
