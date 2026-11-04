# language: fr
@ui-seulement @anomalie
Fonctionnalité: Option « Pour le taux » du barème de rectification
  Le revenu du conjoint sert uniquement à déterminer le taux : seul le revenu du contribuable est imposé.
  Anomalie A-01 : le front envoie isPourLeTaux alors que le backend attend pourLeTaux. Le backend l'ignore,
  et le front recalcule lui-même le résultat (« workaround temporaire » dans son code). Cette règle est donc
  aujourd'hui portée par le front. La réécriture devra la porter dans le backend, puis retirer @ui-seulement.

  Plan du scénario: <barème> <année> pour <revenu> CHF et <conjoint> CHF de revenu conjoint
    Quand je simule la rectification "<barème>" en <année> « pour le taux » avec des revenus de <revenu> CHF et <conjoint> CHF pour le conjoint
    Alors le résultat est :
      | taux contribuable        | <tA>     |
      | prélèvement contribuable | <pA>     |
      | taux conjoint            | -        |
      | prélèvement conjoint     | -        |
      | total couple             | <pA>     |
      | revenu pour le taux      | <global> |
      | revenu imposé            | <revenu> |
      | taux                     | <tG>     |
      | impôt                    | <impôt>  |
      | <bilan>                  | <solde>  |

    Exemples:
      | barème | année | revenu | conjoint | global | tA   | pA   | tG   | impôt | bilan         | solde |
      | Cr0    | 2026  | 60000  | 40000    | 100000 | 7.60 | 4560 | 5.24 | 3144  | remboursement | 1416  |
      | Cr3    | 2026  | 70000  | 70000    | 140000 | 1.79 | 1253 | 1.79 | 1253  | restant dû    | 0     |

  Scénario: La case disparaît quand on revient à un barème de perception
    Soit l'année 2026 et le barème "Cr0" sont choisis
    Quand je coche "pour le taux"
    Et je choisis le barème "A0"
    Alors le champ "pour le taux" est absent
    Et le champ "revenu conjoint" est absent

  Scénario: Le front envoie l'option sous un nom que le backend ignore
    Soit j'observe les appels au calcul
    Quand je simule la rectification "Cr0" en 2026 « pour le taux » avec des revenus de 60000 CHF et 40000 CHF pour le conjoint
    Alors la question de calcul a été envoyée avec :
      """
      {"annee":2026,"codeBareme":"Cr0","revenuContribuable":60000,"revenuConjoint":40000,"revenuGlobal":60000,"isPourLeTaux":true}
      """
