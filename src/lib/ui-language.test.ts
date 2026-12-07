import {test} from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import {runInNewContext} from 'node:vm';

const layout = readFileSync(new URL('../layouts/Layout.astro',import.meta.url),'utf8');
const bootstrap = layout.match(/<script is:inline>([\s\S]*?)<\/script>/)![1];
function initial(saved: string | null, preferred: string, blocked = false) {
  const root = {dataset:{} as Record<string,string>,lang:''};
  const accessed: string[] = [];
  runInNewContext(bootstrap, {
    document:{documentElement:root}, navigator:{languages:[preferred],language:preferred},
    matchMedia:()=>({matches:false}),
    localStorage:{getItem:(key: string)=>{accessed.push(key);if(blocked)throw Error('blocked');return key==='parlons:ui-lang'?saved:null;}},
  });
  assert.equal(accessed.includes('parlons:practice-lang'),false);
  assert.equal(root.lang,root.dataset.uiLang);
  return root.lang;
}
test('pre-paint UI bootstrap recognises Spanish and preserves explicit choices independently of practice',()=>{
  assert.equal(initial(null,'es-MX'),'es');
  assert.equal(initial(null,'es'),'es');
  assert.equal(initial('es','en-US'),'es');
  assert.equal(initial('fr','es-ES'),'fr');
  assert.equal(initial('en','es-AR'),'en');
  assert.equal(initial('invalid','fr-CA'),'fr');
  assert.equal(initial(null,'de-DE'),'en');
  assert.equal(initial(null,'es-CO',true),'es');
});
test('all interface languages have exactly the same complete translation keys',()=>{
  const source=readFileSync(new URL('../i18n/ui.ts',import.meta.url),'utf8');
  const keys=(lang:string)=>{
    const dictionary=source.match(new RegExp('const '+lang+'(?:\\s*:[^=]+)?\\s*= \\{([\\s\\S]*?)\\n\\};'))![1];
    const names=[...dictionary.matchAll(/^  (\w+):/gm)].map(m=>m[1]);
    assert.equal(names.length,new Set(names).size);
    return names.sort();
  };
  assert.deepEqual(keys('es'),keys('en'));
  assert.deepEqual(keys('fr'),keys('en'));
});
