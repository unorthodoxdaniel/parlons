import {test} from 'node:test';
import assert from 'node:assert/strict';
import {LIKE_RETURN_KEY, postAuthPath} from './auth-return.ts';
import {INTENT_KEY} from './practice-rules.ts';
test('sign-in returns only to validated, expiring internal prompt intents', () => {
  const now=100_000;
  const store=(values:Record<string,string>)=>({getItem:(key:string)=>values[key]??null});
  const intent=JSON.stringify({promptId:42,expires:now+60_000});
  assert.equal(postAuthPath(store({[LIKE_RETURN_KEY]:intent}),now),'/?restore=like');
  assert.equal(postAuthPath(store({[INTENT_KEY]:intent,[LIKE_RETURN_KEY]:intent}),now),'/?restore=hide');
  for(const value of ['https://example.com','{}',JSON.stringify({promptId:-1,expires:now+60_000}),JSON.stringify({promptId:42,expires:now-1})]) {
    assert.equal(postAuthPath(store({[LIKE_RETURN_KEY]:value}),now),'/');
  }
  assert.equal(postAuthPath({getItem:()=>{throw Error('blocked');}},now),'/');
});
