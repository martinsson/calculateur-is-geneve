#!/usr/bin/env bash
# Couverture globale du backend : core, infra et ui réunis, code généré exclu.
#
#   reecriture/couverture.sh <expérience> [seuil]
#
# JaCoCo mesure module par module : ce que les tests d'un module exercent dans un autre n'y est
# compté nulle part. Ce script fusionne les données de tous les modules et donne une seule mesure,
# en lignes et en branches :
#   - tous les tests du backend (JUnit et scénarios Gherkin), comparée au seuil (0.99 par défaut) ;
#   - les seuls scénarios Gherkin (tests de ui/bdd), pour information.
# Code retour non nul si la couverture de tous les tests est sous le seuil. N'écrit que dans
# backend/ui/target/couverture/.
set -euo pipefail

[ $# -ge 1 ] || { sed -n '2,12p' "$0" | sed 's/^# \{0,1\}//'; exit 2; }
back=$(cd "$1/backend" && pwd) || { echo "pas de backend/ dans $1" >&2; exit 2; }
seuil=${2:-0.99}
cd "$back"
sortie=$back/ui/target/couverture
modules=(core infra ui)

version=$(sed -n 's#.*<jacoco.version>\(.*\)</jacoco.version>.*#\1#p' pom.xml | head -1)
[ -n "$version" ] || { echo "jacoco.version introuvable dans backend/pom.xml" >&2; exit 1; }

# 1. Tous les tests, build complet : un jacoco.exec par module.
journal=$(mktemp)
trap 'rm -f "$journal"' EXIT
mvn -B -q clean verify -DskipITs -Djacoco.haltOnFailure=false >"$journal" 2>&1 \
  || { tail -40 "$journal" >&2; echo "échec du build" >&2; exit 1; }
mkdir -p "$sortie"

# 2. Les seuls scénarios Gherkin, dans un fichier à part.
mvn -B -q -pl ui -am verify -DskipITs \
  -Dtest='**/bdd/**/*Test*' -Dsurefire.failIfNoSpecifiedTests=false \
  -Djacoco.destFile="$sortie/gherkin.exec" -Djacoco.haltOnFailure=false >"$sortie/mvn.log" 2>&1 \
  || { echo "échec des scénarios, voir $sortie/mvn.log" >&2; exit 1; }

mvn -B -q dependency:copy -Dartifact="org.jacoco:org.jacoco.cli:$version:jar:nodeps" \
  -DoutputDirectory="$sortie" -Dmdep.stripVersion=true >>"$sortie/mvn.log" 2>&1
cli=$sortie/org.jacoco.cli-nodeps.jar

classes=() sources=()
for m in "${modules[@]}"; do
  [ -d "$m/target/classes" ] || continue
  mkdir -p "$sortie/classes/$m"
  rsync -a --exclude 'generated/' "$m/target/classes/" "$sortie/classes/$m/"
  classes+=(--classfiles "$sortie/classes/$m")
  sources+=(--sourcefiles "$m/src/main/java")
done
execs=()
for m in "${modules[@]}"; do [ -s "$m/target/jacoco.exec" ] && execs+=("$m/target/jacoco.exec"); done
java -jar "$cli" merge "${execs[@]}" --destfile "$sortie/tous.exec" >/dev/null

rapport() { # <nom> <exec> : écrit le rapport, affiche « lignes couvertes/total branches couvertes/total »
  java -jar "$cli" report "$2" --name "$1" "${classes[@]}" "${sources[@]}" \
    --csv "$sortie/$1.csv" --xml "$sortie/$1.xml" --html "$sortie/$1" >/dev/null
  # Colonnes JaCoCo : 2 PACKAGE, 6 BRANCH_MISSED, 7 BRANCH_COVERED, 8 LINE_MISSED, 9 LINE_COVERED
  awk -F, 'NR > 1 { bm += $6; bc += $7; lm += $8; lc += $9 } END { print lc, lc + lm, bc, bc + bm }' "$sortie/$1.csv"
}
ligne() { # <libellé> <lc> <lt> <bc> <bt>
  awk -v n="$1" -v lc="$2" -v lt="$3" -v bc="$4" -v bt="$5" 'BEGIN {
    printf "%-20s lignes %d/%d (%.1f %%), branches %d/%d (%.1f %%)\n", n,
      lc, lt, lt ? 100 * lc / lt : 100, bc, bt, bt ? 100 * bc / bt : 100 }'
}

read -r lc lt bc bt < <(rapport tous "$sortie/tous.exec")
read -r glc glt gbc gbt < <(rapport gherkin "$sortie/gherkin.exec")
echo "Couverture globale du backend (core, infra, ui, code généré exclu)"
ligne "tous les tests" "$lc" "$lt" "$bc" "$bt"
ligne "scénarios Gherkin" "$glc" "$glt" "$gbc" "$gbt"
echo "détail : $sortie/tous/index.html et $sortie/gherkin/index.html"

if awk -v lc="$lc" -v lt="$lt" -v bc="$bc" -v bt="$bt" -v s="$seuil" \
     'BEGIN { exit !((lt == 0 || lc / lt >= s) && (bt == 0 || bc / bt >= s)) }'; then
  echo "seuil $seuil atteint"
else
  echo "seuil $seuil non atteint"
  exit 1
fi
