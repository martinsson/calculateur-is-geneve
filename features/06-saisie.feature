# language: fr
@ui-seulement
Fonctionnalité: Saisie du formulaire

  Règle: L'ouverture du formulaire

    Scénario: État initial du formulaire
      Soit la calculette est ouverte
      Alors je suis à l'étape 1
      Et le titre de l'onglet est "Impôt à la Source Calculette"
      Et la page affiche "1. Saisie des données"
      Et la progression indique "ETAPE 1/2"
      Et les étapes affichées sont "Saisie des données, Résultat" avec "Saisie des données" active
      Et le champ "année" contient ""
      Et le champ "barème" est désactivé
      Et le champ "revenu contribuable" contient ""
      Et le champ "revenu conjoint" est absent
      Et le champ "pour le taux" est absent

    Scénario: Le choix d'une année active la liste des barèmes
      Soit la calculette est ouverte
      Quand je choisis l'année 2026
      Alors le champ "barème" est activé

    Scénario: Changer d'année conserve le barème déjà choisi
      Soit l'année 2025 et le barème "B2" sont choisis
      Quand je choisis l'année 2026
      Alors le champ "barème" contient "B2"

    Scénario: Le rappel sur les barèmes est affiché
      Soit la calculette est ouverte
      Alors la page affiche "Les barèmes C0 à C5 sont des barèmes de perception, utilisés par les employeurs"
      Et la page affiche "Les barèmes Cr0 à Cr5 sont des barèmes de rectification, utilisés uniquement par l'Administration fiscale cantonale."

    Scénario: Le texte d'aide explique quand cocher « Pour le taux »
      Soit l'année 2026 et le barème "Cr0" sont choisis
      Alors la page affiche "Cochez la case Pour le taux si vous êtes dans la situation suivante :"
      Et la page affiche "Vous êtes non résident dans le canton de Genève (frontalier) et votre conjoint travaille :"
      Et la page affiche "à l'étranger"
      Et la page affiche "dans un autre canton que Genève"
      Et la page affiche "ou vous êtes résident à Genève et votre conjoint travaille à l'étranger."
      Et la page affiche "En effet, dans ces cas, les revenus de votre conjoint ne seront pris en compte que pour la détermination du taux d'imposition."
      Et la page affiche "Par conséquent, si vous et votre conjoint travaillez tous les deux à Genève, ne cochez pas la case Pour le taux."

  Règle: Les champs du couple n'apparaissent que pour un barème de rectification

    Plan du scénario: Le barème <barème> affiche les champs du couple
      Soit l'année 2026 et le barème "<barème>" sont choisis
      Alors le champ "revenu conjoint" est visible
      Et le champ "pour le taux" est visible
      Et la case "pour le taux" est décochée
      Et la page affiche "Cochez la case Pour le taux si vous êtes dans la situation suivante"

      Exemples:
        | barème |
        | Cr0    |
        | Cr5    |

    Plan du scénario: Le barème <barème> masque les champs du couple
      Soit l'année 2026 et le barème "<barème>" sont choisis
      Alors le champ "revenu conjoint" est absent
      Et le champ "pour le taux" est absent

      Exemples:
        | barème |
        | A0     |
        | B5     |
        | C0     |
        | H0     |

    Scénario: Revenir à un barème de perception masque à nouveau les champs
      Soit l'année 2026 et le barème "Cr1" sont choisis
      Quand je choisis le barème "C1"
      Alors le champ "revenu conjoint" est absent

    Scénario: Changer de barème conserve le revenu du contribuable
      Soit l'année 2026 et le barème "C0" sont choisis
      Quand je tape "60000" dans le champ "revenu contribuable"
      Et je quitte le champ "revenu contribuable"
      Et je choisis le barème "Cr0"
      Alors le champ "revenu contribuable" contient "60'000"

    @anomalie
    Scénario: A-21 Quitter puis retrouver la rectification vide le revenu du conjoint affiché, mais laisse la case cochée
      Soit l'année 2026 et le barème "Cr0" sont choisis
      Quand je tape "60000" dans le champ "revenu contribuable"
      Et je tape "40000" dans le champ "revenu conjoint"
      Et je coche "pour le taux"
      Et je choisis le barème "C0"
      Et je choisis le barème "Cr0"
      Alors le champ "revenu conjoint" contient ""
      Et la case "pour le taux" est cochée
      Quand je lance le calcul
      Alors 1 message "Ce champ est obligatoire" est affiché
      Et je suis à l'étape 1

  Règle: Les champs obligatoires sont contrôlés à la validation

    Scénario: Rien n'est saisi
      Soit la calculette est ouverte
      Quand je lance le calcul
      Alors 3 messages "Ce champ est obligatoire" sont affichés
      Et je suis à l'étape 1

    Scénario: Seul le revenu manque
      Soit l'année 2026 et le barème "A0" sont choisis
      Quand je lance le calcul
      Alors 1 message "Ce champ est obligatoire" est affiché
      Et je suis à l'étape 1

    Scénario: Les deux revenus d'un barème de rectification sont exigés
      Soit l'année 2026 et le barème "Cr0" sont choisis
      Quand je lance le calcul
      Alors 2 messages "Ce champ est obligatoire" sont affichés

    Scénario: Le revenu conjoint manque seul
      Soit l'année 2026 et le barème "Cr0" sont choisis
      Quand je tape "50000" dans le champ "revenu contribuable"
      Et je lance le calcul
      Alors 1 message "Ce champ est obligatoire" est affiché

    Scénario: Aucun message avant la première validation
      Soit l'année 2026 et le barème "A0" sont choisis
      Alors le message "Ce champ est obligatoire" n'est pas affiché

    Scénario: La touche Entrée valide le formulaire
      Soit l'année 2026 et le barème "A0" sont choisis
      Quand je tape "50000" dans le champ "revenu contribuable"
      Et je valide avec la touche Entrée dans le champ "revenu contribuable"
      Alors je suis à l'étape 2

    Scénario: Quitter un champ vide n'affiche pas d'erreur avant la première validation
      Soit l'année 2026 et le barème "A0" sont choisis
      Quand je place le focus sur le champ "revenu contribuable"
      Et je quitte le champ "revenu contribuable"
      Alors le message "Ce champ est obligatoire" n'est pas affiché
      Et le champ "revenu contribuable" n'est pas marqué invalide

    Scénario: Après une validation, le message suit la saisie
      Soit l'année 2026 et le barème "A0" sont choisis
      Quand je lance le calcul
      Alors 1 message "Ce champ est obligatoire" est affiché
      Quand je tape "1" dans le champ "revenu contribuable"
      Alors aucun message "Ce champ est obligatoire" n'est affiché
      Quand j'efface le dernier caractère
      Alors 1 message "Ce champ est obligatoire" est affiché

    Scénario: Choisir l'année retire son message sans attendre une nouvelle validation
      Soit la calculette est ouverte
      Quand je lance le calcul
      Alors 3 messages "Ce champ est obligatoire" sont affichés
      Quand je choisis l'année 2026
      Alors 2 messages "Ce champ est obligatoire" sont affichés

    Scénario: La validation ramène au premier champ en erreur
      Soit l'écran mesure 1280 pixels de large et 400 de haut
      Et la calculette est ouverte
      Quand je fais défiler la page jusqu'en bas
      Et je lance le calcul
      Alors le champ "année" est visible dans la fenêtre

  Règle: La saisie d'un revenu n'accepte que des chiffres, 8 au maximum

    Plan du scénario: Taper <saisie> donne <valeur>
      Soit l'année 2026 et le barème "A0" sont choisis
      Quand je tape "<saisie>" dans le champ "revenu contribuable"
      Alors le champ "revenu contribuable" contient "<valeur>"

      Exemples:
        | saisie        | valeur   |
        | 12345         | 12345    |
        | 12a3 4.5      | 12345    |
        | abc           |          |
        | -500          | 500      |
        | 1'000         | 1000     |
        | 123456789012  | 12345678 |
        | 0             | 0        |

    Plan du scénario: En quittant le champ, <saisie> s'affiche <valeur>
      Soit l'année 2026 et le barème "A0" sont choisis
      Quand je tape "<saisie>" dans le champ "revenu contribuable"
      Et je quitte le champ "revenu contribuable"
      Alors le champ "revenu contribuable" contient "<valeur>"

      Exemples:
        | saisie   | valeur     |
        | 999      | 999        |
        | 1000     | 1'000      |
        | 12345    | 12'345     |
        | 123456   | 123'456    |
        | 1234567  | 1'234'567  |
        | 12345678 | 12'345'678 |

    Scénario: Cliquer dans le champ retire le séparateur de milliers
      Soit l'année 2026 et le barème "A0" sont choisis
      Quand je tape "12345" dans le champ "revenu contribuable"
      Et je quitte le champ "revenu contribuable"
      Et je clique dans le champ "revenu contribuable"
      Alors le champ "revenu contribuable" contient "12345"

    Scénario: Le revenu conjoint suit les mêmes règles
      Soit l'année 2026 et le barème "Cr0" sont choisis
      Quand je tape "12a345" dans le champ "revenu conjoint"
      Et je quitte le champ "revenu conjoint"
      Alors le champ "revenu conjoint" contient "12'345"

    Scénario: Revenir au champ par Tab retire le séparateur et place le curseur à la fin
      Soit l'année 2026 et le barème "A0" sont choisis
      Quand je tape "12345" dans le champ "revenu contribuable"
      Et j'appuie sur la touche "Tab"
      Alors le champ "revenu contribuable" contient "12'345"
      Quand j'appuie sur la touche "Maj+Tab"
      Alors le champ "revenu contribuable" contient "12345"
      Quand je tape au clavier "9"
      Alors le champ "revenu contribuable" contient "123459"

    Scénario: Une lettre tapée au milieu est refusée sans déplacer le curseur
      Soit l'année 2026 et le barème "A0" sont choisis
      Quand je tape "12345" dans le champ "revenu contribuable"
      Et je déplace le curseur de 2 caractères vers la gauche
      Et je tape au clavier "x"
      Alors le champ "revenu contribuable" contient "12345"
      Quand je tape au clavier "9"
      Alors le champ "revenu contribuable" contient "123945"
      Quand j'efface le dernier caractère
      Alors le champ "revenu contribuable" contient "12345"

    Plan du scénario: Coller <collé> donne <valeur>
      Soit l'année 2026 et le barème "A0" sont choisis
      Quand je colle "<collé>" dans le champ "revenu contribuable"
      Alors le champ "revenu contribuable" contient "<valeur>"

      Exemples:
        | collé     | valeur   |
        | 12345     | 12345    |
        | 123456789 | 12345678 |

    @anomalie
    Plan du scénario: A-20 Coller <collé> est refusé sans aucun message
      Soit l'année 2026 et le barème "A0" sont choisis
      Quand je colle "<collé>" dans le champ "revenu contribuable"
      Alors le champ "revenu contribuable" contient ""
      Et le message "Ce champ est obligatoire" n'est pas affiché

      Exemples:
        | collé   |
        | 12'345  |
        | 12 345  |
        | 12.50   |
        | abc     |

    @anomalie
    Scénario: A-20 Les zéros de tête disparaissent à l'affichage, puis réapparaissent
      Soit l'année 2026 et le barème "A0" sont choisis
      Quand je tape "00012345" dans le champ "revenu contribuable"
      Et je quitte le champ "revenu contribuable"
      Alors le champ "revenu contribuable" contient "12'345"
      Quand je clique dans le champ "revenu contribuable"
      Alors le champ "revenu contribuable" contient "00012345"

    Scénario: Un revenu formaté est calculé sur sa valeur numérique
      Soit l'année 2026 et le barème "A0" sont choisis
      Et j'observe les appels au calcul
      Quand je tape "80000" dans le champ "revenu contribuable"
      Et je quitte le champ "revenu contribuable"
      Et je lance le calcul
      Alors je suis à l'étape 2
      Et le calcul a été demandé pour :
        | année               | 2026  |
        | barème              | A0    |
        | revenu contribuable | 80000 |

  Règle: Les infobulles expliquent les revenus à déclarer

    Scénario: Infobulle du revenu contribuable
      Soit l'année 2026 et le barème "A0" sont choisis
      Quand je place le focus sur le champ "revenu contribuable"
      Alors l'infobulle affiche :
        """
        Revenu Contribuable
        Indiquer les revenus bruts perçus par le contribuable en francs suisses.
        Les revenus à prendre en considération sont :
        les revenus bruts d’activité lucrative dépendante ou indépendante
        les revenus bruts acquis en compensation (chômage, maladie,accident, etc.)
        les allocations familiales touchées en Suisse
        """

    Scénario: Infobulle du revenu conjoint avec le taux de change
      Soit la calculette est ouverte
      Quand je choisis l'année 2026
      Et j'attends le taux de change de 2025
      Et je choisis le barème "Cr0"
      Et je place le focus sur le champ "revenu conjoint"
      Alors l'infobulle affiche :
        """
        Revenu Conjoint
        Indiquer les revenus bruts perçus par le conjoint (en francs suisses.Avec, le cas échéant, taux de change 1 Euro = 0.9370347012 CHF).
        Les revenus à prendre en considération sont
        les revenus bruts d’activité lucrative dépendante ou indépendante
        les revenus bruts acquis en compensation (chômage, maladie,accident, etc.)
        """

    Scénario: L'infobulle apparaît au focus, pas au survol, et disparaît en quittant le champ
      Soit l'année 2026 et le barème "A0" sont choisis
      Quand je survole le champ "revenu contribuable"
      Alors l'infobulle n'est pas affichée
      Quand je place le focus sur le champ "revenu contribuable"
      Alors l'infobulle est affichée
      Quand je quitte le champ "revenu contribuable"
      Alors l'infobulle n'est pas affichée

    Plan du scénario: Sur un écran large de <largeur> pixels, l'infobulle s'affiche <position> du champ
      Soit l'écran mesure <largeur> pixels de large et 900 de haut
      Et l'année 2026 et le barème "A0" sont choisis
      Quand je place le focus sur le champ "revenu contribuable"
      Alors l'infobulle s'affiche <position> du champ "revenu contribuable"

      Exemples:
        | largeur | position   |
        | 800     | en dessous |
        | 1280    | à droite   |

  Règle: Le taux de change dépend de l'année du calcul et de la date du jour

    Plan du scénario: Le <aujourdhui>, l'année <année> utilise le taux de <taux>
      Soit la date du jour est le "<aujourdhui>"
      Et la calculette est ouverte
      Quand je choisis l'année <année>
      Et j'attends le taux de change de <taux>
      Alors l'année de taux de change demandée est <taux>

      Exemples: année échue : taux de l'année ; année en cours : taux de l'année précédente
        | aujourdhui | année | taux |
        | 2026-11-04 | 2025  | 2025 |
        | 2026-11-04 | 2026  | 2025 |
        | 2026-01-01 | 2025  | 2025 |
        | 2025-12-31 | 2025  | 2024 |

    # Horloge en avance sur le serveur : le front jugerait le vrai jeton expiré, d'où le simulateur.
    Scénario: Le 2027-01-01, l'année 2026 utilise le taux de 2026
      Soit le backend répond sans jeton aux listes et au taux de change
      Et la date du jour est le "2027-01-01"
      Et la calculette est ouverte
      Quand je choisis l'année 2026
      Et j'attends le taux de change de 2026
      Alors l'année de taux de change demandée est 2026

  Règle: Le pied et l'en-tête renvoient vers les services de l'État

    Scénario: Liens de la page de saisie
      Soit la calculette est ouverte
      Alors le lien "Plus d'informations" pointe vers "https://www.ge.ch/impot-source/baremes-perception-calculette-impot-source"
      Et le lien "République et canton de Genève" pointe vers "http://www.ge.ch/"
      Et le lien "Administration fiscale cantonale" pointe vers "https://ge.ch/organisation/administration-fiscale-cantonale"
      Et le lien "Protection des données" pointe vers "https://ge.ch/protection-donnees"
      Et le lien "Annuaire" pointe vers "https://ge.ch/annuaireofficiel_public/welcome/"
