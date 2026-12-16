function f_net_request(method,url,body,type){
  const result=f_HttpResponse();
  const options={method};
  if(method==='POST'){options.body=body;options.headers={'Content-Type':type}}
  fetch(url,options).then(async response=>{
    result.b_status=response.status;
    result.b_body=await response.text();
  }).catch(e=>result.b_error=String(e)).finally(()=>result.b_done=true);
  return result;
}
const connections=new Map();
let nextConnection=1;
function f_ws_connect(url){
  const ws=new WebSocket(url),queue=[],id=nextConnection++;
  connections.set(id,{ws,queue});
  ws.onmessage=e=>queue.push(e.data);
  return id;
}
function f_ws_recv(id){
  const {ws,queue}=connections.get(id);
  if(queue.length)return queue.shift();
  if(ws.readyState===WebSocket.CLOSED)throw Error('WebSocket closed');
  return '';
}
function f_socket_ready(id){return connections.get(id).ws.readyState===WebSocket.OPEN}
function f_socket_close(id){connections.get(id).ws.close();connections.delete(id)}
function f_ws_send(id,text){
  if(!f_socket_ready(id))return 0;
  connections.get(id).ws.send(text);
  return new TextEncoder().encode(text).length;
}
