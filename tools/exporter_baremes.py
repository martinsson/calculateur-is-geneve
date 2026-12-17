"""Convertit les publications de testdata/baremes/sources en CSV de référence.

Usage : python3 tools/exporter_baremes.py testdata/baremes/sources testdata/baremes
Prérequis : pdftotext (poppler).

- A, B, C, H1-H5 : fichier ASCII officiel.
- H0 : colonne du PDF « Barèmes de rectification », seule publication qui le contient.
- Cr0-Cr5 : PDF « Barème C de rectification ».
"""
import glob,os,subprocess,sys,tempfile,zipfile
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from extraire_ascii import parse
from extraire_baremes_pdf import lire

SOURCES,SORTIE=sys.argv[1:3]
ANNEES=range(2018,2028)
CODES=[f+str(i) for f in 'ABC' for i in range(6)]+['H%d'%i for i in range(1,6)]
ENTETE='code,seuil_mensuel_centimes,taux_centiemes_pct\n'

def unique(motif):
    r=glob.glob(os.path.join(SOURCES,motif)); assert len(r)==1,(motif,r); return r[0]

def pdf(chemin,dossier):
    txt=os.path.join(dossier,os.path.basename(chemin)+'.txt')
    subprocess.run(['pdftotext','-layout',chemin,txt],check=True,stderr=subprocess.DEVNULL)
    return lire(txt)[0]

def ascii_(annee,dossier):
    with zipfile.ZipFile(unique(f'baremes-{annee}-perception-*.zip')) as z:
        n=[x for x in z.namelist() if x.lower().endswith('.txt')]; assert len(n)==1
        return parse(z.extract(n[0],os.path.join(dossier,str(annee))))

def glob_opt(motif):
    r=glob.glob(os.path.join(SOURCES,motif)); return r[0] if len(r)==1 else None

with tempfile.TemporaryDirectory() as d:
    for a in ANNEES:
        T=ascii_(a,d)
        H0f=glob_opt(f'baremes-rectification-impot-source-{a}-*.pdf')
        Crf=glob_opt(f'bareme-c-rectification-impot-source-{a}-*.pdf')
        H0=pdf(H0f,d)['H0'] if H0f else []
        Cr=pdf(Crf,d) if Crf else {}
        with open(f'{SORTIE}/perception-{a}.csv','w') as f:
            f.write(ENTETE)
            for c in CODES:
                for s,_,t in T[c]: f.write(f'{c},{s},{t}\n')
            for s,t in H0: f.write(f'H0,{s},{t}\n')
        with open(f'{SORTIE}/rectification-{a}.csv','w') as f:
            f.write(ENTETE)
            for i in range(6):
                for s,t in Cr.get(f'Cr{i}',[]): f.write(f'Cr{i},{s},{t}\n')
        print(a,'A0',len(T['A0']),'H0',len(H0),'Cr0',len(Cr.get('Cr0',[])))
