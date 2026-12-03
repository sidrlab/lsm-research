import gzip,re,collections,sys
def load(s):
    d={}
    for l in gzip.open(s+'/signatures.tsv.gz','rt'):
        if l.startswith('#') or l.startswith('name\t'): continue
        p=l.rstrip('\n').split('\t'); d[p[0]]=p[2]
    return d
def body(t): # strip "name : "
    i=t.find(' : '); return t[i+3:]
def match_paren(s,i):
    dep=0
    for j in range(i,len(s)):
        if s[j]=='(': dep+=1
        elif s[j]==')':
            dep-=1
            if dep==0: return j
    raise ValueError
def binders(s):
    """split leading 'forall' telescopes into list of (names,type) and rest; recursive on rest arrows not needed"""
    out=[]
    s=s.strip()
    while s.startswith('forall '):
        s=s[7:].lstrip()
        if s.startswith('('):
            while s.startswith('('):
                j=match_paren(s,0); g=s[1:j]; nm,ty=g.split(' : ',1); out.append((nm.split(),ty)); s=s[j+1:].lstrip()
            assert s.startswith(','),s[:50]; s=s[1:].lstrip()
        else:
            # forall x y : T, rest   (type up to top-level comma)
            dep=0
            for j,c in enumerate(s):
                if c in '([{': dep+=1
                elif c in ')]}': dep-=1
                elif c==',' and dep==0: break
            g=s[:j]; nm,ty=g.split(' : ',1); out.append((nm.split(),ty)); s=s[j+1:].lstrip()
        # consume top-level arrows "T -> " before next forall
        while True:
            dep=0;k=None
            for j,c in enumerate(s):
                if c in '([{': dep+=1
                elif c in ')]}': dep-=1
                elif dep==0 and s.startswith(' -> ',j): k=j;break
                elif dep==0 and s.startswith('forall ',j) and j==0: break
            if k is None: break
            ty=s[:k]
            if 'forall' in ty and not ty.startswith('('): break
            out.append(([],ty)); s=s[k+4:].lstrip()
            if s.startswith('forall '): break
    return out,s
def canon(t,removed=()):
    bs,rest=binders(t)
    toks=[]
    for nms,ty in bs:
        keep=[n for n in nms if n not in removed]
        if nms and not keep: continue
        for _ in (keep or [None]): toks.append(ty)
    s=' -> '.join(toks+[rest])
    return s
def strip_args(s,removed):
    for h in removed: s=re.sub(r'(?<![\w.])(?:[\w.]*\.)?%s(?![\w\'])'%re.escape(h),' ',s)
    return re.sub(r'\s+',' ',s).replace('( ','(').replace(' )',')').strip()
def unparen(t):
    t=t.strip()
    while t.startswith('(') and match_paren(t,0)==len(t)-1: t=t[1:-1].strip()
    return t
def canon2(t,remtypes):
    bs,rest=binders(t); pend=list(remtypes); toks=[]
    for nms,ty in bs:
        ty=unparen(ty)
        for _ in (nms or [None]):
            if pend and ty in pend:
                # drop first occurrence in pending order
                i=pend.index(ty); 
                if i==0 or all(p not in [unparen(x[1]) for x in bs] for p in pend[:i]): pend.pop(i); continue
            toks.append(ty)
    return ' -> '.join(toks+[unparen(rest)])
# ---- PD-FINAL-R2 R-B2 check: every changed signature (OLD -> NEW) equals OLD with
# exactly the deleted Section hypotheses removed (binders, in Section order, or
# positional arguments). Types only (col3 display form); universes are covered by
# universe-audit.json of the same runs.
if __name__=='__main__':
    import sys,os
    old,new=sys.argv[1],sys.argv[2]
    A=load(old); B=load(new)
    SEC=['vs_nd','es_nd','es_all','M_nd','oriented','pair_valid','nondead','local_stable','local_saturated','vertices_nd']
    ARGS=[h+k for h in ['vs_nd','es_nd','es_all','stock_nd','oriented','pair_valid','ndyn','stable_one','sat_one'] for k in ('23','26')]+['component_enum_nd']+SEC
    ty={}
    for n in A:
        if not n.startswith(('GraphFactors','GraphRank')): continue
        try: bs,_=binders(body(A[n]))
        except Exception: continue
        for nms,t in bs:
            for x in nms:
                if x in SEC and x not in ty: ty[x]=unparen(t)
    order=[ty[h] for h in SEC if h in ty]
    ok=[];bad=[]
    for n in sorted(A):
        if A[n]==B.get(n): continue
        o=strip_args(canon2(body(A[n]),order),ARGS); m=strip_args(canon2(body(B[n]),[]),[])
        (ok if o==m else bad).append(n)
    by={}
    for n in ok: by[n.split('.')[0]]=by.get(n.split('.')[0],0)+1
    print('old',old,'new',new,'declarations',len(A),len(B),'added/removed',sorted(set(A)^set(B)))
    print('changed',len(ok)+len(bad),'premise_deletion_exact',len(ok),'other',len(bad),by)
    for n in bad: print('OTHER',n)
