// Un seul jeu de scénarios, deux pilotes. Le tag décide quels scénarios s'appliquent à quel pilote.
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
  tags: 'not @ui-seulement and not @exhaustif',
  worldParameters: { pilote: 'api' },
};

export const ui = {
  ...commun,
  tags: 'not @api-seulement and not @exhaustif',
  worldParameters: { pilote: 'ui' },
  parallel: 4,
};

export const exhaustif = {
  ...commun,
  tags: '@exhaustif',
  worldParameters: { pilote: 'api' },
};
