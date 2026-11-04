# language: fr
# FICHIER GÉNÉRÉ par tools/generer-exemples.ts : ne pas modifier à la main.
Fonctionnalité: Rectification de l'impôt d'un couple à deux revenus (barèmes Cr0 à Cr5, le chiffre compte les enfants)
  Oracle : barèmes C (prélèvement de chaque conjoint) et barèmes Cr (revenu cumulé) publiés par l'AFC.
  Le bilan compare l'impôt rectifié à ce que les employeurs ont prélevé.

  Plan du scénario: <barème> <année> - <situation> - <cas> - remboursement
    Quand je simule la rectification "<barème>" en <année> avec des revenus de <revenu> CHF et <conjoint> CHF pour le conjoint
    Alors le résultat est :
      | taux contribuable        | <taux contribuable> |
      | prélèvement contribuable | <prélèvement contribuable> |
      | taux conjoint            | <taux conjoint> |
      | prélèvement conjoint     | <prélèvement conjoint> |
      | total couple             | <total couple> |
      | revenu pour le taux      | <revenu cumulé> |
      | revenu imposé            | <revenu cumulé> |
      | taux                     | <taux du couple> |
      | impôt                    | <impôt>     |
      | remboursement            | <remboursement> |

    Exemples: couple courant
      | barème | année | revenu | conjoint | taux contribuable | prélèvement contribuable | taux conjoint | prélèvement conjoint | total couple | revenu cumulé | taux du couple | impôt | remboursement | restant dû | cas | situation |
      | Cr5 | 2024 | 95000 | 60000 | 1.25 | 1187.50 | 0.00 | 0.00 | 1187.50 | 155000 | 0.37 | 573.50 | 614.00 | non | couple courant | rectification d'un couple à deux revenus, 5 enfants |
      | Cr5 | 2025 | 95000 | 60000 | 0.96 | 912.00 | 0.00 | 0.00 | 912.00 | 155000 | 0.12 | 186.00 | 726.00 | non | couple courant | rectification d'un couple à deux revenus, 5 enfants |
      | Cr4 | 2026 | 95000 | 60000 | 2.62 | 2489.00 | 0.00 | 0.00 | 2489.00 | 155000 | 1.50 | 2325.00 | 164.00 | non | couple courant | rectification d'un couple à deux revenus, 4 enfants |
      | Cr5 | 2026 | 95000 | 60000 | 0.87 | 826.50 | 0.00 | 0.00 | 826.50 | 155000 | 0.00 | 0.00 | 826.50 | non | couple courant | rectification d'un couple à deux revenus, 5 enfants |

    @sans-ecran
    Exemples: situations limites
      | barème | année | revenu | conjoint | taux contribuable | prélèvement contribuable | taux conjoint | prélèvement conjoint | total couple | revenu cumulé | taux du couple | impôt | remboursement | restant dû | cas | situation |
      | Cr0 | 2024 | 80000 | 0 | 12.14 | 9712.00 | 0.00 | 0.00 | 9712.00 | 80000 | 3.14 | 2512.00 | 7200.00 | non | conjoint sans revenu | rectification d'un couple à deux revenus, sans enfant |
      | Cr0 | 2024 | 0 | 80000 | 0.00 | 0.00 | 12.14 | 9712.00 | 9712.00 | 80000 | 3.14 | 2512.00 | 7200.00 | non | contribuable sans revenu | rectification d'un couple à deux revenus, sans enfant |
      | Cr1 | 2024 | 80000 | 0 | 9.15 | 7320.00 | 0.00 | 0.00 | 7320.00 | 80000 | 0.12 | 96.00 | 7224.00 | non | conjoint sans revenu | rectification d'un couple à deux revenus, 1 enfant |
      | Cr1 | 2024 | 0 | 80000 | 0.00 | 0.00 | 9.15 | 7320.00 | 7320.00 | 80000 | 0.12 | 96.00 | 7224.00 | non | contribuable sans revenu | rectification d'un couple à deux revenus, 1 enfant |
      | Cr2 | 2024 | 80000 | 0 | 6.26 | 5008.00 | 0.00 | 0.00 | 5008.00 | 80000 | 0.00 | 0.00 | 5008.00 | non | conjoint sans revenu | rectification d'un couple à deux revenus, 2 enfants |
      | Cr2 | 2024 | 0 | 80000 | 0.00 | 0.00 | 6.26 | 5008.00 | 5008.00 | 80000 | 0.00 | 0.00 | 5008.00 | non | contribuable sans revenu | rectification d'un couple à deux revenus, 2 enfants |
      | Cr3 | 2024 | 80000 | 0 | 3.57 | 2856.00 | 0.00 | 0.00 | 2856.00 | 80000 | 0.00 | 0.00 | 2856.00 | non | conjoint sans revenu | rectification d'un couple à deux revenus, 3 enfants |
      | Cr3 | 2024 | 0 | 80000 | 0.00 | 0.00 | 3.57 | 2856.00 | 2856.00 | 80000 | 0.00 | 0.00 | 2856.00 | non | contribuable sans revenu | rectification d'un couple à deux revenus, 3 enfants |
      | Cr3 | 2024 | 120000 | 45000 | 8.87 | 10644.00 | 0.00 | 0.00 | 10644.00 | 165000 | 5.82 | 9603.00 | 1041.00 | non | revenus inégaux | rectification d'un couple à deux revenus, 3 enfants |
      | Cr4 | 2024 | 80000 | 0 | 1.48 | 1184.00 | 0.00 | 0.00 | 1184.00 | 80000 | 0.00 | 0.00 | 1184.00 | non | conjoint sans revenu | rectification d'un couple à deux revenus, 4 enfants |
      | Cr4 | 2024 | 0 | 80000 | 0.00 | 0.00 | 1.48 | 1184.00 | 1184.00 | 80000 | 0.00 | 0.00 | 1184.00 | non | contribuable sans revenu | rectification d'un couple à deux revenus, 4 enfants |
      | Cr4 | 2024 | 120000 | 45000 | 6.50 | 7800.00 | 0.00 | 0.00 | 7800.00 | 165000 | 3.37 | 5560.50 | 2239.50 | non | revenus inégaux | rectification d'un couple à deux revenus, 4 enfants |
      | Cr5 | 2024 | 120000 | 45000 | 4.15 | 4980.00 | 0.00 | 0.00 | 4980.00 | 165000 | 1.37 | 2260.50 | 2719.50 | non | revenus inégaux | rectification d'un couple à deux revenus, 5 enfants |
      | Cr0 | 2025 | 31200 | 31199 | 0.17 | 53.00 | 0.00 | 0.00 | 53.00 | 62399 | 0.00 | 0.00 | 53.00 | non | couple sous le seuil du barème | rectification d'un couple à deux revenus, sans enfant |
      | Cr0 | 2025 | 80000 | 0 | 10.76 | 8608.00 | 0.00 | 0.00 | 8608.00 | 80000 | 2.67 | 2136.00 | 6472.00 | non | conjoint sans revenu | rectification d'un couple à deux revenus, sans enfant |
      | Cr0 | 2025 | 0 | 80000 | 0.00 | 0.00 | 10.76 | 8608.00 | 8608.00 | 80000 | 2.67 | 2136.00 | 6472.00 | non | contribuable sans revenu | rectification d'un couple à deux revenus, sans enfant |
      | Cr1 | 2025 | 40200 | 40199 | 0.08 | 32.15 | 0.00 | 0.00 | 32.15 | 80399 | 0.00 | 0.00 | 32.15 | non | couple sous le seuil du barème | rectification d'un couple à deux revenus, 1 enfant |
      | Cr1 | 2025 | 80000 | 0 | 8.06 | 6448.00 | 0.00 | 0.00 | 6448.00 | 80000 | 0.00 | 0.00 | 6448.00 | non | conjoint sans revenu | rectification d'un couple à deux revenus, 1 enfant |
      | Cr1 | 2025 | 0 | 80000 | 0.00 | 0.00 | 8.06 | 6448.00 | 6448.00 | 80000 | 0.00 | 0.00 | 6448.00 | non | contribuable sans revenu | rectification d'un couple à deux revenus, 1 enfant |
      | Cr2 | 2025 | 49200 | 49199 | 0.03 | 14.75 | 0.00 | 0.00 | 14.75 | 98399 | 0.00 | 0.00 | 14.75 | non | couple sous le seuil du barème | rectification d'un couple à deux revenus, 2 enfants |
      | Cr2 | 2025 | 80000 | 0 | 5.45 | 4360.00 | 0.00 | 0.00 | 4360.00 | 80000 | 0.00 | 0.00 | 4360.00 | non | conjoint sans revenu | rectification d'un couple à deux revenus, 2 enfants |
      | Cr2 | 2025 | 0 | 80000 | 0.00 | 0.00 | 5.45 | 4360.00 | 4360.00 | 80000 | 0.00 | 0.00 | 4360.00 | non | contribuable sans revenu | rectification d'un couple à deux revenus, 2 enfants |
      | Cr3 | 2025 | 58800 | 58799 | 0.10 | 58.80 | 0.00 | 0.00 | 58.80 | 117599 | 0.00 | 0.00 | 58.80 | non | couple sous le seuil du barème | rectification d'un couple à deux revenus, 3 enfants |
      | Cr3 | 2025 | 80000 | 0 | 3.07 | 2456.00 | 0.00 | 0.00 | 2456.00 | 80000 | 0.00 | 0.00 | 2456.00 | non | conjoint sans revenu | rectification d'un couple à deux revenus, 3 enfants |
      | Cr3 | 2025 | 0 | 80000 | 0.00 | 0.00 | 3.07 | 2456.00 | 2456.00 | 80000 | 0.00 | 0.00 | 2456.00 | non | contribuable sans revenu | rectification d'un couple à deux revenus, 3 enfants |
      | Cr3 | 2025 | 120000 | 45000 | 7.78 | 9336.00 | 0.00 | 0.00 | 9336.00 | 165000 | 4.97 | 8200.50 | 1135.50 | non | revenus inégaux | rectification d'un couple à deux revenus, 3 enfants |
      | Cr4 | 2025 | 67800 | 67799 | 0.06 | 40.65 | 0.00 | 0.00 | 40.65 | 135599 | 0.00 | 0.00 | 40.65 | non | couple sous le seuil du barème | rectification d'un couple à deux revenus, 4 enfants |
      | Cr4 | 2025 | 80000 | 0 | 1.18 | 944.00 | 0.00 | 0.00 | 944.00 | 80000 | 0.00 | 0.00 | 944.00 | non | conjoint sans revenu | rectification d'un couple à deux revenus, 4 enfants |
      | Cr4 | 2025 | 0 | 80000 | 0.00 | 0.00 | 1.18 | 944.00 | 944.00 | 80000 | 0.00 | 0.00 | 944.00 | non | contribuable sans revenu | rectification d'un couple à deux revenus, 4 enfants |
      | Cr4 | 2025 | 120000 | 45000 | 5.63 | 6756.00 | 0.00 | 0.00 | 6756.00 | 165000 | 2.81 | 4636.50 | 2119.50 | non | revenus inégaux | rectification d'un couple à deux revenus, 4 enfants |
      | Cr5 | 2025 | 120000 | 45000 | 3.54 | 4248.00 | 0.00 | 0.00 | 4248.00 | 165000 | 1.02 | 1683.00 | 2565.00 | non | revenus inégaux | rectification d'un couple à deux revenus, 5 enfants |
      | Cr0 | 2026 | 31200 | 31199 | 0.02 | 6.20 | 0.00 | 0.00 | 6.20 | 62399 | 0.00 | 0.00 | 6.20 | non | couple sous le seuil du barème | rectification d'un couple à deux revenus, sans enfant |
      | Cr0 | 2026 | 80000 | 0 | 10.63 | 8504.00 | 0.00 | 0.00 | 8504.00 | 80000 | 2.49 | 1992.00 | 6512.00 | non | conjoint sans revenu | rectification d'un couple à deux revenus, sans enfant |
      | Cr0 | 2026 | 0 | 80000 | 0.00 | 0.00 | 10.63 | 8504.00 | 8504.00 | 80000 | 2.49 | 1992.00 | 6512.00 | non | contribuable sans revenu | rectification d'un couple à deux revenus, sans enfant |
      | Cr1 | 2026 | 40800 | 40799 | 0.09 | 36.70 | 0.00 | 0.00 | 36.70 | 81599 | 0.00 | 0.00 | 36.70 | non | couple sous le seuil du barème | rectification d'un couple à deux revenus, 1 enfant |
      | Cr1 | 2026 | 80000 | 0 | 7.93 | 6344.00 | 0.00 | 0.00 | 6344.00 | 80000 | 0.00 | 0.00 | 6344.00 | non | conjoint sans revenu | rectification d'un couple à deux revenus, 1 enfant |
      | Cr1 | 2026 | 0 | 80000 | 0.00 | 0.00 | 7.93 | 6344.00 | 6344.00 | 80000 | 0.00 | 0.00 | 6344.00 | non | contribuable sans revenu | rectification d'un couple à deux revenus, 1 enfant |
      | Cr2 | 2026 | 49800 | 49799 | 0.01 | 4.95 | 0.00 | 0.00 | 4.95 | 99599 | 0.00 | 0.00 | 4.95 | non | couple sous le seuil du barème | rectification d'un couple à deux revenus, 2 enfants |
      | Cr2 | 2026 | 80000 | 0 | 5.33 | 4264.00 | 0.00 | 0.00 | 4264.00 | 80000 | 0.00 | 0.00 | 4264.00 | non | conjoint sans revenu | rectification d'un couple à deux revenus, 2 enfants |
      | Cr2 | 2026 | 0 | 80000 | 0.00 | 0.00 | 5.33 | 4264.00 | 4264.00 | 80000 | 0.00 | 0.00 | 4264.00 | non | contribuable sans revenu | rectification d'un couple à deux revenus, 2 enfants |
      | Cr2 | 2026 | 120000 | 45000 | 9.76 | 11712.00 | 0.00 | 0.00 | 11712.00 | 165000 | 7.06 | 11649.00 | 63.00 | non | revenus inégaux | rectification d'un couple à deux revenus, 2 enfants |
      | Cr3 | 2026 | 59400 | 59399 | 0.06 | 35.60 | 0.00 | 0.00 | 35.60 | 118799 | 0.00 | 0.00 | 35.60 | non | couple sous le seuil du barème | rectification d'un couple à deux revenus, 3 enfants |
      | Cr3 | 2026 | 80000 | 0 | 2.96 | 2368.00 | 0.00 | 0.00 | 2368.00 | 80000 | 0.00 | 0.00 | 2368.00 | non | conjoint sans revenu | rectification d'un couple à deux revenus, 3 enfants |
      | Cr3 | 2026 | 0 | 80000 | 0.00 | 0.00 | 2.96 | 2368.00 | 2368.00 | 80000 | 0.00 | 0.00 | 2368.00 | non | contribuable sans revenu | rectification d'un couple à deux revenus, 3 enfants |
      | Cr3 | 2026 | 120000 | 45000 | 7.62 | 9144.00 | 0.00 | 0.00 | 9144.00 | 165000 | 4.71 | 7771.50 | 1372.50 | non | revenus inégaux | rectification d'un couple à deux revenus, 3 enfants |
      | Cr4 | 2026 | 68400 | 68399 | 0.01 | 6.80 | 0.00 | 0.00 | 6.80 | 136799 | 0.00 | 0.00 | 6.80 | non | couple sous le seuil du barème | rectification d'un couple à deux revenus, 4 enfants |
      | Cr4 | 2026 | 80000 | 0 | 1.10 | 880.00 | 0.00 | 0.00 | 880.00 | 80000 | 0.00 | 0.00 | 880.00 | non | conjoint sans revenu | rectification d'un couple à deux revenus, 4 enfants |
      | Cr4 | 2026 | 0 | 80000 | 0.00 | 0.00 | 1.10 | 880.00 | 880.00 | 80000 | 0.00 | 0.00 | 880.00 | non | contribuable sans revenu | rectification d'un couple à deux revenus, 4 enfants |
      | Cr4 | 2026 | 120000 | 45000 | 5.48 | 6576.00 | 0.00 | 0.00 | 6576.00 | 165000 | 2.56 | 4224.00 | 2352.00 | non | revenus inégaux | rectification d'un couple à deux revenus, 4 enfants |
      | Cr5 | 2026 | 120000 | 45000 | 3.39 | 4068.00 | 0.00 | 0.00 | 4068.00 | 165000 | 0.81 | 1336.50 | 2731.50 | non | revenus inégaux | rectification d'un couple à deux revenus, 5 enfants |

    @sans-ecran @ecart-publication
    Exemples: écarts entre le service existant et la publication officielle
      | barème | année | revenu | conjoint | taux contribuable | prélèvement contribuable | taux conjoint | prélèvement conjoint | total couple | revenu cumulé | taux du couple | impôt | remboursement | restant dû | cas | situation |
      | Cr0 | 2024 | 30600 | 30599 | 0.18 | 55.05 | 0.00 | 0.00 | 55.05 | 61199 | 0.00 | 0.00 | 55.05 | non | couple sous le seuil du barème | rectification d'un couple à deux revenus, sans enfant |
      | Cr1 | 2024 | 39600 | 39599 | 0.12 | 47.50 | 0.00 | 0.00 | 47.50 | 79199 | 0.00 | 0.00 | 47.50 | non | couple sous le seuil du barème | rectification d'un couple à deux revenus, 1 enfant |
      | Cr2 | 2024 | 48600 | 48599 | 0.09 | 43.70 | 0.00 | 0.00 | 43.70 | 97199 | 0.00 | 0.00 | 43.70 | non | couple sous le seuil du barème | rectification d'un couple à deux revenus, 2 enfants |
      | Cr3 | 2024 | 57600 | 57599 | 0.06 | 34.55 | 0.00 | 0.00 | 34.55 | 115199 | 0.00 | 0.00 | 34.55 | non | couple sous le seuil du barème | rectification d'un couple à deux revenus, 3 enfants |
      | Cr4 | 2024 | 66600 | 66599 | 0.04 | 26.60 | 0.00 | 0.00 | 26.60 | 133199 | 0.00 | 0.00 | 26.60 | non | couple sous le seuil du barème | rectification d'un couple à deux revenus, 4 enfants |

  Plan du scénario: <barème> <année> - <situation> - <cas> - somme restant due
    Quand je simule la rectification "<barème>" en <année> avec des revenus de <revenu> CHF et <conjoint> CHF pour le conjoint
    Alors le résultat est :
      | taux contribuable        | <taux contribuable> |
      | prélèvement contribuable | <prélèvement contribuable> |
      | taux conjoint            | <taux conjoint> |
      | prélèvement conjoint     | <prélèvement conjoint> |
      | total couple             | <total couple> |
      | revenu pour le taux      | <revenu cumulé> |
      | revenu imposé            | <revenu cumulé> |
      | taux                     | <taux du couple> |
      | impôt                    | <impôt>  |
      | restant dû               | <restant dû> |

    Exemples: couple courant
      | barème | année | revenu | conjoint | taux contribuable | prélèvement contribuable | taux conjoint | prélèvement conjoint | total couple | revenu cumulé | taux du couple | impôt | remboursement | restant dû | cas | situation |
      | Cr0 | 2024 | 95000 | 60000 | 13.65 | 12967.50 | 8.90 | 5340.00 | 18307.50 | 155000 | 12.78 | 19809.00 | non | 1501.50 | couple courant | rectification d'un couple à deux revenus, sans enfant |
      | Cr1 | 2024 | 95000 | 60000 | 10.99 | 10440.50 | 5.50 | 3300.00 | 13740.50 | 155000 | 9.91 | 15360.50 | non | 1620.00 | couple courant | rectification d'un couple à deux revenus, 1 enfant |
      | Cr2 | 2024 | 95000 | 60000 | 8.28 | 7866.00 | 2.62 | 1572.00 | 9438.00 | 155000 | 7.10 | 11005.00 | non | 1567.00 | couple courant | rectification d'un couple à deux revenus, 2 enfants |
      | Cr3 | 2024 | 95000 | 60000 | 5.65 | 5367.50 | 0.53 | 318.00 | 5685.50 | 155000 | 4.41 | 6835.50 | non | 1150.00 | couple courant | rectification d'un couple à deux revenus, 3 enfants |
      | Cr4 | 2024 | 95000 | 60000 | 3.23 | 3068.50 | 0.00 | 0.00 | 3068.50 | 155000 | 2.16 | 3348.00 | non | 279.50 | couple courant | rectification d'un couple à deux revenus, 4 enfants |
      | Cr0 | 2025 | 95000 | 60000 | 12.12 | 11514.00 | 7.81 | 4686.00 | 16200.00 | 155000 | 11.28 | 17484.00 | non | 1284.00 | couple courant | rectification d'un couple à deux revenus, sans enfant |
      | Cr1 | 2025 | 95000 | 60000 | 9.71 | 9224.50 | 4.77 | 2862.00 | 12086.50 | 155000 | 8.68 | 13454.00 | non | 1367.50 | couple courant | rectification d'un couple à deux revenus, 1 enfant |
      | Cr2 | 2025 | 95000 | 60000 | 7.27 | 6906.50 | 2.18 | 1308.00 | 8214.50 | 155000 | 6.13 | 9501.50 | non | 1287.00 | couple courant | rectification d'un couple à deux revenus, 2 enfants |
      | Cr3 | 2025 | 95000 | 60000 | 4.90 | 4655.00 | 0.31 | 186.00 | 4841.00 | 155000 | 3.73 | 5781.50 | non | 940.50 | couple courant | rectification d'un couple à deux revenus, 3 enfants |
      | Cr4 | 2025 | 95000 | 60000 | 2.74 | 2603.00 | 0.00 | 0.00 | 2603.00 | 155000 | 1.72 | 2666.00 | non | 63.00 | couple courant | rectification d'un couple à deux revenus, 4 enfants |
      | Cr0 | 2026 | 95000 | 60000 | 11.98 | 11381.00 | 7.60 | 4560.00 | 15941.00 | 155000 | 11.03 | 17096.50 | non | 1155.50 | couple courant | rectification d'un couple à deux revenus, sans enfant |
      | Cr1 | 2026 | 95000 | 60000 | 9.57 | 9091.50 | 4.56 | 2736.00 | 11827.50 | 155000 | 8.41 | 13035.50 | non | 1208.00 | couple courant | rectification d'un couple à deux revenus, 1 enfant |
      | Cr2 | 2026 | 95000 | 60000 | 7.13 | 6773.50 | 2.00 | 1200.00 | 7973.50 | 155000 | 5.86 | 9083.00 | non | 1109.50 | couple courant | rectification d'un couple à deux revenus, 2 enfants |
      | Cr3 | 2026 | 95000 | 60000 | 4.77 | 4531.50 | 0.17 | 102.00 | 4633.50 | 155000 | 3.47 | 5378.50 | non | 745.00 | couple courant | rectification d'un couple à deux revenus, 3 enfants |

    @sans-ecran
    Exemples: situations limites
      | barème | année | revenu | conjoint | taux contribuable | prélèvement contribuable | taux conjoint | prélèvement conjoint | total couple | revenu cumulé | taux du couple | impôt | remboursement | restant dû | cas | situation |
      | Cr0 | 2024 | 0 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0 | 0.00 | 0.00 | non | 0.00 | revenus nuls | rectification d'un couple à deux revenus, sans enfant |
      | Cr0 | 2024 | 30600 | 30600 | 0.18 | 55.05 | 0.18 | 55.05 | 110.10 | 61200 | 0.18 | 110.15 | non | 0.05 | couple au seuil du barème | rectification d'un couple à deux revenus, sans enfant |
      | Cr0 | 2024 | 120000 | 45000 | 15.77 | 18924.00 | 4.86 | 2187.00 | 21111.00 | 165000 | 13.76 | 22704.00 | non | 1593.00 | revenus inégaux | rectification d'un couple à deux revenus, sans enfant |
      | Cr0 | 2024 | 250000 | 250000 | 23.95 | 59875.00 | 23.95 | 59875.00 | 119750.00 | 500000 | 28.84 | 144200.00 | non | 24450.00 | revenus égaux élevés | rectification d'un couple à deux revenus, sans enfant |
      | Cr0 | 2024 | 99999999 | 99999999 | 42.20 | 42199999.55 | 42.20 | 42199999.55 | 84399999.10 | 199999998 | 42.20 | 84399999.15 | non | 0.05 | plafond de saisie | rectification d'un couple à deux revenus, sans enfant |
      | Cr1 | 2024 | 0 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0 | 0.00 | 0.00 | non | 0.00 | revenus nuls | rectification d'un couple à deux revenus, 1 enfant |
      | Cr1 | 2024 | 39600 | 39600 | 0.12 | 47.50 | 0.12 | 47.50 | 95.00 | 79200 | 0.12 | 95.00 | non | 0.00 | couple au seuil du barème | rectification d'un couple à deux revenus, 1 enfant |
      | Cr1 | 2024 | 120000 | 45000 | 13.52 | 16224.00 | 1.55 | 697.50 | 16921.50 | 165000 | 11.12 | 18348.00 | non | 1426.50 | revenus inégaux | rectification d'un couple à deux revenus, 1 enfant |
      | Cr1 | 2024 | 250000 | 250000 | 22.66 | 56650.00 | 22.66 | 56650.00 | 113300.00 | 500000 | 28.05 | 140250.00 | non | 26950.00 | revenus égaux élevés | rectification d'un couple à deux revenus, 1 enfant |
      | Cr1 | 2024 | 99999999 | 99999999 | 42.20 | 42199999.55 | 42.20 | 42199999.55 | 84399999.10 | 199999998 | 42.20 | 84399999.15 | non | 0.05 | plafond de saisie | rectification d'un couple à deux revenus, 1 enfant |
      | Cr2 | 2024 | 0 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0 | 0.00 | 0.00 | non | 0.00 | revenus nuls | rectification d'un couple à deux revenus, 2 enfants |
      | Cr2 | 2024 | 48600 | 48600 | 0.09 | 43.70 | 0.09 | 43.70 | 87.40 | 97200 | 0.09 | 87.45 | non | 0.05 | couple au seuil du barème | rectification d'un couple à deux revenus, 2 enfants |
      | Cr2 | 2024 | 120000 | 45000 | 11.23 | 13476.00 | 0.00 | 0.00 | 13476.00 | 165000 | 8.44 | 13926.00 | non | 450.00 | revenus inégaux | rectification d'un couple à deux revenus, 2 enfants |
      | Cr2 | 2024 | 250000 | 250000 | 21.37 | 53425.00 | 21.37 | 53425.00 | 106850.00 | 500000 | 27.26 | 136300.00 | non | 29450.00 | revenus égaux élevés | rectification d'un couple à deux revenus, 2 enfants |
      | Cr2 | 2024 | 99999999 | 99999999 | 42.20 | 42199999.55 | 42.20 | 42199999.55 | 84399999.10 | 199999998 | 42.20 | 84399999.15 | non | 0.05 | plafond de saisie | rectification d'un couple à deux revenus, 2 enfants |
      | Cr3 | 2024 | 0 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0 | 0.00 | 0.00 | non | 0.00 | revenus nuls | rectification d'un couple à deux revenus, 3 enfants |
      | Cr3 | 2024 | 57600 | 57600 | 0.06 | 34.55 | 0.06 | 34.55 | 69.10 | 115200 | 0.06 | 69.10 | non | 0.00 | couple au seuil du barème | rectification d'un couple à deux revenus, 3 enfants |
      | Cr3 | 2024 | 250000 | 250000 | 20.06 | 50150.00 | 20.06 | 50150.00 | 100300.00 | 500000 | 26.47 | 132350.00 | non | 32050.00 | revenus égaux élevés | rectification d'un couple à deux revenus, 3 enfants |
      | Cr3 | 2024 | 99999999 | 99999999 | 42.19 | 42189999.55 | 42.19 | 42189999.55 | 84379999.10 | 199999998 | 42.19 | 84379999.15 | non | 0.05 | plafond de saisie | rectification d'un couple à deux revenus, 3 enfants |
      | Cr4 | 2024 | 0 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0 | 0.00 | 0.00 | non | 0.00 | revenus nuls | rectification d'un couple à deux revenus, 4 enfants |
      | Cr4 | 2024 | 66600 | 66600 | 0.04 | 26.60 | 0.04 | 26.60 | 53.20 | 133200 | 0.04 | 53.25 | non | 0.05 | couple au seuil du barème | rectification d'un couple à deux revenus, 4 enfants |
      | Cr4 | 2024 | 250000 | 250000 | 18.71 | 46775.00 | 18.71 | 46775.00 | 93550.00 | 500000 | 25.68 | 128400.00 | non | 34850.00 | revenus égaux élevés | rectification d'un couple à deux revenus, 4 enfants |
      | Cr4 | 2024 | 99999999 | 99999999 | 42.19 | 42189999.55 | 42.19 | 42189999.55 | 84379999.10 | 199999998 | 42.19 | 84379999.15 | non | 0.05 | plafond de saisie | rectification d'un couple à deux revenus, 4 enfants |
      | Cr5 | 2024 | 0 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0 | 0.00 | 0.00 | non | 0.00 | revenus nuls | rectification d'un couple à deux revenus, 5 enfants |
      | Cr5 | 2024 | 75450 | 75449 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 150899 | 0.00 | 0.00 | non | 0.00 | couple sous le seuil du barème | rectification d'un couple à deux revenus, 5 enfants |
      | Cr5 | 2024 | 75450 | 75450 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 150900 | 0.02 | 30.15 | non | 30.15 | couple au seuil du barème | rectification d'un couple à deux revenus, 5 enfants |
      | Cr5 | 2024 | 80000 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 80000 | 0.00 | 0.00 | non | 0.00 | conjoint sans revenu | rectification d'un couple à deux revenus, 5 enfants |
      | Cr5 | 2024 | 0 | 80000 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 80000 | 0.00 | 0.00 | non | 0.00 | contribuable sans revenu | rectification d'un couple à deux revenus, 5 enfants |
      | Cr5 | 2024 | 250000 | 250000 | 17.34 | 43350.00 | 17.34 | 43350.00 | 86700.00 | 500000 | 24.89 | 124450.00 | non | 37750.00 | revenus égaux élevés | rectification d'un couple à deux revenus, 5 enfants |
      | Cr5 | 2024 | 99999999 | 99999999 | 42.19 | 42189999.55 | 42.19 | 42189999.55 | 84379999.10 | 199999998 | 42.19 | 84379999.15 | non | 0.05 | plafond de saisie | rectification d'un couple à deux revenus, 5 enfants |
      | Cr0 | 2025 | 0 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0 | 0.00 | 0.00 | non | 0.00 | revenus nuls | rectification d'un couple à deux revenus, sans enfant |
      | Cr0 | 2025 | 31200 | 31200 | 0.17 | 53.00 | 0.17 | 53.00 | 106.00 | 62400 | 0.17 | 106.05 | non | 0.05 | couple au seuil du barème | rectification d'un couple à deux revenus, sans enfant |
      | Cr0 | 2025 | 120000 | 45000 | 14.05 | 16860.00 | 4.22 | 1899.00 | 18759.00 | 165000 | 12.17 | 20080.50 | non | 1321.50 | revenus inégaux | rectification d'un couple à deux revenus, sans enfant |
      | Cr0 | 2025 | 250000 | 250000 | 22.03 | 55075.00 | 22.03 | 55075.00 | 110150.00 | 500000 | 27.03 | 135150.00 | non | 25000.00 | revenus égaux élevés | rectification d'un couple à deux revenus, sans enfant |
      | Cr0 | 2025 | 99999999 | 99999999 | 40.54 | 40539999.55 | 40.54 | 40539999.55 | 81079999.10 | 199999998 | 40.54 | 81079999.15 | non | 0.05 | plafond de saisie | rectification d'un couple à deux revenus, sans enfant |
      | Cr1 | 2025 | 0 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0 | 0.00 | 0.00 | non | 0.00 | revenus nuls | rectification d'un couple à deux revenus, 1 enfant |
      | Cr1 | 2025 | 40200 | 40200 | 0.08 | 32.15 | 0.08 | 32.15 | 64.30 | 80400 | 0.08 | 64.30 | non | 0.00 | couple au seuil du barème | rectification d'un couple à deux revenus, 1 enfant |
      | Cr1 | 2025 | 120000 | 45000 | 12.00 | 14400.00 | 1.22 | 549.00 | 14949.00 | 165000 | 9.77 | 16120.50 | non | 1171.50 | revenus inégaux | rectification d'un couple à deux revenus, 1 enfant |
      | Cr1 | 2025 | 250000 | 250000 | 20.79 | 51975.00 | 20.79 | 51975.00 | 103950.00 | 500000 | 26.27 | 131350.00 | non | 27400.00 | revenus égaux élevés | rectification d'un couple à deux revenus, 1 enfant |
      | Cr1 | 2025 | 99999999 | 99999999 | 40.53 | 40529999.55 | 40.53 | 40529999.55 | 81059999.10 | 199999998 | 40.53 | 81059999.15 | non | 0.05 | plafond de saisie | rectification d'un couple à deux revenus, 1 enfant |
      | Cr2 | 2025 | 0 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0 | 0.00 | 0.00 | non | 0.00 | revenus nuls | rectification d'un couple à deux revenus, 2 enfants |
      | Cr2 | 2025 | 49200 | 49200 | 0.03 | 14.75 | 0.03 | 14.75 | 29.50 | 98400 | 0.03 | 29.50 | non | 0.00 | couple au seuil du barème | rectification d'un couple à deux revenus, 2 enfants |
      | Cr2 | 2025 | 120000 | 45000 | 9.92 | 11904.00 | 0.00 | 0.00 | 11904.00 | 165000 | 7.33 | 12094.50 | non | 190.50 | revenus inégaux | rectification d'un couple à deux revenus, 2 enfants |
      | Cr2 | 2025 | 250000 | 250000 | 19.56 | 48900.00 | 19.56 | 48900.00 | 97800.00 | 500000 | 25.50 | 127500.00 | non | 29700.00 | revenus égaux élevés | rectification d'un couple à deux revenus, 2 enfants |
      | Cr2 | 2025 | 99999999 | 99999999 | 40.53 | 40529999.55 | 40.53 | 40529999.55 | 81059999.10 | 199999998 | 40.53 | 81059999.15 | non | 0.05 | plafond de saisie | rectification d'un couple à deux revenus, 2 enfants |
      | Cr3 | 2025 | 0 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0 | 0.00 | 0.00 | non | 0.00 | revenus nuls | rectification d'un couple à deux revenus, 3 enfants |
      | Cr3 | 2025 | 58800 | 58800 | 0.10 | 58.80 | 0.10 | 58.80 | 117.60 | 117600 | 0.10 | 117.60 | non | 0.00 | couple au seuil du barème | rectification d'un couple à deux revenus, 3 enfants |
      | Cr3 | 2025 | 250000 | 250000 | 18.30 | 45750.00 | 18.30 | 45750.00 | 91500.00 | 500000 | 24.73 | 123650.00 | non | 32150.00 | revenus égaux élevés | rectification d'un couple à deux revenus, 3 enfants |
      | Cr3 | 2025 | 99999999 | 99999999 | 40.53 | 40529999.55 | 40.53 | 40529999.55 | 81059999.10 | 199999998 | 40.53 | 81059999.15 | non | 0.05 | plafond de saisie | rectification d'un couple à deux revenus, 3 enfants |
      | Cr4 | 2025 | 0 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0 | 0.00 | 0.00 | non | 0.00 | revenus nuls | rectification d'un couple à deux revenus, 4 enfants |
      | Cr4 | 2025 | 67800 | 67800 | 0.06 | 40.65 | 0.06 | 40.65 | 81.30 | 135600 | 0.06 | 81.35 | non | 0.05 | couple au seuil du barème | rectification d'un couple à deux revenus, 4 enfants |
      | Cr4 | 2025 | 250000 | 250000 | 17.01 | 42525.00 | 17.01 | 42525.00 | 85050.00 | 500000 | 23.95 | 119750.00 | non | 34700.00 | revenus égaux élevés | rectification d'un couple à deux revenus, 4 enfants |
      | Cr4 | 2025 | 99999999 | 99999999 | 40.53 | 40529999.55 | 40.53 | 40529999.55 | 81059999.10 | 199999998 | 40.53 | 81059999.15 | non | 0.05 | plafond de saisie | rectification d'un couple à deux revenus, 4 enfants |
      | Cr5 | 2025 | 0 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0 | 0.00 | 0.00 | non | 0.00 | revenus nuls | rectification d'un couple à deux revenus, 5 enfants |
      | Cr5 | 2025 | 76650 | 76649 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 153299 | 0.00 | 0.00 | non | 0.00 | couple sous le seuil du barème | rectification d'un couple à deux revenus, 5 enfants |
      | Cr5 | 2025 | 76650 | 76650 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 153300 | 0.02 | 30.65 | non | 30.65 | couple au seuil du barème | rectification d'un couple à deux revenus, 5 enfants |
      | Cr5 | 2025 | 80000 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 80000 | 0.00 | 0.00 | non | 0.00 | conjoint sans revenu | rectification d'un couple à deux revenus, 5 enfants |
      | Cr5 | 2025 | 0 | 80000 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 80000 | 0.00 | 0.00 | non | 0.00 | contribuable sans revenu | rectification d'un couple à deux revenus, 5 enfants |
      | Cr5 | 2025 | 250000 | 250000 | 15.69 | 39225.00 | 15.69 | 39225.00 | 78450.00 | 500000 | 23.17 | 115850.00 | non | 37400.00 | revenus égaux élevés | rectification d'un couple à deux revenus, 5 enfants |
      | Cr5 | 2025 | 99999999 | 99999999 | 40.52 | 40519999.55 | 40.52 | 40519999.55 | 81039999.10 | 199999998 | 40.52 | 81039999.15 | non | 0.05 | plafond de saisie | rectification d'un couple à deux revenus, 5 enfants |
      | Cr0 | 2026 | 0 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0 | 0.00 | 0.00 | non | 0.00 | revenus nuls | rectification d'un couple à deux revenus, sans enfant |
      | Cr0 | 2026 | 31200 | 31200 | 0.02 | 6.20 | 0.02 | 6.20 | 12.40 | 62400 | 0.02 | 12.45 | non | 0.05 | couple au seuil du barème | rectification d'un couple à deux revenus, sans enfant |
      | Cr0 | 2026 | 120000 | 45000 | 13.90 | 16680.00 | 4.02 | 1809.00 | 18489.00 | 165000 | 11.93 | 19684.50 | non | 1195.50 | revenus inégaux | rectification d'un couple à deux revenus, sans enfant |
      | Cr0 | 2026 | 250000 | 250000 | 21.81 | 54525.00 | 21.81 | 54525.00 | 109050.00 | 500000 | 26.77 | 133850.00 | non | 24800.00 | revenus égaux élevés | rectification d'un couple à deux revenus, sans enfant |
      | Cr0 | 2026 | 99999999 | 99999999 | 40.49 | 40489999.55 | 40.49 | 40489999.55 | 80979999.10 | 199999998 | 40.49 | 80979999.15 | non | 0.05 | plafond de saisie | rectification d'un couple à deux revenus, sans enfant |
      | Cr1 | 2026 | 0 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0 | 0.00 | 0.00 | non | 0.00 | revenus nuls | rectification d'un couple à deux revenus, 1 enfant |
      | Cr1 | 2026 | 40800 | 40800 | 0.09 | 36.70 | 0.09 | 36.70 | 73.40 | 81600 | 0.09 | 73.40 | non | 0.00 | couple au seuil du barème | rectification d'un couple à deux revenus, 1 enfant |
      | Cr1 | 2026 | 120000 | 45000 | 11.84 | 14208.00 | 1.07 | 481.50 | 14689.50 | 165000 | 9.51 | 15691.50 | non | 1002.00 | revenus inégaux | rectification d'un couple à deux revenus, 1 enfant |
      | Cr1 | 2026 | 250000 | 250000 | 20.58 | 51450.00 | 20.58 | 51450.00 | 102900.00 | 500000 | 26.00 | 130000.00 | non | 27100.00 | revenus égaux élevés | rectification d'un couple à deux revenus, 1 enfant |
      | Cr1 | 2026 | 99999999 | 99999999 | 40.49 | 40489999.55 | 40.49 | 40489999.55 | 80979999.10 | 199999998 | 40.49 | 80979999.15 | non | 0.05 | plafond de saisie | rectification d'un couple à deux revenus, 1 enfant |
      | Cr2 | 2026 | 0 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0 | 0.00 | 0.00 | non | 0.00 | revenus nuls | rectification d'un couple à deux revenus, 2 enfants |
      | Cr2 | 2026 | 49800 | 49800 | 0.01 | 4.95 | 0.01 | 4.95 | 9.90 | 99600 | 0.01 | 9.95 | non | 0.05 | couple au seuil du barème | rectification d'un couple à deux revenus, 2 enfants |
      | Cr2 | 2026 | 250000 | 250000 | 19.34 | 48350.00 | 19.34 | 48350.00 | 96700.00 | 500000 | 25.23 | 126150.00 | non | 29450.00 | revenus égaux élevés | rectification d'un couple à deux revenus, 2 enfants |
      | Cr2 | 2026 | 99999999 | 99999999 | 40.49 | 40489999.55 | 40.49 | 40489999.55 | 80979999.10 | 199999998 | 40.49 | 80979999.15 | non | 0.05 | plafond de saisie | rectification d'un couple à deux revenus, 2 enfants |
      | Cr3 | 2026 | 0 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0 | 0.00 | 0.00 | non | 0.00 | revenus nuls | rectification d'un couple à deux revenus, 3 enfants |
      | Cr3 | 2026 | 59400 | 59400 | 0.06 | 35.60 | 0.06 | 35.60 | 71.20 | 118800 | 0.06 | 71.25 | non | 0.05 | couple au seuil du barème | rectification d'un couple à deux revenus, 3 enfants |
      | Cr3 | 2026 | 250000 | 250000 | 18.08 | 45200.00 | 18.08 | 45200.00 | 90400.00 | 500000 | 24.46 | 122300.00 | non | 31900.00 | revenus égaux élevés | rectification d'un couple à deux revenus, 3 enfants |
      | Cr3 | 2026 | 99999999 | 99999999 | 40.49 | 40489999.55 | 40.49 | 40489999.55 | 80979999.10 | 199999998 | 40.49 | 80979999.15 | non | 0.05 | plafond de saisie | rectification d'un couple à deux revenus, 3 enfants |
      | Cr4 | 2026 | 0 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0 | 0.00 | 0.00 | non | 0.00 | revenus nuls | rectification d'un couple à deux revenus, 4 enfants |
      | Cr4 | 2026 | 68400 | 68400 | 0.01 | 6.80 | 0.01 | 6.80 | 13.60 | 136800 | 0.01 | 13.65 | non | 0.05 | couple au seuil du barème | rectification d'un couple à deux revenus, 4 enfants |
      | Cr4 | 2026 | 250000 | 250000 | 16.78 | 41950.00 | 16.78 | 41950.00 | 83900.00 | 500000 | 23.68 | 118400.00 | non | 34500.00 | revenus égaux élevés | rectification d'un couple à deux revenus, 4 enfants |
      | Cr4 | 2026 | 99999999 | 99999999 | 40.48 | 40479999.55 | 40.48 | 40479999.55 | 80959999.10 | 199999998 | 40.48 | 80959999.15 | non | 0.05 | plafond de saisie | rectification d'un couple à deux revenus, 4 enfants |
      | Cr5 | 2026 | 0 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 0 | 0.00 | 0.00 | non | 0.00 | revenus nuls | rectification d'un couple à deux revenus, 5 enfants |
      | Cr5 | 2026 | 77850 | 77849 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 155699 | 0.00 | 0.00 | non | 0.00 | couple sous le seuil du barème | rectification d'un couple à deux revenus, 5 enfants |
      | Cr5 | 2026 | 77850 | 77850 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 155700 | 0.05 | 77.85 | non | 77.85 | couple au seuil du barème | rectification d'un couple à deux revenus, 5 enfants |
      | Cr5 | 2026 | 80000 | 0 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 80000 | 0.00 | 0.00 | non | 0.00 | conjoint sans revenu | rectification d'un couple à deux revenus, 5 enfants |
      | Cr5 | 2026 | 0 | 80000 | 0.00 | 0.00 | 0.00 | 0.00 | 0.00 | 80000 | 0.00 | 0.00 | non | 0.00 | contribuable sans revenu | rectification d'un couple à deux revenus, 5 enfants |
      | Cr5 | 2026 | 250000 | 250000 | 15.45 | 38625.00 | 15.45 | 38625.00 | 77250.00 | 500000 | 22.89 | 114450.00 | non | 37200.00 | revenus égaux élevés | rectification d'un couple à deux revenus, 5 enfants |
      | Cr5 | 2026 | 99999999 | 99999999 | 40.48 | 40479999.55 | 40.48 | 40479999.55 | 80959999.10 | 199999998 | 40.48 | 80959999.15 | non | 0.05 | plafond de saisie | rectification d'un couple à deux revenus, 5 enfants |
