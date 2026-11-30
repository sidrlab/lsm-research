// Standalone finite diagnostic; not registered in the Rocq/CI corpus.
// Reproduce: node SURK-VIII-v1.0/diagnostics/r1-hypergraph.mjs
const n=3,m=3;
let count=0,fail=0,rankfail=0,hitfail=0;
const subsets=n=>Array.from({length:2**n},(_,i)=>i);
const pop=x=>x.toString(2).replace(/0/g,"").length;
const min=a=>a.length?Math.min(...a):Infinity;
for(let code=0;code<(2**m)**n;code++){
  const G=Array.from({length:n},(_,i)=>(code>>(m*i))&((1<<m)-1));
  if(G.some(x=>!x))continue;
  const inter=s=>G.reduce((a,g,i)=>(s>>i&1)?a&g:a,(1<<m)-1);
  const bad=subsets(n).filter(s=>s&&!inter(s)&&!subsets(n).some(t=>t&&t!==s&&(t&s)===t&&!inter(t)));
  if(bad.some(s=>pop(s)>m))rankfail++;
  const cover=min(subsets(m).filter(s=>G.every(g=>g&s)).map(pop));
  let color=Infinity;
  for(let k=1;k<=n;k++){
    for(let c=0;c<k**n;c++){
      const d=Array.from({length:n},(_,i)=>Math.floor(c/k**i)%k);
      if(bad.every(s=>new Set(d.filter((_,i)=>s>>i&1)).size>1)){color=k;break}
    }
    if(color!==Infinity)break;
  }
  if(cover!==color)fail++;
  for(let s=0;s<256;s++){
    const profiles=Array.from({length:n},(_,i)=>Array.from({length:8},(_,t)=>s>>t&1?(t>>i&1):"-").join(""));
    const valid=[...new Set(profiles)].every(p=>inter(profiles.reduce((a,q,i)=>a|(p===q?1<<i:0),0))!==0);
    const hit=bad.every(b=>Array.from({length:8},(_,t)=>t).some(t=>(s>>t&1)&&(b&t)!==0&&(b&t)!==b));
    if(valid!==hit)hitfail++;
  }
  count++;
}
const result={matrices:count,color_cover_mismatches:fail,rank_bound_mismatches:rankfail,test_subsets_per_matrix:256,total_test_cases:count*256,test_hitting_mismatches:hitfail};
console.log(JSON.stringify(result,null,2));
if(fail||rankfail||hitfail||count!==343)process.exitCode=1;
