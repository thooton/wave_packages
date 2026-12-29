// The chosen design, Crepúsculo: the sky at a video's difficulty, dawn (0) to deep night (100).
const SKY=[[0,'#ffe08a'],[12,'#ffc765'],[24,'#ffa257'],[34,'#fb7f5a'],[40,'#f0665e'],[43,'#b62d69'],[52,'#92287e'],[60,'#6d2a90'],[68,'#4b2a8d'],[76,'#312976'],[86,'#1d1f57'],[100,'#0d1033']];
const DAY=41.5;
const sky=d=>ramp(SKY,d), light=d=>d<DAY, ink=d=>light(d)?'#2b0a1e':'#ffffff';
// A waiting row: the sky a step further off, paler by day and deeper by night, so text only gains contrast.
const far=(d,k)=>light(d)?mix(sky(d),'#fff6e0',Math.min(.5,.16+.1*k)):mix(sky(d),'#05061a',Math.min(.5,.14+.1*k));
const lum=h=>{const c=[1,3,5].map(i=>{const v=parseInt(h.substr(i,2),16)/255;return v<=.03928?v/12.92:((v+.055)/1.055)**2.4});return .2126*c[0]+.7152*c[1]+.0722*c[2]};
const con=(a,b)=>{const x=lum(a)+.05,y=lum(b)+.05;return Math.max(x,y)/Math.min(x,y)};
const ABOVE=28,BELOW=36,PIC=135,BAND=61,OPEN=PIC+BAND;
/* The scene behind a picture that isn't here (yet): the sun going down to 50, then the moon coming up and filling out. */
function scene(d,w=240,h=135,at=.5,wait=0,id='s'+Math.random().toString(36).slice(2)){
 const c=sky(d),low=light(d)?mix(c,'#fff3cf',.55):mix(c,'#ff9a7a',d<62?.42:.42*(1-(Math.min(d,100)-62)/60)),hz=h*.78;
 let b='',r,cy;
 if(d<50){const y=h*.28+(hz+4-h*.28)*(d/50);r=Math.min(h*.2,30);cy=y;b=`<circle cx=${w*at} cy=${y} r=${r} fill="${mix('#fff7da','#ffb347',Math.min(1,d/50))}"/>`}
 else{const f=(d-50)/50;r=Math.min(h*.17,26);const y=cy=hz-4-(hz-4-h*.3)*Math.min(1,f*1.5);b=`<g transform="translate(${w*at},${y}) rotate(-24)"><circle r=${r} fill="${mix(c,'#ffffff',.14)}"/><path d="${moon(.12+.88*f,r)}" fill="#fff1c4"/></g>`}
 if(wait)b+=`<circle cx=${w*at} cy=${cy} r=${r+9} fill=none stroke="#fff" stroke-width=3 stroke-linecap=round pathLength=100 stroke-dasharray="26 100" transform="rotate(-100 ${w*at} ${cy})"/>`;
 let st='',x=11;if(d>46)for(let i=0;i<26;i++){x=(x*73+41)%997;const a=x%w;x=(x*73+41)%997;st+=`<rect x=${a} y=${x%Math.round(hz*.8)} width=${i%4?1:2} height=${i%4?1:2} fill="#fff" opacity=${Math.min(1,(d-46)/22)*(.4+x%6/10)} />`}
 const hill=(y,a,k,cc)=>`<path fill="${cc}" d="M0,${h}V${y}`+Array.from({length:41},(_,i)=>`L${i*w/40},${(y+Math.sin(i*.3*k+a)*Math.min(h,150)*.05+Math.sin(i*.3*k*2.3+a)*Math.min(h,150)*.022).toFixed(1)}`).join('')+`V${h}Z"/>`;
 return `<svg width=${w} height=${h} style="display:block;position:absolute;left:0;top:0"><defs><linearGradient id=${id} x2=0 y2=1><stop stop-color="${c}"/><stop offset=.8 stop-color="${low}"/></linearGradient></defs><rect width=${w} height=${h} fill="url(#${id})"/>${st}${b}${hill(hz,1,.7,mix(c,light(d)?'#7a2338':'#080a24',light(d)?.38:.45))}${hill(h*.88,4,.55,mix(c,light(d)?'#4a1029':'#05061a',light(d)?.62:.68))}</svg>`}
