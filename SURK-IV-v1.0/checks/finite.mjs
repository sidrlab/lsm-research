function finite(){
 let cases=0, strict=0, exactCases=0;
 const assert=(x,msg)=>{if(!x)throw new Error(msg)};
 for(let n=1;n<=3;n++){
  const N=n*n,full=(1<<N)-1, bit=(a,b)=>1<<(a*n+b), has=(r,a,b)=>!!(r&bit(a,b)), diag=Array.from({length:n},(_,a)=>bit(a,a)).reduce((a,b)=>a|b,0);
  const sub=(a,b)=>(a&b)===a;
  function close(r){r|=diag;for(let a=0;a<n;a++)for(let b=0;b<n;b++)if(has(r,a,b))r|=bit(b,a);for(let k=0;k<n;k++)for(let a=0;a<n;a++)for(let b=0;b<n;b++)if(has(r,a,k)&&has(r,k,b))r|=bit(a,b);return r}
  function twin(r){let t=0;for(let a=0;a<n;a++)for(let b=0;b<n;b++){let ok=true;for(let z=0;z<n;z++)ok=ok&&has(r,a,z)===has(r,b,z)&&has(r,z,a)===has(r,z,b);if(ok)t|=bit(a,b)}return t}
  function sat(e,r){for(let a=0;a<n;a++)for(let b=0;b<n;b++)for(let c=0;c<n;c++)for(let d=0;d<n;d++)if(has(e,a,b)&&has(e,c,d)&&has(r,a,c)!==has(r,b,d))return false;return true}
  const parts=[];for(let e=0;e<=full;e++)if(close(e)===e)parts.push(e);
  for(let r=0;r<=full;r++){const t=twin(r);assert(close(t)===t,"twin eqv");for(const a of parts){assert(sat(a,r)===sub(a,t),"twin criterion");const rep=a&t;assert(sat(rep,r),"repair saturation");for(const f of parts)if(sub(f,a)&&sat(f,r))assert(sub(f,rep),"repair max");exactCases++;for(const b of parts){const e=close(a|b);assert(sat(e,r)===(sat(a,r)&&sat(b,r)),"common sat");const before=close((a&t)|(b&t));const after=e&t;assert(sub(before,after),"repair order");if(before!==after)strict++;cases++}}}
 }
 return {nMax:3,relationPartitionPairs:cases,relationPartitionCases:exactCases,strictRepairOrder:strict,discrepancies:0};
}
console.log(JSON.stringify(finite(),null,2));
