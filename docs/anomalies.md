# Anomalies et comportements à trancher

Les scénarios tagués `@anomalie` figent le comportement **actuel**, pas le comportement souhaité. Pour chacun, la réécriture devra décider : conserver, ou corriger et adapter le scénario.

| ID | Constat | Où | Proposition |
|---|---|---|---|
| A-01 | Le front envoie `isPourLeTaux`, le backend attend `pourLeTaux` : l'option est ignorée et le front recalcule le résultat (« Workaround temporaire »), sans troncature à 5 centimes. | front + API | Porter la règle dans le backend |
| A-02 | Après « Autre simulation », la progression reste à « ETAPE 2/2 » (le `mounted` n'est pas rejoué à cause du keep-alive). | front | Corriger |
| A-03 | Recharger ou ouvrir directement l'étape 2 affiche une erreur technique. | front | Rediriger vers la saisie |
| A-04 | L'échec de la liste des années affiche une erreur brute et des options parasites. | front | Corriger |
| A-05 | H0 est proposé et calculé, mais absent des publications ASCII. | API | Question métier |
| A-06 | HTTP 200 avec un message d'erreur ou un corps vide (`lastPeriod` hors limites, `list` hors années). | API | 400 / 404 |
| A-07 | 500 sur des erreurs client (paramètre non numérique, corps incomplet, mauvaise méthode, absence de `x-tab`), avec des détails techniques Java exposés. | API | 4xx sans fuite |
| A-08 | Revenus négatifs ou vides, année absente : 200 sans erreur. | API | Valider l'entrée |
| A-09 | Un cours de change absent renvoie le dernier cours connu, sans le signaler. | API | Question métier |
| A-10 | L'écran arrondit au franc alors que l'impôt est calculé au 5 centimes. | front | Question métier |
| A-11 | Aucune année par défaut, mais les barèmes de la 1re année sont préchargés. | front | Sans impact |
| A-12 | La source map du front est publique. | déploiement | Retirer |
| A-13 | Le texte d'aide sur les barèmes ne mentionne que C et Cr. Un lien cité dans les sources (`baremes-perception-b-c-h-…`) renvoie 410. | contenu | Mettre à jour |
| A-14 | Barèmes Cr0 à Cr4 de 2024, tranches larges de 100 CHF par mois : le dernier franc annuel bascule dans la tranche suivante, alors que la publication le garde dans la sienne. Ex. Cr0 : 61'199 donne 0.18 % au lieu de 0 ; 62'399 donne 0.40 % au lieu de 0.18 %. Tranches de 50 CHF et années 2025-2026 : pas d'écart sur les points testés. | données ou calcul | Suivre la publication |
| A-15 | Barèmes de perception de 2024 : certaines tranches isolées ont un taux inférieur de 0.01 point à la publication, leurs voisines concordant. Constaté sur H1 (73'350 CHF/mois : 32.82 % contre 32.83 %), A2 (38'050 : 29.40 contre 29.41), A4 (40'950 : 27.78 contre 27.79), B2 (162'350 : 37.41 contre 37.42). Le fichier utilisé est `tar24GE.txt`, daté du 1er décembre 2023 : le service a peut-être reçu une version plus récente. | données | Vérifier auprès de l'AFC quelle version fait foi |

A-14 et A-15 opposent le service à une publication officielle. Les exemples portant la valeur officielle sont tagués `@ecart-publication` : exclus sur l'existant, exigés avec `CALCULETTE_CIBLE=reecriture`. Le comportement actuel est figé dans `features/11-ecarts-publication.feature`, tagué `@service-existant`. Le balayage tolère sur l'existant uniquement les écarts listés dans `testdata/baremes/ecarts-service-existant.csv`.

Le balayage étant échantillonné, d'autres écarts de ce type peuvent exister sur des tranches non testées du service public. Une réécriture balayée avec un pas de 1 sera, elle, vérifiée sur toutes les tranches.
