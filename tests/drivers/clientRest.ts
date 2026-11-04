import { setTimeout as attendre } from 'node:timers/promises';
import { config } from '../support/config.ts';

export type Reponse = { statut: number; corps: unknown; texte: string; entetes: Headers };

let prochainAppelPossible = 0;

/** Identifiant d'onglet : le front l'envoie toujours et le backend le lit pour chaque requête. */
const ID_ONGLET = String(Date.now());

async function respecterDelai(): Promise<void> {
  const maintenant = Date.now();
  const attente = Math.max(0, prochainAppelPossible - maintenant);
  prochainAppelPossible = maintenant + attente + config.delaiEntreAppelsMs;
  if (attente > 0) await attendre(attente);
}

/** Client REST avec le parcours de jeton du front : 406 -> GET /auth -> rejeu. */
export class ClientRest {
  private jeton: string | undefined;

  async brut(methode: string, chemin: string, corps?: unknown, jeton = this.jeton, enTetesEnPlus: Record<string, string> = { 'x-tab': ID_ONGLET }): Promise<Reponse> {
    await respecterDelai();
    const entetes: Record<string, string> = { Accept: 'application/json, application/octet-stream, application/pdf', ...enTetesEnPlus };
    if (jeton) entetes['x-jwt-ael'] = jeton;
    if (corps !== undefined) entetes['Content-Type'] = 'application/json';
    const reponse = await fetchAvecReprise(config.urlApi + chemin, {
      method: methode, headers: entetes, body: corps === undefined ? undefined : JSON.stringify(corps),
    });
    const texte = await reponse.text();
    return { statut: reponse.status, corps: analyser(texte), texte, entetes: reponse.headers };
  }

  async appeler(methode: string, chemin: string, corps?: unknown): Promise<Reponse> {
    if (!this.jeton) await this.authentifier();
    const reponse = await this.brut(methode, chemin, corps);
    if (reponse.statut !== 406) return reponse;
    await this.authentifier();
    return this.brut(methode, chemin, corps);
  }

  async authentifier(): Promise<string> {
    const { corps } = await this.brut('GET', '/auth', undefined, '');
    this.jeton = (corps as { jwtToken: string }).jwtToken;
    return this.jeton;
  }
}

/** Une coupure réseau ne dit rien du service testé. Un statut HTTP, lui, n'est jamais rejoué. */
async function fetchAvecReprise(url: string, options: RequestInit, reprises = 4): Promise<Response> {
  try {
    return await fetch(url, options);
  } catch (erreur) {
    if (reprises === 0) throw erreur;
    await attendre(5_000);
    return fetchAvecReprise(url, options, reprises - 1);
  }
}

function analyser(texte: string): unknown {
  try { return JSON.parse(texte); } catch { return texte; }
}
