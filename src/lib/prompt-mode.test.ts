import { test } from 'node:test';
import assert from 'node:assert/strict';
import { isMissingModeColumn } from './prompt-mode.ts';
test('legacy mode fallback recognises PostgreSQL mode aggregate resolution without masking other errors', () => {
  assert.equal(isMissingModeColumn({code:'42809', message:'WITHIN GROUP is required for ordered-set aggregate mode'}), true);
  assert.equal(isMissingModeColumn({code:'42703', message:'column prompts.mode does not exist'}), true);
  assert.equal(isMissingModeColumn({code:'42703', message:'column prompts.text does not exist'}), false);
  assert.equal(isMissingModeColumn({code:'42501', message:'permission denied for prompts.mode'}), false);
  assert.equal(isMissingModeColumn({code:'42809', message:'another aggregate error'}), false);
  assert.equal(isMissingModeColumn(null), false);
});
