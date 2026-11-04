import { ClientRest } from './clientRest.ts';
import { CalculRefuse, type Calculette, type Demande, type Resultat } from './port.ts';

type ReponseImpot = {
  revenuGlobal: number | null; tauxContribuable: number | null; tauxConjoint: number | null; tauxGlobal: number | null;
  impotDuContribuable: number | null; impotDuConjoint: number | null; impotDuGlobal: number | null; impotRemboursement: number | null;
};

const pct = (taux: number | null) => Math.round((taux ?? 0) * 1e6) / 1e4;

export class PiloteApi implements Calculette {
  private client = new ClientRest();

  async anneesDisponibles(): Promise<number[]> {
    return (await this.client.appeler('GET', '/bareme/lastPeriod/3')).corps as number[];
  }

  async baremesDisponibles(annee: number): Promise<string[]> {
    const { corps } = await this.client.appeler('GET', `/bareme/list/${annee}`);
    return (corps as { code: string }[]).map((b) => b.code);
  }

  async simuler(d: Demande): Promise<Resultat> {
    if (d.pourLeTaux) throw new Error('« Pour le taux » est calculé par le front historique : scénario à taguer @ui-seulement (anomalie A-01)');
    const rectification = d.bareme.startsWith('Cr');
    const revenuGlobal = d.revenuContribuable + (d.revenuConjoint ?? 0);
    const reponse = await this.client.appeler('POST', '/is/calculImpotSalarie', {
      annee: d.annee, codeBareme: d.bareme, isPourLeTaux: false,
      revenuContribuable: d.revenuContribuable,
      ...(rectification ? { revenuConjoint: d.revenuConjoint ?? 0 } : {}),
      revenuGlobal,
    });
    if (reponse.statut === 400) throw new CalculRefuse(reponse.texte);
    if (reponse.statut !== 200) throw new Error(`Calcul refusé (${reponse.statut}) : ${reponse.texte}`);
    const r = reponse.corps as ReponseImpot;
    return rectification ? versRectification(r, revenuGlobal) : versPerception(r, d.revenuContribuable);
  }

  restituerMontant(montant: number): number { return montant; }
  async fermer(): Promise<void> {}
}

function versPerception(r: ReponseImpot, revenu: number): Resultat {
  return { 'revenu imposé': revenu, taux: pct(r.tauxContribuable), impôt: r.impotDuGlobal ?? 0 };
}

function versRectification(r: ReponseImpot, revenuGlobal: number): Resultat {
  const contribuable = r.impotDuContribuable ?? 0;
  const conjoint = r.impotDuConjoint ?? 0;
  const solde = r.impotRemboursement ?? 0;
  return {
    'taux contribuable': pct(r.tauxContribuable), 'prélèvement contribuable': contribuable,
    'taux conjoint': pct(r.tauxConjoint), 'prélèvement conjoint': conjoint,
    'total couple': Math.round((contribuable + conjoint) * 100) / 100,
    'revenu pour le taux': revenuGlobal, 'revenu imposé': revenuGlobal,
    taux: pct(r.tauxGlobal), impôt: r.impotDuGlobal ?? 0,
    ...(solde < 0 ? { remboursement: -solde } : { 'restant dû': solde }),
  };
}
