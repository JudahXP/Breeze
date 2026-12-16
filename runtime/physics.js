// World coordinates are in pixels, measured from the lower left.
const player={x:0,y:0,w:1,h:1,vx:0,vy:0,vz:0,z:0,g:9.81,grounded:false};
const solids=[];
let touching=new Set();
function f_body(x,y,w,h){
  Object.assign(player,{x,y,w,h,vx:0,vy:0,vz:0,z:0,grounded:false});
  touching.clear();
}
function f_platform(name,x,y,w,h){solids.push({name,x,y,w,h})}
function f_set_velocity(x,y,z){Object.assign(player,{vx:x,vy:y,vz:z}); if(y>0)player.grounded=false}
function f_apply_force(x,y,z){f_set_velocity(player.vx+x,player.vy+y,player.vz+z)}
function f_set_gravity(g){player.g=g}
function f_is_grounded(){return player.grounded}
function f_body_x(){return player.x}
function f_body_y(){return player.y}

function stepPhysics(dt){
  if(dt<=0)return;
  const p=player, steps=Math.ceil(dt*120), h=dt/steps;
  for(let i=0;i<steps;i++){
    const contacts=new Set();
    p.grounded=false;
    p.vy-=p.g*h;
    p.z+=p.vz*h;
    // Sweep each axis from the old face to the proposed face.
    for(const axis of ['x','y']){
      const horizontal=axis==='x', cross=horizontal?'y':'x';
      const size=horizontal?'w':'h', span=horizontal?'h':'w';
      const speed='v'+axis, old=p[axis], dist=p[speed]*h;
      p[axis]+=dist;
      for(const b of solids){
        if(Math.abs(p[cross]-b[cross]) >= (p[span]+b[span])/2) continue;
        const radius=(p[size]+b[size])/2, low=b[axis]-radius, high=b[axis]+radius;
        if(dist>0 && old<=low && p[axis]>=low)p[axis]=low;
        else if(dist<=0 && old>=high && p[axis]<=high)p[axis]=high;
        else continue;
        p[speed]=0;
        if(!horizontal && dist<=0)p.grounded=true;
        contacts.add(b);
      }
    }
    const previous=touching;
    touching=contacts;
    for(const b of contacts)
      if(!previous.has(b) && typeof event_collide==='function')event_collide(b.name);
  }
}
