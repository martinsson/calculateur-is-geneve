#!/usr/bin/env bash
# Analyse de qualité d'une expérience (ou du template, pour la référence) par SonarQube et CodeScene.
#
#   reecriture/analyser-qualite.sh <dépôt> [nom] [-Dpropriété=valeur…]
#
# <dépôt>  chemin du dépôt à analyser, sur le commit courant
# [nom]    clé du projet SonarQube et nom du projet CodeScene, par défaut le nom du dossier
# -D…      propriétés passées au scanner SonarQube, par exemple -Dsonar.scm.disabled=true
#
# SonarQube : serveur SONAR_URL (http://localhost:9000 par défaut), jeton SONAR_TOKEN, sinon lu dans
# le trousseau macOS (service sonarqube-local, compte token). Le scanner tourne dans Docker.
# CodeScene : serveur CS_ONPREM_URL, jeton CS_ACCESS_TOKEN. Le projet est créé s'il n'existe pas,
# avec ses résultats dans CODESCENE_DIR/<nom>, puis l'analyse est lancée.
set -euo pipefail

die() { echo "erreur : $*" >&2; exit 1; }
[ $# -ge 1 ] || { sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'; exit 2; }
depot=$(cd "$1" && pwd)
nom=${2:-$(basename "$depot")}
shift $(( $# >= 2 ? 2 : 1 ))
SONAR_URL=${SONAR_URL:-http://localhost:9000}
SONAR_TOKEN=${SONAR_TOKEN:-$(security find-generic-password -s sonarqube-local -a token -w 2>/dev/null || true)}
export SONAR_TOKEN
CODESCENE_DIR=${CODESCENE_DIR:-$HOME/clients/ocsin/codescene}
[ -n "$SONAR_TOKEN" ] || die "SONAR_TOKEN absent"
[ -n "${CS_ACCESS_TOKEN:-}" ] && [ -n "${CS_ONPREM_URL:-}" ] || die "CS_ACCESS_TOKEN et CS_ONPREM_URL attendus"

# Le backend : backend/ dans une expérience, la racine pour le template.
if [ -f "$depot/backend/pom.xml" ]; then back=$depot/backend; elif [ -f "$depot/pom.xml" ]; then back=$depot; else back=""; fi

props=(
  -Dsonar.host.url="${SONAR_URL/localhost/host.docker.internal}"
  -Dsonar.projectKey="$nom" -Dsonar.projectName="$nom"
  -Dsonar.projectVersion="$(git -C "$depot" rev-parse --short HEAD)"
  -Dsonar.sources=.
  -Dsonar.exclusions='spec/**,outils/**,**/node_modules/**,**/target/**,**/dist/**,sessions/**,reports/**,**/src/test/**,**/*.spec.ts,**/*.test.ts'
  -Dsonar.tests=.
  -Dsonar.test.inclusions='**/src/test/**,**/*.spec.ts,**/*.test.ts'
  -Dsonar.test.exclusions='spec/**,**/node_modules/**'
  -Dsonar.scm.provider=git
  -Dsonar.working.directory=/tmp/scannerwork
)

if [ -n "$back" ]; then
  echo "Construction du backend ($back), pour les classes et la couverture JaCoCo"
  (cd "$back" && mvn -q -B verify -DskipITs >/dev/null) || die "mvn verify a échoué dans $back"
  cp=$(mktemp)
  (cd "$back" && mvn -q -B dependency:build-classpath -Dmdep.outputFile=/dev/stdout -Dmdep.pathSeparator=, 2>/dev/null) > "$cp" || true
  rel=${back#"$depot"}; rel=${rel#/}; rel=${rel:+$rel/}
  props+=(
    -Dsonar.java.binaries="${rel}**/target/classes"
    -Dsonar.java.test.binaries="${rel}**/target/test-classes"
    -Dsonar.java.libraries="$(tr -d '\n' < "$cp" | tr ',' '\n' | sort -u | paste -sd, -)"
    -Dsonar.coverage.jacoco.xmlReportPaths="${rel}**/target/site/jacoco/jacoco.xml,${rel}**/target/site/jacoco-aggregate/jacoco.xml"
    -Dsonar.java.source=25
  )
  rm -f "$cp"
fi

echo "SonarQube : projet $nom"
# L'analyseur Java écrit .sonar/ à la racine du dépôt : on le retire s'il n'y était pas avant.
sonar_avant=$([ -e "$depot/.sonar" ] && echo oui || echo non)
# Cache du scanner dans un volume et dossier de travail dans le conteneur : rien n'est écrit dans le dépôt.
docker run --rm -e SONAR_TOKEN -v sonar-scanner-cache:/opt/sonar-scanner/.sonar \
  -v "$depot:$depot" -v "$HOME/.m2:$HOME/.m2:ro" -w "$depot" \
  sonarsource/sonar-scanner-cli:11 "${props[@]}" "$@" | grep -E 'ANALYSIS SUCCESSFUL|EXECUTION (SUCCESS|FAILURE)|ERROR' || true
[ "$sonar_avant" = oui ] || rm -rf "$depot/.sonar"

echo "CodeScene : projet $nom"
cs() { curl -s -H "Authorization: Bearer $CS_ACCESS_TOKEN" -H 'Content-Type: application/json' "$@"; }
id=$(cs "$CS_ONPREM_URL/api/v2/projects?page_size=500" | jq -r --arg n "$nom" '.projects[] | select(.name == $n) | .id' | head -1)
if [ -z "$id" ]; then
  mkdir -p "$CODESCENE_DIR/$nom"
  # Sans « repositories », CodeScene crée le projet sans dépôt et l'analyse échoue.
  id=$(cs -X POST "$CS_ONPREM_URL/api/v2/projects/new" -d "$(jq -n --arg n "$nom" --arg r "$depot" --arg d "$CODESCENE_DIR/$nom" \
    --arg b "$(git -C "$depot" branch --show-current)" \
    '{config: {name: $n, "repo-paths": [$r], repositories: [{path: $r, branch: $b}], "analysis-destination": $d,
               "analysis-timezone": "Europe/Zurich", exclusionfilter: "*.md;*.txt;*.csv;*.log"}}')" | jq -r '.id // empty')
  [ -n "$id" ] || die "création du projet CodeScene $nom refusée"
fi
cs -X POST "$CS_ONPREM_URL/api/v2/projects/$id/run-analysis" | jq -r '.ok // .error'
echo "SonarQube : $SONAR_URL/dashboard?id=$nom    CodeScene : $CS_ONPREM_URL/$id/analyses/latest"
