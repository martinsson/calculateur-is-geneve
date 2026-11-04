# Validation des barèmes publiés contre le service

Question : les barèmes téléchargés décrivent-ils le comportement actuel, au point de servir de référence à la réécriture ?

**Réponse : oui pour les taux de 2025 et 2026, sous réserve de l'échantillonnage. En 2024 et 2023, le service s'écarte de la publication à des endroits identifiés. Les tables seules ne suffisent pas : il faut y ajouter les règles ci-dessous.**

## Ce qui a été comparé

- 2000 cas ciblés sur le service réel (graines 20261104 et 7), années 2018 à 2026, tous barèmes.
- Ce que la campagne a joué est rejouable : `npm run test:proprietes`, `CALCULETTE_GRAINE` pour d'autres cas.
- Entre eux, les fichiers ASCII, les PDF de perception et les PDF de rectification concordent sur tous les points comparés.

## Écarts

| Écart | Où | Nature | Suivi |
|---|---|---|---|
| Dernier franc d'une tranche dans la tranche suivante | `Cr0`-`Cr4` 2024 | Service contre publication | #14 |
| Taux inférieur de 0,01 point sur une tranche entière | 2024 : H1, A2, A4 (deux tranches), B2. 2023 : B5 | Service contre publication | #15 |
| Centimes arrondis au franc supérieur pour choisir la tranche | Toutes années, API seule | Règle non publiée | #16 |
| Colonnes des PDF `Cr` incohérentes | 2021, 2024, 2025, 2026 | Publication | #17 |

Aucun écart en 2025 et 2026 ailleurs que dans la colonne mensuelle des PDF, où le service suit bien l'annuelle.

## Ce qu'il faut ajouter aux tables pour implémenter

| Règle | Source |
|---|---|
| Revenu arrondi au franc supérieur pour choisir la tranche | Service seul |
| Impôt = revenu × taux, tronqué au multiple de 5 centimes inférieur | Service seul : « arrondi » n'apparaît pas dans la directive 2026 |
| Colonne annuelle prioritaire quand elle contredit la mensuelle | Service seul |
| Dans le trou `Cr` 2024 (136'800 à 137'099), la tranche suivante s'applique | Service seul |
| Réponse à `null` si revenu nul ou impôt nul | Service seul, convention d'API |
| Couple : prélèvement de chacun au barème `C`, impôt global au barème `Cr` sur le cumul | Directive §8.1.3 |
| « Pour le taux » : taux sur le cumul, appliqué au seul revenu du contribuable | Directive §8.1.3, appliqué par l'écran seul (A-01) |

`tests/domaine/oracle.ts` est l'expression exécutable de ces règles.

## Limites

- **Échantillon, pas preuve.** Il existe environ 35 000 tranches par année de perception. La campagne en touche une partie, et le balayage environ 1 sur 100. Les taux à 0,01 point près sont isolés : 2 tranches trouvées sur 1160 cas de perception ciblés, soit de l'ordre de 0,2 %, avec une forte incertitude. D'autres existent probablement en 2024. Rien ne permet de dire que 2025 et 2026 en sont totalement exemptes.
- **A1-A5** n'existent que dans l'ASCII : leurs valeurs ne sont recoupées par aucun PDF.
- **#15 reste à trancher.** Les trois publications concordent : l'hypothèse d'une version plus récente de la table est affaiblie, mais seule l'AFC peut dire quelle valeur fait foi.
- **Réécriture.** Exécutée contre un nouveau code, la campagne n'a plus de contrainte de débit : on peut balayer toutes les tranches avec un pas de 1 et multiplier les cas (`CALCULETTE_MULTIPLICATEUR_CAS`).
