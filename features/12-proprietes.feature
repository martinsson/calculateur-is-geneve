# language: fr
@api-seulement
Fonctionnalité: Les barèmes publiés décrivent-ils le comportement du service ?
  Environ 1000 cas ciblés sur ce que les exemples fixes représentent mal, sur toutes les années de l'API.
  Attendu calculé à partir des seules publications officielles et des règles. Tous les cas sont joués,
  et chaque écart est réduit au cas le plus simple qui échoue encore.
  Si le service correspond, ces barèmes peuvent servir de référence pour la réécriture.
  CALCULETTE_GRAINE change les cas, CALCULETTE_MULTIPLICATEUR_CAS leur nombre.

  @proprietes
  Plan du scénario: <nombre> cas « <catégorie> »
    Quand je joue <nombre> cas "<catégorie>"
    Alors le service correspond aux publications, hors écarts déjà signalés

    Exemples:
      | nombre | catégorie                  |
      | 250    | frontière de tranche       |
      | 80     | entrée dans l'impôt        |
      | 100    | taux irrégulier            |
      | 150    | troncature à 5 centimes    |
      | 170    | couple sur la frontière Cr |
      | 60     | couple sur la frontière C  |
      | 40     | solde proche de zéro       |
      | 40     | valeur extrême             |
      | 40     | revenu décimal             |
      | 70     | revenu quelconque          |

  Règle: Le harnais détecte et réduit vraiment les écarts (sans réseau)

    Scénario: Une référence sans défaut passe la campagne
      Soit une calculette de référence sans défaut
      Quand la campagne joue 500 cas "revenu quelconque" sur cette calculette
      Alors aucun échec n'est signalé

    Scénario: Un taux faux sur une tranche est trouvé puis réduit
      Soit une calculette de référence dont la tranche de 5000 CHF par mois du barème "A0" en 2026 a un taux faux
      Quand la campagne réduit le couple 60150 et 0 du barème "A0" en 2026
      Alors un échec est réduit au revenu de 60000 CHF, étendue "tranche entière"

    Scénario: Un couple fautif est réduit à un seul revenu
      Soit une calculette de référence dont le dernier franc de 61199 CHF annuels du barème "Cr0" en 2024 est faux
      Quand la campagne réduit le couple 30600 et 30599 du barème "Cr0" en 2024
      Alors le cas minimal est le revenu de 61199 CHF et 0 CHF pour le conjoint
      Et un échec est réduit au revenu de 61199 CHF, étendue "borne de tranche"
