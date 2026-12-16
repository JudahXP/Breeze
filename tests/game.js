const assert = require('node:assert/strict');
const html = require('node:fs').readFileSync('build/Slipstream.html','utf8');
const script = html.split('<script>')[1].split('</script>')[0];
const context = {
  document:{querySelector:()=>({getContext:()=>({fillRect(){},fillText(){}})})},
  addEventListener(){},requestAnimationFrame(){},assert,console
};
require('node:vm').runInNewContext(script + `
event_draw();
keys.add('space');
event_update(.01);
assert(b_running);
keys.clear();
for(let i=0;i<120;i++) event_update(1/60);
assert.equal(b_score,1);
keys.add('left');
for(let i=0;i<120;i++) event_update(1/60);
assert(!b_running);
assert.equal(b_x,42);
keys.clear();
keys.add('space');
event_update(.01);
assert(b_running);
assert.equal(b_score,0);
assert.equal(b_best,1);
event_draw();
`,context);
console.log('Gameplay passed');
