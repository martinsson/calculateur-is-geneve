# language: fr
@ui-seulement @anomalie
Fonctionnalité: Option « Pour le taux » du barème de rectification
  Le revenu du conjoint sert uniquement à déterminer le taux : seul le revenu du contribuable est imposé.
  Anomalie A-01 : aujourd'hui, seul l'écran applique cette règle. La réécriture devra la porter dans le service,
  puis retirer @ui-seulement. Le détail du câblage est dans contrats/front-vers-backend.feature.

  Plan du scénario: <barème> <année> pour <revenu> CHF et <conjoint> CHF de revenu conjoint
    Quand je simule la rectification "<barème>" en <année> « pour le taux » avec des revenus de <revenu> CHF et <conjoint> CHF pour le conjoint
    Alors le résultat est :
      | taux contribuable        | <taux contribuable> |
      | prélèvement contribuable | <prélèvement contribuable> |
      | taux conjoint            | -        |
      | prélèvement conjoint     | -        |
      | total couple             | <prélèvement contribuable> |
      | revenu pour le taux      | <revenu cumulé> |
      | revenu imposé            | <revenu> |
      | taux                     | <taux du couple> |
      | impôt                    | <impôt>  |
      | <bilan>                  | <solde>  |

    Exemples:
      | barème | année | revenu | conjoint | revenu cumulé | taux contribuable | prélèvement contribuable | taux du couple | impôt | bilan         | solde |
      | Cr0    | 2026  | 60000  | 40000    | 100000 | 7.60 | 4560 | 5.24 | 3144  | remboursement | 1416  |
      | Cr3    | 2026  | 70000  | 70000    | 140000 | 1.79 | 1253 | 1.79 | 1253  | restant dû    | 0     |

  Scénario: La case disparaît quand on revient à un barème de perception
    Soit l'année 2026 et le barème "Cr0" sont choisis
    Quand je coche "pour le taux"
    Et je choisis le barème "A0"
    Alors le champ "pour le taux" est absent
    Et le champ "revenu conjoint" est absent
