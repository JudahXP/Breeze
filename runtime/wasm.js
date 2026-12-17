// Wasm executes program control flow. Object handles cross the host boundary.
const wasmOps=[@OPCODES], pool=[null], pins=new Set();
const keep=v=>v==null?0:pool.push(v)-1;
let wasm,scratch;
const readLiteral=p=>{
  const memory=new Uint8Array(wasm.memory.buffer);
  return new TextDecoder().decode(memory.subarray(p,memory.indexOf(0,p)));
};
const methods={trim:m_trim,split:m_split,replace:m_replace,contains:m_contains,starts_with:m_starts_with,
  ends_with:m_ends_with,slice:m_slice,char_at:m_char_at,keys:m_keys,pop:m_pop,push:m_push,remove:m_remove,
  has:m_has,erase:m_erase,normalized:m_normalized,distance:m_distance};
const funcs={abs:f_abs,floor:f_floor,sin:f_sin,random:f_random,vec2:f_vec2,vec3:f_vec3,seconds:f_seconds,
  is_alpha:f_is_alpha,is_digit:f_is_digit,join_text:f_join_text,decimal:f_decimal,json_quote:f_json_quote,
  json_unquote:f_json_unquote,load_data:f_load_data,save_data:f_save_data,clear:f_clear,held:f_held,box:f_box,label:f_label};
if(typeof f_draw_cube==='function')Object.assign(funcs,{draw_cube:f_draw_cube,draw_plane:f_draw_plane,
  draw_mesh:f_draw_mesh,draw_sphere:f_draw_sphere,set_camera_3d:f_set_camera_3d,set_light_dir:f_set_light_dir,
  draw_sprite:f_draw_sprite,load_texture:f_load_texture,draw_text:f_draw_text});
if(typeof f_load_sound==='function')Object.assign(funcs,{load_sound:f_load_sound,play_sound:f_play_sound,
  play_music:f_play_music,stop_music:f_stop_music,music_volume:f_music_volume});
function dispatch(op,...ids){
  const name=wasmOps[op];
  if(name==='number'||name==='text'||name==='bool'){
    const s=readLiteral(ids[0]);
    return keep(name==='number'?Number(s):name==='bool'?s==='true':s);
  }
  const args=ids.map(i=>pool[i]),[a,b,c]=args;
  const scalar=typeof a!=='object'||a===null;
  switch(name){
    case 'print': console.log(a); document.querySelector('pre').textContent+=String(a)+'\n';return 0;
    case 'fail':throw Error(a);
    case 'list':case 'args':return keep([]);
    case 'map':return keep(new Map());
    case 'snapshot':return keep([...a]);
    case 'variant':return keep(Object.assign([],{tag:a}));
    case 'tag_is':return keep((a.tag??a)===b);
    case 'field':case 'get':return keep(a instanceof Map?a.get(b):a[b]);
    case 'put':if(a instanceof Map)a.set(b,c);else a[b]=c;return 0;
    case 'length':return keep(a.length??a.size??m_length(a));
    case 'x':case 'y':case 'z':return keep(a[name]);
    case 'str':return keep(show_optional(a));
    case 'not':return keep(!a);
    case 'neg':return keep(-a);
    case '+':return keep(scalar?a+b:v_add(a,b));
    case '-':return keep(scalar?a-b:v_sub(a,b));
    case '*':return keep(scalar?a*b:v_mul(a,b));
    case '/':return keep(scalar?a/b:v_div(a,b));
    case '%':return keep(a%b);
    case '==':return keep(a===b);
    case '!=':return keep(a!==b);
    case '<':return keep(a<b);
    case '>':return keep(a>b);
    case '<=':return keep(a<=b);
    case '>=':return keep(a>=b);
  }
  const handler=methods[name]||funcs[name];
  if(!handler)throw Error('Unsupported Wasm operation '+name);
  return keep(handler(...args));
}
const env={rt:dispatch,
  br_copy:id=>keep(new Map(pool[id])),br_stack:(_,id)=>keep(new Map(pool[id])),
  br_lambda:(fn,id)=>{
    const captures=pool[id];
    return keep(arg=>pool[wasm.__indirect_function_table.get(fn)(keep(captures),keep(arg))]);
  },
  br_apply:(fn,arg)=>keep(pool[fn](pool[arg])),
  br_transform:(list,fn,filter)=>keep(pool[list][filter?'filter':'map'](pool[fn])),
br_float:i=>Number(pool[i]),br_int:i=>BigInt(Math.trunc(pool[i])),
  br_num:keep,br_integer:i=>keep(Number(i)),br_bool:x=>keep(!!x),truth:i=>+!!pool[i],
  br_byte:(i,k)=>f_byte_at(pool[i],Number(k)),br_size:i=>BigInt(pool[i].length),
  br_divisor:(_,b)=>{if(!b)throw Error('division by zero');return b},
  root:p=>{pins.add(p);return 0},br_trace:p=>console.error(readLiteral(p)),
  br_items:i=>{
    const base=scratch;
    scratch+=pool[i].length*4;
    const needed=scratch-wasm.memory.buffer.byteLength;
    if(needed>0)wasm.memory.grow(Math.ceil(needed/65536));
    new Uint32Array(wasm.memory.buffer,base,pool[i].length).set(pool[i].map(keep));
    return base;
  }};
function event_update(dt){if(wasm)wasm.event_update(keep(dt))}
function event_draw(){
  if(!wasm)return;
  wasm.event_draw();
  const memory=new Uint32Array(wasm.memory.buffer);
  const live=Array.from(pins,p=>[p,pool[memory[p/4]]]);
  pool.length=1;
  for(const [p,value] of live)memory[p/4]=keep(value);
  scratch=wasm.__heap_base.value;
}
const output=document.createElement('pre');
canvas.before(output);
WebAssembly.instantiate(Uint8Array.from(atob('@BINARY'),c=>c.charCodeAt(0)),{env})
.then(({instance})=>{
  wasm=instance.exports;scratch=wasm.__heap_base.value;
  if(!wasm.br_game())canvas.style.display="none";
  wasm.br_init();wasm.event_start();
}).catch(e=>{output.textContent+=e;throw e});
