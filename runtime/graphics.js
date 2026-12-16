// Composite a depth-buffered WebGL pass before the next Canvas overlay.
const textures=new Map();
function f_load_texture(path){
  if(!textures.has(path)){
    const image=new Image();
    image.src=path;
    textures.set(path,image);
  }
  return path;
}
function f_draw_sprite(path,x,y,w,h,angle){
  flushScene();
  const image=textures.get(path);
  if(!image?.naturalWidth)return;
  ctx.save();
  ctx.translate(x+w/2,y+h/2);
  ctx.rotate(angle*Math.PI/180);
  ctx.imageSmoothingEnabled=false;
  ctx.drawImage(image,-w/2,-h/2,w,h);
  ctx.restore();
}
function f_draw_text(...args){f_label(...args)}
let scene, pending=false;
function flushScene(){
  if(pending)ctx.drawImage(scene.canvas,0,0);
  pending=false;
}
function createScene(){
  const surface=document.createElement('canvas');
  surface.width=960; surface.height=540;
  const gl=surface.getContext('webgl');
  if(!gl)throw Error('Breeze needs WebGL for 3D');
  const program=gl.createProgram();
  function shader(type,source){
    const s=gl.createShader(type);
    gl.shaderSource(s,source);gl.compileShader(s);
    if(!gl.getShaderParameter(s,gl.COMPILE_STATUS))throw Error(gl.getShaderInfoLog(s));
    gl.attachShader(program,s);
  }
  shader(gl.VERTEX_SHADER,`
    attribute vec3 point, normal;
    uniform vec3 eye, rightAxis, upAxis, forwardAxis, light, tint;
    uniform float zoom;
    varying vec3 color;
    void main(){
      vec3 v=point-eye;
      float z=dot(v,forwardAxis);
      gl_Position=vec4(dot(v,rightAxis)*zoom*.5625,dot(v,upAxis)*zoom,1.0004*z-.20004,z);
      color=tint*(vec3(.34,.34,.38)+.76*max(0.,dot(light,normal)));
    }`);
  shader(gl.FRAGMENT_SHADER,`
    precision mediump float;
    varying vec3 color;
    void main(){gl_FragColor=vec4(color,1.);}`);
  gl.linkProgram(program);
  if(!gl.getProgramParameter(program,gl.LINK_STATUS))throw Error(gl.getProgramInfoLog(program));
  gl.useProgram(program);
  gl.enable(gl.DEPTH_TEST);
  gl.bindBuffer(gl.ARRAY_BUFFER,gl.createBuffer());
  for(const [name,offset] of [['point',0],['normal',12]]){
    const loc=gl.getAttribLocation(program,name);
    gl.enableVertexAttribArray(loc);
    gl.vertexAttribPointer(loc,3,gl.FLOAT,false,24,offset);
  }
  return gl;
}
function uniform(name,v){scene.uniform3f(scene.getUniformLocation(scene.getParameter(scene.CURRENT_PROGRAM),name),v.x,v.y,v.z)}
const cross3=(a,b)=>f_vec3(a.y*b.z-a.z*b.y,a.z*b.x-a.x*b.z,a.x*b.y-a.y*b.x);
let sunlight=f_vec3(-.45,.9,.5);
function f_set_light_dir(dir){sunlight=dir}
function f_set_camera_3d(eye,target,fov){
  scene??=createScene();
  pending=true;
  scene.clear(scene.COLOR_BUFFER_BIT|scene.DEPTH_BUFFER_BIT);
  const f=m_normalized(v_sub(target,eye));
  const r=m_normalized(cross3(f,Math.abs(f.y)>.999?f_vec3(0,0,1):f_vec3(0,1,0)));
  uniform('eye',eye);uniform('forwardAxis',f);uniform('rightAxis',r);uniform('upAxis',cross3(r,f));
  scene.uniform1f(scene.getUniformLocation(scene.getParameter(scene.CURRENT_PROGRAM),'zoom'),1/Math.tan(fov*Math.PI/360));
}
function f_draw_mesh(vertices,p,size,rot,color){
  const [x,y,z]=[rot.x,rot.y,rot.z].map(a=>a*Math.PI/180);
  const [sx,sy,sz]=[x,y,z].map(Math.sin),[cx,cy,cz]=[x,y,z].map(Math.cos);
  function transform(v){
    const a=v.x*size.x,b=v.y*size.y,c=v.z*size.z;
    const d=b*cx-c*sx,e=b*sx+c*cx,g=a*cy+e*sy;
    return f_vec3(p.x+g*cz-d*sz,p.y+d*cz+g*sz,p.z+e*cy-a*sy);
  }
  const data=[];
  for(let i=0;i+2<vertices.length;i+=3){
    const a=transform(vertices[i]),b=transform(vertices[i+1]),c=transform(vertices[i+2]);
    const n=m_normalized(cross3(v_sub(b,a),v_sub(c,a)));
    for(const v of [a,b,c])data.push(v.x,v.y,v.z,n.x,n.y,n.z);
  }
  const rgb=parseInt(color.replace('#',''),16);
  uniform('tint',f_vec3((rgb>>16)/255,((rgb>>8)&255)/255,(rgb&255)/255));
  uniform('light',m_normalized(sunlight));
  scene.bufferData(scene.ARRAY_BUFFER,new Float32Array(data),scene.STREAM_DRAW);
  scene.drawArrays(scene.TRIANGLES,0,data.length/6);
}
const zero3=f_vec3(0,0,0);
const corners=Array.from({length:8},(_,i)=>f_vec3((i&1)-.5,((i>>1)&1)-.5,(i>>2)-.5));
const quad=(a,b,c,d)=>[a,b,c,a,c,d];
const block=[[4,5,7,6],[1,0,2,3],[0,4,6,2],[5,1,3,7],[2,6,7,3],[0,1,5,4]].flatMap(q=>quad(...q).map(i=>corners[i]));
function f_draw_cube(p,s,r,c){f_draw_mesh(block,p,s,r,c)}
function f_draw_plane(p,s,c){f_draw_mesh(block.slice(24,30),p,f_vec3(s.x,0,s.y),zero3,c)}
const globe=[];
function latitude(i,j){
  const u=i*Math.PI/10,v=j*Math.PI/12;
  return f_vec3(Math.cos(u)*Math.cos(v),Math.sin(v),Math.sin(u)*Math.cos(v));
}
for(let i=0;i<20;i++)for(let j=-6;j<6;j++)
  globe.push(...quad(latitude(i,j),latitude(i,j+1),latitude(i+1,j+1),latitude(i+1,j)));
function f_draw_sphere(p,r,c){f_draw_mesh(globe,p,f_vec3(r,r,r),zero3,c)}
