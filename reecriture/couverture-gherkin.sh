#!/usr/bin/env bash
# Couverture du domaine et de l'infra par les seuls scénarios Gherkin (Cucumber-JVM de backend/ui/bdd).
#
#   reecriture/couverture-gherkin.sh <expérience>
#
# JaCoCo fait un rapport par module : les scénarios, qui tournent dans ui, traversent core et infra
# sans que ce passage soit compté nulle part. Ce script rejoue les seuls tests de ui/bdd avec l'agent
# JaCoCo, puis rapporte ce qu'ils couvrent dans core et dans infra. C'est une mesure d'information :
# elle n'impose aucun seuil et ne modifie aucun fichier suivi par git (tout va dans backend/ui/target/).
set -euo pipefail

[ $# -eq 1 ] || { sed -n '2,9p' "$0" | sed 's/^# \{0,1\}//'; exit 2; }
back=$(cd "$1/backend" && pwd) || { echo "pas de backend/ dans $1" >&2; exit 2; }
cd "$back"
sortie=$back/ui/target/couverture-gherkin
rm -rf "$sortie"
mkdir -p "$sortie"

version=$(sed -n 's#.*<jacoco.version>\(.*\)</jacoco.version>.*#\1#p' pom.xml | head -1)
[ -n "$version" ] || { echo "jacoco.version introuvable dans backend/pom.xml" >&2; exit 1; }

# Les tests des autres modules et les autres tests de ui sont écartés ; le contrôle de couverture
# de core ne doit pas échouer faute de tests.
mvn -B -q -pl ui -am verify -DskipITs \
  -Dtest='**/bdd/**/*Test*' -Dsurefire.failIfNoSpecifiedTests=false \
  -Djacoco.destFile="$sortie/gherkin.exec" -Djacoco.haltOnFailure=false >"$sortie/mvn.log" 2>&1 \
  || { echo "échec du build, voir $sortie/mvn.log" >&2; exit 1; }
[ -s "$sortie/gherkin.exec" ] || { echo "aucune donnée JaCoCo : les tests de ui/bdd ont-ils tourné ?" >&2; exit 1; }

mvn -B -q dependency:copy -Dartifact="org.jacoco:org.jacoco.cli:$version:jar:nodeps" \
  -DoutputDirectory="$sortie" -Dmdep.stripVersion=true >>"$sortie/mvn.log" 2>&1
cli=$sortie/org.jacoco.cli-nodeps.jar

for module in core infra; do
  [ -d "$module/target/classes" ] || continue
  java -jar "$cli" report "$sortie/gherkin.exec" --name "$module (scénarios Gherkin)" \
    --classfiles "$module/target/classes" --sourcefiles "$module/src/main/java" \
    --csv "$sortie/$module.csv" --xml "$sortie/$module.xml" --html "$sortie/$module" >/dev/null
  # Colonnes JaCoCo : 6 BRANCH_MISSED, 7 BRANCH_COVERED, 8 LINE_MISSED, 9 LINE_COVERED
  awk -F, -v m="$module" 'NR > 1 { bm += $6; bc += $7; lm += $8; lc += $9 }
    END { printf "%-6s lignes %d/%d (%.1f %%), branches %d/%d (%.1f %%)\n", m,
          lc, lc + lm, (lc + lm) ? 100 * lc / (lc + lm) : 100, bc, bc + bm, (bc + bm) ? 100 * bc / (bc + bm) : 100 }' \
    "$sortie/$module.csv"
done
echo "détail : $sortie/<module>/index.html"
