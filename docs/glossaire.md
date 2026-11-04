# Glossaire des barèmes

Les codes restent dans les scénarios parce que c'est ce que l'utilisateur choisit à l'écran et ce que publie l'AFC. Une colonne `situation` les traduit dans les tables générées.

Source : directive de l'AFC sur l'imposition à la source 2026, §5.2. Le chiffre final compte les enfants à charge (de 0 à 5).

| Code | Situation | Rôle |
|---|---|---|
| `A0` | Personne seule sans enfant | Prélèvement par l'employeur |
| `A1`-`A5` | Personne seule versant une pension, 1 à 5 charges, sur décision de l'AFC | Prélèvement |
| `B0`-`B5` | Couple à un revenu | Prélèvement |
| `C0`-`C5` | Couple à deux revenus | Prélèvement sur le salaire de chaque conjoint |
| `H0`-`H5` | Famille monoparentale. `H0` ne figure que dans le PDF « Barèmes de rectification » | Prélèvement |
| `Cr0`-`Cr5` | Couple à deux revenus | Rectification : impôt recalculé sur le revenu cumulé du couple, comparé aux prélèvements `C` du même rang |

## Termes du résultat

| Terme | Sens |
|---|---|
| Prélèvement | Impôt retenu par l'employeur sur le salaire d'un conjoint, au barème `C` |
| Revenu cumulé | Revenu du contribuable + revenu du conjoint |
| Taux du couple | Taux du barème `Cr` pour le revenu cumulé |
| Remboursement / restant dû | Différence entre l'impôt du couple et le total des prélèvements |
