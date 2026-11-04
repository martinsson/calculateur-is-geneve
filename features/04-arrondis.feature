# language: fr
Fonctionnalité: Arrondi de l'impôt
  L'impôt est tronqué au multiple de 5 centimes inférieur. Il n'est jamais arrondi au plus proche.
  L'écran n'affiche ensuite que des francs (anomalie A-10), d'où la précision propre à chaque canal.

  Plan du scénario: <revenu> CHF au barème A0 en 2026 - <cas>
    Quand je simule le barème "A0" en 2026 avec un revenu de <revenu> CHF
    Alors le résultat est :
      | revenu imposé | <revenu> |
      | taux          | <taux>   |
      | impôt         | <impôt>  |

    Exemples:
      | revenu | taux | impôt   | cas                                     |
      | 29400  | 0.09 | 26.45   | 26.46 tronqué à 26.45                   |
      | 30000  | 0.10 | 30.00   | montant rond inchangé                   |
      | 60000  | 7.62 | 4572.00 | montant rond inchangé, taux à 2 décimales |

  @api-seulement
  Scénario: Le plafond montre la troncature et non l'arrondi au plus proche
    Quand je simule le barème "A0" en 2026 avec un revenu de 99999999 CHF
    Alors le résultat est :
      | revenu imposé | 99999999    |
      | taux          | 40.52       |
      | impôt         | 40519999.55 |
