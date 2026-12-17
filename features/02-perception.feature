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
      | A0 | 2027 | 95000 | 12.73 | 12093.50 | revenu courant | personne seule sans enfant |
      | A1 | 2027 | 95000 | 8.71 | 8274.50 | revenu courant | personne seule versant une pension, 1 charge |
      | A2 | 2027 | 95000 | 4.77 | 4531.50 | revenu courant | personne seule versant une pension, 2 charges |
      | A3 | 2027 | 95000 | 1.43 | 1358.50 | revenu courant | personne seule versant une pension, 3 charges |
      | A4 | 2027 | 95000 | 0.24 | 228.00 | revenu courant | personne seule versant une pension, 4 charges |
      | A5 | 2027 | 95000 | 0.17 | 161.50 | revenu courant | personne seule versant une pension, 5 charges |
      | B0 | 2027 | 95000 | 5.24 | 4978.00 | revenu courant | couple à un revenu, sans enfant |
      | B1 | 2027 | 95000 | 1.83 | 1738.50 | revenu courant | couple à un revenu, 1 enfant |
      | B2 | 2027 | 95000 | 0.00 | 0.00 | revenu courant | couple à un revenu, 2 enfants |
      | B3 | 2027 | 95000 | 0.00 | 0.00 | revenu courant | couple à un revenu, 3 enfants |
      | B4 | 2027 | 95000 | 0.00 | 0.00 | revenu courant | couple à un revenu, 4 enfants |
      | B5 | 2027 | 95000 | 0.00 | 0.00 | revenu courant | couple à un revenu, 5 enfants |
      | C0 | 2027 | 95000 | 11.91 | 11314.50 | revenu courant | couple à deux revenus, sans enfant |
      | C1 | 2027 | 95000 | 9.48 | 9006.00 | revenu courant | couple à deux revenus, 1 enfant |
      | C2 | 2027 | 95000 | 7.03 | 6678.50 | revenu courant | couple à deux revenus, 2 enfants |
      | C3 | 2027 | 95000 | 4.67 | 4436.50 | revenu courant | couple à deux revenus, 3 enfants |
      | C4 | 2027 | 95000 | 2.50 | 2375.00 | revenu courant | couple à deux revenus, 4 enfants |
      | C5 | 2027 | 95000 | 0.77 | 731.50 | revenu courant | couple à deux revenus, 5 enfants |
      | H1 | 2027 | 95000 | 3.24 | 3078.00 | revenu courant | famille monoparentale, 1 enfant |
      | H2 | 2027 | 95000 | 0.51 | 484.50 | revenu courant | famille monoparentale, 2 enfants |
      | H3 | 2027 | 95000 | 0.00 | 0.00 | revenu courant | famille monoparentale, 3 enfants |
      | H4 | 2027 | 95000 | 0.00 | 0.00 | revenu courant | famille monoparentale, 4 enfants |
      | H5 | 2027 | 95000 | 0.00 | 0.00 | revenu courant | famille monoparentale, 5 enfants |

    @sans-ecran
    Exemples: valeurs limites de chaque barème
      | barème | année | revenu | taux | impôt | cas | situation |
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
      | A0 | 2027 | 0 | 0.00 | 0.00 | revenu nul | personne seule sans enfant |
      | A0 | 2027 | 29399 | 0.00 | 0.00 | dernier franc sans impôt | personne seule sans enfant |
      | A0 | 2027 | 29400 | 0.09 | 26.45 | premier franc imposé | personne seule sans enfant |
      | A0 | 2027 | 798600 | 33.58 | 268169.85 | bas de tranche médiane | personne seule sans enfant |
      | A0 | 2027 | 800999 | 33.58 | 268975.45 | haut de tranche médiane | personne seule sans enfant |
      | A0 | 2027 | 98106600 | 40.55 | 39782226.30 | bas de dernière tranche | personne seule sans enfant |
      | A0 | 2027 | 99999999 | 40.55 | 40549999.55 | plafond de saisie | personne seule sans enfant |
      | A1 | 2027 | 0 | 0.00 | 0.00 | revenu nul | personne seule versant une pension, 1 charge |
      | A1 | 2027 | 38399 | 0.00 | 0.00 | dernier franc sans impôt | personne seule versant une pension, 1 charge |
      | A1 | 2027 | 38400 | 0.07 | 26.85 | premier franc imposé | personne seule versant une pension, 1 charge |
      | A1 | 2027 | 817800 | 32.99 | 269792.20 | bas de tranche médiane | personne seule versant une pension, 1 charge |
      | A1 | 2027 | 820199 | 32.99 | 270583.65 | haut de tranche médiane | personne seule versant une pension, 1 charge |
      | A1 | 2027 | 98106600 | 40.55 | 39782226.30 | bas de dernière tranche | personne seule versant une pension, 1 charge |
      | A1 | 2027 | 99999999 | 40.55 | 40549999.55 | plafond de saisie | personne seule versant une pension, 1 charge |
      | A2 | 2027 | 0 | 0.00 | 0.00 | revenu nul | personne seule versant une pension, 2 charges |
      | A2 | 2027 | 47399 | 0.00 | 0.00 | dernier franc sans impôt | personne seule versant une pension, 2 charges |
      | A2 | 2027 | 47400 | 0.05 | 23.70 | premier franc imposé | personne seule versant une pension, 2 charges |
      | A2 | 2027 | 834600 | 32.41 | 270493.85 | bas de tranche médiane | personne seule versant une pension, 2 charges |
      | A2 | 2027 | 836999 | 32.41 | 271271.35 | haut de tranche médiane | personne seule versant une pension, 2 charges |
      | A2 | 2027 | 98106600 | 40.54 | 39772415.60 | bas de dernière tranche | personne seule versant une pension, 2 charges |
      | A2 | 2027 | 99999999 | 40.54 | 40539999.55 | plafond de saisie | personne seule versant une pension, 2 charges |
      | A3 | 2027 | 0 | 0.00 | 0.00 | revenu nul | personne seule versant une pension, 3 charges |
      | A3 | 2027 | 56399 | 0.00 | 0.00 | dernier franc sans impôt | personne seule versant une pension, 3 charges |
      | A3 | 2027 | 56400 | 0.04 | 22.55 | premier franc imposé | personne seule versant une pension, 3 charges |
      | A3 | 2027 | 853800 | 31.88 | 272191.40 | bas de tranche médiane | personne seule versant une pension, 3 charges |
      | A3 | 2027 | 856199 | 31.88 | 272956.20 | haut de tranche médiane | personne seule versant une pension, 3 charges |
      | A3 | 2027 | 98106600 | 40.53 | 39762604.95 | bas de dernière tranche | personne seule versant une pension, 3 charges |
      | A3 | 2027 | 99999999 | 40.53 | 40529999.55 | plafond de saisie | personne seule versant une pension, 3 charges |
      | A4 | 2027 | 0 | 0.00 | 0.00 | revenu nul | personne seule versant une pension, 4 charges |
      | A4 | 2027 | 65399 | 0.00 | 0.00 | dernier franc sans impôt | personne seule versant une pension, 4 charges |
      | A4 | 2027 | 65400 | 0.04 | 26.15 | premier franc imposé | personne seule versant une pension, 4 charges |
      | A4 | 2027 | 870600 | 31.34 | 272846.00 | bas de tranche médiane | personne seule versant une pension, 4 charges |
      | A4 | 2027 | 872999 | 31.34 | 273597.85 | haut de tranche médiane | personne seule versant une pension, 4 charges |
      | A4 | 2027 | 98106600 | 40.53 | 39762604.95 | bas de dernière tranche | personne seule versant une pension, 4 charges |
      | A4 | 2027 | 99999999 | 40.53 | 40529999.55 | plafond de saisie | personne seule versant une pension, 4 charges |
      | A5 | 2027 | 0 | 0.00 | 0.00 | revenu nul | personne seule versant une pension, 5 charges |
      | A5 | 2027 | 74399 | 0.00 | 0.00 | dernier franc sans impôt | personne seule versant une pension, 5 charges |
      | A5 | 2027 | 74400 | 0.04 | 29.75 | premier franc imposé | personne seule versant une pension, 5 charges |
      | A5 | 2027 | 889800 | 30.85 | 274503.30 | bas de tranche médiane | personne seule versant une pension, 5 charges |
      | A5 | 2027 | 892199 | 30.85 | 275243.35 | haut de tranche médiane | personne seule versant une pension, 5 charges |
      | A5 | 2027 | 98106600 | 40.52 | 39752794.30 | bas de dernière tranche | personne seule versant une pension, 5 charges |
      | A5 | 2027 | 99999999 | 40.52 | 40519999.55 | plafond de saisie | personne seule versant une pension, 5 charges |
      | B0 | 2027 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, sans enfant |
      | B0 | 2027 | 50999 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, sans enfant |
      | B0 | 2027 | 51000 | 0.05 | 25.50 | premier franc imposé | couple à un revenu, sans enfant |
      | B0 | 2027 | 841800 | 30.77 | 259021.85 | bas de tranche médiane | couple à un revenu, sans enfant |
      | B0 | 2027 | 844199 | 30.77 | 259760.00 | haut de tranche médiane | couple à un revenu, sans enfant |
      | B0 | 2027 | 98106600 | 40.52 | 39752794.30 | bas de dernière tranche | couple à un revenu, sans enfant |
      | B0 | 2027 | 99999999 | 40.52 | 40519999.55 | plafond de saisie | couple à un revenu, sans enfant |
      | B1 | 2027 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, 1 enfant |
      | B1 | 2027 | 80999 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, 1 enfant |
      | B1 | 2027 | 81000 | 0.04 | 32.40 | premier franc imposé | couple à un revenu, 1 enfant |
      | B1 | 2027 | 901800 | 30.55 | 275499.90 | bas de tranche médiane | couple à un revenu, 1 enfant |
      | B1 | 2027 | 904199 | 30.55 | 276232.75 | haut de tranche médiane | couple à un revenu, 1 enfant |
      | B1 | 2027 | 98106600 | 40.52 | 39752794.30 | bas de dernière tranche | couple à un revenu, 1 enfant |
      | B1 | 2027 | 99999999 | 40.52 | 40519999.55 | plafond de saisie | couple à un revenu, 1 enfant |
      | B2 | 2027 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, 2 enfants |
      | B2 | 2027 | 98999 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, 2 enfants |
      | B2 | 2027 | 99000 | 0.01 | 9.90 | premier franc imposé | couple à un revenu, 2 enfants |
      | B2 | 2027 | 937800 | 30.29 | 284059.60 | bas de tranche médiane | couple à un revenu, 2 enfants |
      | B2 | 2027 | 940199 | 30.29 | 284786.25 | haut de tranche médiane | couple à un revenu, 2 enfants |
      | B2 | 2027 | 98106600 | 40.51 | 39742983.65 | bas de dernière tranche | couple à un revenu, 2 enfants |
      | B2 | 2027 | 99999999 | 40.51 | 40509999.55 | plafond de saisie | couple à un revenu, 2 enfants |
      | B3 | 2027 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, 3 enfants |
      | B3 | 2027 | 117599 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, 3 enfants |
      | B3 | 2027 | 117600 | 0.05 | 58.80 | premier franc imposé | couple à un revenu, 3 enfants |
      | B3 | 2027 | 976200 | 30.07 | 293543.30 | bas de tranche médiane | couple à un revenu, 3 enfants |
      | B3 | 2027 | 978599 | 30.07 | 294264.70 | haut de tranche médiane | couple à un revenu, 3 enfants |
      | B3 | 2027 | 98106600 | 40.50 | 39733173.00 | bas de dernière tranche | couple à un revenu, 3 enfants |
      | B3 | 2027 | 99999999 | 40.50 | 40499999.55 | plafond de saisie | couple à un revenu, 3 enfants |
      | B4 | 2027 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, 4 enfants |
      | B4 | 2027 | 135599 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, 4 enfants |
      | B4 | 2027 | 135600 | 0.03 | 40.65 | premier franc imposé | couple à un revenu, 4 enfants |
      | B4 | 2027 | 1012200 | 29.85 | 302141.70 | bas de tranche médiane | couple à un revenu, 4 enfants |
      | B4 | 2027 | 1014599 | 29.85 | 302857.80 | haut de tranche médiane | couple à un revenu, 4 enfants |
      | B4 | 2027 | 98106600 | 40.50 | 39733173.00 | bas de dernière tranche | couple à un revenu, 4 enfants |
      | B4 | 2027 | 99999999 | 40.50 | 40499999.55 | plafond de saisie | couple à un revenu, 4 enfants |
      | B5 | 2027 | 0 | 0.00 | 0.00 | revenu nul | couple à un revenu, 5 enfants |
      | B5 | 2027 | 153599 | 0.00 | 0.00 | dernier franc sans impôt | couple à un revenu, 5 enfants |
      | B5 | 2027 | 153600 | 0.02 | 30.70 | premier franc imposé | couple à un revenu, 5 enfants |
      | B5 | 2027 | 1048200 | 29.65 | 310791.30 | bas de tranche médiane | couple à un revenu, 5 enfants |
      | B5 | 2027 | 1050599 | 29.65 | 311502.60 | haut de tranche médiane | couple à un revenu, 5 enfants |
      | B5 | 2027 | 98106600 | 40.49 | 39723362.30 | bas de dernière tranche | couple à un revenu, 5 enfants |
      | B5 | 2027 | 99999999 | 40.49 | 40489999.55 | plafond de saisie | couple à un revenu, 5 enfants |
      | C0 | 2027 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, sans enfant |
      | C0 | 2027 | 31799 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, sans enfant |
      | C0 | 2027 | 31800 | 0.06 | 19.05 | premier franc imposé | couple à deux revenus, sans enfant |
      | C0 | 2027 | 803400 | 31.03 | 249295.00 | bas de tranche médiane | couple à deux revenus, sans enfant |
      | C0 | 2027 | 805799 | 31.03 | 250039.40 | haut de tranche médiane | couple à deux revenus, sans enfant |
      | C0 | 2027 | 98106600 | 40.52 | 39752794.30 | bas de dernière tranche | couple à deux revenus, sans enfant |
      | C0 | 2027 | 99999999 | 40.52 | 40519999.55 | plafond de saisie | couple à deux revenus, sans enfant |
      | C1 | 2027 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, 1 enfant |
      | C1 | 2027 | 41399 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, 1 enfant |
      | C1 | 2027 | 41400 | 0.11 | 45.50 | premier franc imposé | couple à deux revenus, 1 enfant |
      | C1 | 2027 | 822600 | 30.76 | 253031.75 | bas de tranche médiane | couple à deux revenus, 1 enfant |
      | C1 | 2027 | 824999 | 30.76 | 253769.65 | haut de tranche médiane | couple à deux revenus, 1 enfant |
      | C1 | 2027 | 98106600 | 40.52 | 39752794.30 | bas de dernière tranche | couple à deux revenus, 1 enfant |
      | C1 | 2027 | 99999999 | 40.52 | 40519999.55 | plafond de saisie | couple à deux revenus, 1 enfant |
      | C2 | 2027 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, 2 enfants |
      | C2 | 2027 | 50399 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, 2 enfants |
      | C2 | 2027 | 50400 | 0.01 | 5.00 | premier franc imposé | couple à deux revenus, 2 enfants |
      | C2 | 2027 | 841800 | 30.49 | 256664.80 | bas de tranche médiane | couple à deux revenus, 2 enfants |
      | C2 | 2027 | 844199 | 30.49 | 257396.25 | haut de tranche médiane | couple à deux revenus, 2 enfants |
      | C2 | 2027 | 98106600 | 40.52 | 39752794.30 | bas de dernière tranche | couple à deux revenus, 2 enfants |
      | C2 | 2027 | 99999999 | 40.52 | 40519999.55 | plafond de saisie | couple à deux revenus, 2 enfants |
      | C3 | 2027 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, 3 enfants |
      | C3 | 2027 | 59999 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, 3 enfants |
      | C3 | 2027 | 60000 | 0.05 | 30.00 | premier franc imposé | couple à deux revenus, 3 enfants |
      | C3 | 2027 | 861000 | 30.24 | 260366.40 | bas de tranche médiane | couple à deux revenus, 3 enfants |
      | C3 | 2027 | 863399 | 30.24 | 261091.85 | haut de tranche médiane | couple à deux revenus, 3 enfants |
      | C3 | 2027 | 98106600 | 40.51 | 39742983.65 | bas de dernière tranche | couple à deux revenus, 3 enfants |
      | C3 | 2027 | 99999999 | 40.51 | 40509999.55 | plafond de saisie | couple à deux revenus, 3 enfants |
      | C4 | 2027 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, 4 enfants |
      | C4 | 2027 | 69599 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, 4 enfants |
      | C4 | 2027 | 69600 | 0.08 | 55.65 | premier franc imposé | couple à deux revenus, 4 enfants |
      | C4 | 2027 | 880200 | 30.00 | 264060.00 | bas de tranche médiane | couple à deux revenus, 4 enfants |
      | C4 | 2027 | 882599 | 30.00 | 264779.70 | haut de tranche médiane | couple à deux revenus, 4 enfants |
      | C4 | 2027 | 98106600 | 40.51 | 39742983.65 | bas de dernière tranche | couple à deux revenus, 4 enfants |
      | C4 | 2027 | 99999999 | 40.51 | 40509999.55 | plafond de saisie | couple à deux revenus, 4 enfants |
      | C5 | 2027 | 0 | 0.00 | 0.00 | revenu nul | couple à deux revenus, 5 enfants |
      | C5 | 2027 | 85799 | 0.00 | 0.00 | dernier franc sans impôt | couple à deux revenus, 5 enfants |
      | C5 | 2027 | 85800 | 0.01 | 8.55 | premier franc imposé | couple à deux revenus, 5 enfants |
      | C5 | 2027 | 911400 | 29.89 | 272417.45 | bas de tranche médiane | couple à deux revenus, 5 enfants |
      | C5 | 2027 | 913799 | 29.89 | 273134.50 | haut de tranche médiane | couple à deux revenus, 5 enfants |
      | C5 | 2027 | 98106600 | 40.51 | 39742983.65 | bas de dernière tranche | couple à deux revenus, 5 enfants |
      | C5 | 2027 | 99999999 | 40.51 | 40509999.55 | plafond de saisie | couple à deux revenus, 5 enfants |
      | H1 | 2027 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, 1 enfant |
      | H1 | 2027 | 72599 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, 1 enfant |
      | H1 | 2027 | 72600 | 0.06 | 43.55 | premier franc imposé | famille monoparentale, 1 enfant |
      | H1 | 2027 | 885000 | 30.74 | 272049.00 | bas de tranche médiane | famille monoparentale, 1 enfant |
      | H1 | 2027 | 887399 | 30.74 | 272786.45 | haut de tranche médiane | famille monoparentale, 1 enfant |
      | H1 | 2027 | 98106600 | 40.52 | 39752794.30 | bas de dernière tranche | famille monoparentale, 1 enfant |
      | H1 | 2027 | 99999999 | 40.52 | 40519999.55 | plafond de saisie | famille monoparentale, 1 enfant |
      | H2 | 2027 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, 2 enfants |
      | H2 | 2027 | 90599 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, 2 enfants |
      | H2 | 2027 | 90600 | 0.03 | 27.15 | premier franc imposé | famille monoparentale, 2 enfants |
      | H2 | 2027 | 921000 | 30.41 | 280076.10 | bas de tranche médiane | famille monoparentale, 2 enfants |
      | H2 | 2027 | 923399 | 30.41 | 280805.60 | haut de tranche médiane | famille monoparentale, 2 enfants |
      | H2 | 2027 | 98106600 | 40.51 | 39742983.65 | bas de dernière tranche | famille monoparentale, 2 enfants |
      | H2 | 2027 | 99999999 | 40.51 | 40509999.55 | plafond de saisie | famille monoparentale, 2 enfants |
      | H3 | 2027 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, 3 enfants |
      | H3 | 2027 | 108599 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, 3 enfants |
      | H3 | 2027 | 108600 | 0.01 | 10.85 | premier franc imposé | famille monoparentale, 3 enfants |
      | H3 | 2027 | 957000 | 30.16 | 288631.20 | bas de tranche médiane | famille monoparentale, 3 enfants |
      | H3 | 2027 | 959399 | 30.16 | 289354.70 | haut de tranche médiane | famille monoparentale, 3 enfants |
      | H3 | 2027 | 98106600 | 40.51 | 39742983.65 | bas de dernière tranche | famille monoparentale, 3 enfants |
      | H3 | 2027 | 99999999 | 40.51 | 40509999.55 | plafond de saisie | famille monoparentale, 3 enfants |
      | H4 | 2027 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, 4 enfants |
      | H4 | 2027 | 127199 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, 4 enfants |
      | H4 | 2027 | 127200 | 0.04 | 50.85 | premier franc imposé | famille monoparentale, 4 enfants |
      | H4 | 2027 | 995400 | 29.96 | 298221.80 | bas de tranche médiane | famille monoparentale, 4 enfants |
      | H4 | 2027 | 997799 | 29.96 | 298940.55 | haut de tranche médiane | famille monoparentale, 4 enfants |
      | H4 | 2027 | 98106600 | 40.50 | 39733173.00 | bas de dernière tranche | famille monoparentale, 4 enfants |
      | H4 | 2027 | 99999999 | 40.50 | 40499999.55 | plafond de saisie | famille monoparentale, 4 enfants |
      | H5 | 2027 | 0 | 0.00 | 0.00 | revenu nul | famille monoparentale, 5 enfants |
      | H5 | 2027 | 145199 | 0.00 | 0.00 | dernier franc sans impôt | famille monoparentale, 5 enfants |
      | H5 | 2027 | 145200 | 0.02 | 29.00 | premier franc imposé | famille monoparentale, 5 enfants |
      | H5 | 2027 | 1031400 | 29.74 | 306738.35 | bas de tranche médiane | famille monoparentale, 5 enfants |
      | H5 | 2027 | 1033799 | 29.74 | 307451.80 | haut de tranche médiane | famille monoparentale, 5 enfants |
      | H5 | 2027 | 98106600 | 40.49 | 39723362.30 | bas de dernière tranche | famille monoparentale, 5 enfants |
      | H5 | 2027 | 99999999 | 40.49 | 40489999.55 | plafond de saisie | famille monoparentale, 5 enfants |
