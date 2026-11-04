# language: fr
@ui-seulement
Fonctionnalité: Comportement de l'écran quand le backend échoue
  Ces pannes sont simulées dans le navigateur : on ne peut pas les provoquer sur le service réel.

  Plan du scénario: Le calcul répond <statut>
    Soit l'année 2026 et le barème "A0" sont choisis
    Et le backend répond <statut> au calcul
    Quand je tape "50000" dans le champ "revenu contribuable"
    Et je lance le calcul
    Alors la page affiche "Le formulaire rencontre une erreur technique."
    Et la page affiche "Vous pouvez réessayer plus tard ou"
    Et je suis à l'étape 1

    Exemples:
      | statut |
      | 400    |
      | 500    |
      | 503    |

  @anomalie
  Scénario: A-04 L'échec de la liste des années affiche une erreur brute
    Soit le backend répond 500 à la liste des années
    Quand j'ouvre directement l'étape 1
    Alors la page affiche "Something wrong. Client default error message"

  @anomalie
  Scénario: A-26 L'échec du taux de change affiche un message technique dans l'infobulle
    Soit la calculette est ouverte
    Et le backend répond 500 au taux de change
    Quand je choisis l'année 2026
    Et je choisis le barème "Cr0"
    Et je place le focus sur le champ "revenu conjoint"
    Alors l'infobulle contient "TitreRestApi:getTauxChange() erreur status:500"
