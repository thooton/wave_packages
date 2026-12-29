const T=s=>{const h=s/3600|0,m=(s/60|0)%60,x=String(s%60).padStart(2,'0');return h?`${h}:${String(m).padStart(2,'0')}:${x}`:`${m}:${x}`};
const IMG=v=>`https://d36f3pr6g3yfev.cloudfront.net/${v.id}.jpg`;
const G=v=>v.g.join(', ');
const LV=l=>l[0].toUpperCase()+l.slice(1);
const META=v=>G(v)+' · '+(v.p?T(v.p)+' of ':'')+T(v.s);
function phone(set,cls,app,sbcol,dark){const d=document.createElement('div');d.className='ph '+cls;
 d.innerHTML=`<div class="sb" style="color:${sbcol}"><span>10:24</span><span>▾ ◢ ▮</span></div><div class="app">${app}</div>`;document.getElementById(set).append(d);return d}
// Lit part of a moon, f 0..1, radius r, centred on 0,0; lit from the right.
function moon(f,r){const k=(1-2*f)*r;return `M0,${-r}A${r},${r} 0 0 1 0,${r}A${Math.abs(k)},${r} 0 0 ${k>0?0:1} 0,${-r}Z`}
function mix(a,b,t){const p=h=>[1,3,5].map(i=>parseInt(h.substr(i,2),16));const x=p(a),y=p(b);return '#'+x.map((v,i)=>Math.round(v+(y[i]-v)*t).toString(16).padStart(2,'0')).join('')}
function ramp(stops,d){for(let i=1;i<stops.length;i++)if(d<=stops[i][0]){const[a,x]=stops[i-1],[b,y]=stops[i];return mix(x,y,(d-a)/(b-a))}return stops.at(-1)[1]}
