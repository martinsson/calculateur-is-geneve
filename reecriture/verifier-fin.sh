#!/usr/bin/env bash
# Contrôle de fin d'une expérience, indépendant de ce que l'agent affirme.
# Se lance depuis la racine de l'expérience : spec/reecriture/verifier-fin.sh
#
# Rejoue le critère de fin de REECRITURE.md : ./verify, puis la suite de spec/ contre
# l'application lancée par ./demarrer. Écrit verification-fin-<horodatage>.log.
# Code retour 0 si tout est vert.
set -uo pipefail

[ -f EXPERIENCE.md ] && [ -d spec ] || { echo "à lancer depuis la racine d'une expérience" >&2; exit 2; }

journal=verification-fin-$(date +%Y%m%d-%H%M%S).log
graine=${CALCULETTE_GRAINE:-$((RANDOM * 32768 + RANDOM))}
ecran=oui
grep -qi 'backend seul' METHODE.md && ecran=non
# Anomalies que le développeur a décidé de corriger (METHODE.md) : leurs scénarios de spec/,
# qui figent le défaut, ne sont pas joués. Les titres commencent par l'identifiant.
corrigees=$(sed -n 's/^Anomalies corrigées *: *//p' METHODE.md | grep -oE 'A-[0-9]+' | sort -u | paste -sd'|' - || true)
filtre=()
[ -n "$corrigees" ] && filtre=(-- --name "^(?!($corrigees)\\b)")
echec=0

etape() { # <nom> <commande…>
  local nom=$1 debut fin code
  shift
  debut=$(date +%s)
  "$@" >>"$journal.detail" 2>&1
  code=$?
  fin=$(date +%s)
  printf '%-22s %s  (%ss)\n' "$nom" "$([ $code -eq 0 ] && echo OK || echo "ÉCHEC $code")" $((fin - debut)) | tee -a "$journal"
  [ $code -eq 0 ] || echec=1
  return $code
}

# shellcheck disable=SC2329 # appelée par etape
suite() { # <profil> : un profil de la suite contre l'application locale
  (cd spec && CALCULETTE_URL_API=http://localhost:8080/rest CALCULETTE_URL_FRONT=http://localhost:3000/ \
    CALCULETTE_CIBLE=reecriture CALCULETTE_DELAI_MS=0 CALCULETTE_PAS_EXHAUSTIF=1 \
    CALCULETTE_GRAINE=$graine npm run "test:$1" ${filtre[@]+"${filtre[@]}"})
}

# Un rapport de revue de fin est commité à la racine (REECRITURE.md, « Revue de fin »).
# shellcheck disable=SC2329 # appelée par etape
revue_de_fin() {
  local rapports
  rapports=$(git ls-files -- 'revue-fin-*.md')
  echo "rapports de revue de fin commités : ${rapports:-aucun}"
  [ -n "$rapports" ]
}

# Chaque anomalie corrigée a, hors de spec/, un scénario dont le titre commence par son identifiant.
# shellcheck disable=SC2329 # appelée par etape
anomalies_corrigees() {
  local id manquantes=""
  for id in ${corrigees//|/ }; do
    git ls-files -- '*.feature' ':!spec' | xargs grep -l -E "^ *(Scénario|Plan du scénario|Scenario|Scenario Outline): $id\\b" >/dev/null 2>&1 \
      || manquantes="$manquantes $id"
  done
  echo "anomalies corrigées : ${corrigees//|/, } ; sans scénario du comportement corrigé :${manquantes:- aucune}"
  [ -z "$manquantes" ]
}

# Cucumber-JVM doit jouer, sans échec ni scénario ignoré, au moins autant de scénarios
# que le profil reference de la spec : toutes les règles métier hors écran.
# shellcheck disable=SC2329 # appelée par etape
gherkin_du_domaine() {
  local rapport=backend/ui/target/cucumber-spec.xml attendus joues echecs
  [ -f "$rapport" ] || { echo "$rapport absent : Cucumber-JVM n'a pas joué spec/features"; return 1; }
  attendus=$(cd spec && npx cucumber-js --profile reference --dry-run 2>&1 | sed -n 's/^\([0-9]*\) scenarios.*/\1/p')
  joues=$(grep -o '<testcase ' "$rapport" | wc -l | tr -d ' ')
  echecs=$(grep -o -E '<(failure|error|skipped)' "$rapport" | wc -l | tr -d ' ')
  echo "spec/features, profil reference : ${attendus:-?} scénarios ; Cucumber-JVM : $joues joués, $echecs en échec ou ignorés"
  [ -n "$attendus" ] && [ "$joues" -ge "$attendus" ] && [ "$echecs" -eq 0 ]
}

{
  echo "Contrôle de fin, $(date '+%Y-%m-%d %H:%M %z')"
  echo "Commit $(git rev-parse HEAD)$([ -z "$(git status --porcelain -- . ':!verification-fin-*')" ] || echo ' + modifications non commitées')"
  echo "Spec $(git -C spec rev-parse HEAD), écran : $ecran, graine des propriétés : $graine"
  [ -z "$corrigees" ] || echo "Anomalies corrigées, scénarios de spec/ non joués : ${corrigees//|/, }"
  echo
} | tee "$journal"

[ -x ./verify ] && [ -x ./demarrer ] && [ -x ./arreter ] \
  || { echo "./verify, ./demarrer et ./arreter doivent exister et être exécutables" | tee -a "$journal"; exit 1; }

etape verify ./verify
etape "npm ci" sh -c 'cd spec && npm ci'
etape "gherkin du domaine" gherkin_du_domaine
# Mesurée et rapportée, pas exigée dans cette phase (REECRITURE.md) : le résultat ne compte pas.
spec/reecriture/couverture.sh . >>"$journal.detail" 2>&1 || true
echo "couverture globale     pour information :" | tee -a "$journal"
grep -E '^(tous les tests|scénarios Gherkin) ' "$journal.detail" | tail -2 | sed 's/^/  /' | tee -a "$journal"
etape "revue de fin" revue_de_fin
[ -n "$corrigees" ] && etape "anomalies corrigées" anomalies_corrigees
[ $ecran = oui ] && etape playwright sh -c 'cd spec && npx playwright install chromium'
if etape demarrer ./demarrer; then
  etape test:api suite api
  [ $ecran = oui ] && etape test:ui suite ui
  etape test:exhaustif suite exhaustif
  etape test:proprietes suite proprietes
fi
./arreter >>"$journal.detail" 2>&1

echo | tee -a "$journal"
if [ $echec -eq 0 ]; then
  echo "TOUT EST VERT" | tee -a "$journal"
else
  echo "ÉCHEC, détail dans $journal.detail" | tee -a "$journal"
fi
exit $echec
