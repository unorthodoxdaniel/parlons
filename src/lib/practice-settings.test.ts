import {test} from 'node:test';
import assert from 'node:assert/strict';
import {DEFAULTS} from './roulette.ts';
import {PRACTICE_SETTINGS_KEY, parsePracticeSettings, savePracticeSettings} from './practice-settings.ts';

test('spontaneous preparation survives saving and reopening the browser settings', () => {
  const memory=new Map<string,string>();
  const storage={setItem:(key:string,value:string)=>{memory.set(key,value);}};
  const settings={theme:'random',preparationSeconds:0,speakingSeconds:150};
  savePracticeSettings(storage,settings);
  assert.deepEqual(parsePracticeSettings(memory.get(PRACTICE_SETTINGS_KEY)!),settings);
});
test('invalid or obsolete stored fields fall back independently', () => {
  assert.deepEqual(parsePracticeSettings(JSON.stringify({version:1,theme:'city-life',preparationSeconds:13,speakingSeconds:300})),{theme:'city-life',preparationSeconds:600,speakingSeconds:300});
  assert.deepEqual(parsePracticeSettings(JSON.stringify({version:1,theme:'<script>',preparationSeconds:0,speakingSeconds:'60'})),{...DEFAULTS,preparationSeconds:0});
  for (const value of [null,'bad JSON','null','[]','{}','{"version":2,"preparationSeconds":0}']) {
    assert.deepEqual(parsePracticeSettings(value),DEFAULTS);
  }
});
test('persisted preferences exclude interface language, prompt and running-session data', () => {
  let written='';
  const settings={theme:'work',preparationSeconds:120,speakingSeconds:600,promptId:123,userId:'private',uiLang:'es',remaining:42};
  savePracticeSettings({setItem:(_key,value)=>{written=value;}},settings);
  assert.deepEqual(JSON.parse(written),{version:1,theme:'work',preparationSeconds:120,speakingSeconds:600});
});
