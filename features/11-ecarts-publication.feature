# language: fr
@anomalie @service-existant
Fonctionnalité: Écarts du service existant par rapport aux publications officielles
  Fige ce que répond le service actuel. La réécriture doit suivre la publication (exemples @ecart-publication).

  Plan du scénario: A-14 <barème> 2024, dernier franc de la tranche : <revenu> CHF, couple avec un seul revenu
    Quand je simule la rectification "<barème>" en 2024 avec des revenus de <revenu> CHF et 0 CHF pour le conjoint
    Alors le résultat est :
      | taux contribuable        | <taux contribuable>        |
      | prélèvement contribuable | <prélèvement contribuable> |
      | taux conjoint            | 0                          |
      | prélèvement conjoint     | 0                          |
      | total couple             | <prélèvement contribuable> |
      | revenu pour le taux      | <revenu>                   |
      | revenu imposé            | <revenu>                   |
      | taux                     | <taux du couple>           |
      | impôt                    | <impôt>                    |
      | remboursement            | <remboursement>            |

    Exemples:
      | barème | revenu | taux contribuable | prélèvement contribuable | taux du couple | publié | impôt  | remboursement |
      | Cr0    | 61199  | 9.04              | 5532.35                  | 0.18           | 0      | 110.15 | 5422.20       |
      | Cr0    | 62399  | 9.33              | 5821.80                  | 0.40           | 0.18   | 249.55 | 5572.25       |
      | Cr1    | 79199  | 9.00              | 7127.90                  | 0.12           | 0      | 95.00  | 7032.90       |

  Plan du scénario: A-15 <barème> 2024, taux inférieur de 0.01 point à la publication (<publié> %)
    Quand je simule le barème "<barème>" en 2024 avec un revenu de <revenu> CHF
    Alors le résultat est :
      | revenu imposé | <revenu> |
      | taux          | <taux>   |
      | impôt         | <impôt>  |

    Exemples:
      | barème | revenu  | publié | taux  | impôt    |
      | H1     | 880200  | 32.83  | 32.82 | 288881.6 |
      | A2     | 456600  | 29.41  | 29.40 | 134240.4 |
      | A4     | 491400  | 27.79  | 27.78 | 136510.9 |
      | B2     | 1948200 | 37.42  | 37.41 | 728821.6 |
      | A4     | 79200   | 0.16   | 0.15  | 118.8    |

  @sans-ecran
  Scénario: A-15 B5 2023, même écart hors des années proposées à l'écran (26.85 % publiés)
    Quand je simule le barème "B5" en 2023 avec un revenu de 645000 CHF
    Alors le résultat est :
      | revenu imposé | 645000 |
      | taux          | 26.84  |
      | impôt         | 173118 |
