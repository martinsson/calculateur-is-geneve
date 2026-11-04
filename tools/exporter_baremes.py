import sys,re
sys.path.insert(0,sys.argv[1]); from extraire_ascii import parse as pa; from extraire_rectification_pdf import parse as pc
Z=sys.argv[2]; O=sys.argv[3]
src={2024:'tar24/tar24GE.txt',2025:'tar25/tar25ge.txt',2026:'tar26/tar26ge.txt'}
for y,p in src.items():
    T=pa(f'{Z}/{p}')
    codes=[k+str(i) for k in 'ABC' for i in range(6)]+['H%d'%i for i in range(1,6)]
    with open(f'{O}/perception-{y}.csv','w') as f:
        f.write('code,seuil_mensuel_centimes,taux_centiemes_pct\n')
        for c in codes:
            for frm,_,r in T[c]: f.write(f'{c},{frm},{r}\n')
    rows=pc(f'{Z}/rectif{str(y)[2:]}.txt')
    with open(f'{O}/rectification-{y}.csv','w') as f:
        f.write('code,seuil_mensuel_centimes,taux_centiemes_pct\n')
        for i in range(6):
            for frm,rs,_ in rows:
                f.write(f'Cr{i},{frm},{rs[i] if i<len(rs) else 0}\n')
    print(y,'ok',len(rows))
