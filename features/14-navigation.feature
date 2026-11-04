# language: fr
@ui-seulement
Fonctionnalité: Adresses et navigation entre les étapes

  Règle: Chaque étape a sa propre adresse

    Scénario: La racine de l'application mène à la saisie
      Quand j'ouvre la racine de l'application
      Alors je suis à l'étape 1
      Et le champ "année" est visible

    Scénario: Le calcul mène à l'adresse du résultat
      Quand je calcule le barème "A0" en 2026 pour 80000 CHF
      Alors je suis à l'étape 2

    Scénario: L'adresse ne préremplit pas le formulaire
      Quand j'ouvre l'étape 1 avec les paramètres "annee=2025&bareme=A0"
      Alors le champ "année" contient ""

    @anomalie
    Scénario: A-23 Une adresse inconnue affiche une page sans contenu
      Quand j'ouvre l'adresse "#/page-inconnue"
      Alors le champ "année" est absent
      Et la zone de contenu est vide

  Règle: Le bouton Précédent du navigateur revient à la saisie sans rien perdre

    Scénario: Barème de perception
      Quand je calcule le barème "C2" en 2025 pour 120000 CHF
      Et je reviens en arrière dans le navigateur
      Alors je suis à l'étape 1
      Et le champ "année" contient "2025"
      Et le champ "barème" contient "C2"
      Et le champ "revenu contribuable" contient "120'000"

    Scénario: Barème de rectification
      Quand je calcule la rectification "Cr1" en 2026 pour 60000 CHF et 40000 CHF
      Et je reviens en arrière dans le navigateur
      Alors je suis à l'étape 1
      Et le champ "barème" contient "Cr1"
      Et le champ "revenu contribuable" contient "60'000"
      Et le champ "revenu conjoint" contient "40'000"

    @anomalie
    Scénario: A-19 Le bouton Suivant, après Précédent, mène à l'erreur technique
      Quand je calcule le barème "A0" en 2026 pour 80000 CHF
      Et je reviens en arrière dans le navigateur
      Et je vais en avant dans le navigateur
      Alors je suis à l'étape 2
      Et la page affiche "Le formulaire rencontre une erreur technique."

    @anomalie
    Scénario: A-19 « Autre simulation » puis Précédent mène à l'erreur technique
      Quand je calcule le barème "A0" en 2026 pour 80000 CHF
      Et je clique sur "Autre simulation"
      Et je reviens en arrière dans le navigateur
      Alors je suis à l'étape 2
      Et la page affiche "Le formulaire rencontre une erreur technique."

  Règle: L'écran d'erreur technique

    @anomalie
    Scénario: A-19 Revenir en arrière ne fait pas quitter l'erreur technique
      Quand je calcule le barème "A0" en 2026 pour 80000 CHF
      Et je reviens en arrière dans le navigateur
      Et je vais en avant dans le navigateur
      Et je reviens en arrière dans le navigateur
      Alors je suis à l'étape 1
      Et la page affiche "Le formulaire rencontre une erreur technique."
      Et le champ "année" est absent

    @anomalie
    Scénario: A-19 Après un calcul en échec, seul un rechargement rend le formulaire, vide
      Soit l'année 2026 et le barème "A0" sont choisis
      Et le backend répond 500 au calcul
      Quand je tape "50000" dans le champ "revenu contribuable"
      Et je lance le calcul
      Alors la page affiche "Vous pouvez réessayer plus tard ou"
      Et le champ "année" est absent
      Quand je recharge la page
      Alors le champ "année" contient ""
      Et le champ "revenu contribuable" contient ""

    Scénario: L'erreur technique propose de contacter l'assistance
      Soit l'année 2026 et le barème "A0" sont choisis
      Et le backend répond 500 au calcul
      Quand je tape "50000" dans le champ "revenu contribuable"
      Et je lance le calcul
      Alors la page affiche "Vous pouvez réessayer plus tard ou"
      Et le lien "contacter l'assistance" pointe vers "https://www.ge.ch/inscription-aux-e-demarches/besoin-aide"

    Scénario: L'échec de la liste des barèmes mène à l'erreur technique
      Soit la calculette est ouverte
      Et le backend répond 500 à la liste des barèmes de 2026
      Quand je choisis l'année 2026
      Alors la page affiche "Le formulaire rencontre une erreur technique."

    @anomalie
    Scénario: A-13 L'ouverture directe du résultat affiche le lien mort d'informations
      Quand j'ouvre directement l'étape 2
      Alors la page affiche "Le formulaire rencontre une erreur technique."
      Et le lien "Plus d'informations" pointe vers "https://www.ge.ch/impot-source/baremes-perception-b-c-h-calculette-impot-source"

  Règle: Changer d'étape ramène en haut de page

    Plan du scénario: Sur un petit écran, <action>
      Soit l'écran mesure 1280 pixels de large et 400 de haut
      Quand je calcule le barème "A0" en 2026 pour 80000 CHF
      Et je fais défiler la page jusqu'en bas
      Et <action>
      Alors la page est tout en haut

      Exemples:
        | action                                  |
        | je clique sur "Autre simulation"        |
        | je reviens en arrière dans le navigateur |

    Scénario: Le résultat s'affiche depuis le haut de la page
      Soit l'écran mesure 1280 pixels de large et 400 de haut
      Quand je calcule le barème "A0" en 2026 pour 80000 CHF
      Alors la page est tout en haut

  Règle: Plusieurs simulations peuvent s'enchaîner

    Scénario: La rectification puis une perception ne garde que les tableaux utiles
      Quand je calcule la rectification "Cr0" en 2026 pour 60000 CHF et 40000 CHF
      Et je clique sur "Autre simulation"
      Et je choisis le barème "A0"
      Et je lance le calcul
      Alors je suis à l'étape 2
      Et les légendes des tableaux sont :
        | Données en entrée |
        | Résultat          |
      Et les données en entrée sont :
        | Année fiscale                       | 2026   |
        | Barème                              | A0     |
        | Revenu annuel contribuable (en CHF) | 60'000 |

    Scénario: « Autre simulation » conserve aussi le revenu du conjoint et la case
      Quand je calcule la rectification "Cr0" en 2026 pour 60000 CHF et 40000 CHF
      Et je clique sur "Autre simulation"
      Alors le champ "revenu conjoint" contient "40'000"
      Et la case "pour le taux" est décochée

  Règle: Les liens externes ne font pas perdre la simulation

    Plan du scénario: Le lien « <lien> » de la saisie s'ouvre dans un nouvel onglet
      Soit la calculette est ouverte
      Alors le lien "<lien>" s'ouvre dans un nouvel onglet

      Exemples:
        | lien                             |
        | Plus d'informations              |
        | République et canton de Genève   |
        | Administration fiscale cantonale |
        | Protection des données           |
        | Annuaire                         |

    Plan du scénario: Le lien « <lien> » du résultat s'ouvre dans un nouvel onglet
      Quand je calcule la rectification "Cr1" en 2026 pour 60000 CHF et 40000 CHF
      Alors le lien "<lien>" s'ouvre dans un nouvel onglet

      Exemples:
        | lien                    |
        | barème de prélèvement   |
        | barème de rectification |

  Règle: L'attente d'une réponse est visible

    Scénario: Un message bloque l'écran pendant le calcul, puis disparaît
      Soit l'année 2026 et le barème "A0" sont choisis
      Et le calcul met du temps à répondre
      Quand je tape "50000" dans le champ "revenu contribuable"
      Et je lance le calcul
      Alors le message d'attente "Attendez svp..." est affiché
      Et le bouton "Calculer" ne peut pas être cliqué
      Quand la réponse du calcul arrive
      Alors je suis à l'étape 2
      Et le message d'attente "Attendez svp..." n'est plus affiché

    @anomalie
    Scénario: A-22 Entrée répétée pendant l'attente envoie plusieurs calculs
      Soit l'année 2026 et le barème "A0" sont choisis
      Et j'observe les appels au calcul
      Et le calcul met du temps à répondre
      Quand je tape "50000" dans le champ "revenu contribuable"
      Et j'appuie sur la touche "Entrée"
      Et j'appuie sur la touche "Entrée"
      Et j'appuie sur la touche "Entrée"
      Alors le calcul a été demandé 3 fois
