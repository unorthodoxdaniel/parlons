import {test} from 'node:test';
import assert from 'node:assert/strict';
import {LikeController, parseLikeSummary, type LikeSummary} from './likes.ts';

function deferred<T>() {
  let resolve!: (value: T) => void;
  const promise = new Promise<T>(r => {resolve=r;});
  return {promise, resolve};
}
test('malformed or missing counts are rejected instead of displaying invented zeroes', () => {
  assert.deepEqual(parseLikeSummary([{total:12,liked:true}]),{total:12,liked:true});
  for(const value of [null, [], {total:-1,liked:false}, {total:'12',liked:false}, {total:1,liked:1}]) {
    assert.throws(()=>parseLikeSummary(value));
  }
});
test('old prompt reads cannot replace the current prompt', async () => {
  const first=deferred<LikeSummary>(), second=deferred<LikeSummary>();
  const controller=new LikeController({read:id=>id===1?first.promise:second.promise,write:async()=>({total:0,liked:false})},()=>{});
  const a=controller.select(1,'a'), b=controller.select(2,'a');
  second.resolve({total:7,liked:false}); await b;
  first.resolve({total:100,liked:true}); await a;
  assert.equal(controller.state.promptId,2);
  assert.deepEqual(controller.state.summary,{total:7,liked:false});
});
test('duplicate clicks are blocked, and a successful retry uses the desired state', async () => {
  const saved=deferred<LikeSummary>(); let calls=0;
  const controller=new LikeController({read:async()=>({total:12,liked:false}),write:async(_id,liked)=>{calls++;assert.equal(liked,true);return saved.promise;}},()=>{});
  await controller.select(1,'a');
  const first=controller.toggle(); await controller.toggle();
  assert.equal(calls,1);assert.equal(controller.state.summary?.total,12);
  saved.resolve({total:13,liked:true}); await first;
  assert.deepEqual(controller.state.summary,{total:13,liked:true});
});
test('a late write after sign-out cannot restore the previous account state', async () => {
  const saved=deferred<LikeSummary>();
  const controller=new LikeController({read:async()=>({total:4,liked:true}),write:async()=>saved.promise},()=>{});
  await controller.select(1,'a'); const pending=controller.toggle();
  await controller.select(1,null);
  saved.resolve({total:3,liked:false}); await pending;
  assert.equal(controller.state.userId,null);
  assert.deepEqual(controller.state.summary,{total:4,liked:false});
});
test('failed writes preserve confirmed counts and remain retryable', async () => {
  let fail=true;
  const controller=new LikeController({read:async()=>({total:2,liked:false}),write:async()=>{if(fail)throw Error('offline');return {total:3,liked:true};}},()=>{});
  await controller.select(1,'a');await controller.toggle();
  assert.equal(controller.state.error,true);assert.equal(controller.state.saving,false);
  assert.deepEqual(controller.state.summary,{total:2,liked:false});
  fail=false;await controller.toggle();
  assert.equal(controller.state.error,false);assert.equal(controller.state.summary?.total,3);
});
test('anonymous visitors cannot vote and hiding a prompt clears stale state', async () => {
  let writes=0,reads=0;
  const controller=new LikeController({read:async()=>{reads++;return {total:0,liked:false};},write:async()=>{writes++;return {total:1,liked:true};}},()=>{});
  await controller.select(1,null);await controller.select(1,null);await controller.toggle();
  assert.equal(reads,1);assert.equal(writes,0);
  await controller.select(null,null);assert.equal(controller.state.summary,null);
});
