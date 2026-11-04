# language: fr
@api-seulement @anomalie @service-existant
Fonctionnalité: Écarts du service existant par rapport aux publications officielles
  Fige ce que répond le service actuel. La réécriture doit suivre la publication (exemples @ecart-publication).

  Plan du scénario: A-14 Cr <barème> 2024, dernier franc de la tranche, <revenu> CHF
    Quand j'envoie à "/is/calculImpotSalarie" le corps :
      """
      {"annee":2024,"codeBareme":"<barème>","revenuContribuable":<revenu>,"revenuConjoint":0,"revenuGlobal":<revenu>}
      """
    Alors le corps JSON contient :
      """
      {"tauxGlobal":<taux>,"impotDuGlobal":<impôt>}
      """

    Exemples: publication : 0 %, puis 0.18 % pour 62399
      | barème | revenu | taux   | impôt  |
      | Cr0    | 61199  | 0.0018 | 110.15 |
      | Cr0    | 62399  | 0.004  | 249.55 |
      | Cr1    | 79199  | 0.0012 | 95.0   |

  Plan du scénario: A-15 <barème> 2024, taux inférieur de 0.01 point à la publication (<publié> %)
    Quand j'envoie à "/is/calculImpotSalarie" le corps :
      """
      {"annee":2024,"codeBareme":"<barème>","revenuContribuable":<revenu>,"revenuGlobal":<revenu>}
      """
    Alors le corps JSON contient :
      """
      {"tauxContribuable":<taux>,"impotDuGlobal":<impôt>}
      """

    Exemples:
      | barème | revenu  | publié | taux   | impôt    |
      | H1     | 880200  | 32.83  | 0.3282 | 288881.6 |
      | A2     | 456600  | 29.41  | 0.294  | 134240.4 |
      | A4     | 491400  | 27.79  | 0.2778 | 136510.9 |
      | B2     | 1948200 | 37.42  | 0.3741 | 728821.6 |
