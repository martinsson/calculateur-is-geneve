import collections
def parse(path):
    """-> {code: [(from_cents, width_cents, rate_bp)]} for salary records (type 06) ."""
    T=collections.defaultdict(list)
    for l in open(path,encoding='latin1'):
        if not l.startswith('06'): continue
        if l[8]!='N': continue  # 2018-2020 : variante Y en double (voir testdata/baremes/LISEZMOI.md)
        code=l[6:8]; rest=l[24:].rstrip('\r\n')
        frm=int(rest[:9]); width=int(rest[9:18]); rate=int(rest.split()[-1][-5:]); T[code].append((frm,width,rate))
    return T
