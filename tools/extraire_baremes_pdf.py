"""Lit le texte -layout (pdftotext) d'un PDF de barèmes A/B/C/H et rend {code: [(seuil_centimes, taux_centiemes)]}.
Le texte d'aide imprimé par-dessus les colonnes coupe certaines lignes : on agrège donc les jetons
jusqu'à la ligne suivante. Ces lignes ne concernent que des bas de barème."""
import re,sys
# annuel, mensuel, puis colonne horaire si le document en a une (le tiret y manque parfois).
N=r"\d{1,3}(?:['\u00a0 ]\d{3})*(?:\.\d\d)?"   # séparateur de milliers ' ou espace selon les années
DEBUT=rf"^\s*({N})\s*-?\s+({N})\s+({N})\s*-\s*({N})"
SANS_HEURE=re.compile(DEBUT+r"()()(.*)$")
AVEC_HEURE=re.compile(DEBUT+rf"\s+({N})\s*-?\s+({N})(.*)$")
# Dernière ligne jusqu'en 2023 : « Dès 1'062'901  Dès 88'575  34.99 ... ». Le mensuel imprimé y est parfois faux
# (2021 : 88'575 après une tranche finissant à 88'825) : le seuil se déduit donc de l'annuel, plus fiable.
DES=re.compile(rf"^\s*Dès\s+({N})\s+Dès\s+{N}(?:\s+Dès\s+{N})?(.*)$")
JETON=re.compile(r"_____|\b\d{1,2}\.\d\d\b")
ENTETE=re.compile(r"\b([ABCH]r?\d)\b")
def seuil_mensuel(annuel,mensuel):
    """Le mensuel imprimé contredit parfois l'annuel : colonne chevauchante en 2021 (4'500 - 4'600 pour 54'001 - 55'200),
    une ligne par an sur Cr 2025-2026. Dans ce cas, l'annuel fait foi : c'est aussi lui que suit le service."""
    if annuel<=1 or annuel-1<mensuel*12<=annuel: return int(round(mensuel*100))
    return int(round(annuel/12*100)) if annuel%12==0 else int(round((annuel-1)/12*100))+5
def num(s): return float(re.sub(r"['\u00a0 ]","",s))
def lire(path):
    tables={};courant=None;codes=None;brut=[];haut=None
    texte=open(path,encoding='utf8',errors='replace').read()
    LIGNE=AVEC_HEURE if "l'heure" in texte else SANS_HEURE
    for l in texte.splitlines():
        c=ENTETE.findall(l)
        if len(c)>=3 and not LIGNE.match(l): codes=c
        m=LIGNE.match(l); d=DES.match(l)
        if d:
            # 5 centimes au-dessus du haut de la tranche précédente, comme les autres lignes de ces années.
            courant=[int(round((num(d.group(1))-1)/12*100))+5,[],codes]; brut.append(courant); l=d.group(2)
        elif m:
            bas=num(m.group(1))
            # Trou de publication (Cr 2024 : rien entre 136'799 et 137'100) : le service y applique la tranche suivante.
            seuil=seuil_mensuel(haut+1,0) if haut is not None and bas>haut+1 else seuil_mensuel(bas,num(m.group(3)))
            haut=num(m.group(2))
            courant=[seuil,[],codes]; brut.append(courant); l=m.group(7)
        elif courant is None: continue
        elif re.match(r'\s*(Barème Impôt|TRANCHES|AFC \|)',l): courant=None; continue
        for t in JETON.findall(l): courant[1].append(0 if t=='_____' else round(float(t)*100))
    defauts=0
    for seuil,taux,cs in brut:
        if not cs or len(taux)!=len(cs): defauts+=1; continue
        for c,t in zip(cs,taux): tables.setdefault(c,[]).append((seuil,t))
    for c,lignes in tables.items():
        seuils=[x for x,_ in lignes]
        if seuils!=sorted(set(seuils)): raise ValueError(f"{path} : seuils non croissants pour {c}")
    return tables,defauts,len(brut)
if __name__=='__main__':
    for p in sys.argv[1:]:
        t,d,n=lire(p); print(p.split('/')[-1][:60],'lignes',n,'défauts',d,'codes',len(t),' '.join(sorted(t)))
