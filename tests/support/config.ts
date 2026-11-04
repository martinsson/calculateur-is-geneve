export const config = {
  urlFront: process.env.CALCULETTE_URL_FRONT ?? 'https://ge.ch/afcael2pub/calculette/',
  urlApi: process.env.CALCULETTE_URL_API ?? 'https://ge.ch/afcael2pub/backend/rest',
  /** Politesse envers le service public : intervalle minimal entre deux appels REST. Mettre 0 sur le nouveau code. */
  delaiEntreAppelsMs: Number(process.env.CALCULETTE_DELAI_MS ?? 250),
  /** Balayage @exhaustif : 1 tranche sur N. Mettre 1 sur le nouveau code pour tout vérifier. */
  pasExhaustif: Number(process.env.CALCULETTE_PAS_EXHAUSTIF ?? 100),
  /** Campagne @proprietes : même graine = mêmes cas. Changer de graine explore d'autres cas. */
  graine: Number(process.env.CALCULETTE_GRAINE ?? 20261104),
  /** Multiplie le nombre de cas de chaque catégorie. Sur le nouveau code, on peut en générer beaucoup plus. */
  multiplicateurCas: Number(process.env.CALCULETTE_MULTIPLICATEUR_CAS ?? 1),
  /** Appels maximum consacrés à la réduction d'une campagne, pour ménager le service public. */
  budgetReduction: Number(process.env.CALCULETTE_BUDGET_REDUCTION ?? 400),
};
