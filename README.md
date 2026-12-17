# Calculateur d'impôt à la source de Genève : tests et connaissance fonctionnelle

Préparation de la réécriture de <https://ge.ch/afcael2pub/calculette/>. Le dépôt contient une suite Gherkin qui vise indifféremment l'API ou l'écran, l'application existante ou la réécriture.

## Démarrage

```sh
npm ci
npx playwright install chromium
npm run typecheck
npm run test:reference  # règles métier en mémoire, sans réseau
npm run test:api        # règles métier via REST
npm run test:ui         # règles métier via Playwright
npm run test:contrats   # détails propres aux adaptateurs existants (contrats/)
npm run test:proprietes # environ 1000 cas ciblés, réduits en cas d'écart, via REST
npm run test:exhaustif  # balayage des tranches via REST, long
```

## Viser la nouvelle base de code

```sh
CALCULETTE_URL_API=http://localhost:8080/rest \
CALCULETTE_URL_FRONT=http://localhost:3000/ \
CALCULETTE_CIBLE=reecriture CALCULETTE_DELAI_MS=0 CALCULETTE_PAS_EXHAUSTIF=1 npm test
```

Avec `CALCULETTE_DELAI_MS=0` et `CALCULETTE_PAS_EXHAUSTIF=1`, le balayage couvre toutes les tranches. Ne pas utiliser ces valeurs sur le service public.

## Organisation

| Chemin | Contenu |
|---|---|
| `features/` | Scénarios. `02` et `03` sont générés (`npm run generer:exemples`), ne pas les éditer à la main. |
| `tests/drivers/` | Le port et ses deux pilotes |
| `tests/steps/`, `tests/support/` | Étapes, monde Cucumber |
| `testdata/baremes/` | Barèmes officiels convertis en CSV |
| `tools/` | Extraction des barèmes et génération des exemples |
| `docs/` | Connaissance fonctionnelle, API, front, anomalies, conception des tests |

Commencer par `docs/fonctionnel.md`, puis `docs/anomalies.md`. La réécriture : `docs/perimetre-reecriture.md`, `docs/architecture-reecriture.md`, et `reecriture/LANCEMENT.md` pour lancer une expérience.

## Mise à jour annuelle

Dès que l'AFC publie les PDFs de rectification 2027, il faudra :
1. Télécharger les PDFs dans `testdata/baremes/sources/`
2. Relancer `python3 tools/exporter_baremes.py` pour régénérer les CSVs
3. Étendre `ANNEES_RECTIFICATION` dans `generer-exemples.ts` et `generateur.ts`
4. Relancer `npm run generer:exemples`
