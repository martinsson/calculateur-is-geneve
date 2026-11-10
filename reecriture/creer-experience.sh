#!/usr/bin/env bash
# Crée le dépôt d'une expérience de réécriture à partir de versions figées.
#
#   reecriture/creer-experience.sh <dossier> <methode.md> --spec <tag> --template <commit> \
#       [--front <url> <ref>]
#   reecriture/creer-experience.sh <dossier> <methode.md> --spec <tag> --depuis <dépôt> <commit>
#
# <dossier>      dépôt à créer, ne doit pas exister
# <methode.md>   méthode de l'expérience, copiée en METHODE.md
# --spec         tag de calculateur-is-geneve, monté en sous-module spec/
# --template     commit complet (40 caractères) du template backend, copié dans backend/
# --front        dépôt et ref du template front, copiés dans frontend/ (facultatif)
# --depuis       dépôt et commit complet d'une expérience dont on reprend le code (backend/,
#                deploy/, scripts racine), à la place du template. Ses journaux, sa méthode
#                et son rapport ne sont pas repris.
#
# Le brief et l'AGENTS.md racine viennent du tag de spec, pas de la copie locale.
set -euo pipefail

SPEC_URL=${SPEC_URL:-git@github.com:martinsson/calculateur-is-geneve.git}
TEMPLATE_URL=${TEMPLATE_URL:-git@github.com:martinsson/filjava-app-template-backend.git}
COUVERTURE=0.99

die() { echo "erreur : $*" >&2; exit 1; }

[ $# -ge 2 ] || { sed -n '2,17p' "$0" | sed 's/^# \{0,1\}//'; exit 2; }
dest=$1 methode=$2
shift 2
spec_ref="" template_ref="" front_url="" front_ref="" depuis_url="" depuis_ref=""
while [ $# -gt 0 ]; do
  case "$1" in
    --spec) spec_ref=$2; shift 2 ;;
    --template) template_ref=$2; shift 2 ;;
    --front) front_url=$2 front_ref=$3; shift 3 ;;
    --depuis) depuis_url=$2 depuis_ref=$3; shift 3 ;;
    *) die "option inconnue : $1" ;;
  esac
done

[ -n "$spec_ref" ] || die "--spec obligatoire"
if [ -n "$depuis_url" ]; then
  [ -z "$template_ref" ] || die "--template et --depuis s'excluent"
  [[ "$depuis_ref" =~ ^[0-9a-f]{40}$ ]] || die "--depuis attend un commit complet de 40 caractères"
else
  [[ "$template_ref" =~ ^[0-9a-f]{40}$ ]] || die "--template attend un commit complet de 40 caractères"
