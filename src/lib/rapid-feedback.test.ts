import { test } from 'node:test';
import assert from 'node:assert/strict';
import { changeFeedback, emptyFeedback, parseFeedback, REVISIT_DELAY, roundPool } from './rapid-feedback.ts';
import type { RapidPrompt } from './rapid-fire.ts';
const prompts: RapidPrompt[] = [1,2,3].map(id=>({id,text:`Q${id}`,lang:'fr',theme:'everyday-life',difficulty:'easy'}));
test('likes are independent, and hidden questions stay hidden during explicit replay',()=>{
 const liked = changeFeedback(emptyFeedback(),'like',0);
 const hidden = changeFeedback(liked,'hide',0);
 assert.equal(hidden.liked,true); assert.equal(hidden.hidden,true);
 assert.deepEqual(roundPool(prompts,[],{1:hidden},0,true).map(p=>p.id),[2,3]);
 assert.equal(changeFeedback(hidden,'hide',0).hidden,false);
});
test('seven-day revisit excludes a question until due, bypasses seen once, and can be cancelled',()=>{
 const later = changeFeedback(emptyFeedback(),'later',1000);
 assert.equal(later.revisitAt,1000+REVISIT_DELAY);
 assert.deepEqual(roundPool(prompts,[1],{1:later},1001,true).map(p=>p.id),[2,3]);
 assert.deepEqual(roundPool(prompts,[1],{1:later},1000+REVISIT_DELAY).map(p=>p.id),[1,2,3]);
 assert.deepEqual(roundPool(prompts,[1],{1:{...later,revisitAt:null}},1000+REVISIT_DELAY).map(p=>p.id),[2,3]);
 assert.equal(changeFeedback(later,'later').revisitAt,null);
 assert.equal(changeFeedback(later,'hide').revisitAt,null);
});
test('malformed feedback cannot create hidden or scheduled states from truthy strings',()=>{
 assert.equal(parseFeedback('{"1":{"revisitAt":1e300}}')[1].revisitAt,null);
 assert.deepEqual(parseFeedback('[]'),{}); assert.deepEqual(parseFeedback('broken'),{});
 assert.deepEqual(parseFeedback('{"x":{"hidden":true}}'),{});
 assert.deepEqual(parseFeedback('{"1":{"hidden":"false","liked":"yes","revisitAt":"123"}}'),{1:emptyFeedback()});
 assert.deepEqual(parseFeedback('{"1":{"hidden":true,"liked":true,"revisitAt":123}}'),{1:{hidden:true,liked:true,revisitAt:null}});
});
