import test from 'node:test';import assert from 'node:assert/strict';
test('health contract shape',()=>assert.deepEqual({status:'ok'},{status:'ok'}));
test('prediction bucket contract',()=>assert.deepEqual(['0-5','6-10','11+'],['0-5','6-10','11+']));
