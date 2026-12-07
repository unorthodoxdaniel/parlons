# Rapid Fire

Rapid Fire lives at `/rapid-fire/`. The home URL still opens the existing speaking
practice tool; a shared text navigation connects the modes. Interface language
and practice language remain independent.

## Current implementation

- 10 seconds by default, with 15 and 20 seconds available before starting.
- Six broad themes, with All themes selected initially. Empty themes are omitted
  for the selected practice language. Difficulty mixes within the theme.
- A single three-second opening; its presentation is provisional. The constant
  `OPENING_SECONDS` and opening branch in `RapidFire.astro` keep it separate from
  question selection. There is no roulette or preparation gap between questions.
- Deadline-based timers, pause/resume, skip and end. A hidden tab pauses and needs
  an explicit resume. Paused and opening time are excluded from active practice.
- Quiet optional Web Audio cues: a mechanical clock tick/tock every
  second (including the opening), and a distinct brief question-reveal note. Sound starts off, stays local to the page visit and
  never requires microphone access. Failure does not interrupt practice.
- Timer numerals move from muted to ink at halfway, then accent for the final
  three seconds. The visible seconds, shrinking 1px rule and final-seconds label
  convey progress without relying on colour or audio. No flashing or animation.
- Two easy questions where available, then a roughly 40/40/20 mixture of easy,
  moderate and stretch response demand. Stretch questions are separated when
  alternatives remain. These are editorial categories, not CEFR levels.
- Draw without replacement, including skipped questions. Recently presented IDs
  are kept per practice language on the device (up to 10,000), including guests.
  Blocked storage falls back to in-memory exclusion during the current round.
  Exhaustion stops explicitly; repeating the bank requires a deliberate action.
  Repeating a theme clears recent history only for that theme, preserving others.
  Hidden and not-yet-due questions remain excluded during explicit replay.
- Summary lists the questions in presentation order, marks skips, and provides
  per-question Like, Don’t show again and Revisit in 7 days controls. Choices
  persist on this device for both guests and signed-in users; they are not synced
  to accounts or sent as aggregate ratings. Likes do not change selection weights.
  Hiding cancels a pending revisit. Revisit makes a question ineligible for seven
  days, then bypasses recent history once when it is next drawn. It does not
  schedule a notification. The saved-choices disclosure appears only after a round, keeping the starting
  screen clear. It allows prior choices to be undone in a later round review. Blocked storage falls back to this page visit
  and shows a notice. Preview choices use separate storage from production choices.
- Summary counts questions presented and skipped, plus active timer time. It
  does not claim speech was recorded or answers were completed.
- Rapid Fire rounds are **not** saved to account history. Existing longer-form
  history is unchanged. Account-backed Rapid Fire history is a future feature.

## Database and release order

The additive migration is
`supabase/migrations/20261207170000_add_rapid_fire_mode.sql`.
It adds `prompts.mode` (`speaking` / `rapid_fire`, default `speaking`) and nullable
`prompts.difficulty` (`easy` / `moderate` / `stretch`). Rapid Fire rows require a
difficulty. Existing language/theme foreign keys, IDs, RLS and public SELECT-only
access stay in place. An index supports reads by mode and language.

1. Review and apply the migration through the normal Supabase CLI workflow.
2. Review and apply `20261207171000_seed_french_rapid_fire.sql` for the 500-question
   French working bank. English expansion is separate. For further content, use
   migrations for each supported language.
   Every row needs `text`, `language_id`, `theme_id`, `mode='rapid_fire'` and
   `difficulty`. Both duration choices and opening style are session concerns,
   not prompt columns. Prompts for all three durations must fit ten seconds.
3. Deploy the application after verifying each language has sufficient content.
   Production deliberately has no sample fallback. With an applied migration
   but no bank, Rapid Fire shows an empty state. Without the migration it shows
   a retryable load error. Speaking theme options include only themes with speaking prompts, so the broad
   Rapid Fire categories do not create empty selections in the existing mode.
   The existing speaking loader falls back to the old
   schema only for PostgreSQL's missing `mode` column errors (including its
   built-in aggregate-name resolution), allowing deployment
   of the additive schema and application in either order.

Published 7 December 2026. See [release record](rapid-fire-release.md) for the applied migrations, production readback and deployment details.
A suggested editorial target is 500 distinct reviewed questions per supported
language. Audit near duplicates and balance topics and response demand. Avoid
questions which invite a bare yes/no, long reading, specialist knowledge or
multi-part answers. The wording should invite one sentence of actual content.

## Preview before the bank exists

Start the dev server with `npx astro dev --background` and visit `/rapid-fire/`.
Choose a practice language and click **Try sample questions**. French uses the
full 500-question working bank, with about 83 questions per theme; English still
uses ten examples. The control and bundled bank are development-only, explicitly
labelled, and use separate recent-history and feedback storage keys. They are not
seeded into Supabase or included in the production build.

## Verification

`npm test` covers deck warm-up, repeat exclusion, explicit exhaustion, sparse
pools, duplicate content, difficulty mixing, malformed/bounded recent history,
and urgency thresholds. Existing deadline timer tests cover pause/resume and
background overshoot. Run `npm run build` after implementation changes.

## Editing the French bank

Canonical content: `src/data/rapid-fire-fr.json`. The original revised 50-question
pilot is preserved in place. Run `python3 scripts/generate-rapid-fire-bank.py` to
validate and regenerate `docs/rapid-fire-bank.csv`, the readable bank review and
the seed migration. The published seed is protected against changes; future content releases need a new migration. The generator enforces 500 unique normalized texts,
six themes, French language, short wording, and the 200/200/100 difficulty mix.

Feedback selection tests cover hidden exclusion during replay, seven-day expiry,
one-time return through recent history, independent likes, undo and malformed
storage. Browser verification covered the round list, skipped markers, all three
actions, persistence after reload, undo, language/theme independence and 375px
layout. Both release migrations passed disposable PostgreSQL checks and were applied to production; all 500 additions and 1,550 original rows were verified by public readback.
