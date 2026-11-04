# language: fr
@ui-seulement
Fonctionnalité: Écran de résultat

  Règle: Barème de perception

    Scénario: Présentation du résultat
      Quand je calcule le barème "A0" en 2026 pour 80000 CHF
      Alors je suis à l'étape 2
      Et la progression indique "ETAPE 2/2"
      Et les étapes affichées sont "Saisie des données, Résultat" avec "Résultat" active
      Et les légendes des tableaux sont :
        | Données en entrée |
        | Résultat          |
      Et les données en entrée sont :
        | Année fiscale                       | 2026   |
        | Barème                              | A0     |
        | Revenu annuel contribuable (en CHF) | 80'000 |
      Et la page affiche "Ces résultats sont fournis à titre d'information selon les éléments saisis et n'engagent en aucune façon l'administration fiscale."

    Plan du scénario: Affichage de <revenu> CHF sur le barème <barème>
      Quand je calcule le barème "<barème>" en 2026 pour <revenu> CHF
      Alors le tableau de résultat affiche :
        | Revenu imposé          | <revenu affiché> |
        | Taux                   | <taux>           |
        | Montant impôt (en CHF) | <impôt>          |

      Exemples: milliers séparés par une apostrophe, taux à deux décimales sauf 0 %, impôt au franc
        | barème | revenu   | revenu affiché | taux   | impôt     |
        | A0     | 0        | 0              | 0%     | 0         |
        | A0     | 12345    | 12'345         | 0%     | 0         |
        | A0     | 12345678 | 12'345'678     | 40.11% | 4'951'851 |

  Règle: Barème de rectification

    Scénario: Présentation du résultat
      Quand je calcule la rectification "Cr1" en 2026 pour 60000 CHF et 40000 CHF
      Alors les légendes des tableaux sont :
        | Données en entrée                                                                   |
        | Résultat prélèvement barème C1 en 2026 par l'employeur (selon barème de prélèvement) |
        | Résultat rectification barème Cr1 en 2027 par l'AFC (selon barème de rectification)  |
        | Bilan : remboursement par l'AFC ou somme restant due par le contribuable            |
      Et les données en entrée sont :
        | Année fiscale                       | 2026   |
        | Barème                              | Cr1    |
        | Revenu annuel contribuable (en CHF) | 60'000 |
        | Revenu annuel conjoint (en CHF)     | 40'000 |
      Et le lien "barème de prélèvement" pointe vers "https://www.ge.ch/document/baremes-2026-perception-impot-source"
      Et le lien "barème de rectification" pointe vers "https://www.ge.ch/document/bareme-c-rectification-impot-source-2026"

  Règle: Le bilan oriente le contribuable selon le montant du solde

    # Sur l'API, un solde négatif est un remboursement et un solde positif une somme due.
    Plan du scénario: Solde API de <solde> CHF : <libellé>
      Soit le backend calcule un solde de rectification de <solde> CHF
      Quand je simule la rectification "Cr0" en 2026 avec des revenus de 100000 CHF et 0 CHF pour le conjoint
      Alors le résultat est :
        | taux contribuable        | 10     |
        | prélèvement contribuable | 10000  |
        | taux conjoint            | 0      |
        | prélèvement conjoint     | 0      |
        | total couple             | 10000  |
        | revenu pour le taux      | 100000 |
        | revenu imposé            | 100000 |
        | taux                     | 10     |
        | impôt                    | 10000  |
        | <libellé>                | <affiché> |

      Exemples:
        | solde   | libellé       | affiché |
        | -500.05 | remboursement | 500.05  |
        | -500    | remboursement | 500     |
        | -1      | remboursement | 1       |
        | 0       | restant dû    | 0       |
        | 800     | restant dû    | 800     |
        | 800.05  | restant dû    | 800.05  |

    Plan du scénario: Remboursement de plus de 500 CHF : proposition du formulaire de prélèvement
      Soit le backend calcule un solde de rectification de <solde> CHF
      Quand je calcule la rectification "Cr0" en 2026 pour 100000 CHF et 0 CHF
      Alors la page affiche "Ce calcul ne tient pas compte d'un éventuel barème ajusté."
      Et le lien "formulaire de prélèvement" pointe vers "https://ge.ch/afcael2pub/formulaire-prelevement"
      Et la page n'affiche pas "Anticipez en provisionnant votre compte"

      Exemples:
        | solde   |
        | -500.05 |
        | -5000   |

    Plan du scénario: Somme due de plus de 800 CHF : proposition de provisionner le compte
      Soit le backend calcule un solde de rectification de <solde> CHF
      Quand je calcule la rectification "Cr0" en 2026 pour 100000 CHF et 0 CHF
      Alors la page affiche "Anticipez en provisionnant votre compte"
      Et le lien "demander des bulletins de versement au service du recouvrement" pointe vers "https://www.ge.ch/contacter-afc"
      Et la page n'affiche pas "Ce calcul ne tient pas compte d'un éventuel barème ajusté."

      Exemples:
        | solde  |
        | 800.05 |
        | 5000   |

    Plan du scénario: Solde de <solde> CHF, entre les deux seuils : aucune proposition
      Soit le backend calcule un solde de rectification de <solde> CHF
      Quand je calcule la rectification "Cr0" en 2026 pour 100000 CHF et 0 CHF
      Alors la page n'affiche pas "Anticipez en provisionnant votre compte"
      Et la page n'affiche pas "Ce calcul ne tient pas compte d'un éventuel barème ajusté."

      Exemples:
        | solde |
        | -500  |
        | -1    |
        | 0     |
        | 1     |
        | 800   |

  Règle: On peut relancer une simulation

    Scénario: « Autre simulation » revient à la saisie avec les valeurs conservées
      Quand je calcule le barème "C2" en 2025 pour 120000 CHF
      Et je clique sur "Autre simulation"
      Alors je suis à l'étape 1
      Et le champ "année" contient "2025"
      Et le champ "barème" contient "C2"
      Et le champ "revenu contribuable" contient "120'000"

    @anomalie
    Scénario: A-02 La progression reste à l'étape 2 après le retour à la saisie
      Quand je calcule le barème "C2" en 2025 pour 120000 CHF
      Et je clique sur "Autre simulation"
      Alors je suis à l'étape 1
      Et la progression indique "ETAPE 2/2"

  Règle: L'étape 2 n'existe pas sans calcul

    @anomalie
    Scénario: A-03 Ouverture directe de l'étape 2
      Quand j'ouvre directement l'étape 2
      Alors la page affiche "Le formulaire rencontre une erreur technique."

    @anomalie
    Scénario: A-03 Recharger la page de résultat perd la simulation
      Quand je calcule le barème "A0" en 2026 pour 80000 CHF
      Et je recharge la page
      Alors la page affiche "Le formulaire rencontre une erreur technique."
