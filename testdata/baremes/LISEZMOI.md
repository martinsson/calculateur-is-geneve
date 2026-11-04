# Tables officielles de référence

Oracle indépendant de l'application : ces fichiers ne viennent pas de la calculette, mais des publications de l'AFC.

| Fichiers | Source | Page |
|---|---|---|
| `perception-AAAA.csv` | fichiers ASCII `tarAAge.txt`, enregistrements de type `06` (A, B, C, H) | `https://www.ge.ch/document/baremes-AAAA-perception-impot-source-au-format-ascii` |
| `rectification-AAAA.csv` | PDF « Barème C de rectification », converti avec `pdftotext -layout` | `https://www.ge.ch/document/bareme-c-rectification-impot-source-AAAA` |

Colonnes : `code`, `seuil_mensuel_centimes` (borne basse de la tranche), `taux_centiemes_pct` (1106 = 11,06 %).

Limite : le barème `H0` n'existe dans aucune publication, alors que l'application le propose (anomalie A-05). Ses valeurs dans les scénarios sont donc caractérisées depuis l'application, pas validées par l'oracle.

Régénération : `tools/exporter_baremes.py`, à partir des fichiers téléchargés.
