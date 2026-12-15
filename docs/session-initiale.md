# Session initiale de la réécriture (4 novembre 2026)

Reconstitué depuis `~/.claude/history.jsonl` : seuls les prompts de l'utilisateur ont été conservés, le transcript de la session a disparu.

- Session : `7c0e5058-42df-4936-9b7b-0f415bd6f880`, nommée `calculateur-is-geneve-tests`
- Durée : 17:49 – 23:52, le même jour que le premier commit du repo (18:05, `4110779`)

## Prompts

### 17:49

> J'aimerais écrire J'aimerais réécrire une application un calculateur d'impôt à la source. Pour le canton de Genève. L'application actuelle est publiquement disponible à cette URL.
> https://ge.ch/afcael2pub/calculette/#/calculette/etape1
>
> de la documentation sur les barèmes est disponible sur ce lien.
> https://www.ge.ch/publication?organisation=51&type=183&titre=perception
>
> Plus globalement, Le site web et la page qui parle de l'emploi à la source est disponible ici. https://www.ge.ch/impot-source/calculette-baremes-perception-impot-source
>
> Je dois réécrire Backend et Frontend. Et J'aimerais commencer par faire des tests totalement exhaustifs. Sur cette application.
> J'aimerais pour cela que tu explores le front-end mais également le back-end, que tu peux déduire des appels au back-end.
>
>
> Il faut créer un repo git. Quand on publiera sur GitHub, en privé, Créez-le tout de suite. Vide.
>
> Je te laisse pousser toute la connaissance fonctionnelle et des tests que tu vas faire. J'aimerais des tests sous forme Garkin. Et je suppose aussi qu'il y a... On pourra utiliser les mêmes tests Gherkin pour front-end et back-end pour une très grande partie des choses. Il faut juste comme un chime de qui dit Est-ce qu'on tape sur le front-end avec Playwright ou est-ce qu'on tape sur le back-end avec des clients REST? Et on utilisera ces mêmes tests là pour taper sur le nouveau code base qu'on aura écrit.
>
> peut pousser en continu pas du tout besoin de validation quelconque pour le moment. Peut-être juste faire en sorte de faire une bonne conception de test. En utilisant des testing rules de Unlocker Skill Library,

### 17:50

> S'il y a des quelconques blocages avec Playwright, Tu peux utiliser Chrome pour certaines choses. Ce n'est pas une recommandation, mais c'est une possibilité en cas de problème.

### 18:33

> still running if understand correctly?

### 19:07

> post all bugs to github issues. we will not fix bugs, not before the rewrite is done. reporting is good and marking as issue or suspectedissue is all we'll do.

### 20:07

> J'ai spécifié un endroit pour télécharger les barèmes au tout début. Je ne sais pas si tu l'as fait, mais j'imagine que ceci contiendra les règles de calcul et nous dédouane de devoir couvrir ça avec une telle munici. Enfin, je veux dire, si on a les règles qu'on devrait avoir, on n'a pas besoin de tester toutes les combinaisons de revenu/bareme 
> https://www.ge.ch/publication?organisation=51&type=183&titre=perception
>
> explore et Télécharge les barèmes. 
>
> Tu peux utiliser ça pour... Et éventuellement Faire environ 1000 tests des cas tordus qui risquent de ne pas être bien représentés.
>
> Il y a la technique des librairies de style Pop-Up Database Testing qui utilise un algo dès qu'ils ont trouvé un problème, ils essayent de trouver le cas le plus simple qui reproduit ce même problème. C'est une inspiration.
>
> Le but étant de valider que ce qu'on a téléchargé représente bien le comportement aujourd'hui. Si ce n'est pas le cas, on crée des bugs. Si c'est le cas, alors on a confiance que ces barèmes peuvent faire une référence pour une future implémentation.

### 20:21

> En lisant les tests J'ai trouvé des abréviations qui ne sont pas très claires et qu'on ne comprend pas tout à fait, comme Cr0 et Cr5, puis <tA> <tB>. J'ai aussi trouvé du JSON dans des spécifications Cucumber qui me semblent pas adapté et me rendrait totalement impossible de lancer le même test pour le backend et le frontend et ne serait pas adapté si jamais on voulait lancer le même test non pas en tapant en HTTP sur le contrôleur mais en instanciant un service et en l'appelant directement.
>
> J'avais spécifier une ressource sur l'écriture de tests venant de la Skills Library. Est-ce que tu l'as appliqué sur la conception de la conception de tests? On est pas mal, mais ces points-là, pas tout à fait conforme à ces principes.

### 22:07

> c'est quoi "- Écart de la seconde graine : c'est A4 79'200 CHF, désormais dans la liste des écarts connus."

### 22:07

> le service n'est pas deterministe?

### 22:31

> L'ui a des propriétés d'ergonomie comme tab qui fait passer au champ suivant, en faisant entrer ca soumet le formulaire, des validations de formulaires, des facilités de trouver un element dans une longue liste en tapant qq caractères, etc. enfin potentielleemnt. Probablement aussi des propriétés de accessibilité. Peut-être un routing par url? pouvoir revenir en arrière? 
>
> capture aussi ces aspects, probablement sous forme de tests
>
> Lis aussi le code du front pour voir s'il y a des subilités ou des constantes, noms de enums etc

### 23:20

> 1. non pas besoin
> 2. je le ferai à l'occasion, l'issue est noté, à monter la prio tu tu veux vraiment
> 3. ok gardons, on note une issue
> 4. on va le garder un bon moment, on pensera à le virer sans probleme

### 23:36

> fais un résumé de ce qui a été capturé que je vais poster à un collègue, donc 5-10 lignes

### 23:52

> /rename calculateur-is-geneve-tests
