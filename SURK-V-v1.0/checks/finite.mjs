function finite(){
 const all=15, worlds=[0,1,2,3], has=(s,w)=>!!(s&(1<<w)), sub=(a,b)=>(a&b)===a;
 const img=(s,t)=>worlds.reduce((a,w)=>has(s,w)?a|(1<<t(w)):a,0);
 const chk=(ok,msg)=>{if(!ok)throw Error(msg)};
 let theoryPairs=0,updates=0,futurePairs=0,projectionCases=0,strictWorldNoTarget=0,certCases=0,minimalCovers=0;
 for(let tm=0;tm<=all;tm++){
  const t=w=>Number(has(tm,w));
  for(let b=0;b<=all;b++)for(let d=0;d<=all;d++){
   const ib=img(b,t),id=img(d,t);
   const incl=[0,1,2,3].every(p=>!sub(ib,p)||sub(id,p));
   chk(incl===sub(id,ib),"theory/image");theoryPairs++;
   if(sub(d,b)){
    chk((ib!==id)===[0,1,2,3].some(p=>sub(id,p)&&!sub(ib,p)),"gain");
    if(b!==d&&ib===id)strictWorldNoTarget++;
    updates++;
   }
   chk(sub(img(b&d,t),ib&id),"projection inclusion");projectionCases++;
   for(let rm=0;rm<=all;rm++){
    const r=w=>Number(has(rm,w)),joint=w=>2*t(w)+r(w);
    const equivalent=[0,1,2,3].every(h=>img(b&worlds.reduce((m,w)=>has(h,r(w))?m|(1<<w):m,0),t)===img(d&worlds.reduce((m,w)=>has(h,r(w))?m|(1<<w):m,0),t));
    chk(equivalent===(img(b,joint)===img(d,joint)),"future equivalence");futurePairs++;
   }
  }
 }
 for(let bad=0;bad<=all;bad++)for(let c0=0;c0<=all;c0++)for(let c1=0;c1<=all;c1++)for(let c2=0;c2<=all;c2++){
  const cs=[c0,c1,c2];const cover=s=>{let remaining=bad;for(let i=0;i<3;i++)if(has(s,i))remaining&=cs[i];return remaining===0};
  for(let s=0;s<8;s++){
   const covered=worlds.every(w=>!has(bad,w)||cs.some((c,i)=>has(s,i)&&!has(c,w)));
   chk(covered===cover(s),"certificate");certCases++;
   if(covered){
    const minimal=cs.every((c,i)=>!has(s,i)||!cover(s&~(1<<i)));
    const privateWitness=cs.every((c,i)=>!has(s,i)||worlds.some(w=>has(bad,w)&&!has(c,w)&&cs.every((d,j)=>j===i||!has(s,j)||has(d,w))));
    chk(minimal===privateWitness,"minimal cover");
    if(minimal)minimalCovers++;
   }
  }
 }
 return {worlds:4,targetLabels:2,futureLabels:2,theoryPairs,updates,strictWorldNoTarget,projectionCases,futurePairs,certCases,minimalCovers,discrepancies:0};
}
console.log(JSON.stringify(finite(),null,2));
