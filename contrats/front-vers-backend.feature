# language: fr
@ui-seulement
Fonctionnalité: Ce que l'écran existant envoie au backend existant
  Contrat de câblage de l'application actuelle, pas une règle métier : le JSON y a sa place.
  À abandonner avec le front actuel.

  @anomalie
  Scénario: A-01 Le front envoie l'option sous un nom que le backend ignore
    Soit j'observe les appels au calcul
    Quand je simule la rectification "Cr0" en 2026 « pour le taux » avec des revenus de 60000 CHF et 40000 CHF pour le conjoint
    Alors la question de calcul a été envoyée avec :
      """
      {"annee":2026,"codeBareme":"Cr0","revenuContribuable":60000,"revenuConjoint":40000,"revenuGlobal":60000,"isPourLeTaux":true}
      """

  Règle: Le type du revenu envoyé dépend du barème

    Scénario: Perception : les revenus partent en texte
      Soit j'observe les appels au calcul
      Quand je calcule le barème "A0" en 2026 pour 80000 CHF
      Alors la question de calcul a été envoyée avec :
        """
        {"annee":2026,"codeBareme":"A0","revenuContribuable":"80000","revenuGlobal":"80000","isPourLeTaux":false}
        """

    Scénario: Rectification : les revenus partent en nombres et le revenu global est leur somme
      Soit j'observe les appels au calcul
      Quand je calcule la rectification "Cr0" en 2026 pour 60000 CHF et 40000 CHF
      Alors la question de calcul a été envoyée avec :
        """
        {"annee":2026,"codeBareme":"Cr0","revenuContribuable":60000,"revenuConjoint":40000,"revenuGlobal":100000,"isPourLeTaux":false}
        """

    @anomalie
    Scénario: A-20 Les zéros de tête partent au backend
      Soit j'observe les appels au calcul
      Quand je calcule le barème "A0" en 2026 pour "00012345" CHF
      Alors la question de calcul a été envoyée avec :
        """
        {"annee":2026,"codeBareme":"A0","revenuContribuable":"00012345","revenuGlobal":"00012345","isPourLeTaux":false}
        """

    @anomalie
    Scénario: A-21 Une case cochée en rectification part aussi avec un barème de perception
      Soit l'année 2026 et le barème "Cr0" sont choisis
      Et j'observe les appels au calcul
      Quand je coche "pour le taux"
      Et je choisis le barème "C0"
      Et je tape "60000" dans le champ "revenu contribuable"
      Et je lance le calcul
      Alors je suis à l'étape 2
      Et la question de calcul a été envoyée avec :
        """
        {"annee":2026,"codeBareme":"C0","revenuContribuable":"60000","revenuGlobal":"60000","isPourLeTaux":true}
        """

  Règle: Une session périmée est renouvelée sans que l'utilisateur le voie

    Plan du scénario: Le statut <statut> au calcul obtient un jeton et rejoue la demande
      Soit l'année 2026 et le barème "A0" sont choisis
      Et j'observe les appels au calcul
      Et j'observe les demandes de jeton
      Et le backend répond <statut> une seule fois au calcul
      Quand je tape "50000" dans le champ "revenu contribuable"
      Et je lance le calcul
      Alors je suis à l'étape 2
      Et le calcul a été demandé 2 fois
      Et un jeton a été demandé 1 fois

      Exemples:
        | statut |
        | 406    |
        | 409    |

    Plan du scénario: Le statut <statut> persistant s'arrête après une seule nouvelle tentative
      Soit l'année 2026 et le barème "A0" sont choisis
      Et j'observe les appels au calcul
      Et le backend répond <statut> au calcul
      Quand je tape "50000" dans le champ "revenu contribuable"
      Et je lance le calcul
      Alors la page affiche "Le formulaire rencontre une erreur technique."
      Et le calcul a été demandé 2 fois

      Exemples:
        | statut |
        | 406    |
        | 409    |

  Règle: Les identifiants techniques du navigateur

    Scénario: Stockage et en-têtes d'identification
      Soit j'observe les en-têtes envoyés au backend
      Quand j'ouvre la racine de l'application
      Et la calculette est ouverte
      Alors le stockage de l'onglet contient "x-fingerprint, x-jwt-ael, x-tab"
      Et le stockage durable du navigateur contient "x-browserid"
      Et le dernier appel au backend porte les en-têtes "access-control-expose-headers, x-fingerprint, x-jwt-ael, x-tab"
