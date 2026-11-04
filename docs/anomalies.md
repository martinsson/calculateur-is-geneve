# Anomalies et comportements à trancher

**Aucune correction sur l'application existante avant la fin de la réécriture.** Les anomalies sont seulement signalées en issues GitHub, avec le label `issue` (défaut constaté) ou `suspectedissue` (à confirmer). La colonne « Proposition » concerne la réécriture.

Les scénarios tagués `@anomalie` figent le comportement **actuel**, pas le comportement souhaité. Pour chacun, la réécriture devra décider : conserver, ou corriger et adapter le scénario.

| ID | Constat | Où | Proposition | Issue |
|---|---|---|---|---|
| A-01 | Le front envoie `isPourLeTaux`, le backend attend `pourLeTaux` : l'option est ignorée et le front recalcule le résultat (« Workaround temporaire »), sans troncature à 5 centimes. | front + API | Porter la règle dans le backend | [#1](https://github.com/martinsson/calculateur-is-geneve/issues/1) |
| A-02 | Après « Autre simulation », la progression reste à « ETAPE 2/2 » (le `mounted` n'est pas rejoué à cause du keep-alive). | front | Corriger | [#2](https://github.com/martinsson/calculateur-is-geneve/issues/2) |
| A-03 | Recharger ou ouvrir directement l'étape 2 affiche une erreur technique. | front | Rediriger vers la saisie | [#3](https://github.com/martinsson/calculateur-is-geneve/issues/3) |
| A-04 | L'échec de la liste des années affiche une erreur brute et des options parasites. | front | Corriger | [#4](https://github.com/martinsson/calculateur-is-geneve/issues/4) |
| A-05 | H0 est proposé et calculé. Il est publié dans le PDF « Barèmes de rectification », mais absent de l'ASCII et du PDF de perception. | API | Question métier | [#5](https://github.com/martinsson/calculateur-is-geneve/issues/5) |
| A-06 | HTTP 200 avec un message d'erreur ou un corps vide (`lastPeriod` hors limites, `list` hors années). | API | 400 / 404 | [#6](https://github.com/martinsson/calculateur-is-geneve/issues/6) |
| A-07 | 500 sur des erreurs client (paramètre non numérique, corps incomplet, mauvaise méthode, absence de `x-tab`), avec des détails techniques Java exposés. | API | 4xx sans fuite | [#7](https://github.com/martinsson/calculateur-is-geneve/issues/7) |
| A-08 | Revenus négatifs ou vides, année absente : 200 sans erreur. | API | Valider l'entrée | [#8](https://github.com/martinsson/calculateur-is-geneve/issues/8) |
| A-09 | Un cours de change absent renvoie le dernier cours connu, sans le signaler. | API | Question métier | [#9](https://github.com/martinsson/calculateur-is-geneve/issues/9) |
| A-10 | L'écran arrondit au franc alors que l'impôt est calculé au 5 centimes. | front | Question métier | [#10](https://github.com/martinsson/calculateur-is-geneve/issues/10) |
| A-11 | Aucune année par défaut, mais les barèmes de la 1re année sont préchargés. | front | Sans impact | [#11](https://github.com/martinsson/calculateur-is-geneve/issues/11) |
| A-12 | La source map du front est publique. | déploiement | Retirer | [#12](https://github.com/martinsson/calculateur-is-geneve/issues/12) |
| A-13 | Le texte d'aide sur les barèmes ne mentionne que C et Cr. Un lien cité dans les sources (`baremes-perception-b-c-h-…`) renvoie 410. | contenu | Mettre à jour | [#13](https://github.com/martinsson/calculateur-is-geneve/issues/13) |
| A-14 | Barèmes Cr0 à Cr4 de 2024, tranches larges de 100 CHF par mois : le dernier franc annuel bascule dans la tranche suivante, alors que la publication le garde dans la sienne. Ex. Cr0 : 61'199 donne 0.18 % au lieu de 0 ; 62'399 donne 0.40 % au lieu de 0.18 %. Tranches de 50 CHF et années 2025-2026 : pas d'écart sur les points testés. | données ou calcul | Suivre la publication | [#14](https://github.com/martinsson/calculateur-is-geneve/issues/14) |
| A-15 | Barèmes de perception de 2024 : certaines tranches isolées ont un taux inférieur de 0.01 point à la publication, leurs voisines concordant. Constaté sur H1 (73'350 CHF/mois : 32.82 % contre 32.83 %), A2 (38'050 : 29.40 contre 29.41), A4 (40'950 : 27.78 contre 27.79), B2 (162'350 : 37.41 contre 37.42). Le fichier utilisé est `tar24GE.txt`, daté du 1er décembre 2023 : le service a peut-être reçu une version plus récente. | données | Vérifier auprès de l'AFC quelle version fait foi | [#15](https://github.com/martinsson/calculateur-is-geneve/issues/15) |
| A-16 | Un revenu avec centimes dans le dernier franc d'une tranche passe à la tranche suivante : le service arrondit au franc supérieur pour choisir la tranche. Les publications ne disent rien des centimes. | API (l'écran n'envoie que des francs) | Question métier | [#16](https://github.com/martinsson/calculateur-is-geneve/issues/16) |
| A-17 | Publications `Cr` incohérentes : colonne mensuelle chevauchante en 2021, une ligne mensuelle fausse en 2025 et 2026, trou entre deux tranches en 2024. Le service suit l'annuelle. | publication AFC | À signaler à l'AFC | [#17](https://github.com/martinsson/calculateur-is-geneve/issues/17) |

A-14 et A-15 opposent le service à une publication officielle. Les exemples portant la valeur officielle sont tagués `@ecart-publication` : exclus sur l'existant, exigés avec `CALCULETTE_CIBLE=reecriture`. Le comportement actuel est figé dans `features/11-ecarts-publication.feature`, tagué `@service-existant`. Le balayage tolère sur l'existant uniquement les écarts listés dans `testdata/baremes/ecarts-service-existant.csv`.

Le balayage étant échantillonné, d'autres écarts de ce type peuvent exister sur des tranches non testées du service public. Une réécriture balayée avec un pas de 1 sera, elle, vérifiée sur toutes les tranches.