fi
[ ! -e "$dest" ] || die "$dest existe déjà"
[ -f "$methode" ] || die "méthode introuvable : $methode"
java_major=$(java -XshowSettings:properties -version 2>&1 | sed -n 's/^ *java.specification.version = //p')
[ "$java_major" = 25 ] || die "JDK 25 attendu, trouvé « ${java_major:-aucun} » (sdk use java <25.x>)"
case "${JAVA_HOME:-}" in
  "${SDKMAN_DIR:-$HOME/.sdkman}"/candidates/java/*) sdkman_java=$(basename "$(cd "$JAVA_HOME" && pwd -P)") ;;
  *) die "JAVA_HOME doit désigner un JDK installé par SDKMAN, pour écrire .sdkmanrc" ;;
esac
git ls-remote --exit-code --tags "$SPEC_URL" "refs/tags/$spec_ref" >/dev/null \
  || die "tag $spec_ref absent de $SPEC_URL (poussé ?)"

methode=$(cd "$(dirname "$methode")" && pwd)/$(basename "$methode")
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

copier() { # <url> <ref> <dossier> : copie les fichiers versionnés, sans l'historique
  git clone -q "$1" "$tmp/$3"
  git -C "$tmp/$3" checkout -q "$2" || die "ref $2 introuvable dans $1"
  mkdir -p "$3"
  git -C "$tmp/$3" archive HEAD | tar -x -C "$3"
  git -C "$tmp/$3" rev-parse HEAD
}

mkdir -p "$dest"
cd "$dest"
git init -q -b main

if [ -n "$depuis_url" ]; then
  depuis_sha=$(copier "$depuis_url" "$depuis_ref" .)
  [ "$depuis_sha" = "$depuis_ref" ] || die "l'expérience d'origine a résolu $depuis_sha au lieu de $depuis_ref"
  # Ce qui est propre à l'expérience d'origine : sa méthode, ses journaux, son rapport.
  rm -rf .gitmodules .gitignore .sdkmanrc AGENTS.md REECRITURE.md METHODE.md EXPERIENCE.md RAPPORT.md \
    lancements.log decisions-discutables-*.log verification-fin-*.log sessions
  rm -rf spec
  origine_template=$(sed -n 's/^| Template backend | \(.*\) |$/\1/p' "$tmp/./EXPERIENCE.md")
  template_ligne="Repris avec le code de $depuis_url, $depuis_sha (backend/, deploy/, scripts racine). Template de cette expérience : $origine_template"
else
  template_sha=$(copier "$TEMPLATE_URL" "$template_ref" backend)
  [ "$template_sha" = "$template_ref" ] || die "le template a résolu $template_sha au lieu de $template_ref"
  template_ligne="$TEMPLATE_URL, $template_sha"
fi

git submodule add -q "$SPEC_URL" spec
git -C spec checkout -q "refs/tags/$spec_ref"
spec_sha=$(git -C spec rev-parse HEAD)

front_ligne="Non fourni : à créer selon REECRITURE.md"
if [ -n "$front_url" ]; then
  front_sha=$(copier "$front_url" "$front_ref" frontend)
  front_ligne="$front_url, $front_ref ($front_sha)"
fi

cp spec/reecriture/brief.md REECRITURE.md
cp spec/reecriture/AGENTS-racine.md AGENTS.md
cp "$methode" METHODE.md
printf 'java=%s\n' "$sdkman_java" > .sdkmanrc
printf '%s\n' node_modules/ target/ reports/ .DS_Store '*.log.detail' > .gitignore

version() { "$@" 2>&1 | head -1 || echo absent; }
cat > EXPERIENCE.md <<EOF
# Point de départ de l'expérience

Créé le $(date '+%Y-%m-%d %H:%M %z') par \`reecriture/creer-experience.sh\`. Ne pas modifier.

| Élément | Version |
|---|---|
| Spécification | $SPEC_URL, tag \`$spec_ref\` ($spec_sha) |
| Template backend | $template_ligne |
| Template front | $front_ligne |
| Méthode | \`METHODE.md\`, sha256 $(shasum -a 256 METHODE.md | cut -d' ' -f1) |
| Java | $(version java -version), SDKMAN \`$sdkman_java\` (\`.sdkmanrc\`) |
| Maven | $(version mvn -v) |
| Node | $(version node --version) |
| Claude Code | $(version claude --version) |
| Couverture du domaine | Lignes et branches à $COUVERTURE au lieu de 0.90 et 0.85 dans le template (commit suivant) |

Modèle et session de chaque lancement : \`lancements.log\`.
EOF

git add -A
pom=backend/core/pom.xml
if [ -n "$depuis_url" ]; then
  sed -i.orig "s#^| Couverture du domaine | .*#| Couverture du domaine | Celle de l'expérience d'origine ($(grep -o -E '<minimum>[0-9.]+</minimum>' "$pom" | sed -E 's#</?minimum>##g' | paste -sd' ' -)) |#" EXPERIENCE.md && rm EXPERIENCE.md.orig
  git add -A
  git commit -q -m "Point de départ : spec $spec_ref, code de ${depuis_url##*/} ${depuis_sha:0:7}"
  echo "Expérience créée dans $(pwd). Lancement : voir spec/reecriture/LANCEMENT.md"
  exit 0
fi
git commit -q -m "Point de départ : spec $spec_ref, template ${template_sha:0:7}"

# Seuils de couverture du domaine relevés, décision du développeur, dans un commit à part.
[ "$(grep -c -E '<minimum>0\.(90|85)</minimum>' "$pom")" = 2 ] \
  || die "seuils JaCoCo attendus (0.90 et 0.85) introuvables dans $pom : le template a changé"
sed -i.orig -E "s#<minimum>0\.(90|85)</minimum>#<minimum>$COUVERTURE</minimum>#" "$pom" && rm "$pom.orig"
git commit -q -am "Couverture du domaine : lignes et branches à $COUVERTURE (décision du développeur)"
echo "Expérience créée dans $(pwd). Lancement : voir spec/reecriture/LANCEMENT.md"
