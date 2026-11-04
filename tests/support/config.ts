export const config = {
  urlFront: process.env.CALCULETTE_URL_FRONT ?? 'https://ge.ch/afcael2pub/calculette/',
  urlApi: process.env.CALCULETTE_URL_API ?? 'https://ge.ch/afcael2pub/backend/rest',
  /** Politesse envers le service public : intervalle minimal entre deux appels REST. Mettre 0 sur le nouveau code. */
  delaiEntreAppelsMs: Number(process.env.CALCULETTE_DELAI_MS ?? 250),
  /** Balayage @exhaustif : 1 tranche sur N. Mettre 1 sur le nouveau code pour tout vérifier. */
  pasExhaustif: Number(process.env.CALCULETTE_PAS_EXHAUSTIF ?? 100),
};
