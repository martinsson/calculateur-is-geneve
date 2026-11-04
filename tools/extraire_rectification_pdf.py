import re,sys
def num(s): return float(s.replace("'",""))
R=re.compile(r"^\s*([\d']+)\s*-?\s+([\d']+)\s+([\d']+)\s*-\s*([\d'.]+)\s+(.*)$")
def parse(path):
    rows=[]
    for l in open(path):
        m=R.match(l)
        if not m: continue
        toks=m.group(5).split()
        rates=[]
        for t in toks:
            if t=='_____': rates.append(0)
            elif re.fullmatch(r'\d+\.\d\d',t): rates.append(round(float(t)*100))
            else: break
        rows.append((int(num(m.group(3))*100),rates,len(toks)))
    return rows
if __name__=='__main__':
    for p in sys.argv[1:]:
        r=parse(p); print(p,len(r),r[0],r[1],r[-1]); print(' incomplete',sum(1 for x in r if len(x[1])!=6),[x for x in r if len(x[1])!=6][:4])
        fr=[x[0] for x in r]; print(' monotone',all(a<b for a,b in zip(fr,fr[1:])), 'cols Cr0 monotone',all(a[1][0]<=b[1][0] for a,b in zip(r,r[1:]) if a[1] and b[1]))
