import { test } from 'node:test';
import assert from 'node:assert/strict';
import { RapidDeck, parseRecent, timerStage, type RapidPrompt } from './rapid-fire.ts';
const prompts: RapidPrompt[] = Array.from({length: 20}, (_, i) => ({
  id: i + 1, text: `Question ${i + 1}`, lang: 'fr', theme: 'everyday-life',
  difficulty: i < 8 ? 'easy' : i < 16 ? 'moderate' : 'stretch',
}));
test('starts easy, excludes recently seen and skipped draws, and stops without repeats', () => {
  const deck = new RapidDeck(prompts, [1, 2], () => .95);
  const drawn: RapidPrompt[] = [];
  for (let prompt = deck.next(); prompt; prompt = deck.next()) drawn.push(prompt);
  assert.equal(drawn.length, 18);
  assert.equal(drawn[0].difficulty, 'easy');
  assert.equal(drawn[1].difficulty, 'easy');
  assert.equal(new Set(drawn.map(p => p.id)).size, 18);
  assert.ok(drawn.every(p => p.id !== 1 && p.id !== 2));
  assert.equal(deck.size, 0);
  assert.equal(deck.next(), null);
});
test('does not put stretch questions together while alternatives remain', () => {
  const deck = new RapidDeck(prompts, [], () => .95);
  let previous = '';
  while (deck.size > 4) {
    const prompt = deck.next()!;
    assert.ok(!(previous === 'stretch' && prompt.difficulty === 'stretch'));
    previous = prompt.difficulty;
  }
});
test('handles sparse pools and removes duplicate text and ids', () => {
  const deck = new RapidDeck([
    prompts[0], {...prompts[0]}, {...prompts[1], text: ` ${prompts[0].text.toUpperCase()} `},
    {...prompts[2], difficulty:'stretch'},
  ], [], () => 0);
  assert.equal(deck.size, 2);
  assert.equal(deck.next()!.id, 1);
  assert.equal(deck.next()!.difficulty, 'stretch');
  assert.equal(deck.next(), null);
  assert.equal(new RapidDeck(prompts, prompts.map(p => p.id)).next(), null);
});
test('recent history validates malformed browser storage and is bounded', () => {
  assert.deepEqual(parseRecent('broken'), []);
  assert.deepEqual(parseRecent('{}'), []);
  assert.deepEqual(parseRecent('[1, 1, -2, 0, "2", 3, null, 1.2]'), [1, 3]);
  assert.equal(parseRecent(JSON.stringify(Array.from({length:12000}, (_,i) => i + 1))).length,10000);
});
test('timer signals urgency independently of the selected duration', () => {
  assert.equal(timerStage(10000,10),'normal');
  assert.equal(timerStage(5000,10),'warning');
  assert.equal(timerStage(7500,15),'warning');
  assert.equal(timerStage(10000,20),'warning');
  assert.equal(timerStage(3000,20),'urgent');
  assert.equal(timerStage(0,10),'urgent');
});
