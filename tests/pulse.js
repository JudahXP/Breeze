const assert = require('node:assert/strict');
const html = require('node:fs').readFileSync('build/Pulse.html','utf8');
const script = html.split('<script>')[1].split('</script>')[0];
const context = {
  document:{querySelector:()=>({getContext:()=>({fillRect(){},fillText(){}})})},
  addEventListener(){},requestAnimationFrame(){},assert,console
};
require('node:vm').runInNewContext(script + `
let now=0;
function ticks(count){for(let i=0;i<count;i++)frame(now+=1000/60)}
function tap(){keys.add('space');ticks(1);keys.clear()}
ticks(8);
assert(f_is_grounded());
assert(b_flash>0);
ticks(20);
assert(b_flash<=0); // sustained contact must not fire another enter
tap();
ticks(24);
assert(!f_is_grounded());
assert(b_runner.f_height()>90);
ticks(68);
assert(f_is_grounded());
tap();
ticks(72);
assert.equal(b_runner.b_points,1);
assert.equal(b_runner.b_best,1);
assert.equal(b_speed,338);
ticks(200);
assert.equal(b_runner.b_alive,false);
tap();
assert.equal(b_runner.b_best,1);
assert.equal(b_runner.b_points,0);
assert.equal(b_started,false);
f_body(20,180,20,20);
f_platform('wall',100,180,10,100);
f_set_velocity(5000,0,0);
stepPhysics(.04);
assert.equal(f_body_x(),85);
assert.equal(player.vx,0);
`,context);
console.log('Pulse gameplay and AABB tests passed');
