import assert from 'node:assert/strict';
import {writeFileSync} from 'node:fs';
const counts={partitions:0,pairs:0,triples:0,context_cases:0,dynamics_cases:0};
function* partitions(n,p=[]){if(p.length===n){yield p;return;}for(let i=0;i<=Math.max(-1,...p)+1;i++)yield* partitions(n,[...p,i]);}
const key=p=>p.join(',');
const canonical=p=>{const m=new Map();return p.map(x=>{if(!m.has(x))m.set(x,m.size);return m.get(x);});};
const finer=(p,q)=>p.every((x,i)=>p.every((y,j)=>x!==y||q[i]===q[j]));
const joint=(p,q)=>canonical(p.map((x,i)=>`${x}:${q[i]}`));
function common(p,q){const a=p.map((_,i)=>i);const root=i=>a[i]===i?i:root(a[i]);for(let i=0;i<a.length;i++)for(let j=0;j<i;j++)if(p[i]===p[j]||q[i]===q[j])a[root(i)]=root(j);return canonical(a.map((_,i)=>root(i)));}
const restrict=(p,ids)=>canonical(ids.map(i=>p[i]));
for(let n=0;n<=5;n++){
 const ps=[...partitions(n)]; counts.partitions+=ps.length;
 for(const p of ps)for(const q of ps){
  const j=joint(p,q),c=common(p,q); counts.pairs++;
  assert(finer(j,p)&&finer(j,q)&&finer(p,c)&&finer(q,c));
  assert.equal(finer(p,q),key(j)===key(p));
  assert.equal(key(joint(q,p)),key(j));assert.equal(key(common(q,p)),key(c));
  for(const r of ps){counts.triples++;assert.equal(finer(r,j),finer(r,p)&&finer(r,q));assert.equal(finer(c,r),finer(p,r)&&finer(q,r));}
  for(let mask=0;mask<2**n;mask++){
   const ids=p.map((_,i)=>i).filter(i=>mask&(1<<i));counts.context_cases++;
   assert.equal(key(restrict(j,ids)),key(joint(restrict(p,ids),restrict(q,ids))));
   assert(finer(common(restrict(p,ids),restrict(q,ids)),restrict(c,ids)));
  }
 }
}
function* maps(n,p=[]){if(p.length===n){yield p;return;}for(let i=0;i<n;i++)yield* maps(n,[...p,i]);}
for(let n=1;n<=4;n++)for(const p of partitions(n))for(const f of maps(n)){
 counts.dynamics_cases++;
 const congruent=finer(p,f.map(i=>p[i]));const obs=new Map();let deterministic=true;
 for(let i=0;i<n;i++){const a=p[i],b=p[f[i]];if(obs.has(a)&&obs.get(a)!==b)deterministic=false;obs.set(a,b);}
 assert.equal(congruent,deterministic);
}
// M3: three pair-merging partitions on 3 states.
const a=[0,0,1],b=[0,1,0],c=[0,1,1];
assert.notEqual(key(joint(a,common(b,c))),key(common(joint(a,b),joint(a,c))));
// Restriction removes the intermediate vertex of a common-information chain.
assert.notEqual(key(restrict(common(a,b),[1,2])),key(common(restrict(a,[1,2]),restrict(b,[1,2]))));
const results={...counts,discrepancies:0,explicit_countermodels:2,node:process.version,scope:'All partitions on 0..5 states, all maps on 1..4 states; not machine proofs of universal theorems.'};
console.log(JSON.stringify(results,null,2));
writeFileSync(new URL('./surk-ii-results.json',import.meta.url),JSON.stringify(results,null,2)+'\n');
