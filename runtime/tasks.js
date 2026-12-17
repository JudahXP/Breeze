let ticking=true;
function f_stop_timers(){ticking=false}
async function schedule(callback,ms){
  while(ticking){
    await new Promise(resolve=>setTimeout(resolve,ms));
    if(ticking)await callback();
  }
}
async function waitHttp(reply){
  while(!reply.b_done)await new Promise(resolve=>setTimeout(resolve,5));
  return reply;
}
async function f_read_file_async(path){
  if(typeof require==='function')return require('node:fs/promises').readFile(path,'utf8');
  const r=await fetch(path);
  if(!r.ok)throw Error(r.statusText);
  return r.text();
}
