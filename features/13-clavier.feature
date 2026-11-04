# language: fr
@ui-seulement
Fonctionnalité: Utiliser la calculette au clavier

  Règle: La touche Tab suit l'ordre visuel du formulaire

    Scénario: Barème de perception : seuls les champs utiles sont parcourus
      Soit l'année 2026 et le barème "A0" sont choisis
      Alors en tabulant depuis le champ "année", le focus parcourt :
        | Barème                              |
        | Revenu annuel contribuable (en CHF) |
        | Calculer                            |
        | Administration fiscale cantonale    |
        | Protection des données              |
        | Annuaire                            |

    Scénario: Barème de rectification : les champs du couple s'insèrent à leur place
      Soit l'année 2026 et le barème "Cr0" sont choisis
      Alors en tabulant depuis le champ "année", le focus parcourt :
        | Barème                              |
        | Revenu annuel contribuable (en CHF) |
        | Revenu annuel conjoint (en CHF)     |
        | Pour le taux                        |
        | Calculer                            |

    Scénario: Tant qu'aucune année n'est choisie, Tab saute la liste des barèmes
      Soit la calculette est ouverte
      Alors en tabulant depuis le champ "année", le focus parcourt :
        | Revenu annuel contribuable (en CHF) |
        | Calculer                            |

    Scénario: Maj+Tab remonte le formulaire
      Soit l'année 2026 et le barème "Cr0" sont choisis
      Alors en tabulant à rebours depuis le champ "pour le taux", le focus parcourt :
        | Revenu annuel conjoint (en CHF)     |
        | Revenu annuel contribuable (en CHF) |
        | Barème                              |
        | Année fiscale                       |
        | Plus d'informations                 |

    Scénario: À l'étape 2, Tab mène à « Autre simulation »
      Quand je calcule le barème "A0" en 2026 pour 80000 CHF
      Et je place le focus sur le bouton "Autre simulation"
      Alors le focus est sur "Autre simulation"

  Règle: La touche Entrée lance le calcul d'un barème de perception

    Scénario: Entrée sans revenu affiche la validation
      Soit l'année 2026 et le barème "A0" sont choisis
      Quand je place le focus sur le champ "revenu contribuable"
      Et j'appuie sur la touche "Entrée"
      Alors 1 message "Ce champ est obligatoire" est affiché
      Et je suis à l'étape 1

    Scénario: Entrée sur une liste ne lance pas le calcul
      Soit l'année 2026 et le barème "A0" sont choisis
      Quand je place le focus sur le champ "année"
      Et j'appuie sur la touche "Entrée"
      Et j'appuie sur la touche "Échap"
      Alors le message "Ce champ est obligatoire" n'est pas affiché
      Et je suis à l'étape 1

    Plan du scénario: La touche <touche> actionne le bouton Calculer
      Soit l'année 2026 et le barème "A0" sont choisis
      Quand je tape "50000" dans le champ "revenu contribuable"
      Et je place le focus sur le bouton "Calculer"
      Et j'appuie sur la touche "<touche>"
      Alors je suis à l'étape 2

      Exemples:
        | touche |
        | Entrée |
        | Espace |

    Plan du scénario: La touche <touche> actionne « Autre simulation »
      Quand je calcule le barème "A0" en 2026 pour 80000 CHF
      Et je place le focus sur le bouton "Autre simulation"
      Et j'appuie sur la touche "<touche>"
      Alors je suis à l'étape 1

      Exemples:
        | touche |
        | Entrée |
        | Espace |

    # Le formulaire n'a pas de bouton d'envoi, et un navigateur n'envoie alors au clavier qu'un formulaire à un seul champ texte.
    @anomalie
    Plan du scénario: A-18 Entrée n'a aucun effet en rectification, depuis le champ « <champ> »
      Soit l'année 2026 et le barème "Cr0" sont choisis
      Et j'observe les appels au calcul
      Quand je tape "60000" dans le champ "revenu contribuable"
      Et je tape "40000" dans le champ "revenu conjoint"
      Et je place le focus sur le champ "<champ>"
      Et j'appuie sur la touche "Entrée"
      Alors je suis à l'étape 1
      Et le calcul a été demandé 0 fois
      Et le message "Ce champ est obligatoire" n'est pas affiché

      Exemples:
        | champ               |
        | revenu contribuable |
        | revenu conjoint     |

  Règle: La case « Pour le taux » se coche à la barre d'espace

    Scénario: Espace coche puis décoche, Entrée ne change rien
      Soit l'année 2026 et le barème "Cr0" sont choisis
      Quand je place le focus sur le champ "pour le taux"
      Et j'appuie sur la touche "Entrée"
      Alors la case "pour le taux" est décochée
      Quand j'appuie sur la touche "Espace"
      Alors la case "pour le taux" est cochée
      Quand j'appuie sur la touche "Espace"
      Alors la case "pour le taux" est décochée

  Règle: On trouve un élément d'une liste en tapant ses premiers caractères

    Plan du scénario: Taper <frappe> dans la liste des barèmes sélectionne <barème>
      Soit la calculette est ouverte
      Quand je choisis l'année 2026
      Et la liste des barèmes de 2026 est chargée
      Et je place le focus sur le champ "barème"
      Et je tape au clavier "<frappe>"
      Alors le champ "barème" contient "<barème>"

      Exemples:
        | frappe | barème |
        | A0     | A0     |
        | A3     | A3     |
        | B      | B0     |
        | B5     | B5     |
        | C      | C0     |
        | C3     | C3     |
        | Cr     | Cr0    |
        | Cr1    | Cr1    |
        | H      | H0     |
        | H4     | H4     |

    Scénario: Taper une année dans la liste des années la sélectionne
      Soit la calculette est ouverte
      Quand je place le focus sur le champ "année"
      Et je tape au clavier "2025"
      Alors le champ "année" contient "2025"
      Et le champ "barème" est activé

    Scénario: Le barème choisi au clavier affiche ou masque les champs du couple
      Soit la calculette est ouverte
      Quand je choisis l'année 2026
      Et la liste des barèmes de 2026 est chargée
      Et je place le focus sur le champ "barème"
      Et je tape au clavier "Cr1"
      Alors le champ "revenu conjoint" est visible

    Scénario: Un barème de perception choisi au clavier masque les champs du couple
      Soit l'année 2026 et le barème "Cr1" sont choisis
      Quand je place le focus sur le champ "barème"
      Et je tape au clavier "H"
      Alors le champ "revenu conjoint" est absent

  Règle: Toute la simulation peut se faire sans souris

    Scénario: Du premier champ au résultat, puis retour à la saisie
      Soit la calculette est ouverte
      Quand je place le focus sur le champ "année"
      Et je tape au clavier "2026"
      Et la liste des barèmes de 2026 est chargée
      Et j'appuie sur la touche "Tab"
      Et je tape au clavier "C2"
      Et j'appuie sur la touche "Tab"
      Et je tape au clavier "120000"
      Et j'appuie sur la touche "Entrée"
      Alors je suis à l'étape 2
      Et les données en entrée sont :
        | Année fiscale                       | 2026    |
        | Barème                              | C2      |
        | Revenu annuel contribuable (en CHF) | 120'000 |

    Scénario: Rectification au clavier, en passant par le bouton
      Soit la calculette est ouverte
      Quand je place le focus sur le champ "année"
      Et je tape au clavier "2026"
      Et la liste des barèmes de 2026 est chargée
      Et j'appuie sur la touche "Tab"
      Et je tape au clavier "Cr0"
      Et j'appuie sur la touche "Tab"
      Et je tape au clavier "60000"
      Et j'appuie sur la touche "Tab"
      Et je tape au clavier "40000"
      Et j'appuie sur la touche "Tab"
      Et j'appuie sur la touche "Espace"
      Et j'appuie sur la touche "Tab"
      Et j'appuie sur la touche "Entrée"
      Alors je suis à l'étape 2
      Et les données en entrée sont :
        | Année fiscale                       | 2026   |
        | Barème                              | Cr0    |
        | Revenu annuel contribuable (en CHF) | 60'000 |
        | Revenu annuel conjoint (en CHF)     | 40'000 |
