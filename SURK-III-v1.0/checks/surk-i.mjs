// Independent finite validation. Not the LSM implementation or a general proof.
import assert from 'node:assert/strict';
import fs from 'node:fs';
const same=(p,q)=>p.every((v,i)=>v===q[i]);
function classify(keys){const ids=new Map();return keys.map(k=>{if(!ids.has(k))ids.set(k,ids.size);return ids.get(k);});}
function refine(M){let p=classify(M.out), rounds=0;const b0=new Set(p).size;
 for(;;){const q=classify(p.map((c,x)=>JSON.stringify([c,...M.d[x].map(y=>p[y])])));
  if(same(p,q))return {p,rounds,b0};
  assert(new Set(q).size>new Set(p).size);p=q;rounds++;
 }
}
// Independent reference: BFS on pairs gives shortest distinguishing word or null.
function witness(M,x,y){const queue=[[x,y,[]]],seen=new Set();for(let i=0;i<queue.length;i++){
 const [u,v,w]=queue[i],k=`${u},${v}`;if(seen.has(k))continue;seen.add(k);
 if(M.out[u]!==M.out[v])return w;
 for(let a=0;a<M.d[u].length;a++)queue.push([M.d[u][a],M.d[v][a],[...w,a]]);
 }return null;}
function run(M,x,w){for(const a of w)x=M.d[x][a];return M.out[x];}
function digits(value,base,n){return Array.from({length:n},()=>{const v=value%base;value=Math.floor(value/base);return v;});}
function verify(M,r){let n=M.out.length;assert(r.rounds<=n-r.b0);
 for(let x=0;x<n;x++)for(let y=0;y<n;y++){
  const w=witness(M,x,y);assert.equal(r.p[x]===r.p[y],w===null);
  if(w!==null){assert(w.length<=n-r.b0);assert.notEqual(run(M,x,w),run(M,y,w));}
  if(r.p[x]===r.p[y]){assert.equal(M.out[x],M.out[y]);for(let a=0;a<2;a++)assert.equal(r.p[M.d[x][a]],r.p[M.d[y][a]]);}
 }
 // Verify quotient projection preserves outputs and transitions, with minimal classes.
 const reps=Array.from({length:new Set(r.p).size},(_,k)=>r.p.indexOf(k));
 const Q={out:reps.map(x=>M.out[x]),d:reps.map(x=>M.d[x].map(y=>r.p[y]))};
 for(let x=0;x<n;x++){assert.equal(M.out[x],Q.out[r.p[x]]);assert.deepEqual(M.d[x].map(y=>r.p[y]),Q.d[r.p[x]]);}
 for(let x=0;x<reps.length;x++)for(let y=x+1;y<reps.length;y++)assert(witness(Q,x,y)!==null);
}
const results=[];
for(let n=1;n<=3;n++){let machines=0,pairs=0,maxRounds=0,observable=0;
 for(let o=0;o<2**n;o++)for(let t=0;t<n**(2*n);t++){
  const d=digits(t,n,2*n),M={out:digits(o,2,n),d:Array.from({length:n},(_,i)=>d.slice(2*i,2*i+2))};
  const r=refine(M);verify(M,r);machines++;pairs+=n*n;maxRounds=Math.max(maxRounds,r.rounds);if(new Set(r.p).size===n)observable++;
 }
 results.push({states:n,machines,ordered_pairs:pairs,max_strict_refinements:maxRounds,fully_distinguishable:observable});
}
// Delayed observation, hidden internal state, and sharp witness bound (one input duplicated).
const hidden={out:[0,0],d:[[1,1],[0,0]]};assert.equal(witness(hidden,0,1),null);
const delayed={out:[0,0,1],d:[[0,0],[2,2],[2,2]]};assert.deepEqual(witness(delayed,0,1),[0]);
const sharp={out:[0,0,0,1],d:[[0,0],[2,2],[3,3],[3,3]]};assert.equal(witness(sharp,0,1).length,2);verify(sharp,refine(sharp));
// Pairwise distinguishability != single-run identification without reset.
// first input a merges states 0/1, input b merges 1/2; all initially same output.
const noReset={out:[0,0,0,1],d:[[3,0],[3,3],[0,3],[3,3]]};
for(let x=0;x<3;x++)for(let y=x+1;y<3;y++)assert(witness(noReset,x,y)!==null);
for(let a=0;a<2;a++)assert(new Set([0,1,2].map(x=>noReset.d[x][a])).size<3);
const sum=key=>results.reduce((s,r)=>s+r[key],0);
const report={profile:'All labelled total Moore machines, n=1..3, two inputs, two outputs',results,total_machines:sum('machines'),total_ordered_pairs:sum('ordered_pairs'),discrepancies:0,additional_checks:['hidden','delayed','sharp bound','no-reset identification obstruction'],runtime:process.version};
fs.writeFileSync(new URL('./surk-i-results.json',import.meta.url),JSON.stringify(report,null,2)+'\n');console.log(JSON.stringify(report,null,2));