const mark=(v,c)=>v.w?`<svg width=14 height=14 style="flex:none"><circle cx=7 cy=7 r=7 fill="${c}" opacity=.9 /><path d="M4,7.3L6.2,9.4L10.2,4.9" fill=none stroke="${light(v.d)?'#ffe6b0':sky(v.d)}" stroke-width=1.7 /></svg>`:v.p?`<svg width=14 height=14 style="flex:none"><circle cx=7 cy=7 r=6 fill=none stroke="${c}" stroke-width=1.5 opacity=.5 /><circle cx=7 cy=7 r=6 fill=none stroke="${c}" stroke-width=2 pathLength=1 stroke-dasharray="${v.p/v.s} 1" transform="rotate(-90 7 7)"/></svg>`:'';
function closed(v,y,h,k,one){const c=ink(v.d);return `<div class=abs style="left:0;width:240px;top:${y}px;height:${h}px;background:${far(v.d,k)};color:${c};display:flex;align-items:center;gap:8px;padding:0 9px;overflow:hidden"><span style="font:800 20px/1 'Bricolage Grotesque';letter-spacing:-.03em;width:28px;flex:none">${v.d}</span><div class="${one?'c1':'c2'}" style="flex:1;min-width:0;font:600 12.5px/14px 'Bricolage Grotesque'">${v.t}</div>${mark(v,c)}</div>`}
function open(v,y,h,o={}){const c=ink(v.d),b=sky(v.d);
 const len=v.p?`${T(v.p)} of ${T(v.s)}`:T(v.s);
 return `<div class=abs style="left:0;width:240px;top:${y}px;height:${h}px;background:${b};color:${c};overflow:hidden">${scene(v.d)}${o.nopic?'':`<img src="${IMG(v)}" width=240 height=135 style="display:block;position:absolute">`}
 <div class=abs style="right:6px;top:${PIC-23}px;height:17px;border-radius:9px;background:#0d0818cc;color:#fff;font:600 11.5px/17px 'Bricolage Grotesque';padding:0 7px">${len}</div>
 ${v.p?`<div class=abs style="left:0;top:${PIC-3}px;width:240px;height:3px;background:#0d081899"></div><div class=abs style="left:0;top:${PIC-3}px;width:${240*v.p/v.s}px;height:3px;background:#fff"></div>`:''}
 <div class=abs style="left:0;top:${PIC}px;width:240px;height:${BAND}px;display:flex;align-items:center;gap:9px;padding:0 9px">
 <span style="font:800 48px/1 'Bricolage Grotesque';letter-spacing:-.05em;flex:none">${v.d}</span><div style="flex:1;min-width:0"><div class=c2 style="font:600 14px/16px 'Bricolage Grotesque'">${v.t}</div><div style="display:flex;gap:5px;align-items:center;margin-top:3px"><span class=c1 style="font:400 11.5px/14px 'Bricolage Grotesque';min-width:0">${LV(v.l)} · ${G(v)}</span>${v.w?mark(v,c):''}</div></div></div></div>`}
function feed(list,s,o={}){let y=s?ABOVE:0,h='';if(s)h+=closed(list[s-1],0,ABOVE,0,1);h+=open(list[s],y,OPEN,o);y+=OPEN;for(let k=1;y<296;k++){const v=list[s+k];if(!v)break;h+=v.edge?edge(v,y,k):closed(v,y,BELOW,k-1);y+=BELOW}return h+(o.over||'')}
const edge=(v,y,k)=>`<div class=abs style="left:0;top:${y}px;width:240px;height:${BELOW}px;background:${far(v.d,k-1)};color:${ink(v.d)};font:600 12.5px/${BELOW}px 'Bricolage Grotesque';text-align:center">${v.edge=='load'?ring(ink(v.d),18):v.edge}</div>`;
const ring=(c,n)=>`<svg width=${n} height=${n} viewBox="0 0 24 24" style="vertical-align:middle"><circle cx=12 cy=12 r=9.5 fill=none stroke="${c}" stroke-width=3 stroke-dasharray="38 60" stroke-linecap=round /></svg>`;
