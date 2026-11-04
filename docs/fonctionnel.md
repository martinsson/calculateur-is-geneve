# Connaissance fonctionnelle : calculette de l'impôt à la source (Genève)

Application existante : <https://ge.ch/afcael2pub/calculette/#/calculette/etape1>.
Tout ce document vient de l'observation de l'application, de ses sources front (source map publique)
et des publications officielles. Aucune règle n'a été validée par l'AFC : les points incertains sont listés à la fin.

## Parcours

1. **Saisie** : année fiscale, barème, revenu annuel du contribuable. Pour un barème `Cr*`, s'ajoutent le revenu du conjoint et la case « Pour le taux ».
2. **Résultat** : tableaux de restitution, puis bouton « Autre simulation » qui revient à la saisie avec les valeurs conservées.

## Années et barèmes

- 3 années proposées : les 3 dernières ouvertes (2024, 2025, 2026 aujourd'hui). Aucune n'est présélectionnée.
- 30 barèmes dans cet ordre : `A0-5`, `B0-5`, `C0-5`, `H0-5`, `Cr0-5`.
- `A`, `B`, `C`, `H` sont des barèmes de perception, appliqués par l'employeur.
- `Cr` sont des barèmes de rectification, appliqués par l'AFC à un couple à deux revenus.

## Calcul de perception (A, B, C, H)

1. Revenu mensuel = revenu annuel / 12.
2. Le taux est celui de la tranche mensuelle publiée qui contient ce revenu mensuel.
3. Impôt = revenu annuel × taux, **tronqué** au multiple de 5 centimes inférieur.

| Cas | Taux | Impôt |
|---|---|---|
| Revenu à 0 | `null` | `null` |
| Tranche à 0 % | 0 | `null` |
| Cas général | taux de la tranche | calculé comme ci-dessus |

Ce modèle a été vérifié sur 115 points 2026 contre le fichier ASCII officiel, puis il est rejoué par les scénarios générés.

## Calcul de rectification (Cr-n)

- Prélèvement de chaque conjoint : barème **C-n** appliqué à son propre revenu.
- Impôt global : barème **Cr-n** appliqué au revenu cumulé.
- `impotRemboursement` = impôt global − somme des prélèvements. **Négatif = remboursement** pour le contribuable.

À l'écran le signe est inversé (`solde`) :

| Solde API | Écran | Message complémentaire |
|---|---|---|
| < −500 | « Remboursement par l'AFC » | barème ajusté, lien vers le formulaire de prélèvement |
| −500 à < 0 | « Remboursement par l'AFC » | aucun |
| 0 à 800 | « Somme restant due par le contribuable (en CHF) » | aucun |
| > 800 | « Somme restant due par le contribuable (en CHF) » | anticiper en provisionnant, lien de contact AFC |

## Option « Pour le taux »

Le revenu du conjoint sert uniquement à déterminer le taux : seul le revenu du contribuable est imposé.

- Prélèvement : celui du contribuable seul ; les lignes conjoint sont vides ; le total couple égale le prélèvement du contribuable.
- Revenu pour le taux : le cumul. Revenu imposé : celui du contribuable.
- Taux : `tauxGlobal`, calculé sur le cumul.
- Impôt = revenu du contribuable × taux, **sans troncature à 5 centimes** (calcul fait par le front, anomalie A-01).
- Solde = prélèvement − impôt ; positif = remboursement.

Exemple Cr0 2026, 60'000 / 40'000 : prélèvement 4'560, taux 5.24 %, impôt 3'144, remboursement 1'416.

## Affichage

- Montants en francs entiers, séparateur `'` (anomalie A-10 : 26.45 s'affiche 26).
- Taux à 2 décimales.
- Avertissement : « Ces résultats sont fournis à titre d'information selon les éléments saisis et n'engagent en aucune façon l'administration fiscale. »
- Légendes de rectification : prélèvement en année N, rectification en année **N+1**.

## Saisie des revenus

- Chiffres uniquement à la frappe, 8 au maximum.
- En quittant le champ : format `12'345`. En cliquant dans le champ : le format est retiré.
- Champs obligatoires signalés par « Ce champ est obligatoire », uniquement après une première validation.
- La touche Entrée valide.

## Taux de change de l'infobulle conjoint

Si l'année choisie est antérieure à l'année courante, le front prend le cours de cette année ; sinon celui de l'année précédente. La valeur affichée est `valeurCloture` en EUR. Elle n'intervient pas dans le calcul : c'est une information pour convertir soi-même un revenu.

## Questions ouvertes pour le métier

1. Quelles anomalies conserver dans la réécriture ? (voir `anomalies.md`)
2. H0 est proposé et calculé, mais absent des publications officielles : à retirer ou à documenter ?
3. « Pour le taux » : l'impôt doit-il être tronqué à 5 centimes comme partout ailleurs ?
4. Année N+1 dans la légende de rectification : à confirmer.
5. Les années 2018-2023 restent accessibles par l'API mais pas par l'écran : à conserver ?
6. Quelle version des barèmes 2024 fait foi ? Le service s'écarte par endroits du fichier officiel téléchargé (A-14, A-15).
7. Les services du formulaire de prélèvement (`/is/pdfAnnonce`, `/is/determinerBaremeAjuste`, `/bareme/determinerBareme`) sont-ils dans le périmètre ? Ils n'ont pas été testés.
