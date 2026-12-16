const assert = require('node:assert/strict');
const html = require('node:fs').readFileSync('build/Arena.html','utf8');
const script = html.split('<script>')[1].split('</script>')[0];
const context = {
  document:{querySelector:()=>({getContext:()=>({fillRect(){},fillText(){}})})},
  addEventListener(){},requestAnimationFrame(){},assert,console
};
require('node:vm').runInNewContext(script + `
event_draw();
keys.add('space');
event_update(.01);
keys.clear();
assert.equal(b_mode,E_Round.v_Live);
assert.equal(b_gems.length,2);
b_gems[0].b_pos=f_vec3(480,442,0);
event_update(.01);
assert.equal(b_stats.get('score'),1);
keys.add('left');
event_update(.02);
assert(b_paddle.x<480);
keys.clear();
for(let i=0;i<3;i++) {
  b_gems[0].b_pos=f_vec3(210,536,0);
  event_update(.01);
}
assert.equal(b_mode,E_Round.v_Over);
event_draw();
keys.add('space');
event_update(.01);
assert.equal(b_stats.get('best'),1);
assert.equal(b_stats.get('lives'),3);
assert.equal(b_mode,E_Round.v_Live);
`,context);
console.log('Arena gameplay passed');
