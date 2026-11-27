// Independent finite checks. Not proof-kernel certification; no product dependency.
import assert from 'node:assert/strict';
const n=3, W=[0,1,2];
const partitions=[[0,0,0],[0,0,1],[0,1,0],[0,1,1],[0,1,2]];
let abstraction=0, stableCount=0, invariants=0, complement=0, joint=0;
for(let mask=0;mask<512;mask++){
  const edge=(x,y)=>Boolean(mask & (1<<(x*n+y)));
  for(const q of partitions){
    const k=Math.max(...q)+1;
    const nxt=x=>Array.from({length:k},(_,z)=>W.some(y=>edge(x,y)&&q[y]===z));
    const stable=W.every(x=>W.every(y=>q[x]!==q[y]||nxt(x).every((v,z)=>v===nxt(y)[z])));
    let exists=false;
    for(let r=0;r<2**(k*k);r++){
      if(W.every(x=>nxt(x).every((v,z)=>v===Boolean(r&(1<<(q[x]*k+z)))))){exists=true;break;}
    }
    assert.equal(stable,exists); abstraction++; if(stable) stableCount++;
  }
  for(let init=1;init<8;init++) for(let j=0;j<8;j++){
    const inside=(v,x)=>Boolean(v&(1<<x));
    const base=W.every(x=>!inside(init,x)||inside(j,x));
    const closed=W.every(x=>W.every(y=>!inside(j,x)||!edge(x,y)||inside(j,y)));
    if(!base||!closed)continue;
    const reachable=new Set(W.filter(x=>inside(init,x)));
    for(let i=0;i<n;i++)for(const x of [...reachable])for(const y of W)if(edge(x,y))reachable.add(y);
    assert([...reachable].every(x=>inside(j,x))); invariants++;
  }
}
for(let b=0;b<8;b++)for(let c=0;c<8;c++)for(const w of W)if((b&c)&(1<<w)){
  for(let p=0;p<8;p++){
    if((b&~p)===0)assert.equal(b&c&~p,0);
    if((b&c&~p)===0)assert(p&(1<<w));
    complement++;
  }
}
for(const a of partitions)for(const b of partitions){
  const common=W.map(x=>W.map(y=>a[x]===a[y]||b[x]===b[y]));
  for(const k of W)for(const x of W)for(const y of W)common[x][y] ||= common[x][k]&&common[k][y];
  for(let p=0;p<8;p++){
    const eq=(x,y)=>Boolean(p&(1<<x))===Boolean(p&(1<<y));
    const individual=W.every(x=>W.every(y=>(a[x]!==a[y]||eq(x,y))&&(b[x]!==b[y]||eq(x,y))));
    const throughCommon=W.every(x=>W.every(y=>!common[x][y]||eq(x,y)));
    assert.equal(individual,throughCommon); joint++;
  }
}
console.log(JSON.stringify({T04:{cases:abstraction,stable:stableCount,mismatches:0},T01:{inductiveCases:invariants,violations:0},T06:{cases:complement,violations:0},T07:{cases:joint,violations:0}},null,2));
