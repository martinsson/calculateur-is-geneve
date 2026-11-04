# language: fr
@ui-seulement
Fonctionnalité: Accessibilité et petits écrans

  Règle: Une technologie d'assistance peut identifier chaque élément

    Scénario: La langue de la page est déclarée
      Soit la calculette est ouverte
      Alors la langue de la page est "fr"

    Plan du scénario: Le champ « <libellé> » se trouve par son libellé et est obligatoire
      Soit l'année 2026 et le barème "Cr0" sont choisis
      Alors un champ porte le libellé "<libellé>" et est annoncé comme obligatoire

      Exemples:
        | libellé                             |
        | Année fiscale                       |
        | Barème                              |
        | Revenu annuel contribuable (en CHF) |
        | Revenu annuel conjoint (en CHF)     |

    Scénario: La case « Pour le taux » est annoncée avec le texte qui l'explique
      Soit l'année 2026 et le barème "Cr0" sont choisis
      Alors une case est annoncée avec un nom commençant par "Cochez la case Pour le taux"

    Plan du scénario: La progression est annoncée à <pourcentage> % à l'étape <étape>
      Soit la calculette est ouverte
      Quand <action>
      Alors la barre de progression vaut <pourcentage> sur 100

      Exemples:
        | étape | pourcentage | action                                               |
        | 1     | 50          | je choisis l'année 2026                              |
        | 2     | 100         | je calcule le barème "A0" en 2026 pour 80000 CHF     |

    Scénario: Chaque tableau du résultat a une légende et des en-têtes de colonne
      Quand je calcule la rectification "Cr0" en 2026 pour 60000 CHF et 40000 CHF
      Alors chaque tableau a une légende et 2 en-têtes de colonne

    Scénario: Le message d'attente est annoncé comme une alerte
      Soit l'année 2026 et le barème "A0" sont choisis
      Et le calcul met du temps à répondre
      Quand je tape "50000" dans le champ "revenu contribuable"
      Et je lance le calcul
      Alors une alerte annonce "Attendez svp..."

    Plan du scénario: Le focus est visible sur « <élément> »
      Soit l'année 2026 et le barème "A0" sont choisis
      Alors le style de "<élément>" change quand il reçoit le focus

      Exemples:
        | élément                             |
        | Barème                              |
        | Revenu annuel contribuable (en CHF) |
        | Calculer                            |
        | Plus d'informations                 |

  Règle: Une erreur de saisie est signalée sur le champ concerné

    Scénario: Seuls les champs vides sont marqués invalides après validation
      Soit l'année 2026 et le barème "Cr0" sont choisis
      Quand je tape "60000" dans le champ "revenu contribuable"
      Et je lance le calcul
      Alors le champ "revenu conjoint" est marqué invalide
      Et le champ "revenu contribuable" n'est pas marqué invalide
      Et le champ "année" n'est pas marqué invalide

    Scénario: L'infobulle est reliée au champ qui l'affiche
      Soit l'année 2026 et le barème "A0" sont choisis
      Quand je place le focus sur le champ "revenu contribuable"
      Alors l'infobulle est reliée au champ "revenu contribuable"

    @anomalie
    Scénario: A-25 Le message d'erreur n'est pas relié au champ et le focus reste sur le bouton
      Soit l'année 2026 et le barème "A0" sont choisis
      Quand je lance le calcul
      Alors 1 message "Ce champ est obligatoire" est affiché
      Et le champ "revenu contribuable" n'est relié à aucun message
      Et le message "Ce champ est obligatoire" n'est pas annoncé comme une alerte
      Et le focus est sur "Calculer"

    @anomalie
    Scénario: A-25 Après le changement d'étape, le focus n'est plus sur aucun élément
      Quand je calcule le barème "A0" en 2026 pour 80000 CHF
      Alors le focus n'est sur aucun élément
      Quand je clique sur "Autre simulation"
      Alors le focus n'est sur aucun élément

    @anomalie
    Scénario: A-25 La touche Échap ne ferme pas l'infobulle
      Soit l'année 2026 et le barème "A0" sont choisis
      Quand je place le focus sur le champ "revenu contribuable"
      Et j'appuie sur la touche "Échap"
      Alors l'infobulle est affichée

  Règle: L'audit automatique fige les défauts actuels

    # Niveaux WCAG 2.1 A et AA et bonnes pratiques d'axe-core. La réécriture devrait viser une liste vide.
    @anomalie
    Scénario: A-24 Audit de l'écran de saisie
      Soit la calculette est ouverte
      Alors l'audit d'accessibilité relève exactement :
        | aria-progressbar-name | la barre de progression n'a pas de nom      |
        | color-contrast        | contraste insuffisant                       |
        | heading-order         | la hiérarchie des titres saute un niveau    |
        | landmark-one-main     | pas de zone de contenu principal            |
        | landmark-unique       | deux zones de navigation indiscernables     |
        | link-name             | lien de l'en-tête sans nom                  |
        | meta-viewport         | le zoom est bloqué sur téléphone            |
        | region                | contenu hors de toute zone de la page       |

    @anomalie
    Scénario: A-24 Audit de l'écran de résultat
      Quand je calcule la rectification "Cr0" en 2026 pour 60000 CHF et 40000 CHF
      Alors l'audit d'accessibilité relève exactement :
        | aria-progressbar-name | la barre de progression n'a pas de nom      |
        | color-contrast        | contraste insuffisant                       |
        | landmark-one-main     | pas de zone de contenu principal            |
        | landmark-unique       | deux zones de navigation indiscernables     |
        | link-name             | lien de l'en-tête sans nom                  |
        | meta-viewport         | le zoom est bloqué sur téléphone            |
        | region                | contenu hors de toute zone de la page       |

    @anomalie
    Scénario: A-24 Le lien sans nom de l'en-tête change l'adresse sans changer l'écran
      Quand je calcule le barème "A0" en 2026 pour 80000 CHF
      Et je clique sur le lien sans nom de l'en-tête
      Alors l'adresse de la page se termine par "#/"
      Et la page affiche "2. Calcul de l'Impôt à la source selon barème"

  Règle: La page reste utilisable sur un téléphone

    Scénario: Pas de défilement horizontal sur la saisie
      Soit l'écran mesure 375 pixels de large et 667 de haut
      Et l'année 2026 et le barème "Cr0" sont choisis
      Alors la page ne défile pas horizontalement

    Scénario: Pas de défilement horizontal sur le résultat
      Soit l'écran mesure 375 pixels de large et 667 de haut
      Quand je calcule la rectification "Cr0" en 2026 pour 60000 CHF et 40000 CHF
      Alors la page ne défile pas horizontalement

    Scénario: La liste des étapes se déplie sur demande
      Soit l'écran mesure 375 pixels de large et 667 de haut
      Et la calculette est ouverte
      Alors la progression indique "ETAPE 1/2"
      Et l'étape "Saisie des données" est masquée
      Quand je clique sur "Toggle navigation"
      Alors l'étape "Saisie des données" est visible

    @anomalie
    Scénario: A-20 Le téléphone ne propose pas de clavier numérique pour le revenu
      Soit l'année 2026 et le barème "A0" sont choisis
      Alors le champ "revenu contribuable" ne demande pas de clavier numérique
