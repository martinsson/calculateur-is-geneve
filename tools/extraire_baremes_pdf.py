"""Lit le texte -layout (pdftotext) d'un PDF de barèmes A/B/C/H et rend {code: [(seuil_centimes, taux_centiemes)]}.
Le texte d'aide imprimé par-dessus les colonnes coupe certaines lignes : on agrège donc les jetons
jusqu'à la ligne suivante. Ces lignes ne concernent que des bas de barème."""
import re,sys
# annuel, mensuel, puis colonne horaire si le document en a une (le tiret y manque parfois).
N=r"\d{1,3}(?:['\u00a0 ]\d{3})*(?:\.\d\d)?"   # séparateur de milliers ' ou espace selon les années
DEBUT=rf"^\s*({N})\s*-?\s+({N})\s+({N})\s*-\s*({N})"
SANS_HEURE=re.compile(DEBUT+r"()()(.*)$")
AVEC_HEURE=re.compile(DEBUT+rf"\s+({N})\s*-?\s+({N})(.*)$")
JETON=re.compile(r"_____|\b\d{1,2}\.\d\d\b")
ENTETE=re.compile(r"\b([ABCH]r?\d)\b")
def num(s): return float(re.sub(r"['\u00a0 ]","",s))
def lire(path):
    tables={};courant=None;codes=None;brut=[]
    texte=open(path,encoding='utf8',errors='replace').read()
    LIGNE=AVEC_HEURE if "l'heure" in texte else SANS_HEURE
    for l in texte.splitlines():
        c=ENTETE.findall(l)
        if len(c)>=3 and not LIGNE.match(l): codes=c
        m=LIGNE.match(l)
        if m:
            courant=[int(round(num(m.group(3))*100)),[],codes]; brut.append(courant); l=m.group(7)
        elif courant is None: continue
        elif re.match(r'\s*(Barème Impôt|TRANCHES|AFC \|)',l): courant=None; continue
        for t in JETON.findall(l): courant[1].append(0 if t=='_____' else round(float(t)*100))
    defauts=0
    for seuil,taux,cs in brut:
        if not cs or len(taux)!=len(cs): defauts+=1; continue
        for c,t in zip(cs,taux): tables.setdefault(c,[]).append((seuil,t))
    return tables,defauts,len(brut)
if __name__=='__main__':
    for p in sys.argv[1:]:
        t,d,n=lire(p); print(p.split('/')[-1][:60],'lignes',n,'défauts',d,'codes',len(t),' '.join(sorted(t)))
