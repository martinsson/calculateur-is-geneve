# language: fr
Fonctionnalité: Années et barèmes proposés
  L'utilisateur choisit parmi les 3 dernières années fiscales ouvertes, et pour chacune parmi 30 barèmes.

  # Dépend du calendrier : à faire évoluer lors de l'ouverture des barèmes 2027.
  Scénario: Les trois dernières années fiscales sont proposées
    Quand je demande les années disponibles
    Alors la liste est "2024 2025 2026"

  Plan du scénario: Les 30 barèmes sont proposés dans l'ordre pour <année>
    Quand je demande les barèmes de <année>
    Alors la liste est "A0 A1 A2 A3 A4 A5 B0 B1 B2 B3 B4 B5 C0 C1 C2 C3 C4 C5 H0 H1 H2 H3 H4 H5 Cr0 Cr1 Cr2 Cr3 Cr4 Cr5"

    Exemples:
      | année |
      | 2024  |
      | 2025  |
      | 2026  |

  @sans-ecran
  Plan du scénario: Un calcul est refusé : <cas>
    Quand je tente de simuler le barème "<barème>" en <année> avec un revenu de 80000 CHF
    Alors le calcul est refusé

    Exemples:
      | cas              | barème | année |
      | barème inconnu   | ZZ     | 2026  |
      | casse différente | a0     | 2026  |
      | année ancienne   | A0     | 1999  |
      | année future     | A0     | 2030  |
