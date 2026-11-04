# language: fr
@ui-seulement @anomalie
Fonctionnalité: Ce que l'écran existant envoie au backend existant
  Contrat de câblage de l'application actuelle, pas une règle métier : le JSON y a sa place.
  À abandonner avec le front actuel.

  Scénario: Le front envoie l'option sous un nom que le backend ignore
    Soit j'observe les appels au calcul
    Quand je simule la rectification "Cr0" en 2026 « pour le taux » avec des revenus de 60000 CHF et 40000 CHF pour le conjoint
    Alors la question de calcul a été envoyée avec :
      """
      {"annee":2026,"codeBareme":"Cr0","revenuContribuable":60000,"revenuConjoint":40000,"revenuGlobal":60000,"isPourLeTaux":true}
      """
