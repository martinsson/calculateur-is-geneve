# language: fr
# FICHIER GÉNÉRÉ par tools/generer-exemples.ts : ne pas modifier à la main.
Fonctionnalité: Taux et impôt prélevés sur le salaire (barèmes A, B, C et H, voir docs/glossaire.md)
  Oracle : fichiers ASCII officiels de l'AFC. Le revenu annuel est ramené au mois pour trouver
  la tranche, et l'impôt (revenu × taux) est tronqué au multiple de 5 centimes inférieur.

  Plan du scénario: <barème> <année> - <situation> - <cas>
    Quand je simule le barème "<barème>" en <année> avec un revenu de <revenu> CHF
    Alors le résultat est :
      | revenu imposé | <revenu> |
      | taux          | <taux>   |
      | impôt         | <impôt>  |

    Exemples: chaque barème pour un revenu courant
      | barème | année | revenu | taux | impôt | cas | situation |
      | A0 | 2024 | 95000 | 14.73 | 13993.50 | revenu courant | personne seule sans enfant |
      | A1 | 2024 | 95000 | 10.32 | 9804.00 | revenu courant | personne seule versant une pension, 1 charge |
      | A2 | 2024 | 95000 | 5.94 | 5643.00 | revenu courant | personne seule versant une pension, 2 charges |
      | A3 | 2024 | 95000 | 2.14 | 2033.00 | revenu courant | personne seule versant une pension, 3 charges |
      | A4 | 2024 | 95000 | 0.27 | 256.50 | revenu courant | personne seule versant une pension, 4 charges |
      | A5 | 2024 | 95000 | 0.18 | 171.00 | revenu courant | personne seule versant une pension, 5 charges |
      | B0 | 2024 | 95000 | 6.34 | 6023.00 | revenu courant | couple à un revenu, sans enfant |
      | B1 | 2024 | 95000 | 2.61 | 2479.50 | revenu courant | couple à un revenu, 1 enfant |
      | B2 | 2024 | 95000 | 0.01 | 9.50 | revenu courant | couple à un revenu, 2 enfants |
      | B3 | 2024 | 95000 | 0.00 | 0.00 | revenu courant | couple à un revenu, 3 enfants |
      | B4 | 2024 | 95000 | 0.00 | 0.00 | revenu courant | couple à un revenu, 4 enfants |
      | B5 | 2024 | 95000 | 0.00 | 0.00 | revenu courant | couple à un revenu, 5 enfants |
      | C0 | 2024 | 95000 | 13.65 | 12967.50 | revenu courant | couple à deux revenus, sans enfant |
      | C1 | 2024 | 95000 | 10.99 | 10440.50 | revenu courant | couple à deux revenus, 1 enfant |
      | C2 | 2024 | 95000 | 8.28 | 7866.00 | revenu courant | couple à deux revenus, 2 enfants |
      | C3 | 2024 | 95000 | 5.65 | 5367.50 | revenu courant | couple à deux revenus, 3 enfants |
      | C4 | 2024 | 95000 | 3.23 | 3068.50 | revenu courant | couple à deux revenus, 4 enfants |
      | C5 | 2024 | 95000 | 1.25 | 1187.50 | revenu courant | couple à deux revenus, 5 enfants |
      | H0 | 2024 | 95000 | 8.02 | 7619.00 | revenu courant | famille monoparentale, sans enfant |
      | H1 | 2024 | 95000 | 4.08 | 3876.00 | revenu courant | famille monoparentale, 1 enfant |
      | H2 | 2024 | 95000 | 0.97 | 921.50 | revenu courant | famille monoparentale, 2 enfants |
      | H3 | 2024 | 95000 | 0.00 | 0.00 | revenu courant | famille monoparentale, 3 enfants |
      | H4 | 2024 | 95000 | 0.00 | 0.00 | revenu courant | famille monoparentale, 4 enfants |
      | H5 | 2024 | 95000 | 0.00 | 0.00 | revenu courant | famille monoparentale, 5 enfants |
      | A0 | 2025 | 95000 | 13.03 | 12378.50 | revenu courant | personne seule sans enfant |
      | A1 | 2025 | 95000 | 9.06 | 8607.00 | revenu courant | personne seule versant une pension, 1 charge |
      | A2 | 2025 | 95000 | 5.14 | 4883.00 | revenu courant | personne seule versant une pension, 2 charges |
      | A3 | 2025 | 95000 | 1.75 | 1662.50 | revenu courant | personne seule versant une pension, 3 charges |
      | A4 | 2025 | 95000 | 0.24 | 228.00 | revenu courant | personne seule versant une pension, 4 charges |
      | A5 | 2025 | 95000 | 0.17 | 161.50 | revenu courant | personne seule versant une pension, 5 charges |
      | B0 | 2025 | 95000 | 5.60 | 5320.00 | revenu courant | couple à un revenu, sans enfant |
      | B1 | 2025 | 95000 | 2.16 | 2052.00 | revenu courant | couple à un revenu, 1 enfant |
      | B2 | 2025 | 95000 | 0.00 | 0.00 | revenu courant | couple à un revenu, 2 enfants |
      | B3 | 2025 | 95000 | 0.00 | 0.00 | revenu courant | couple à un revenu, 3 enfants |
      | B4 | 2025 | 95000 | 0.00 | 0.00 | revenu courant | couple à un revenu, 4 enfants |
      | B5 | 2025 | 95000 | 0.00 | 0.00 | revenu courant | couple à un revenu, 5 enfants |
      | C0 | 2025 | 95000 | 12.12 | 11514.00 | revenu courant | couple à deux revenus, sans enfant |
      | C1 | 2025 | 95000 | 9.71 | 9224.50 | revenu courant | couple à deux revenus, 1 enfant |
      | C2 | 2025 | 95000 | 7.27 | 6906.50 | revenu courant | couple à deux revenus, 2 enfants |
      | C3 | 2025 | 95000 | 4.90 | 4655.00 | revenu courant | couple à deux revenus, 3 enfants |
      | C4 | 2025 | 95000 | 2.74 | 2603.00 | revenu courant | couple à deux revenus, 4 enfants |
      | C5 | 2025 | 95000 | 0.96 | 912.00 | revenu courant | couple à deux revenus, 5 enfants |
      | H0 | 2025 | 95000 | 7.15 | 6792.50 | revenu courant | famille monoparentale, sans enfant |
      | H1 | 2025 | 95000 | 3.53 | 3353.50 | revenu courant | famille monoparentale, 1 enfant |
      | H2 | 2025 | 95000 | 0.74 | 703.00 | revenu courant | famille monoparentale, 2 enfants |
      | H3 | 2025 | 95000 | 0.00 | 0.00 | revenu courant | famille monoparentale, 3 enfants |
      | H4 | 2025 | 95000 | 0.00 | 0.00 | revenu courant | famille monoparentale, 4 enfants |
      | H5 | 2025 | 95000 | 0.00 | 0.00 | revenu courant | famille monoparentale, 5 enfants |
      | A0 | 2026 | 95000 | 12.83 | 12188.50 | revenu courant | personne seule sans enfant |
      | A1 | 2026 | 95000 | 8.84 | 8398.00 | revenu courant | personne seule versant une pension, 1 charge |
      | A2 | 2026 | 95000 | 4.92 | 4674.00 | revenu courant | personne seule versant une pension, 2 charges |
      | A3 | 2026 | 95000 | 1.57 | 1491.50 | revenu courant | personne seule versant une pension, 3 charges |
      | A4 | 2026 | 95000 | 0.24 | 228.00 | revenu courant | personne seule versant une pension, 4 charges |
      | A5 | 2026 | 95000 | 0.17 | 161.50 | revenu courant | personne seule versant une pension, 5 charges |
      | B0 | 2026 | 95000 | 5.40 | 5130.00 | revenu courant | couple à un revenu, sans enfant |
      | B1 | 2026 | 95000 | 1.98 | 1881.00 | revenu courant | couple à un revenu, 1 enfant |
      | B2 | 2026 | 95000 | 0.00 | 0.00 | revenu courant | couple à un revenu, 2 enfants |
      | B3 | 2026 | 95000 | 0.00 | 0.00 | revenu courant | couple à un revenu, 3 enfants |
      | B4 | 2026 | 95000 | 0.00 | 0.00 | revenu courant | couple à un revenu, 4 enfants |
      | B5 | 2026 | 95000 | 0.00 | 0.00 | revenu courant | couple à un revenu, 5 enfants |
      | C0 | 2026 | 95000 | 11.98 | 11381.00 | revenu courant | couple à deux revenus, sans enfant |
      | C1 | 2026 | 95000 | 9.57 | 9091.50 | revenu courant | couple à deux revenus, 1 enfant |
      | C2 | 2026 | 95000 | 7.13 | 6773.50 | revenu courant | couple à deux revenus, 2 enfants |
      | C3 | 2026 | 95000 | 4.77 | 4531.50 | revenu courant | couple à deux revenus, 3 enfants |
      | C4 | 2026 | 95000 | 2.62 | 2489.00 | revenu courant | couple à deux revenus, 4 enfants |
      | C5 | 2026 | 95000 | 0.87 | 826.50 | revenu courant | couple à deux revenus, 5 enfants |
      | H0 | 2026 | 95000 | 6.97 | 6621.50 | revenu courant | famille monoparentale, sans enfant |
      | H1 | 2026 | 95000 | 3.36 | 3192.00 | revenu courant | famille monoparentale, 1 enfant |
      | H2 | 2026 | 95000 | 0.61 | 579.50 | revenu courant | famille monoparentale, 2 enfants |
      | H3 | 2026 | 95000 | 0.00 | 0.00 | revenu courant | famille monoparentale, 3 enfants |
      | H4 | 2026 | 95000 | 0.00 | 0.00 | revenu courant | famille monoparentale, 4 enfants |
      | H5 | 2026 | 95000 | 0.00 | 0.00 | revenu courant | famille monoparentale, 5 enfants |

    @sans-ecran
    Exemples: valeurs limites de chaque barème
      | barème | année | revenu | taux | impôt | cas | situation |
      | A0 | 2024 | 0 | 0.00 | 0.00 | revenu nul | personne seule sans enfant |
      | A0 | 2024 | 28799 | 0.00 | 0.00 | dernier franc sans impôt | personne seule sans enfant |
      | A0 | 2024 | 28800 | 0.09 | 25.90 | premier franc imposé | personne seule sans enfant |
      | A0 | 2024 | 798600 | 35.57 | 284062.00 | bas de tranche médiane | personne seule sans enfant |
      | A0 | 2024 | 800999 | 35.57 | 284915.30 | haut de tranche médiane | personne seule sans enfant |
      | A0 | 2024 | 98106600 | 42.23 | 41430417.15 | bas de dernière tranche | personne seule sans enfant |
      | A0 | 2024 | 99999999 | 42.23 | 42229999.55 | plafond de saisie | personne seule sans enfant |
      | A1 | 2024 | 0 | 0.00 | 0.00 | revenu nul | personne seule versant une pension, 1 charge |
      | A1 | 2024 | 37799 | 0.00 | 0.00 | dernier franc sans impôt | personne seule versant une pension, 1 charge |
      | A1 | 2024 | 37800 | 0.07 | 26.45 | premier franc imposé | personne seule versant une pension, 1 charge |
      | A1 | 2024 | 815400 | 34.94 | 284900.75 | bas de tranche médiane | personne seule versant une pension, 1 charge |
      | A1 | 2024 | 817799 | 34.94 | 285738.95 | haut de tranche médiane | personne seule versant une pension, 1 charge |
      | A1 | 2024 | 98106600 | 42.22 | 41420606.50 | bas de dernière tranche | personne seule versant une pension, 1 charge |
      | A1 | 2024 | 99999999 | 42.22 | 42219999.55 | plafond de saisie | personne seule versant une pension, 1 charge |
      | A2 | 2024 | 0 | 0.00 | 0.00 | revenu nul | personne seule versant une pension, 2 charges |
      | A2 | 2024 | 46799 | 0.00 | 0.00 | dernier franc sans impôt | personne seule versant une pension, 2 charges |
      | A2 | 2024 | 46800 | 0.06 | 28.05 | premier franc imposé | personne seule versant une pension, 2 charges |
      | A2 | 2024 | 834600 | 34.37 | 286852.00 | bas de tranche médiane | personne seule versant une pension, 2 charges |
      | A2 | 2024 | 836999 | 34.37 | 287676.55 | haut de tranche médiane | personne seule versant une pension, 2 charges |
      | A2 | 2024 | 98106600 | 42.22 | 41420606.50 | bas de dernière tranche | personne seule versant une pension, 2 charges |
      | A2 | 2024 | 99999999 | 42.22 | 42219999.55 | plafond de saisie | personne seule versant une pension, 2 charges |
      | A3 | 2024 | 0 | 0.00 | 0.00 | revenu nul | personne seule versant une pension, 3 charges |
      | A3 | 2024 | 55799 | 0.00 | 0.00 | dernier franc sans impôt | personne seule versant une pension, 3 charges |
      | A3 | 2024 | 55800 | 0.05 | 27.90 | premier franc imposé | personne seule versant une pension, 3 charges |
      | A3 | 2024 | 851400 | 33.79 | 287688.05 | bas de tranche médiane | personne seule versant une pension, 3 charges |
      | A3 | 2024 | 853799 | 33.79 | 288498.65 | haut de tranche médiane | personne seule versant une pension, 3 charges |
      | A3 | 2024 | 98106600 | 42.21 | 41410795.85 | bas de dernière tranche | personne seule versant une pension, 3 charges |
      | A3 | 2024 | 99999999 | 42.21 | 42209999.55 | plafond de saisie | personne seule versant une pension, 3 charges |
      | A4 | 2024 | 0 | 0.00 | 0.00 | revenu nul | personne seule versant une pension, 4 charges |
      | A4 | 2024 | 64199 | 0.00 | 0.00 | dernier franc sans impôt | personne seule versant une pension, 4 charges |
      | A4 | 2024 | 64200 | 0.04 | 25.65 | premier franc imposé | personne seule versant une pension, 4 charges |
      | A4 | 2024 | 868200 | 33.24 | 288589.65 | bas de tranche médiane | personne seule versant une pension, 4 charges |
      | A4 | 2024 | 870599 | 33.24 | 289387.10 | haut de tranche médiane | personne seule versant une pension, 4 charges |
      | A4 | 2024 | 98106600 | 42.20 | 41400985.20 | bas de dernière tranche | personne seule versant une pension, 4 charges |
      | A4 | 2024 | 99999999 | 42.20 | 42199999.55 | plafond de saisie | personne seule versant une pension, 4 charges |
      | A5 | 2024 | 0 | 0.00 | 0.00 | revenu nul | personne seule versant une pension, 5 charges |
      | A5 | 2024 | 73199 | 0.00 | 0.00 | dernier franc sans impôt | personne seule versant une pension, 5 charges |
      | A5 | 2024 | 73200 | 0.04 | 29.25 | premier franc imposé | personne seule versant une pension, 5 charges |
      | A5 | 2024 | 887400 | 32.75 | 290623.50 | bas de tranche médiane | personne seule versant une pension, 5 charges |
      | A5 | 2024 | 889799 | 32.75 | 291409.15 | haut de tranche médiane | personne seule versant une pension, 5 charges |
      | A5 | 2024 | 98106600 | 42.20 | 41400985.20 | bas de dernière tranche | personne seule versant une pension, 5 charges |
      | A5 | 2024 | 99999999 | 42.20 | 42199999.55 | plafond de saisie | personne seule versant une pension, 5 charges |
      | B0 | 2024 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, sans enfant |
      | B0 | 2024 | 49799 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, sans enfant |
      | B0 | 2024 | 49800 | 0.05 | 24.90 | premier franc imposé | couple à un revenu, sans enfant |
      | B0 | 2024 | 839400 | 32.90 | 276162.60 | bas de tranche médiane | couple à un revenu, sans enfant |
      | B0 | 2024 | 841799 | 32.90 | 276951.85 | haut de tranche médiane | couple à un revenu, sans enfant |
      | B0 | 2024 | 98106600 | 42.20 | 41400985.20 | bas de dernière tranche | couple à un revenu, sans enfant |
      | B0 | 2024 | 99999999 | 42.20 | 42199999.55 | plafond de saisie | couple à un revenu, sans enfant |
      | B1 | 2024 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, 1 enfant |
      | B1 | 2024 | 77399 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, 1 enfant |
      | B1 | 2024 | 77400 | 0.04 | 30.95 | premier franc imposé | couple à un revenu, 1 enfant |
      | B1 | 2024 | 894600 | 32.68 | 292355.25 | bas de tranche médiane | couple à un revenu, 1 enfant |
      | B1 | 2024 | 896999 | 32.68 | 293139.25 | haut de tranche médiane | couple à un revenu, 1 enfant |
      | B1 | 2024 | 98106600 | 42.19 | 41391174.50 | bas de dernière tranche | couple à un revenu, 1 enfant |
      | B1 | 2024 | 99999999 | 42.19 | 42189999.55 | plafond de saisie | couple à un revenu, 1 enfant |
      | B2 | 2024 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, 2 enfants |
      | B2 | 2024 | 94799 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, 2 enfants |
      | B2 | 2024 | 94800 | 0.01 | 9.45 | premier franc imposé | couple à un revenu, 2 enfants |
      | B2 | 2024 | 930600 | 32.39 | 301421.30 | bas de tranche médiane | couple à un revenu, 2 enfants |
      | B2 | 2024 | 932999 | 32.39 | 302198.35 | haut de tranche médiane | couple à un revenu, 2 enfants |
      | B2 | 2024 | 98106600 | 42.19 | 41391174.50 | bas de dernière tranche | couple à un revenu, 2 enfants |
      | B2 | 2024 | 99999999 | 42.19 | 42189999.55 | plafond de saisie | couple à un revenu, 2 enfants |
      | B3 | 2024 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, 3 enfants |
      | B3 | 2024 | 112799 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, 3 enfants |
      | B3 | 2024 | 112800 | 0.05 | 56.40 | premier franc imposé | couple à un revenu, 3 enfants |
      | B3 | 2024 | 966600 | 32.13 | 310568.55 | bas de tranche médiane | couple à un revenu, 3 enfants |
      | B3 | 2024 | 968999 | 32.13 | 311339.35 | haut de tranche médiane | couple à un revenu, 3 enfants |
      | B3 | 2024 | 98106600 | 42.18 | 41381363.85 | bas de dernière tranche | couple à un revenu, 3 enfants |
      | B3 | 2024 | 99999999 | 42.18 | 42179999.55 | plafond de saisie | couple à un revenu, 3 enfants |
      | B4 | 2024 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, 4 enfants |
      | B4 | 2024 | 130199 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, 4 enfants |
      | B4 | 2024 | 130200 | 0.03 | 39.05 | premier franc imposé | couple à un revenu, 4 enfants |
      | B4 | 2024 | 1000200 | 31.87 | 318763.70 | bas de tranche médiane | couple à un revenu, 4 enfants |
      | B4 | 2024 | 1002599 | 31.87 | 319528.30 | haut de tranche médiane | couple à un revenu, 4 enfants |
      | B4 | 2024 | 98106600 | 42.18 | 41381363.85 | bas de dernière tranche | couple à un revenu, 4 enfants |
      | B4 | 2024 | 99999999 | 42.18 | 42179999.55 | plafond de saisie | couple à un revenu, 4 enfants |
      | B5 | 2024 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, 5 enfants |
      | B5 | 2024 | 147599 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, 5 enfants |
      | B5 | 2024 | 147600 | 0.01 | 14.75 | premier franc imposé | couple à un revenu, 5 enfants |
      | B5 | 2024 | 1036200 | 31.65 | 327957.30 | bas de tranche médiane | couple à un revenu, 5 enfants |
      | B5 | 2024 | 1038599 | 31.65 | 328716.55 | haut de tranche médiane | couple à un revenu, 5 enfants |
      | B5 | 2024 | 98106600 | 42.17 | 41371553.20 | bas de dernière tranche | couple à un revenu, 5 enfants |
      | B5 | 2024 | 99999999 | 42.17 | 42169999.55 | plafond de saisie | couple à un revenu, 5 enfants |
      | C0 | 2024 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, sans enfant |
      | C0 | 2024 | 30599 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, sans enfant |
      | C0 | 2024 | 30600 | 0.18 | 55.05 | premier franc imposé | couple à deux revenus, sans enfant |
      | C0 | 2024 | 801000 | 33.15 | 265531.50 | bas de tranche médiane | couple à deux revenus, sans enfant |
      | C0 | 2024 | 803399 | 33.15 | 266326.75 | haut de tranche médiane | couple à deux revenus, sans enfant |
      | C0 | 2024 | 98106600 | 42.20 | 41400985.20 | bas de dernière tranche | couple à deux revenus, sans enfant |
      | C0 | 2024 | 99999999 | 42.20 | 42199999.55 | plafond de saisie | couple à deux revenus, sans enfant |
      | C1 | 2024 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, 1 enfant |
      | C1 | 2024 | 39599 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, 1 enfant |
      | C1 | 2024 | 39600 | 0.12 | 47.50 | premier franc imposé | couple à deux revenus, 1 enfant |
      | C1 | 2024 | 820200 | 32.86 | 269517.70 | bas de tranche médiane | couple à deux revenus, 1 enfant |
      | C1 | 2024 | 822599 | 32.86 | 270306.00 | haut de tranche médiane | couple à deux revenus, 1 enfant |
      | C1 | 2024 | 98106600 | 42.20 | 41400985.20 | bas de dernière tranche | couple à deux revenus, 1 enfant |
      | C1 | 2024 | 99999999 | 42.20 | 42199999.55 | plafond de saisie | couple à deux revenus, 1 enfant |
      | C2 | 2024 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, 2 enfants |
      | C2 | 2024 | 48599 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, 2 enfants |
      | C2 | 2024 | 48600 | 0.09 | 43.70 | premier franc imposé | couple à deux revenus, 2 enfants |
      | C2 | 2024 | 837000 | 32.57 | 272610.90 | bas de tranche médiane | couple à deux revenus, 2 enfants |
      | C2 | 2024 | 839399 | 32.57 | 273392.25 | haut de tranche médiane | couple à deux revenus, 2 enfants |
      | C2 | 2024 | 98106600 | 42.20 | 41400985.20 | bas de dernière tranche | couple à deux revenus, 2 enfants |
      | C2 | 2024 | 99999999 | 42.20 | 42199999.55 | plafond de saisie | couple à deux revenus, 2 enfants |
      | C3 | 2024 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, 3 enfants |
      | C3 | 2024 | 57599 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, 3 enfants |
      | C3 | 2024 | 57600 | 0.06 | 34.55 | premier franc imposé | couple à deux revenus, 3 enfants |
      | C3 | 2024 | 856200 | 32.31 | 276638.20 | bas de tranche médiane | couple à deux revenus, 3 enfants |
      | C3 | 2024 | 858599 | 32.31 | 277413.30 | haut de tranche médiane | couple à deux revenus, 3 enfants |
      | C3 | 2024 | 98106600 | 42.19 | 41391174.50 | bas de dernière tranche | couple à deux revenus, 3 enfants |
      | C3 | 2024 | 99999999 | 42.19 | 42189999.55 | plafond de saisie | couple à deux revenus, 3 enfants |
      | C4 | 2024 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, 4 enfants |
      | C4 | 2024 | 66599 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, 4 enfants |
      | C4 | 2024 | 66600 | 0.04 | 26.60 | premier franc imposé | couple à deux revenus, 4 enfants |
      | C4 | 2024 | 873000 | 32.05 | 279796.50 | bas de tranche médiane | couple à deux revenus, 4 enfants |
      | C4 | 2024 | 875399 | 32.05 | 280565.35 | haut de tranche médiane | couple à deux revenus, 4 enfants |
      | C4 | 2024 | 98106600 | 42.19 | 41391174.50 | bas de dernière tranche | couple à deux revenus, 4 enfants |
      | C4 | 2024 | 99999999 | 42.19 | 42189999.55 | plafond de saisie | couple à deux revenus, 4 enfants |
      | C5 | 2024 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, 5 enfants |
      | C5 | 2024 | 82199 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, 5 enfants |
      | C5 | 2024 | 82200 | 0.02 | 16.40 | premier franc imposé | couple à deux revenus, 5 enfants |
      | C5 | 2024 | 904200 | 31.98 | 289163.15 | bas de tranche médiane | couple à deux revenus, 5 enfants |
      | C5 | 2024 | 906599 | 31.98 | 289930.35 | haut de tranche médiane | couple à deux revenus, 5 enfants |
      | C5 | 2024 | 98106600 | 42.19 | 41391174.50 | bas de dernière tranche | couple à deux revenus, 5 enfants |
      | C5 | 2024 | 99999999 | 42.19 | 42189999.55 | plafond de saisie | couple à deux revenus, 5 enfants |
      | H0 | 2024 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, sans enfant |
      | H0 | 2024 | 44999 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, sans enfant |
      | H0 | 2024 | 45000 | 0.06 | 27.00 | premier franc imposé | famille monoparentale, sans enfant |
      | H0 | 2024 | 829800 | 33.15 | 275078.70 | bas de tranche médiane | famille monoparentale, sans enfant |
      | H0 | 2024 | 832199 | 33.15 | 275873.95 | haut de tranche médiane | famille monoparentale, sans enfant |
      | H0 | 2024 | 98106600 | 42.20 | 41400985.20 | bas de dernière tranche | famille monoparentale, sans enfant |
      | H0 | 2024 | 99999999 | 42.20 | 42199999.55 | plafond de saisie | famille monoparentale, sans enfant |
      | H1 | 2024 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, 1 enfant |
      | H1 | 2024 | 70199 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, 1 enfant |
      | H1 | 2024 | 70200 | 0.10 | 70.20 | premier franc imposé | famille monoparentale, 1 enfant |
      | H1 | 2024 | 98106600 | 42.20 | 41400985.20 | bas de dernière tranche | famille monoparentale, 1 enfant |
      | H1 | 2024 | 99999999 | 42.20 | 42199999.55 | plafond de saisie | famille monoparentale, 1 enfant |
      | H2 | 2024 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, 2 enfants |
      | H2 | 2024 | 87599 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, 2 enfants |
      | H2 | 2024 | 87600 | 0.06 | 52.55 | premier franc imposé | famille monoparentale, 2 enfants |
      | H2 | 2024 | 916200 | 32.53 | 298039.85 | bas de tranche médiane | famille monoparentale, 2 enfants |
      | H2 | 2024 | 918599 | 32.53 | 298820.25 | haut de tranche médiane | famille monoparentale, 2 enfants |
      | H2 | 2024 | 98106600 | 42.19 | 41391174.50 | bas de dernière tranche | famille monoparentale, 2 enfants |
      | H2 | 2024 | 99999999 | 42.19 | 42189999.55 | plafond de saisie | famille monoparentale, 2 enfants |
      | H3 | 2024 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, 3 enfants |
      | H3 | 2024 | 104999 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, 3 enfants |
      | H3 | 2024 | 105000 | 0.03 | 31.50 | premier franc imposé | famille monoparentale, 3 enfants |
      | H3 | 2024 | 949800 | 32.24 | 306215.50 | bas de tranche médiane | famille monoparentale, 3 enfants |
      | H3 | 2024 | 952199 | 32.24 | 306988.95 | haut de tranche médiane | famille monoparentale, 3 enfants |
      | H3 | 2024 | 98106600 | 42.18 | 41381363.85 | bas de dernière tranche | famille monoparentale, 3 enfants |
      | H3 | 2024 | 99999999 | 42.18 | 42179999.55 | plafond de saisie | famille monoparentale, 3 enfants |
      | H4 | 2024 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, 4 enfants |
      | H4 | 2024 | 122399 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, 4 enfants |
      | H4 | 2024 | 122400 | 0.01 | 12.20 | premier franc imposé | famille monoparentale, 4 enfants |
      | H4 | 2024 | 985800 | 31.99 | 315357.40 | bas de tranche médiane | famille monoparentale, 4 enfants |
      | H4 | 2024 | 988199 | 31.99 | 316124.85 | haut de tranche médiane | famille monoparentale, 4 enfants |
      | H4 | 2024 | 98106600 | 42.18 | 41381363.85 | bas de dernière tranche | famille monoparentale, 4 enfants |
      | H4 | 2024 | 99999999 | 42.18 | 42179999.55 | plafond de saisie | famille monoparentale, 4 enfants |
      | H5 | 2024 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, 5 enfants |
      | H5 | 2024 | 140399 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, 5 enfants |
      | H5 | 2024 | 140400 | 0.04 | 56.15 | premier franc imposé | famille monoparentale, 5 enfants |
      | H5 | 2024 | 1021800 | 31.76 | 324523.65 | bas de tranche médiane | famille monoparentale, 5 enfants |
      | H5 | 2024 | 1024199 | 31.76 | 325285.60 | haut de tranche médiane | famille monoparentale, 5 enfants |
      | H5 | 2024 | 98106600 | 42.17 | 41371553.20 | bas de dernière tranche | famille monoparentale, 5 enfants |
      | H5 | 2024 | 99999999 | 42.17 | 42169999.55 | plafond de saisie | famille monoparentale, 5 enfants |
      | A0 | 2025 | 0 | 0.00 | 0.00 | revenu nul | personne seule sans enfant |
      | A0 | 2025 | 29399 | 0.00 | 0.00 | dernier franc sans impôt | personne seule sans enfant |
      | A0 | 2025 | 29400 | 0.09 | 26.45 | premier franc imposé | personne seule sans enfant |
      | A0 | 2025 | 798600 | 33.86 | 270405.95 | bas de tranche médiane | personne seule sans enfant |
      | A0 | 2025 | 800999 | 33.86 | 271218.25 | haut de tranche médiane | personne seule sans enfant |
      | A0 | 2025 | 98106600 | 40.57 | 39801847.60 | bas de dernière tranche | personne seule sans enfant |
      | A0 | 2025 | 99999999 | 40.57 | 40569999.55 | plafond de saisie | personne seule sans enfant |
      | A1 | 2025 | 0 | 0.00 | 0.00 | revenu nul | personne seule versant une pension, 1 charge |
      | A1 | 2025 | 38399 | 0.00 | 0.00 | dernier franc sans impôt | personne seule versant une pension, 1 charge |
      | A1 | 2025 | 38400 | 0.07 | 26.85 | premier franc imposé | personne seule versant une pension, 1 charge |
      | A1 | 2025 | 817800 | 33.28 | 272163.80 | bas de tranche médiane | personne seule versant une pension, 1 charge |
      | A1 | 2025 | 820199 | 33.28 | 272962.20 | haut de tranche médiane | personne seule versant une pension, 1 charge |
      | A1 | 2025 | 98106600 | 40.56 | 39792036.95 | bas de dernière tranche | personne seule versant une pension, 1 charge |
      | A1 | 2025 | 99999999 | 40.56 | 40559999.55 | plafond de saisie | personne seule versant une pension, 1 charge |
      | A2 | 2025 | 0 | 0.00 | 0.00 | revenu nul | personne seule versant une pension, 2 charges |
      | A2 | 2025 | 47399 | 0.00 | 0.00 | dernier franc sans impôt | personne seule versant une pension, 2 charges |
      | A2 | 2025 | 47400 | 0.06 | 28.40 | premier franc imposé | personne seule versant une pension, 2 charges |
      | A2 | 2025 | 834600 | 32.71 | 272997.65 | bas de tranche médiane | personne seule versant une pension, 2 charges |
      | A2 | 2025 | 836999 | 32.71 | 273782.35 | haut de tranche médiane | personne seule versant une pension, 2 charges |
      | A2 | 2025 | 98106600 | 40.55 | 39782226.30 | bas de dernière tranche | personne seule versant une pension, 2 charges |
      | A2 | 2025 | 99999999 | 40.55 | 40549999.55 | plafond de saisie | personne seule versant une pension, 2 charges |
      | A3 | 2025 | 0 | 0.00 | 0.00 | revenu nul | personne seule versant une pension, 3 charges |
      | A3 | 2025 | 56399 | 0.00 | 0.00 | dernier franc sans impôt | personne seule versant une pension, 3 charges |
      | A3 | 2025 | 56400 | 0.05 | 28.20 | premier franc imposé | personne seule versant une pension, 3 charges |
      | A3 | 2025 | 853800 | 32.18 | 274752.80 | bas de tranche médiane | personne seule versant une pension, 3 charges |
      | A3 | 2025 | 856199 | 32.18 | 275524.80 | haut de tranche médiane | personne seule versant une pension, 3 charges |
      | A3 | 2025 | 98106600 | 40.55 | 39782226.30 | bas de dernière tranche | personne seule versant une pension, 3 charges |
      | A3 | 2025 | 99999999 | 40.55 | 40549999.55 | plafond de saisie | personne seule versant une pension, 3 charges |
      | A4 | 2025 | 0 | 0.00 | 0.00 | revenu nul | personne seule versant une pension, 4 charges |
      | A4 | 2025 | 64799 | 0.00 | 0.00 | dernier franc sans impôt | personne seule versant une pension, 4 charges |
      | A4 | 2025 | 64800 | 0.04 | 25.90 | premier franc imposé | personne seule versant une pension, 4 charges |
      | A4 | 2025 | 870600 | 31.65 | 275544.90 | bas de tranche médiane | personne seule versant une pension, 4 charges |
      | A4 | 2025 | 872999 | 31.65 | 276304.15 | haut de tranche médiane | personne seule versant une pension, 4 charges |
      | A4 | 2025 | 98106600 | 40.54 | 39772415.60 | bas de dernière tranche | personne seule versant une pension, 4 charges |
      | A4 | 2025 | 99999999 | 40.54 | 40539999.55 | plafond de saisie | personne seule versant une pension, 4 charges |
      | A5 | 2025 | 0 | 0.00 | 0.00 | revenu nul | personne seule versant une pension, 5 charges |
      | A5 | 2025 | 73799 | 0.00 | 0.00 | dernier franc sans impôt | personne seule versant une pension, 5 charges |
      | A5 | 2025 | 73800 | 0.04 | 29.50 | premier franc imposé | personne seule versant une pension, 5 charges |
      | A5 | 2025 | 887400 | 31.15 | 276425.10 | bas de tranche médiane | personne seule versant une pension, 5 charges |
      | A5 | 2025 | 889799 | 31.15 | 277172.35 | haut de tranche médiane | personne seule versant une pension, 5 charges |
      | A5 | 2025 | 98106600 | 40.54 | 39772415.60 | bas de dernière tranche | personne seule versant une pension, 5 charges |
      | A5 | 2025 | 99999999 | 40.54 | 40539999.55 | plafond de saisie | personne seule versant une pension, 5 charges |
      | B0 | 2025 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, sans enfant |
      | B0 | 2025 | 50399 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, sans enfant |
      | B0 | 2025 | 50400 | 0.06 | 30.20 | premier franc imposé | couple à un revenu, sans enfant |
      | B0 | 2025 | 841800 | 31.06 | 261463.05 | bas de tranche médiane | couple à un revenu, sans enfant |
      | B0 | 2025 | 844199 | 31.06 | 262208.20 | haut de tranche médiane | couple à un revenu, sans enfant |
      | B0 | 2025 | 98106600 | 40.54 | 39772415.60 | bas de dernière tranche | couple à un revenu, sans enfant |
      | B0 | 2025 | 99999999 | 40.54 | 40539999.55 | plafond de saisie | couple à un revenu, sans enfant |
      | B1 | 2025 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, 1 enfant |
      | B1 | 2025 | 78599 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, 1 enfant |
      | B1 | 2025 | 78600 | 0.01 | 7.85 | premier franc imposé | couple à un revenu, 1 enfant |
      | B1 | 2025 | 897000 | 30.81 | 276365.70 | bas de tranche médiane | couple à un revenu, 1 enfant |
      | B1 | 2025 | 899399 | 30.81 | 277104.80 | haut de tranche médiane | couple à un revenu, 1 enfant |
      | B1 | 2025 | 98106600 | 40.53 | 39762604.95 | bas de dernière tranche | couple à un revenu, 1 enfant |
      | B1 | 2025 | 99999999 | 40.53 | 40529999.55 | plafond de saisie | couple à un revenu, 1 enfant |
      | B2 | 2025 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, 2 enfants |
      | B2 | 2025 | 96599 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, 2 enfants |
      | B2 | 2025 | 96600 | 0.03 | 28.95 | premier franc imposé | couple à un revenu, 2 enfants |
      | B2 | 2025 | 933000 | 30.53 | 284844.90 | bas de tranche médiane | couple à un revenu, 2 enfants |
      | B2 | 2025 | 935399 | 30.53 | 285577.30 | haut de tranche médiane | couple à un revenu, 2 enfants |
      | B2 | 2025 | 98106600 | 40.52 | 39752794.30 | bas de dernière tranche | couple à un revenu, 2 enfants |
      | B2 | 2025 | 99999999 | 40.52 | 40519999.55 | plafond de saisie | couple à un revenu, 2 enfants |
      | B3 | 2025 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, 3 enfants |
      | B3 | 2025 | 114599 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, 3 enfants |
      | B3 | 2025 | 114600 | 0.04 | 45.80 | premier franc imposé | couple à un revenu, 3 enfants |
      | B3 | 2025 | 969000 | 30.29 | 293510.10 | bas de tranche médiane | couple à un revenu, 3 enfants |
      | B3 | 2025 | 971399 | 30.29 | 294236.75 | haut de tranche médiane | couple à un revenu, 3 enfants |
      | B3 | 2025 | 98106600 | 40.52 | 39752794.30 | bas de dernière tranche | couple à un revenu, 3 enfants |
      | B3 | 2025 | 99999999 | 40.52 | 40519999.55 | plafond de saisie | couple à un revenu, 3 enfants |
      | B4 | 2025 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, 4 enfants |
      | B4 | 2025 | 132599 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, 4 enfants |
      | B4 | 2025 | 132600 | 0.05 | 66.30 | premier franc imposé | couple à un revenu, 4 enfants |
      | B4 | 2025 | 1005000 | 30.06 | 302103.00 | bas de tranche médiane | couple à un revenu, 4 enfants |
      | B4 | 2025 | 1007399 | 30.06 | 302824.10 | haut de tranche médiane | couple à un revenu, 4 enfants |
      | B4 | 2025 | 98106600 | 40.51 | 39742983.65 | bas de dernière tranche | couple à un revenu, 4 enfants |
      | B4 | 2025 | 99999999 | 40.51 | 40509999.55 | plafond de saisie | couple à un revenu, 4 enfants |
      | B5 | 2025 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, 5 enfants |
      | B5 | 2025 | 149999 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, 5 enfants |
      | B5 | 2025 | 150000 | 0.02 | 30.00 | premier franc imposé | couple à un revenu, 5 enfants |
      | B5 | 2025 | 1041000 | 29.87 | 310946.70 | bas de tranche médiane | couple à un revenu, 5 enfants |
      | B5 | 2025 | 1043399 | 29.87 | 311663.25 | haut de tranche médiane | couple à un revenu, 5 enfants |
      | B5 | 2025 | 98106600 | 40.51 | 39742983.65 | bas de dernière tranche | couple à un revenu, 5 enfants |
      | B5 | 2025 | 99999999 | 40.51 | 40509999.55 | plafond de saisie | couple à un revenu, 5 enfants |
      | C0 | 2025 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, sans enfant |
      | C0 | 2025 | 31199 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, sans enfant |
      | C0 | 2025 | 31200 | 0.17 | 53.00 | premier franc imposé | couple à deux revenus, sans enfant |
      | C0 | 2025 | 803400 | 31.29 | 251383.85 | bas de tranche médiane | couple à deux revenus, sans enfant |
      | C0 | 2025 | 805799 | 31.29 | 252134.50 | haut de tranche médiane | couple à deux revenus, sans enfant |
      | C0 | 2025 | 98106600 | 40.54 | 39772415.60 | bas de dernière tranche | couple à deux revenus, sans enfant |
      | C0 | 2025 | 99999999 | 40.54 | 40539999.55 | plafond de saisie | couple à deux revenus, sans enfant |
      | C1 | 2025 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, 1 enfant |
      | C1 | 2025 | 40199 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, 1 enfant |
      | C1 | 2025 | 40200 | 0.08 | 32.15 | premier franc imposé | couple à deux revenus, 1 enfant |
      | C1 | 2025 | 820200 | 31.01 | 254344.00 | bas de tranche médiane | couple à deux revenus, 1 enfant |
      | C1 | 2025 | 822599 | 31.01 | 255087.90 | haut de tranche médiane | couple à deux revenus, 1 enfant |
      | C1 | 2025 | 98106600 | 40.53 | 39762604.95 | bas de dernière tranche | couple à deux revenus, 1 enfant |
      | C1 | 2025 | 99999999 | 40.53 | 40529999.55 | plafond de saisie | couple à deux revenus, 1 enfant |
      | C2 | 2025 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, 2 enfants |
      | C2 | 2025 | 49199 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, 2 enfants |
      | C2 | 2025 | 49200 | 0.03 | 14.75 | premier franc imposé | couple à deux revenus, 2 enfants |
      | C2 | 2025 | 839400 | 30.75 | 258115.50 | bas de tranche médiane | couple à deux revenus, 2 enfants |
      | C2 | 2025 | 841799 | 30.75 | 258853.15 | haut de tranche médiane | couple à deux revenus, 2 enfants |
      | C2 | 2025 | 98106600 | 40.53 | 39762604.95 | bas de dernière tranche | couple à deux revenus, 2 enfants |
      | C2 | 2025 | 99999999 | 40.53 | 40529999.55 | plafond de saisie | couple à deux revenus, 2 enfants |
      | C3 | 2025 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, 3 enfants |
      | C3 | 2025 | 58799 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, 3 enfants |
      | C3 | 2025 | 58800 | 0.10 | 58.80 | premier franc imposé | couple à deux revenus, 3 enfants |
      | C3 | 2025 | 858600 | 30.50 | 261873.00 | bas de tranche médiane | couple à deux revenus, 3 enfants |
      | C3 | 2025 | 860999 | 30.50 | 262604.65 | haut de tranche médiane | couple à deux revenus, 3 enfants |
      | C3 | 2025 | 98106600 | 40.53 | 39762604.95 | bas de dernière tranche | couple à deux revenus, 3 enfants |
      | C3 | 2025 | 99999999 | 40.53 | 40529999.55 | plafond de saisie | couple à deux revenus, 3 enfants |
      | C4 | 2025 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, 4 enfants |
      | C4 | 2025 | 67799 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, 4 enfants |
      | C4 | 2025 | 67800 | 0.06 | 40.65 | premier franc imposé | couple à deux revenus, 4 enfants |
      | C4 | 2025 | 875400 | 30.25 | 264808.50 | bas de tranche médiane | couple à deux revenus, 4 enfants |
      | C4 | 2025 | 877799 | 30.25 | 265534.15 | haut de tranche médiane | couple à deux revenus, 4 enfants |
      | C4 | 2025 | 98106600 | 40.53 | 39762604.95 | bas de dernière tranche | couple à deux revenus, 4 enfants |
      | C4 | 2025 | 99999999 | 40.53 | 40529999.55 | plafond de saisie | couple à deux revenus, 4 enfants |
      | C5 | 2025 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, 5 enfants |
      | C5 | 2025 | 83999 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, 5 enfants |
      | C5 | 2025 | 84000 | 0.02 | 16.80 | premier franc imposé | couple à deux revenus, 5 enfants |
      | C5 | 2025 | 909000 | 30.15 | 274063.50 | bas de tranche médiane | couple à deux revenus, 5 enfants |
      | C5 | 2025 | 911399 | 30.15 | 274786.75 | haut de tranche médiane | couple à deux revenus, 5 enfants |
      | C5 | 2025 | 98106600 | 40.52 | 39752794.30 | bas de dernière tranche | couple à deux revenus, 5 enfants |
      | C5 | 2025 | 99999999 | 40.52 | 40519999.55 | plafond de saisie | couple à deux revenus, 5 enfants |
      | H0 | 2025 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, sans enfant |
      | H0 | 2025 | 45599 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, sans enfant |
      | H0 | 2025 | 45600 | 0.06 | 27.35 | premier franc imposé | famille monoparentale, sans enfant |
      | H0 | 2025 | 832200 | 31.30 | 260478.60 | bas de tranche médiane | famille monoparentale, sans enfant |
      | H0 | 2025 | 834599 | 31.30 | 261229.45 | haut de tranche médiane | famille monoparentale, sans enfant |
      | H0 | 2025 | 98106600 | 40.54 | 39772415.60 | bas de dernière tranche | famille monoparentale, sans enfant |
      | H0 | 2025 | 99999999 | 40.54 | 40539999.55 | plafond de saisie | famille monoparentale, sans enfant |
      | H1 | 2025 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, 1 enfant |
      | H1 | 2025 | 70799 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, 1 enfant |
      | H1 | 2025 | 70800 | 0.03 | 21.20 | premier franc imposé | famille monoparentale, 1 enfant |
      | H1 | 2025 | 882600 | 31.00 | 273606.00 | bas de tranche médiane | famille monoparentale, 1 enfant |
      | H1 | 2025 | 884999 | 31.00 | 274349.65 | haut de tranche médiane | famille monoparentale, 1 enfant |
      | H1 | 2025 | 98106600 | 40.53 | 39762604.95 | bas de dernière tranche | famille monoparentale, 1 enfant |
      | H1 | 2025 | 99999999 | 40.53 | 40529999.55 | plafond de saisie | famille monoparentale, 1 enfant |
      | H2 | 2025 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, 2 enfants |
      | H2 | 2025 | 88799 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, 2 enfants |
      | H2 | 2025 | 88800 | 0.04 | 35.50 | premier franc imposé | famille monoparentale, 2 enfants |
      | H2 | 2025 | 918600 | 30.66 | 281642.75 | bas de tranche médiane | famille monoparentale, 2 enfants |
      | H2 | 2025 | 920999 | 30.66 | 282378.25 | haut de tranche médiane | famille monoparentale, 2 enfants |
      | H2 | 2025 | 98106600 | 40.53 | 39762604.95 | bas de dernière tranche | famille monoparentale, 2 enfants |
      | H2 | 2025 | 99999999 | 40.53 | 40529999.55 | plafond de saisie | famille monoparentale, 2 enfants |
      | H3 | 2025 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, 3 enfants |
      | H3 | 2025 | 106799 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, 3 enfants |
      | H3 | 2025 | 106800 | 0.06 | 64.05 | premier franc imposé | famille monoparentale, 3 enfants |
      | H3 | 2025 | 954600 | 30.41 | 290293.85 | bas de tranche médiane | famille monoparentale, 3 enfants |
      | H3 | 2025 | 956999 | 30.41 | 291023.35 | haut de tranche médiane | famille monoparentale, 3 enfants |
      | H3 | 2025 | 98106600 | 40.52 | 39752794.30 | bas de dernière tranche | famille monoparentale, 3 enfants |
      | H3 | 2025 | 99999999 | 40.52 | 40519999.55 | plafond de saisie | famille monoparentale, 3 enfants |
      | H4 | 2025 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, 4 enfants |
      | H4 | 2025 | 124199 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, 4 enfants |
      | H4 | 2025 | 124200 | 0.01 | 12.40 | premier franc imposé | famille monoparentale, 4 enfants |
      | H4 | 2025 | 988200 | 30.16 | 298041.10 | bas de tranche médiane | famille monoparentale, 4 enfants |
      | H4 | 2025 | 990599 | 30.16 | 298764.65 | haut de tranche médiane | famille monoparentale, 4 enfants |
      | H4 | 2025 | 98106600 | 40.52 | 39752794.30 | bas de dernière tranche | famille monoparentale, 4 enfants |
      | H4 | 2025 | 99999999 | 40.52 | 40519999.55 | plafond de saisie | famille monoparentale, 4 enfants |
      | H5 | 2025 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, 5 enfants |
      | H5 | 2025 | 142199 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, 5 enfants |
      | H5 | 2025 | 142200 | 0.02 | 28.40 | premier franc imposé | famille monoparentale, 5 enfants |
      | H5 | 2025 | 1024200 | 29.94 | 306645.45 | bas de tranche médiane | famille monoparentale, 5 enfants |
      | H5 | 2025 | 1026599 | 29.94 | 307363.70 | haut de tranche médiane | famille monoparentale, 5 enfants |
      | H5 | 2025 | 98106600 | 40.51 | 39742983.65 | bas de dernière tranche | famille monoparentale, 5 enfants |
      | H5 | 2025 | 99999999 | 40.51 | 40509999.55 | plafond de saisie | famille monoparentale, 5 enfants |
      | A0 | 2026 | 0 | 0.00 | 0.00 | revenu nul | personne seule sans enfant |
      | A0 | 2026 | 29399 | 0.00 | 0.00 | dernier franc sans impôt | personne seule sans enfant |
      | A0 | 2026 | 29400 | 0.09 | 26.45 | premier franc imposé | personne seule sans enfant |
      | A0 | 2026 | 798600 | 33.59 | 268249.70 | bas de tranche médiane | personne seule sans enfant |
      | A0 | 2026 | 800999 | 33.59 | 269055.55 | haut de tranche médiane | personne seule sans enfant |
      | A0 | 2026 | 98106600 | 40.52 | 39752794.30 | bas de dernière tranche | personne seule sans enfant |
      | A0 | 2026 | 99999999 | 40.52 | 40519999.55 | plafond de saisie | personne seule sans enfant |
      | A1 | 2026 | 0 | 0.00 | 0.00 | revenu nul | personne seule versant une pension, 1 charge |
      | A1 | 2026 | 38399 | 0.00 | 0.00 | dernier franc sans impôt | personne seule versant une pension, 1 charge |
      | A1 | 2026 | 38400 | 0.07 | 26.85 | premier franc imposé | personne seule versant une pension, 1 charge |
      | A1 | 2026 | 817800 | 33.01 | 269955.75 | bas de tranche médiane | personne seule versant une pension, 1 charge |
      | A1 | 2026 | 820199 | 33.01 | 270747.65 | haut de tranche médiane | personne seule versant une pension, 1 charge |
      | A1 | 2026 | 98106600 | 40.52 | 39752794.30 | bas de dernière tranche | personne seule versant une pension, 1 charge |
      | A1 | 2026 | 99999999 | 40.52 | 40519999.55 | plafond de saisie | personne seule versant une pension, 1 charge |
      | A2 | 2026 | 0 | 0.00 | 0.00 | revenu nul | personne seule versant une pension, 2 charges |
      | A2 | 2026 | 47399 | 0.00 | 0.00 | dernier franc sans impôt | personne seule versant une pension, 2 charges |
      | A2 | 2026 | 47400 | 0.05 | 23.70 | premier franc imposé | personne seule versant une pension, 2 charges |
      | A2 | 2026 | 834600 | 32.43 | 270660.75 | bas de tranche médiane | personne seule versant une pension, 2 charges |
      | A2 | 2026 | 836999 | 32.43 | 271438.75 | haut de tranche médiane | personne seule versant une pension, 2 charges |
      | A2 | 2026 | 98106600 | 40.51 | 39742983.65 | bas de dernière tranche | personne seule versant une pension, 2 charges |
      | A2 | 2026 | 99999999 | 40.51 | 40509999.55 | plafond de saisie | personne seule versant une pension, 2 charges |
      | A3 | 2026 | 0 | 0.00 | 0.00 | revenu nul | personne seule versant une pension, 3 charges |
      | A3 | 2026 | 56399 | 0.00 | 0.00 | dernier franc sans impôt | personne seule versant une pension, 3 charges |
      | A3 | 2026 | 56400 | 0.05 | 28.20 | premier franc imposé | personne seule versant une pension, 3 charges |
      | A3 | 2026 | 853800 | 31.90 | 272362.20 | bas de tranche médiane | personne seule versant une pension, 3 charges |
      | A3 | 2026 | 856199 | 31.90 | 273127.45 | haut de tranche médiane | personne seule versant une pension, 3 charges |
      | A3 | 2026 | 98106600 | 40.51 | 39742983.65 | bas de dernière tranche | personne seule versant une pension, 3 charges |
      | A3 | 2026 | 99999999 | 40.51 | 40509999.55 | plafond de saisie | personne seule versant une pension, 3 charges |
      | A4 | 2026 | 0 | 0.00 | 0.00 | revenu nul | personne seule versant une pension, 4 charges |
      | A4 | 2026 | 65399 | 0.00 | 0.00 | dernier franc sans impôt | personne seule versant une pension, 4 charges |
      | A4 | 2026 | 65400 | 0.04 | 26.15 | premier franc imposé | personne seule versant une pension, 4 charges |
      | A4 | 2026 | 870600 | 31.37 | 273107.20 | bas de tranche médiane | personne seule versant une pension, 4 charges |
      | A4 | 2026 | 872999 | 31.37 | 273859.75 | haut de tranche médiane | personne seule versant une pension, 4 charges |
      | A4 | 2026 | 98106600 | 40.50 | 39733173.00 | bas de dernière tranche | personne seule versant une pension, 4 charges |
      | A4 | 2026 | 99999999 | 40.50 | 40499999.55 | plafond de saisie | personne seule versant une pension, 4 charges |
      | A5 | 2026 | 0 | 0.00 | 0.00 | revenu nul | personne seule versant une pension, 5 charges |
      | A5 | 2026 | 74399 | 0.00 | 0.00 | dernier franc sans impôt | personne seule versant une pension, 5 charges |
      | A5 | 2026 | 74400 | 0.04 | 29.75 | premier franc imposé | personne seule versant une pension, 5 charges |
      | A5 | 2026 | 889800 | 30.88 | 274770.20 | bas de tranche médiane | personne seule versant une pension, 5 charges |
      | A5 | 2026 | 892199 | 30.88 | 275511.05 | haut de tranche médiane | personne seule versant une pension, 5 charges |
      | A5 | 2026 | 98106600 | 40.49 | 39723362.30 | bas de dernière tranche | personne seule versant une pension, 5 charges |
      | A5 | 2026 | 99999999 | 40.49 | 40489999.55 | plafond de saisie | personne seule versant une pension, 5 charges |
      | B0 | 2026 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, sans enfant |
      | B0 | 2026 | 50399 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, sans enfant |
      | B0 | 2026 | 50400 | 0.05 | 25.20 | premier franc imposé | couple à un revenu, sans enfant |
      | B0 | 2026 | 841800 | 30.79 | 259190.20 | bas de tranche médiane | couple à un revenu, sans enfant |
      | B0 | 2026 | 844199 | 30.79 | 259928.85 | haut de tranche médiane | couple à un revenu, sans enfant |
      | B0 | 2026 | 98106600 | 40.49 | 39723362.30 | bas de dernière tranche | couple à un revenu, sans enfant |
      | B0 | 2026 | 99999999 | 40.49 | 40489999.55 | plafond de saisie | couple à un revenu, sans enfant |
      | B1 | 2026 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, 1 enfant |
      | B1 | 2026 | 79799 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, 1 enfant |
      | B1 | 2026 | 79800 | 0.02 | 15.95 | premier franc imposé | couple à un revenu, 1 enfant |
      | B1 | 2026 | 899400 | 30.56 | 274856.60 | bas de tranche médiane | couple à un revenu, 1 enfant |
      | B1 | 2026 | 901799 | 30.56 | 275589.75 | haut de tranche médiane | couple à un revenu, 1 enfant |
      | B1 | 2026 | 98106600 | 40.49 | 39723362.30 | bas de dernière tranche | couple à un revenu, 1 enfant |
      | B1 | 2026 | 99999999 | 40.49 | 40489999.55 | plafond de saisie | couple à un revenu, 1 enfant |
      | B2 | 2026 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, 2 enfants |
      | B2 | 2026 | 97799 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, 2 enfants |
      | B2 | 2026 | 97800 | 0.01 | 9.75 | premier franc imposé | couple à un revenu, 2 enfants |
      | B2 | 2026 | 935400 | 30.29 | 283332.65 | bas de tranche médiane | couple à un revenu, 2 enfants |
      | B2 | 2026 | 937799 | 30.29 | 284059.30 | haut de tranche médiane | couple à un revenu, 2 enfants |
      | B2 | 2026 | 98106600 | 40.48 | 39713551.65 | bas de dernière tranche | couple à un revenu, 2 enfants |
      | B2 | 2026 | 99999999 | 40.48 | 40479999.55 | plafond de saisie | couple à un revenu, 2 enfants |
      | B3 | 2026 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, 3 enfants |
      | B3 | 2026 | 115799 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, 3 enfants |
      | B3 | 2026 | 115800 | 0.01 | 11.55 | premier franc imposé | couple à un revenu, 3 enfants |
      | B3 | 2026 | 971400 | 30.06 | 292002.80 | bas de tranche médiane | couple à un revenu, 3 enfants |
      | B3 | 2026 | 973799 | 30.06 | 292723.95 | haut de tranche médiane | couple à un revenu, 3 enfants |
      | B3 | 2026 | 98106600 | 40.48 | 39713551.65 | bas de dernière tranche | couple à un revenu, 3 enfants |
      | B3 | 2026 | 99999999 | 40.48 | 40479999.55 | plafond de saisie | couple à un revenu, 3 enfants |
      | B4 | 2026 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, 4 enfants |
      | B4 | 2026 | 134399 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, 4 enfants |
      | B4 | 2026 | 134400 | 0.05 | 67.20 | premier franc imposé | couple à un revenu, 4 enfants |
      | B4 | 2026 | 1009800 | 29.86 | 301526.25 | bas de tranche médiane | couple à un revenu, 4 enfants |
      | B4 | 2026 | 1012199 | 29.86 | 302242.60 | haut de tranche médiane | couple à un revenu, 4 enfants |
      | B4 | 2026 | 98106600 | 40.47 | 39703741.00 | bas de dernière tranche | couple à un revenu, 4 enfants |
      | B4 | 2026 | 99999999 | 40.47 | 40469999.55 | plafond de saisie | couple à un revenu, 4 enfants |
      | B5 | 2026 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, 5 enfants |
      | B5 | 2026 | 151799 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, 5 enfants |
      | B5 | 2026 | 151800 | 0.01 | 15.15 | premier franc imposé | couple à un revenu, 5 enfants |
      | B5 | 2026 | 1043400 | 29.64 | 309263.75 | bas de tranche médiane | couple à un revenu, 5 enfants |
      | B5 | 2026 | 1045799 | 29.64 | 309974.80 | haut de tranche médiane | couple à un revenu, 5 enfants |
      | B5 | 2026 | 98106600 | 40.46 | 39693930.35 | bas de dernière tranche | couple à un revenu, 5 enfants |
      | B5 | 2026 | 99999999 | 40.46 | 40459999.55 | plafond de saisie | couple à un revenu, 5 enfants |
      | C0 | 2026 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, sans enfant |
      | C0 | 2026 | 31199 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, sans enfant |
      | C0 | 2026 | 31200 | 0.02 | 6.20 | premier franc imposé | couple à deux revenus, sans enfant |
      | C0 | 2026 | 803400 | 31.04 | 249375.35 | bas de tranche médiane | couple à deux revenus, sans enfant |
      | C0 | 2026 | 805799 | 31.04 | 250120.00 | haut de tranche médiane | couple à deux revenus, sans enfant |
      | C0 | 2026 | 98106600 | 40.49 | 39723362.30 | bas de dernière tranche | couple à deux revenus, sans enfant |
      | C0 | 2026 | 99999999 | 40.49 | 40489999.55 | plafond de saisie | couple à deux revenus, sans enfant |
      | C1 | 2026 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, 1 enfant |
      | C1 | 2026 | 40799 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, 1 enfant |
      | C1 | 2026 | 40800 | 0.09 | 36.70 | premier franc imposé | couple à deux revenus, 1 enfant |
      | C1 | 2026 | 822600 | 30.77 | 253114.00 | bas de tranche médiane | couple à deux revenus, 1 enfant |
      | C1 | 2026 | 824999 | 30.77 | 253852.15 | haut de tranche médiane | couple à deux revenus, 1 enfant |
      | C1 | 2026 | 98106600 | 40.49 | 39723362.30 | bas de dernière tranche | couple à deux revenus, 1 enfant |
      | C1 | 2026 | 99999999 | 40.49 | 40489999.55 | plafond de saisie | couple à deux revenus, 1 enfant |
      | C2 | 2026 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, 2 enfants |
      | C2 | 2026 | 49799 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, 2 enfants |
      | C2 | 2026 | 49800 | 0.01 | 4.95 | premier franc imposé | couple à deux revenus, 2 enfants |
      | C2 | 2026 | 839400 | 30.49 | 255933.05 | bas de tranche médiane | couple à deux revenus, 2 enfants |
      | C2 | 2026 | 841799 | 30.49 | 256664.50 | haut de tranche médiane | couple à deux revenus, 2 enfants |
      | C2 | 2026 | 98106600 | 40.49 | 39723362.30 | bas de dernière tranche | couple à deux revenus, 2 enfants |
      | C2 | 2026 | 99999999 | 40.49 | 40489999.55 | plafond de saisie | couple à deux revenus, 2 enfants |
      | C3 | 2026 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, 3 enfants |
      | C3 | 2026 | 59399 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, 3 enfants |
      | C3 | 2026 | 59400 | 0.06 | 35.60 | premier franc imposé | couple à deux revenus, 3 enfants |
      | C3 | 2026 | 858600 | 30.24 | 259640.60 | bas de tranche médiane | couple à deux revenus, 3 enfants |
      | C3 | 2026 | 860999 | 30.24 | 260366.05 | haut de tranche médiane | couple à deux revenus, 3 enfants |
      | C3 | 2026 | 98106600 | 40.49 | 39723362.30 | bas de dernière tranche | couple à deux revenus, 3 enfants |
      | C3 | 2026 | 99999999 | 40.49 | 40489999.55 | plafond de saisie | couple à deux revenus, 3 enfants |
      | C4 | 2026 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, 4 enfants |
      | C4 | 2026 | 68399 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, 4 enfants |
      | C4 | 2026 | 68400 | 0.01 | 6.80 | premier franc imposé | couple à deux revenus, 4 enfants |
      | C4 | 2026 | 877800 | 30.01 | 263427.75 | bas de tranche médiane | couple à deux revenus, 4 enfants |
      | C4 | 2026 | 880199 | 30.01 | 264147.70 | haut de tranche médiane | couple à deux revenus, 4 enfants |
      | C4 | 2026 | 98106600 | 40.48 | 39713551.65 | bas de dernière tranche | couple à deux revenus, 4 enfants |
      | C4 | 2026 | 99999999 | 40.48 | 40479999.55 | plafond de saisie | couple à deux revenus, 4 enfants |
      | C5 | 2026 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, 5 enfants |
      | C5 | 2026 | 85199 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, 5 enfants |
      | C5 | 2026 | 85200 | 0.05 | 42.60 | premier franc imposé | couple à deux revenus, 5 enfants |
      | C5 | 2026 | 911400 | 29.91 | 272599.70 | bas de tranche médiane | couple à deux revenus, 5 enfants |
      | C5 | 2026 | 913799 | 29.91 | 273317.25 | haut de tranche médiane | couple à deux revenus, 5 enfants |
      | C5 | 2026 | 98106600 | 40.48 | 39713551.65 | bas de dernière tranche | couple à deux revenus, 5 enfants |
      | C5 | 2026 | 99999999 | 40.48 | 40479999.55 | plafond de saisie | couple à deux revenus, 5 enfants |
      | H0 | 2026 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, sans enfant |
      | H0 | 2026 | 46199 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, sans enfant |
      | H0 | 2026 | 46200 | 0.06 | 27.70 | premier franc imposé | famille monoparentale, sans enfant |
      | H0 | 2026 | 832200 | 31.04 | 258314.85 | bas de tranche médiane | famille monoparentale, sans enfant |
      | H0 | 2026 | 834599 | 31.04 | 259059.50 | haut de tranche médiane | famille monoparentale, sans enfant |
      | H0 | 2026 | 98106600 | 40.50 | 39733173.00 | bas de dernière tranche | famille monoparentale, sans enfant |
      | H0 | 2026 | 99999999 | 40.50 | 40499999.55 | plafond de saisie | famille monoparentale, sans enfant |
      | H1 | 2026 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, 1 enfant |
      | H1 | 2026 | 71999 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, 1 enfant |
      | H1 | 2026 | 72000 | 0.08 | 57.60 | premier franc imposé | famille monoparentale, 1 enfant |
      | H1 | 2026 | 885000 | 30.76 | 272226.00 | bas de tranche médiane | famille monoparentale, 1 enfant |
      | H1 | 2026 | 887399 | 30.76 | 272963.90 | haut de tranche médiane | famille monoparentale, 1 enfant |
      | H1 | 2026 | 98106600 | 40.49 | 39723362.30 | bas de dernière tranche | famille monoparentale, 1 enfant |
      | H1 | 2026 | 99999999 | 40.49 | 40489999.55 | plafond de saisie | famille monoparentale, 1 enfant |
      | H2 | 2026 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, 2 enfants |
      | H2 | 2026 | 89999 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, 2 enfants |
      | H2 | 2026 | 90000 | 0.06 | 54.00 | premier franc imposé | famille monoparentale, 2 enfants |
      | H2 | 2026 | 921000 | 30.43 | 280260.30 | bas de tranche médiane | famille monoparentale, 2 enfants |
      | H2 | 2026 | 923399 | 30.43 | 280990.30 | haut de tranche médiane | famille monoparentale, 2 enfants |
      | H2 | 2026 | 98106600 | 40.48 | 39713551.65 | bas de dernière tranche | famille monoparentale, 2 enfants |
      | H2 | 2026 | 99999999 | 40.48 | 40479999.55 | plafond de saisie | famille monoparentale, 2 enfants |
      | H3 | 2026 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, 3 enfants |
      | H3 | 2026 | 107999 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, 3 enfants |
      | H3 | 2026 | 108000 | 0.05 | 54.00 | premier franc imposé | famille monoparentale, 3 enfants |
      | H3 | 2026 | 957000 | 30.18 | 288822.60 | bas de tranche médiane | famille monoparentale, 3 enfants |
      | H3 | 2026 | 959399 | 30.18 | 289546.60 | haut de tranche médiane | famille monoparentale, 3 enfants |
      | H3 | 2026 | 98106600 | 40.48 | 39713551.65 | bas de dernière tranche | famille monoparentale, 3 enfants |
      | H3 | 2026 | 99999999 | 40.48 | 40479999.55 | plafond de saisie | famille monoparentale, 3 enfants |
      | H4 | 2026 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, 4 enfants |
      | H4 | 2026 | 125999 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, 4 enfants |
      | H4 | 2026 | 126000 | 0.04 | 50.40 | premier franc imposé | famille monoparentale, 4 enfants |
      | H4 | 2026 | 993000 | 29.96 | 297502.80 | bas de tranche médiane | famille monoparentale, 4 enfants |
      | H4 | 2026 | 995399 | 29.96 | 298221.50 | haut de tranche médiane | famille monoparentale, 4 enfants |
      | H4 | 2026 | 98106600 | 40.47 | 39703741.00 | bas de dernière tranche | famille monoparentale, 4 enfants |
      | H4 | 2026 | 99999999 | 40.47 | 40469999.55 | plafond de saisie | famille monoparentale, 4 enfants |
      | H5 | 2026 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, 5 enfants |
      | H5 | 2026 | 143999 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, 5 enfants |
      | H5 | 2026 | 144000 | 0.03 | 43.20 | premier franc imposé | famille monoparentale, 5 enfants |
      | H5 | 2026 | 1029000 | 29.75 | 306127.50 | bas de tranche médiane | famille monoparentale, 5 enfants |
      | H5 | 2026 | 1031399 | 29.75 | 306841.20 | haut de tranche médiane | famille monoparentale, 5 enfants |
      | H5 | 2026 | 98106600 | 40.47 | 39703741.00 | bas de dernière tranche | famille monoparentale, 5 enfants |
      | H5 | 2026 | 99999999 | 40.47 | 40469999.55 | plafond de saisie | famille monoparentale, 5 enfants |

    @sans-ecran @ecart-publication
    Exemples: écarts entre le service existant et la publication officielle
      | barème | année | revenu | taux | impôt | cas | situation |
      | H1 | 2024 | 880200 | 32.83 | 288969.65 | bas de tranche médiane | famille monoparentale, 1 enfant |
      | H1 | 2024 | 882599 | 32.83 | 289757.25 | haut de tranche médiane | famille monoparentale, 1 enfant |
