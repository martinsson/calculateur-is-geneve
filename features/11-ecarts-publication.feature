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

  Scénario: A-15 H1 2024, tranche de 73'350 CHF par mois
    Quand j'envoie à "/is/calculImpotSalarie" le corps :
      """
      {"annee":2024,"codeBareme":"H1","revenuContribuable":880200,"revenuGlobal":880200}
      """
    Alors le corps JSON contient :
      """
      {"tauxContribuable":0.3282,"impotDuGlobal":288881.6}
      """
