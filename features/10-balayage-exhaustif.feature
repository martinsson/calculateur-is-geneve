# language: fr
@exhaustif @api-seulement
Fonctionnalité: Balayage de toutes les tranches contre les publications officielles
  Sur le service public, on ne vérifie qu'une tranche sur CALCULETTE_PAS_EXHAUSTIF (100 par défaut) pour ne pas le surcharger.
  Sur la réécriture, régler ce pas à 1 : toutes les tranches sont alors vérifiées.

  Plan du scénario: Perception <barème> <année>
    Alors chaque tranche de perception du barème "<barème>" en <année> correspond à la publication officielle

    Exemples:
      | barème | année |
      | A0  | 2024 |
      | A1  | 2024 |
      | A2  | 2024 |
      | A3  | 2024 |
      | A4  | 2024 |
      | A5  | 2024 |
      | B0  | 2024 |
      | B1  | 2024 |
      | B2  | 2024 |
      | B3  | 2024 |
      | B4  | 2024 |
      | B5  | 2024 |
      | C0  | 2024 |
      | C1  | 2024 |
      | C2  | 2024 |
      | C3  | 2024 |
      | C4  | 2024 |
      | C5  | 2024 |
      | H1  | 2024 |
      | H2  | 2024 |
      | H3  | 2024 |
      | H4  | 2024 |
      | H5  | 2024 |
      | A0  | 2025 |
      | A1  | 2025 |
      | A2  | 2025 |
      | A3  | 2025 |
      | A4  | 2025 |
      | A5  | 2025 |
      | B0  | 2025 |
      | B1  | 2025 |
      | B2  | 2025 |
      | B3  | 2025 |
      | B4  | 2025 |
      | B5  | 2025 |
      | C0  | 2025 |
      | C1  | 2025 |
      | C2  | 2025 |
      | C3  | 2025 |
      | C4  | 2025 |
      | C5  | 2025 |
      | H1  | 2025 |
      | H2  | 2025 |
      | H3  | 2025 |
      | H4  | 2025 |
      | H5  | 2025 |
      | A0  | 2026 |
      | A1  | 2026 |
      | A2  | 2026 |
      | A3  | 2026 |
      | A4  | 2026 |
      | A5  | 2026 |
      | B0  | 2026 |
      | B1  | 2026 |
      | B2  | 2026 |
      | B3  | 2026 |
      | B4  | 2026 |
      | B5  | 2026 |
      | C0  | 2026 |
      | C1  | 2026 |
      | C2  | 2026 |
      | C3  | 2026 |
      | C4  | 2026 |
      | C5  | 2026 |
      | H1  | 2026 |
      | H2  | 2026 |
      | H3  | 2026 |
      | H4  | 2026 |
      | H5  | 2026 |

  Plan du scénario: Rectification <barème> <année>
    Alors chaque tranche de rectification du barème "<barème>" en <année> correspond à la publication officielle

    Exemples:
      | barème | année |
      | Cr0 | 2024 |
      | Cr1 | 2024 |
      | Cr2 | 2024 |
      | Cr3 | 2024 |
      | Cr4 | 2024 |
      | Cr5 | 2024 |
      | Cr0 | 2025 |
      | Cr1 | 2025 |
      | Cr2 | 2025 |
      | Cr3 | 2025 |
      | Cr4 | 2025 |
      | Cr5 | 2025 |
      | Cr0 | 2026 |
      | Cr1 | 2026 |
      | Cr2 | 2026 |
      | Cr3 | 2026 |
      | Cr4 | 2026 |
      | Cr5 | 2026 |
