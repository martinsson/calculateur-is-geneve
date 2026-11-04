/** Sens des codes de barème, d'après la directive de l'AFC (§5.2). Le chiffre compte les enfants ou charges. */
export function situation(code: string): string {
  const [famille, n] = [code.replace(/\d$/, ''), Number(code.at(-1))];
  const enfants = n === 0 ? 'sans enfant' : `${n} enfant${n > 1 ? 's' : ''}`;
  if (famille === 'A') return n === 0 ? 'personne seule sans enfant' : `personne seule versant une pension, ${n} charge${n > 1 ? 's' : ''}`;
  if (famille === 'B') return `couple à un revenu, ${enfants}`;
  if (famille === 'C') return `couple à deux revenus, ${enfants}`;
  if (famille === 'H') return `famille monoparentale, ${enfants}`;
  if (famille === 'Cr') return `rectification d'un couple à deux revenus, ${enfants}`;
  throw new Error(`Barème inconnu : ${code}`);
}
