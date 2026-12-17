# Tables officielles de référence

Oracle indépendant de l'application : ces fichiers ne viennent pas de la calculette, mais des publications de l'AFC, conservées telles quelles dans `sources/` (`sources/manifeste.json` : page, URL, date de téléchargement, sha256).

| Fichiers | Barèmes | Source |
|---|---|---|
| `perception-AAAA.csv` | A, B, C, H1-H5 | ASCII `tarAAge.txt`, enregistrements `06` |
| `perception-AAAA.csv` | H0 | PDF « Barèmes de rectification » : H0 n'est publié que là |
| `rectification-AAAA.csv` | Cr0-Cr5 | PDF « Barème C de rectification » |

Années : 2018 à 2027. Colonnes : `code`, `seuil_mensuel_centimes` (borne basse de la tranche), `taux_centiemes_pct` (1106 = 11,06 %).

**2027** : `perception-2027.csv` contient A, B, C, H1-H5 (ASCII officiel). H0 et Cr0-Cr5 sont en attente de la publication des barèmes de rectification 2027 par l'AFC.

## À savoir sur les sources

- En 2018-2020, l'ASCII contient chaque code deux fois (`0601GEA0N` et `0601GEA0Y`), avec des taux identiques. Seule la variante `N` est retenue.
- La convention des bornes change : `5'300.05 – 5'400` jusqu'en 2023, `5'100 – 5'199.95` depuis 2024. La recherche par seuil en centimes couvre les deux.
- A1-A5 n'existent qu'en ASCII : leurs écarts éventuels ne peuvent pas être recoupés avec un PDF.
- ASCII, PDF de perception et PDF de rectification ne présentent aucune différence de 2018 à 2026 sur tous les points comparés (voir `docs/validation-baremes.md`).

## Régénération

`python3 tools/exporter_baremes.py testdata/baremes/sources testdata/baremes`
