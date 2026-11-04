// features/ : règles métier, un seul jeu de scénarios et trois pilotes (écran, API, référence en mémoire).
// contrats/ : détails propres aux adaptateurs existants (HTTP, JSON), hors spécification métier.
// CALCULETTE_CIBLE=reecriture : exige les valeurs officielles là où le service existant s'en écarte (A-14, A-15).
const surReecriture = process.env.CALCULETTE_CIBLE === 'reecriture';
const horsCible = surReecriture ? 'not @service-existant' : 'not @ecart-publication';

const commun = {
  import: ['tests/**/*.ts'],
  paths: ['features/**/*.feature'],
  format: ['progress', 'summary'],
  language: 'fr',
  strict: true,
};

export default { ...commun };

export const api = {
  ...commun,
  tags: `not @ui-seulement and not @exhaustif and not @proprietes and ${horsCible}`,
  worldParameters: { pilote: 'api' },
};

export const ui = {
  ...commun,
  tags: `not @sans-ecran and not @exhaustif and not @proprietes and ${horsCible}`,
  worldParameters: { pilote: 'ui' },
  // Le service public a coupé des connexions à 4 navigateurs simultanés.
  parallel: 2,
};

export const exhaustif = {
  ...commun,
  tags: `@exhaustif and ${horsCible}`,
  worldParameters: { pilote: 'api' },
};

export const proprietes = {
  ...commun,
  tags: '@proprietes',
  worldParameters: { pilote: 'api' },
};

// Sans réseau : prouve que les règles métier ne dépendent ni de HTTP ni de l'écran. Un pilote qui appelle
// directement le service de la réécriture se branche de la même façon.
export const reference = {
  ...commun,
  tags: 'not @ui-seulement and not @exhaustif and not @proprietes and not @service-existant',
  worldParameters: { pilote: 'reference' },
};

export const contratRest = {
  ...commun,
  paths: ['contrats/rest-*.feature'],
  worldParameters: { pilote: 'api' },
};

export const contratFront = {
  ...commun,
  paths: ['contrats/front-*.feature'],
  worldParameters: { pilote: 'ui' },
};
