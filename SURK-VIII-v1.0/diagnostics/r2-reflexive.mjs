// Standalone finite diagnostic, not registered in Rocq/CI.
function diagnostic(){
  const subsets=n=>Array.from({length:(1<<n)-1},(_,i)=>i+1);
  const bits=(mask,n)=>Array.from({length:n},(_,i)=>i).filter(i=>mask&(1<<i));
  const countBits=x=>bits(x,30).length;
  const isSub=(a,b)=>(a&b)===a;
  // Exact finite belief recursion, and independent total history tree semantics.
  const groups=(D,u,T,obs,n)=>{
    const m=new Map();
    for(const w of bits(D,n)){
      const v=T[w][u];
      if(v<0)return null;
      m.set(obs[v],(m.get(obs[v])||0)|(1<<v));
    }
    return [...m.values()];
  };
  const layers=(T,obs,n,k)=>{
    let prev=new Set(subsets(n));
    for(let i=0;i<k;i++){
      const curr=new Set();
      for(const D of subsets(n)) for(let u=0;u<2;u++){
        const next=groups(D,u,T,obs,n);
        if(next&&next.every(d=>prev.has(d))){curr.add(D);break}
      }
      prev=curr;
    }
    return prev;
  };
  const winningAreas=(T,obs,n)=>{
    const areas=[];
    for(let p=0;p<8;p++){
      let area=0;
      for(let w=0;w<n;w++){
        const v=T[w][p&1];
        if(v>=0&&T[v][(p>>(1+obs[v]))&1]>=0)area|=1<<w;
      }
      areas.push(area);
    }
    return areas;
  };
  let models=0,beliefCases=0,policyMismatches=0,downwardMismatches=0;
  // Each defined edge strictly increases the rank (state index), or is absent.
  for(let i=0;i<36;i++){
    let v=i,T=[];
    for(let w=0;w<3;w++){
      const opts=[-1,...Array.from({length:2-w},(_,j)=>w+j+1)];
      T.push([opts[v%opts.length],opts[Math.floor(v/opts.length)%opts.length]]);
      v=Math.floor(v/(opts.length**2));
    }
    for(let o=0;o<8;o++){
      const obs=[o&1,(o>>1)&1,(o>>2)&1], R=layers(T,obs,3,2), A=winningAreas(T,obs,3);
      models++;
      for(const D of subsets(3)){
        beliefCases++;
        if(R.has(D)!==A.some(a=>isSub(D,a)))policyMismatches++;
        if(R.has(D)&&subsets(3).some(d=>isSub(d,D)&&!R.has(d)))downwardMismatches++;
      }
    }
  }
  // C12: initial 0,1,2; two possible first codes; intermediate states 3..8; terminal 9.
  const T=[[3,6],[4,7],[5,8],[9,-1],[9,9],[-1,9],[9,-1],[-1,9],[9,-1],[-1,-1]];
  const obs=Array(10).fill(0),R=layers(T,obs,10,2);
  const c12={all_pairs:[3,5,6].every(d=>R.has(d)),triple:R.has(7),minimal_bad_size:subsets(3).filter(d=>!R.has(d)&&subsets(3).every(e=>e===d||!isSub(e,d)||R.has(e))).map(countBits)};
  // C13: all fixed subsets of three sensors vs optimal adaptive depth.
  const tests=[12,2,8];
  const adequate=D=>countBits(D)<=1;
  let fixed=Infinity;
  for(const S of subsets(3)){
    const p=Array.from({length:4},(_,w)=>tests.map((t,i)=>S&(1<<i)?((t>>w)&1):"-").join(""));
    if(new Set(p).size===4)fixed=Math.min(fixed,countBits(S));
  }
  const adaptive=D=>{
    if(adequate(D))return 0;
    let best=Infinity;
    for(const t of tests){
      const a=D&t,b=D&(~t);
      if(a&&b)best=Math.min(best,1+Math.max(adaptive(a),adaptive(b)));
    }
    return best;
  };
  const c13={fixed,adaptive:adaptive(15)};
  // T24 finite profile: all partitions of three points, all binary action tasks.
  const partitions=[[0,0,0],[0,0,1],[0,1,0],[0,1,1],[0,1,2]];
  const feasible=(p,G)=>[...new Set(p)].every(z=>p.reduce((a,v,i)=>v===z?a&G[i]:a,3)!==0);
  let comparisonCases=0,refinementMismatches=0;
  for(const a of partitions)for(const b of partitions){
    const refine=a.every((x,i)=>a.every((y,j)=>b[i]!==b[j]||x===y));
    let preserves=true;
    for(let c=0;c<64;c++){
      const G=[c&3,(c>>2)&3,(c>>4)&3];comparisonCases++;
      if(feasible(a,G)&&!feasible(b,G))preserves=false;
    }
    if(refine!==preserves)refinementMismatches++;
  }
  // C14: every layer on four hidden bits has exactly twice as many profiles as preceding layer.
  const distinctObservationProfiles=Array.from({length:5},(_,j)=>new Set(Array.from({length:16},(_,w)=>w&((1<<j)-1))).size);
  // C16: structural/epistemic parts of independence checked by finite factorization; functional part analytic over the four scenarios.
  let independenceCases=0,independenceMismatches=0;
  for(let a=0;a<2;a++)for(let b=0;b<2;b++)for(let c=0;c<2;c++){
    const states=Array.from({length:4},(_,i)=>({s:i>>1,t:i&1}));
    const repr=w=>[b?w.s:"*",c?w.t:"*"].join(",");
    const obs=w=>c?w.t:0;
    const exact=states.every(w=>states.every(v=>repr(w)!==repr(v)||w.s===v.s));
    const knows=states.every(w=>states.every(v=>obs(w)!==obs(v)||w.t===v.t));
    if(exact!==!!b||knows!==!!c)independenceMismatches++;
    independenceCases++;
  }
  return {models,beliefCases,policyMismatches,downwardMismatches,c12,c13,comparisonCases,refinementMismatches,distinctObservationProfiles,independenceCases,independenceMismatches};
}
const result=diagnostic();
console.log(JSON.stringify(result,null,2));
if(result.policyMismatches||result.downwardMismatches||result.refinementMismatches||result.independenceMismatches||!result.c12.all_pairs||result.c12.triple||result.c13.fixed!==3||result.c13.adaptive!==2)process.exitCode=1;
