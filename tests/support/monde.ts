import { After, AfterAll, Before, setDefaultTimeout, setWorldConstructor, World, type IWorldOptions } from '@cucumber/cucumber';
import { chromium, type Browser } from 'playwright';
import { CalculetteReference } from '../drivers/calculetteReference.ts';
import { ClientRest, type Reponse } from '../drivers/clientRest.ts';
import { PiloteApi } from '../drivers/piloteApi.ts';
import { PiloteUi } from '../drivers/piloteUi.ts';
import type { Calculette, Resultat } from '../drivers/port.ts';

setDefaultTimeout(30_000);

let navigateur: Browser | undefined;

export class Monde extends World<{ pilote: 'api' | 'ui' | 'reference' }> {
  calculette!: Calculette;
  rest = new ClientRest();
  resultat?: Resultat;
  reponse?: Reponse;
  erreur?: unknown;
  liste?: unknown[];
  requetes: { url: string; corps: unknown }[] = [];
  libererCalcul?: () => void;
  demandesDeJeton = 0;
  entetes: string[] = [];

  constructor(options: IWorldOptions) { super(options); }

  get ui(): PiloteUi {
    if (!(this.calculette instanceof PiloteUi)) throw new Error('Scénario à taguer @ui-seulement : il pilote le navigateur');
    return this.calculette;
  }
}

setWorldConstructor(Monde);

Before(async function (this: Monde) {
  if (this.parameters.pilote === 'ui') {
    navigateur ??= await chromium.launch();
    this.calculette = await PiloteUi.creer(navigateur);
  } else if (this.parameters.pilote === 'reference') {
    this.calculette = new CalculetteReference();
  } else {
    this.calculette = new PiloteApi();
  }
});

After(async function (this: Monde) {
  this.libererCalcul?.();
  await this.calculette.fermer();
});
AfterAll(async function () { await navigateur?.close(); });
