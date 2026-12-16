const show = String, log = console.log, f_abs = Math.abs, f_floor = Math.floor, f_sin = Math.sin;
const f_random = (a,b) => a + Math.random()*(b-a);
const f_vec2=(x,y)=>({x,y}), f_vec3=(x,y,z)=>({x,y,z});
const zipVec=(a,b,f)=>Object.fromEntries(Object.keys(a).map(k=>[k,f(a[k],typeof b==='number'?b:b[k])]));
const v_add=(a,b)=>zipVec(a,b,(x,y)=>x+y), v_sub=(a,b)=>zipVec(a,b,(x,y)=>x-y);
const v_mul=(a,b)=>zipVec(a,b,(x,y)=>x*y), v_div=(a,b)=>zipVec(a,b,(x,y)=>x/y);
const v_scale=v_mul, v_divide=v_div;
const m_length=a=>Math.hypot(...Object.values(a)), m_distance=(a,b)=>m_length(v_sub(a,b));
const m_normalized=a=>v_div(a,m_length(a)||1);
const m_push=(a,x)=>a.push(x), m_pop=a=>a.pop();
function m_remove(a,x){const i=a.indexOf(x);if(i>=0)a.splice(i,1)}
const m_has=(m,k)=>m.has(k), m_erase=(m,k)=>m.delete(k), m_keys=m=>Array.from(m.keys());
const m_trim=s=>s.trim(), m_split=(s,p)=>p?s.split(p):Array.from(s);
const m_contains=(s,p)=>s.includes(p), m_starts_with=(s,p)=>s.startsWith(p), m_ends_with=(s,p)=>s.endsWith(p);
const m_replace=(s,a,b)=>s.replaceAll(a,()=>b), m_slice=(s,i,j)=>s.slice(i,j), m_char_at=(s,i)=>s.charAt(i);
const f_is_digit=c=>/^[0-9]$/.test(c), f_is_alpha=c=>/^[a-zA-Z]$/.test(c);
const show_optional=x=>x==null?'none':String(x);
const f_seconds=()=>performance.now()/1000;
