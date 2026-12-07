# Rapid Fire release

Published 7 December 2026 at https://parlons.nielparle.com/rapid-fire/.

## Released behaviour

- Home continues to open Speaking prompts / Sujets de conversation. Navigation
  adds Rapid Fire / Questions rapides, with a separate direct URL.
- Continuous short questions with 10, 15 and 20-second settings, mixed difficulty,
  six themes, a provisional three-second opening, pause/skip/end, and auto-pause
  when the page is hidden. Optional mechanical tick/tock sounds every second.
- 500 French questions: 200 easy, 200 moderate, 100 stretch. Theme sizes are
  84, 84, 83, 83, 83 and 83. English and Spanish Rapid Fire banks are not seeded;
  their existing Speaking prompts remain available.
- End-of-round review with independent likes, hiding, and seven-day revisit.
  These Rapid Fire choices stay on the device, are reversible, and are distinct
  from the account-backed shared likes in Speaking prompts. Saved question
  choices do not appear on the initial screen.
- Removed “Keep it to a sentence or two” and its French counterpart.
- Current production Spanish, shared likes, remembered practice settings,
  history and liked-question tabs were integrated before deployment. New Rapid
  Fire interface strings were also translated into Spanish.

## Database release

- Verified the public app and linked CLI project match before changes.
- Snapshot: 1,550 existing prompts (765 French, 765 English, 20 Spanish).
- Applied only `20261207170000_add_rapid_fire_mode.sql`, deployed the mode-filtered
  app, then applied `20261207171000_seed_french_rapid_fire.sql`. This order avoids
  mixing the short questions into the old speaking tool during rollout.
- New timestamps avoid the existing `20261207160000` likes/Spanish migration.
- Isolated release workspace included applied history and only these pending
  release files. Dry runs listed exactly the intended migration at each step.
  Vault, seeds outside the migration, roles and the pending account-deletion
  migration were not applied.
- The seed checks for 500 distinct input texts and exactly one resulting row per
  expected question. Public readback verified every new question, its language,
  theme and difficulty, plus every original row's ID, text, language/theme IDs
  and creation time. All 1,550 originals are unchanged; all remain speaking mode.
- Result: 2,050 prompt rows: 1,550 speaking and 500 French Rapid Fire.
- Existing public-content RLS/read-only access remains enabled.

## Verification and deployment

- All 46 application tests and the production build passed.
- Disposable PostgreSQL checks passed for both migrations, constraints, all 500
  inserted rows, six themes, repeat-safe seed, original-row preservation, public
  SELECT and rejection of public INSERT.
- Live browser checked a French food round with the English interface: opening,
  pause, skip, end, review, likes, hide and revisit date. Changing the interface
  to Spanish left French practice unchanged; all new strings rendered. Test
  feedback was undone afterward.
- Existing Speaking prompts loaded a French prompt and its likes entry point;
  remembered Spontaneous / 2:30 settings were preserved. Speaking theme choices
  omit the Rapid Fire-only themes.
- Production HTML/assets confirm no development samples or removed instruction.
- Deployed existing Cloudflare Worker and assets together with `--keep-vars`;
  existing variables, secrets and rate-limit binding were preserved.
- Cloudflare version: `abadebe8-f3e8-46ae-a4b4-4f23557411fd`.
- Runtime source commit: `5212297` on `codex/rapid-fire`. Main was not merged.
- GitHub backup to the existing public `unorthodoxdaniel/parlons` repository was
  explicitly approved by the user after automatic approval initially rejected
  the upload. The release branch was then pushed.

## Future content changes

Canonical bank: `src/data/rapid-fire-fr.json`; readable review and CSV are in
`docs/rapid-fire-bank.*`. Preserve applied migrations. Any subsequent content
publication must use a new migration, not rewrite the released seed.

## Navigation and reading-space follow-up — 7 December 2026

- Added a localized (new) marker to the Rapid Fire tab; removed the descriptions
  below the two tabs in every interface language.
- Combined the speaking prompt’s like action, public like count and hide action
  into one feedback row, with wrapping on narrow screens.
- Kept a stable roulette size during the shuffle, then fit the selected question
  independently. Short questions are no longer sized for an unrelated long bank
  entry. The fitted font respects the CSS display-size floor; long prompts can
  scroll rather than becoming body-sized text.
- Updated the viewport budget to measure the combined feedback row instead of
  reserving separate likes and hiding sections. Removed empty account-tool space.
- Build and all 46 tests passed. Production-build browser verification covered
  desktop and 375px layouts without horizontal overflow. Live verification
  confirmed the new badge, absent descriptions, a 44px feedback row and larger
  prompt text, with remembered settings still intact.
- Cloudflare version: `b0eb9022-fd44-420e-88a6-8f543a7f5d89`.
- Added a static-asset ignore file for local Finder metadata.
- The previously approved deployment record and seed-protection commit
  `1fbd0fe` was pushed before this follow-up. No merge to main.
