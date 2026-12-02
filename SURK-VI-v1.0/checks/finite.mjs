function finite(){
 const n=3,N=9;
 let cases=0, nonadd=0, rectangleBlind=0, restrictions=0, edgeChecks=0, maxBeta=0;
 const chk=(x,m)=>{if(!x)throw Error(m)};
 function graph(mask){let edges=[];for(let i=0;i<N;i++)if(mask&(1<<i))edges.push([Math.floor(i/n),n+i%n,i]);return edges}
 function basis(mask,weights){let p=Array(6).fill(null), forest=new Set(),k=0;const E=graph(mask);
 for(let r=0;r<6;r++)if(p[r]===null){k++;p[r]=0;const q=[r];for(let h=0;h<q.length;h++){let u=q[h];for(const [a,b,i] of E){let v=u===a?b:u===b?a:-1;if(v<0||p[v]!==null)continue;p[v]=p[u]+(u===a?weights[i]:-weights[i]);forest.add(i);q.push(v)}}}
 const res=E.filter(e=>!forest.has(e[2])).map(([a,b,i])=>weights[i]-(p[b]-p[a]));return {k,beta:E.length-6+k,res}}
 // Independent consistency test: all simple oriented cycles, including length 2 reversals.
 function cycleZero(mask,w){const E=graph(mask);for(let root=0;root<6;root++){function dfs(u,seen,sum){for(const [a,b,i] of E){const v=u===a?b:u===b?a:-1;if(v<0)continue;const z=sum+(u===a?w[i]:-w[i]);if(v===root){if(z!==0)return false}else if(!(seen&(1<<v))&&!dfs(v,seen|(1<<v),z))return false}return true}if(!dfs(root,1<<root,0))return false}return true}
 function rectZero(mask,w){for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)for(let s=0;s<n;s++)for(let t=s+1;t<n;t++){let is=[a*n+s,a*n+t,b*n+s,b*n+t];if(is.every(i=>mask&(1<<i))&&w[is[0]]-w[is[1]]-w[is[2]]+w[is[3]]!==0)return false}return true}
 for(let mask=0;mask<512;mask++){const E=graph(mask),zero=Array(9).fill(0),g=basis(mask,zero);maxBeta=Math.max(maxBeta,g.beta);
  for(let i=0;i<N;i++)if(!(mask&(1<<i))){const h=basis(mask|(1<<i),zero);chk(h.beta-g.beta===1+h.k-g.k,"edge beta");chk(h.beta-g.beta===0||h.beta-g.beta===1,"edge rank");edgeChecks++}
  for(let sub=mask;;sub=(sub-1)&mask){chk(basis(sub,zero).beta<=g.beta,"restriction rank");restrictions++;if(sub===0)break}
  for(let label=0;label<(1<<E.length);label++){let w=Array(9).fill(0);E.forEach((e,j)=>w[e[2]]=(label>>j)&1);const b=basis(mask,w);const ok=b.res.every(x=>x===0);chk(b.res.length===b.beta,"basis dimension");chk(ok===cycleZero(mask,w),"cycle equivalence");const rect=rectZero(mask,w);chk(!ok||rect,"rectangle necessity");if(mask===511)chk(ok===rect,"full rectangle");if(!ok){nonadd++;if(rect)rectangleBlind++}cases++}
 }
 return {verticesPerPart:3,weightedSupports:cases,nonadditive:nonadd,nonadditiveWithoutRectangleWitness:rectangleBlind,restrictionPairs:restrictions,edgeAdditions:edgeChecks,maxBeta,discrepancies:0};
}
console.log(JSON.stringify(finite(),null,2));
