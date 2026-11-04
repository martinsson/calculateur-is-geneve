# language: fr
@api-seulement
Fonctionnalité: Contrat de l'API REST
  Sert à conserver la compatibilité du backend. Les comportements marqués @anomalie sont à trancher.

  Règle: Un jeton invité est obligatoire

    Plan du scénario: <méthode> <chemin> sans jeton est refusé
      Quand j'appelle sans jeton <méthode> "<chemin>"
      Alors le statut HTTP est 406
      Et le corps texte contient "Token exig"

      Exemples:
        | méthode | chemin                     |
        | GET     | /bareme/lastPeriod/3       |
        | GET     | /bareme/lastPeriodPrelevement |
        | GET     | /bareme/list/2026          |
        | GET     | /titre/coursAnnuel/2025/EUR |
        | POST    | /is/calculImpotSalarie     |

    Scénario: Un jeton invalide est refusé
      Quand j'appelle avec le jeton "invalide" GET "/bareme/list/2026"
      Alors le statut HTTP est 406

    Scénario: /auth délivre un jeton invité sans authentification
      Quand j'appelle sans jeton GET "/auth"
      Alors le statut HTTP est 200
      Et le jeton reçu est un jeton invité valable 20 minutes

    Scénario: /auth/refreshUser sans jeton ne délivre aucun jeton
      Quand j'appelle sans jeton GET "/auth/refreshUser"
      Alors le statut HTTP est 200
      Et le corps JSON est :
        """
        {"jwtToken":null,"groupes":["PUBLIC"]}
        """

    @anomalie
    Scénario: A-07 Un jeton valide sans l'en-tête x-tab provoque une erreur 500
      Soit un jeton invité obtenu via "/auth"
      Quand j'utilise ce jeton sans en-tête x-tab sur GET "/bareme/lastPeriod/1"
      Alors le statut HTTP est 500
      Et le corps texte contient "JwtService.getBrowserSessionId"

    Scénario: Le jeton obtenu ouvre l'accès aux services
      Soit un jeton invité obtenu via "/auth"
      Quand j'utilise ce jeton sur GET "/bareme/lastPeriod/1"
      Alors le statut HTTP est 200
      Et le corps JSON est :
        """
        [2026]
        """

  Règle: Les années disponibles

    Plan du scénario: lastPeriod/<n> renvoie les <n> dernières années
      Quand j'appelle GET "/bareme/lastPeriod/<n>"
      Alors le statut HTTP est 200
      Et le corps JSON est :
        """
        <années>
        """

      Exemples:
        | n | années                         |
        | 1 | [2026]                         |
        | 2 | [2025,2026]                    |
        | 3 | [2024,2025,2026]               |
        | 4 | [2023,2024,2025,2026]          |
        | 5 | [2022,2023,2024,2025,2026]     |

    @anomalie
    Plan du scénario: A-06 lastPeriod/<n> hors limites répond 200 avec un message
      Quand j'appelle GET "/bareme/lastPeriod/<n>"
      Alors le statut HTTP est 200
      Et le corps texte contient "de périodes fiscales invalide."

      Exemples:
        | n   |
        | 0   |
        | 6   |
        | 100 |
        | -1  |

    @anomalie
    Scénario: A-07 lastPeriod avec un paramètre non numérique répond 500
      Quand j'appelle GET "/bareme/lastPeriod/abc"
      Alors le statut HTTP est 500
      Et le corps texte contient "Le serveur ne peut pas satisfaire cette demande !"

    Scénario: La période du formulaire de prélèvement est la dernière année
      Quand j'appelle GET "/bareme/lastPeriodPrelevement"
      Alors le statut HTTP est 200
      Et le corps JSON est :
        """
        [2026]
        """

  Règle: La liste des barèmes

    Plan du scénario: Année <année> : 30 barèmes
      Quand j'appelle GET "/bareme/list/<année>"
      Alors le statut HTTP est 200
      Et le corps est un tableau de 30 barèmes de <année>

      Exemples:
        | année |
        | 2018  |
        | 2019  |
        | 2020  |
        | 2021  |
        | 2022  |
        | 2023  |
        | 2024  |
        | 2025  |
        | 2026  |

    @anomalie
    Scénario: A-06 Une année ancienne répond 200 avec un message
      Quand j'appelle GET "/bareme/list/2017"
      Alors le statut HTTP est 200
      Et le corps texte contient "Impossible de retourner le bar"

    @anomalie
    Scénario: A-06 Une année future répond 200 avec un corps vide
      Quand j'appelle GET "/bareme/list/2027"
      Alors le statut HTTP est 200
      Et le corps est vide

    @anomalie
    Scénario: A-07 Une année non numérique répond 500
      Quand j'appelle GET "/bareme/list/abc"
      Alors le statut HTTP est 500

  Règle: Le cours annuel des devises

    Plan du scénario: Cours <devise> <année>
      Quand j'appelle GET "/titre/coursAnnuel/<année>/<devise>"
      Alors le statut HTTP est 200
      Et le corps JSON est :
        """
        {"valeurMoyen":<moyen>,"valeurCloture":<cloture>}
        """

      Exemples:
        | année | devise | moyen   | cloture      |
        | 2025  | EUR    | 0.9305  | 0.9370347012 |
        | 2024  | EUR    | 0.93845 | 0.9523825397 |
        | 2023  | EUR    | 0.9297  | 0.9716506375 |
        | 2025  | USD    | 0.79225 | 0.8306517857 |
        | 2025  | GBP    | 1.065681 | 1.0938223506 |

    @anomalie
    Plan du scénario: A-09 Une année sans cours renvoie le dernier cours connu : <année>
      Quand j'appelle GET "/titre/coursAnnuel/<année>/EUR"
      Alors le statut HTTP est 200
      Et le corps JSON est :
        """
        {"valeurMoyen":0.9305,"valeurCloture":0.9370347012}
        """

      Exemples:
        | année |
        | 2026  |
        | 2028  |

    Plan du scénario: Cours introuvable : <année> <devise>
      Quand j'appelle GET "/titre/coursAnnuel/<année>/<devise>"
      Alors le statut HTTP est 400
      Et le corps JSON contient :
        """
        {"error":"error.soap","description":"Erreur survenue dans le service soap"}
        """
      Et le corps texte contient "Le taux de change n'a pas été trouvé pour l'année <année> et la devise <devise>"

      Exemples:
        | année | devise |
        | 1990  | EUR    |
        | 2025  | XXX    |

  Règle: La réponse du calcul

    Scénario: Forme complète d'un calcul de perception
      Quand j'envoie à "/is/calculImpotSalarie" le corps :
        """
        {"annee":2026,"codeBareme":"A0","isPourLeTaux":false,"revenuContribuable":"80000","revenuGlobal":"80000"}
        """
      Alors le statut HTTP est 200
      Et le corps JSON est :
        """
        {"id":null,"version":null,"annee":2026,"codeBareme":"A0","revenuContribuable":80000,"revenuConjoint":null,
         "revenuGlobal":80000,"tauxContribuable":0.1106,"tauxConjoint":null,"tauxGlobal":null,
         "impotDuContribuable":8848.0,"impotDuConjoint":null,"impotDuGlobal":8848.0,"impotRemboursement":0.0,"pourLeTaux":false}
        """

    Scénario: Forme complète d'un calcul de rectification, et signe du solde
      Quand j'envoie à "/is/calculImpotSalarie" le corps :
        """
        {"annee":2026,"codeBareme":"Cr0","isPourLeTaux":false,"revenuContribuable":60000,"revenuConjoint":40000,"revenuGlobal":100000}
        """
      Alors le statut HTTP est 200
      Et le corps JSON est :
        """
        {"id":null,"version":null,"annee":2026,"codeBareme":"Cr0","revenuContribuable":60000,"revenuConjoint":40000,
         "revenuGlobal":100000,"tauxContribuable":0.076,"tauxConjoint":0.0249,"tauxGlobal":0.0524,
         "impotDuContribuable":4560.0,"impotDuConjoint":996.0,"impotDuGlobal":5240.0,"impotRemboursement":-316.0,"pourLeTaux":false}
        """

    Scénario: Un impôt nul est restitué à null, avec un taux à 0
      Quand j'envoie à "/is/calculImpotSalarie" le corps :
        """
        {"annee":2026,"codeBareme":"A0","revenuContribuable":"29399","revenuGlobal":"29399"}
        """
      Alors le corps JSON contient :
        """
        {"tauxContribuable":0,"impotDuContribuable":null,"impotDuGlobal":null,"impotRemboursement":0}
        """

    Scénario: Un revenu nul donne un taux à null
      Quand j'envoie à "/is/calculImpotSalarie" le corps :
        """
        {"annee":2026,"codeBareme":"A0","revenuContribuable":"0","revenuGlobal":"0"}
        """
      Alors le corps JSON contient :
        """
        {"tauxContribuable":null,"impotDuContribuable":null,"impotDuGlobal":null,"impotRemboursement":0}
        """

    Scénario: Le revenu global de rectification est recalculé par le backend
      Quand j'envoie à "/is/calculImpotSalarie" le corps :
        """
        {"annee":2026,"codeBareme":"Cr0","revenuContribuable":60000,"revenuConjoint":40000}
        """
      Alors le statut HTTP est 200
      Et le corps JSON contient :
        """
        {"revenuGlobal":100000,"impotDuGlobal":5240.0}
        """

    Scénario: Le barème H0 est calculé bien qu'il ne soit pas publié (A-05)
      Quand j'envoie à "/is/calculImpotSalarie" le corps :
        """
        {"annee":2026,"codeBareme":"H0","revenuContribuable":"80000","revenuGlobal":"80000"}
        """
      Alors le corps JSON contient :
        """
        {"tauxContribuable":0.0473,"impotDuGlobal":3784.0}
        """

  Règle: L'option « pour le taux » côté backend (A-01)

    @anomalie
    Scénario: isPourLeTaux, envoyé par le front, est ignoré
      Quand j'envoie à "/is/calculImpotSalarie" le corps :
        """
        {"annee":2026,"codeBareme":"Cr0","isPourLeTaux":true,"revenuContribuable":60000,"revenuConjoint":40000,"revenuGlobal":60000}
        """
      Alors le corps JSON contient :
        """
        {"pourLeTaux":false,"revenuGlobal":100000,"tauxGlobal":0.0524,"impotDuGlobal":5240.0,"impotRemboursement":-316.0}
        """

    @anomalie
    Scénario: pourLeTaux, que le front n'envoie jamais, est appliqué
      Quand j'envoie à "/is/calculImpotSalarie" le corps :
        """
        {"annee":2026,"codeBareme":"Cr0","pourLeTaux":true,"revenuContribuable":60000,"revenuConjoint":40000,"revenuGlobal":60000}
        """
      Alors le corps JSON contient :
        """
        {"pourLeTaux":true,"revenuGlobal":60000,"tauxGlobal":0.0524,"impotDuGlobal":3144.0,"impotRemboursement":-2412.0}
        """

  Règle: Les erreurs de calcul

    Plan du scénario: Barème introuvable : <cas>
      Quand j'envoie à "/is/calculImpotSalarie" le corps :
        """
        {"annee":<année>,"codeBareme":"<code>","revenuContribuable":"80000","revenuGlobal":"80000"}
        """
      Alors le statut HTTP est 400
      Et le corps JSON contient :
        """
        {"error":"error.ch.ge.afc.edemarche.domain.entity.recherche","description":"Erreur lors de la recherche avec ces critères","details":["Barème ICC pas trouvé ! Année:<année> code:<code>"]}
        """

      Exemples:
        | cas             | année | code |
        | code inconnu    | 2026  | ZZ   |
        | casse différente | 2026  | a0   |
        | année ancienne  | 1999  | A0   |
        | année future    | 2030  | A0   |

    @anomalie
    Plan du scénario: A-07 Corps invalide répond 500 : <cas>
      Quand j'envoie à "/is/calculImpotSalarie" le corps :
        """
        <corps>
        """
      Alors le statut HTTP est 500
      Et le corps JSON contient :
        """
        {"description":"Le serveur ne peut pas satisfaire cette demande !","details":null,"causes":null}
        """

      Exemples:
        | cas                       | corps                                                                                    |
        | corps vide                | {}                                                                                       |
        | sans code barème          | {"annee":2026,"revenuContribuable":"80000","revenuGlobal":"80000"}                       |
        | revenu non numérique      | {"annee":2026,"codeBareme":"A0","revenuContribuable":"abc","revenuGlobal":"abc"}         |
        | rectification sans conjoint | {"annee":2026,"codeBareme":"Cr0","revenuContribuable":60000,"revenuGlobal":60000}      |

    @anomalie
    Plan du scénario: A-08 Saisie absurde acceptée sans erreur : <cas>
      Quand j'envoie à "/is/calculImpotSalarie" le corps :
        """
        <corps>
        """
      Alors le statut HTTP est 200
      Et le corps JSON contient :
        """
        {"impotDuGlobal":null,"impotRemboursement":0}
        """

      Exemples:
        | cas               | corps                                                                          |
        | revenu négatif    | {"annee":2026,"codeBareme":"A0","revenuContribuable":"-1000","revenuGlobal":"-1000"} |
        | revenu vide       | {"annee":2026,"codeBareme":"A0","revenuContribuable":"","revenuGlobal":""}     |
        | sans revenu       | {"annee":2026,"codeBareme":"A0"}                                               |
        | sans année        | {"codeBareme":"A0","revenuContribuable":"80000","revenuGlobal":"80000"}        |
        | seul revenu global | {"annee":2026,"codeBareme":"A0","revenuGlobal":"80000"}                       |

    Plan du scénario: Tolérance du format d'entrée : <cas>
      Quand j'envoie à "/is/calculImpotSalarie" le corps :
        """
        <corps>
        """
      Alors le statut HTTP est 200
      Et le corps JSON contient :
        """
        {"tauxContribuable":0.1106,"impotDuGlobal":<impôt>}
        """

      Exemples:
        | cas                       | impôt   | corps                                                                                |
        | revenu nombre             | 8848.0  | {"annee":2026,"codeBareme":"A0","revenuContribuable":80000,"revenuGlobal":80000}     |
        | revenu décimal            | 8848.05 | {"annee":2026,"codeBareme":"A0","revenuContribuable":"80000.55","revenuGlobal":"80000.55"} |
        | année en texte            | 8848.0  | {"annee":"2026","codeBareme":"A0","revenuContribuable":"80000","revenuGlobal":"80000"} |
        | champ inconnu ignoré      | 8848.0  | {"annee":2026,"codeBareme":"A0","revenuContribuable":"80000","revenuGlobal":"80000","inconnu":1} |
        | revenu global absent      | 8848.0  | {"annee":2026,"codeBareme":"A0","revenuContribuable":"80000"}                        |
        | revenu global incohérent  | 8848.0  | {"annee":2026,"codeBareme":"A0","revenuContribuable":"80000","revenuGlobal":"100000"} |
        | revenu conjoint ignoré    | 8848.0  | {"annee":2026,"codeBareme":"A0","revenuContribuable":"80000","revenuConjoint":"50000","revenuGlobal":"80000"} |

  Règle: Routage HTTP

    @anomalie
    Plan du scénario: A-07 Mauvaise méthode répond 500 : <méthode> <chemin>
      Quand j'appelle <méthode> "<chemin>"
      Alors le statut HTTP est 500

      Exemples:
        | méthode | chemin                 |
        | GET     | /is/calculImpotSalarie |
        | PUT     | /is/calculImpotSalarie |
        | DELETE  | /is/calculImpotSalarie |
        | POST    | /bareme/list/2026      |

    Scénario: Ressource inconnue
      Quand j'appelle GET "/inexistant"
      Alors le statut HTTP est 404

    Scénario: En-têtes de sécurité et CORS
      Quand j'appelle sans jeton GET "/auth"
      Alors les en-têtes de réponse comprennent :
        | access-control-allow-origin   | *                                                       |
        | access-control-expose-headers | Content-Type,x-jwt-ael                                  |
        | x-frame-options               | sameorigin                                              |
        | x-content-type-options        | nosniff                                                 |
        | referrer-policy               | strict-origin-when-cross-origin                         |
