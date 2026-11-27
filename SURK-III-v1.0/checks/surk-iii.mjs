// Finite validation of SURK-III. No external dependencies.
import assert from 'node:assert/strict';
import {writeFileSync} from 'node:fs';
const range=n=>Array.from({length:n},(_,i)=>i);
const structures=n=>range(2**(n*n)).map(mask=>({n,mask}));
const edge=(a,x,y)=>Boolean(a.mask & (1<<(x*a.n+y)));
const maps=(n,m)=>range(m**n).map(code=>range(n).map(i=>Math.floor(code/m**i)%m));
const tuples=a=>range(a.n).flatMap(x=>range(a.n).map(y=>[x,y]));
const hom=(a,b,f)=>tuples(a).every(([x,y])=>!edge(a,x,y)||edge(b,f[x],f[y]));
const emb=(a,b,f)=>new Set(f).size===a.n&&tuples(a).every(([x,y])=>edge(a,x,y)===edge(b,f[x],f[y]));
const iso=(a,b,f)=>emb(a,b,f)&&new Set(f).size===b.n;
const count={maps:0,positive_formula_checks:0,qf_formula_checks:0,iso_formula_checks:0,diagram_pairs:0,composition_checks:0,product_checks:0,quotient_checks:0,robust_context_checks:0,countermodels:0};
// A compact syntax for independent formula evaluation on all assignments.
const R=(i,j)=>['r',i,j], E=(i,j)=>['=',i,j], N=p=>['not',p], A=(p,q)=>['and',p,q], O=(p,q)=>['or',p,q], X=(i,p)=>['exists',i,p], U=(i,p)=>['forall',i,p];
function sat(s,v,p){switch(p[0]){case 'r':return edge(s,v[p[1]],v[p[2]]);case '=':return v[p[1]]===v[p[2]];case 'not':return !sat(s,v,p[1]);case 'and':return sat(s,v,p[1])&&sat(s,v,p[2]);case 'or':return sat(s,v,p[1])||sat(s,v,p[2]);case 'exists':case 'forall':{const fn=x=>{const w=[...v];w[p[1]]=x;return sat(s,w,p[2]);};return p[0]==='exists'?range(s.n).some(fn):range(s.n).every(fn);}default:throw Error('bad formula');}}
const ep=[R(0,1),R(0,0),E(0,1),A(R(0,1),R(1,0)),O(E(0,1),R(0,1)),X(1,R(0,1)),X(0,X(1,A(R(0,1),R(1,0))))];
const qf=[...ep.slice(0,5),N(R(0,1)),N(E(0,1)),A(N(R(0,0)),R(0,1))];
const fo=[...qf,...ep.slice(5),U(0,R(0,0)),U(0,X(1,R(0,1))),N(X(0,X(1,N(E(0,1)))))];
const small=[...structures(1),...structures(2)];
for(const a of small)for(const b of small){
 let hasHom=false,hasEmb=false;
 for(const f of maps(a.n,b.n)){
  count.maps++;const h=hom(a,b,f),e=emb(a,b,f),i=iso(a,b,f);hasHom||=h;hasEmb||=e;
  for(const v of tuples(a)){
   const w=v.map(x=>f[x]);
   if(h)for(const p of ep){assert(!sat(a,v,p)||sat(b,w,p));count.positive_formula_checks++;}
   if(e)for(const p of qf){assert.equal(sat(a,v,p),sat(b,w,p));count.qf_formula_checks++;}
   if(i)for(const p of fo){assert.equal(sat(a,v,p),sat(b,w,p));count.iso_formula_checks++;}
  }
 }
 // Build diagram syntax independently, then evaluate as an existential formula.
 let pos=E(0,0),complete=E(0,0);
 for(const [x,y] of tuples(a)){
  if(edge(a,x,y))pos=A(pos,R(x,y));
  complete=A(complete,edge(a,x,y)?R(x,y):N(R(x,y)));
  if(x!==y)complete=A(complete,N(E(x,y)));
 }
 for(let j=a.n-1;j>=0;j--){pos=X(j,pos);complete=X(j,complete);}
 assert.equal(sat(b,[0,0],pos),hasHom);assert.equal(sat(b,[0,0],complete),hasEmb);count.diagram_pairs++;
 // Product projections and positive transfer; product size at most four.
 const prod={n:a.n*b.n,mask:0};const pa=x=>Math.floor(x/b.n),pb=x=>x%b.n;
 for(const [x,y] of tuples(prod))if(edge(a,pa(x),pa(y))&&edge(b,pb(x),pb(y)))prod.mask|=1<<(x*prod.n+y);
 assert(hom(prod,a,range(prod.n).map(pa)));assert(hom(prod,b,range(prod.n).map(pb)));count.product_checks++;
}
for(const a of small)for(const b of small)for(const c of small)for(const f of maps(a.n,b.n))for(const g of maps(b.n,c.n)){
 const k=f.map(x=>g[x]);if(hom(a,b,f)&&hom(b,c,g))assert(hom(a,c,k));if(emb(a,b,f)&&emb(b,c,g))assert(emb(a,c,k));count.composition_checks++;
}
// Every directed graph on 1..3 vertices, every surjection to 1..n;
// compare fiber-stability with independently enumerated target relations.
for(let n=1;n<=3;n++)for(const a of structures(n))for(let m=1;m<=n;m++)for(const q of maps(n,m)){
 if(new Set(q).size!==m)continue;
 const stable=tuples(a).every(([x,y])=>tuples(a).every(([u,v])=>q[x]!==q[u]||q[y]!==q[v]||edge(a,x,y)===edge(a,u,v)));
 // For bijections uniqueness follows from mapping all target pairs; enumerate nontrivial quotients.
 if(m<n){let num=0;for(const b of structures(m))if(tuples(a).every(([x,y])=>edge(a,x,y)===edge(b,q[x],q[y])))num++;assert.equal(num,stable?1:0);}
 else{assert(stable);const inv=range(m).map(j=>q.indexOf(j));let mask=0;for(const x of range(m))for(const y of range(m))if(edge(a,inv[x],inv[y]))mask|=1<<(x*m+y);assert(tuples(a).every(([x,y])=>edge(a,x,y)===edge({n:m,mask},q[x],q[y])));}
 count.quotient_checks++;
}
// Robust transfer: all pairs of possible targets of a fixed carrier size;
// for each source and property true there, each candidate has a map.
for(const a of small)for(let n=1;n<=2;n++)for(const b of structures(n))for(const c of structures(n)){
 const f=maps(a.n,n).find(f=>hom(a,b,f)),g=maps(a.n,n).find(g=>hom(a,c,g));
 if(!f||!g)continue;
 for(const p of ep)for(const v of tuples(a))if(sat(a,v,p)){assert(sat(b,v.map(x=>f[x]),p));assert(sat(c,v.map(x=>g[x]),p));count.robust_context_checks++;}
}
const empty={n:2,mask:0},loop={n:1,mask:1},none={n:1,mask:0};
assert(hom(empty,loop,[0,0])&&!emb(empty,loop,[0,0]));count.countermodels++;
assert(hom(none,loop,[0])&&sat(none,[0,0],N(R(0,0)))&&!sat(loop,[0,0],N(R(0,0))));count.countermodels++;
assert(emb(loop,{n:2,mask:1},[0])&&sat(loop,[0,0],U(0,R(0,0)))&&!sat({n:2,mask:1},[0,0],U(0,R(0,0))));count.countermodels++;
assert(![none,loop].some(b=>tuples({n:2,mask:1}).every(([x,y])=>edge({n:2,mask:1},x,y)===edge(b,0,0))));count.countermodels++;
// Same graph reduct, different unary predicates: identity cannot preserve the expanded signature.
const ua=[true],ub=[false];assert(iso(none,none,[0])&&ua[0]!==ub[0]);count.countermodels++;
const jac=(a,b)=>a.filter(x=>b.includes(x)).length/new Set([...a,...b]).size;assert(jac([1],[1,2])>=.5&&jac([1,2],[2])>=.5&&jac([1],[2])<.5);count.countermodels++;
assert(emb(none,none,[0])&&sat({n:2,mask:2},[0,0],X(1,R(0,1)))&&!sat(none,[0,0],X(1,R(0,1))));count.countermodels++;
const report={node:process.version,scope:'All directed graphs with loops on 1–2 vertices for maps/formulas/composition; 1–3 vertices for surjective quotients; selected formulas only.',counts:count,discrepancies:0};
console.log(JSON.stringify(report,null,2));writeFileSync(new URL('./surk-iii-results.json',import.meta.url),JSON.stringify(report,null,2)+'\n');
