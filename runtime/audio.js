const clips=new Map();
let mixer, music, musicGeneration=0, musicGain=1;
const volume=v=>Math.max(0,Math.min(1,v));
function audioContext(){
  if(!mixer){
    mixer=new AudioContext();
    for(const event of ['keydown','pointerdown'])addEventListener(event,()=>mixer.resume());
  }
  return mixer;
}
function f_load_sound(url){
  const context=audioContext();
  if(!clips.has(url)) clips.set(url,fetch(url).then(r=>r.arrayBuffer()).then(data=>context.decodeAudioData(data)));
  return clips.get(url);
}
function startClip(buffer,level,loop){
  const source=mixer.createBufferSource(), gain=mixer.createGain();
  source.buffer=buffer; source.loop=loop; gain.gain.value=volume(level);
  source.connect(gain).connect(mixer.destination);
  source.start();
  return {source,gain};
}
function f_play_sound(clip,level){clip.then(buffer=>startClip(buffer,level,false)).catch(console.error)}
function f_stop_music(){musicGeneration++;music?.source.stop();music=null}
function f_music_volume(level){musicGain=volume(level);if(music)music.gain.gain.value=musicGain}
function f_play_music(url,loop,level){
  f_stop_music();
  const generation=musicGeneration;
  f_music_volume(level);
  f_load_sound(url).then(buffer=>{
    if(musicGeneration===generation)music=startClip(buffer,musicGain,loop);
  }).catch(console.error);
}
