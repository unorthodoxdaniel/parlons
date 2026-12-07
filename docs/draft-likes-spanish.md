# Likes and Spanish: isolated draft

Historical draft, preserved on **`codex/draft-likes-spanish`**. A reviewed release was published on 7 December 2026 from `codex/release-likes-spanish`; see [release notes](likes-spanish-release.md). The preview instructions below describe the original draft, not the production checkout. French/English content publication is tracked separately in [the release record](prompt-bank-december-release.md).

Current draft checkout: `/tmp/parlons-likes-spanish-draft`. The committed Git branch is the durable copy; the temporary checkout can be recreated from it.

## Preview

Local preview: http://localhost:4322. Its `.env` sets `PUBLIC_DRAFT_PREVIEW=true`; the example defaults to false. Start or manage it with `astro dev --background --port 4322`, `astro dev status`, `astro dev logs` and `astro dev stop` from that checkout.

The preview contains 20 question ideas in English, French and Spanish, with illustrative counts. Likes are held only in memory and reset on reload. They never call the production voting API. Practice history and prompt hiding are disabled in fixture mode. The page explicitly labels the counts as local samples.

Try the Ambition theme: like the Spanish question to change 12 to 13, switch practice language to English to see the same liked state, then undo. FR / EN / ES changes interface text independently of the practice language.

## Likes implementation

- Plain text action and aggregate count beneath the question; selected state uses weight and a clear undo label. The button keeps the global focus outline and a minimum 44px hit area.
- Public aggregate reads; voting requires sign-in outside fixture mode. One active like per account per shared idea. English, French and Spanish versions share counts through explicit idea membership.
- `prompt_likes` has per-user RLS; nobody can inspect another user's vote. Only a fixed-search-path aggregate function exposes totals. The write function uses the caller's permissions and an explicit desired state, making repeated requests idempotent.
- The draft maps all 1,530 live prompt rows into 764 distinct bilingual ideas. Existing legacy duplicates join their idea rather than acquiring separate counts. Mapping verifies each source text's digest before linking it.
- Undo, request failures, repeated clicks, stale responses after prompt/account changes, singular/plural counts and interface translations are implemented. Confirmed counts remain unchanged after a failed write.
- Account deletion cascades to votes. Draft privacy copy explains saved likes and public totals.

## Spanish pilot

- 20 Spanish adaptations in `docs/spanish-pilot.csv`, covering a sample of the new subjects. This is a pilot, not a translation of the entire 765-row bank.
- Neutral Spanish with an usted register where the question addresses the speaker. Spanish is available as both a practice language and an interface language; these are independent choices.
- Draft selector, persisted preference, Spanish browser-language fallback and `lang="es"` prompt markup are implemented. Generic theme filtering/timers continue to work with language codes.
- Draft SQL inserts the pilot and links each adaptation to its existing bilingual idea. Existing English and French rows are preserved.

## Spanish interface

- Added ES beside FR and EN. Explicit choice persists under `parlons:ui-lang`; `es` and regional variants select Spanish on first visit when there is no saved choice.
- All 165 interface keys are translated, including controls, timers, likes, account/authentication messages, suggestions and privacy copy; all 29 theme labels are translated too.
- The existing minimal rendering approach now emits three language spans, with CSS selecting the active one. The pre-paint bootstrap updates both `<html lang>` and `data-ui-lang`; no localisation dependency was added.
- Interface changes never change practice language or the selected question. Dropdowns relabel independently, including random theme and spontaneous preparation.
- Browser checks passed for ES selection, unchanged Spanish prompt after switching interface, persisted Spanish on reload, French practice under the Spanish interface, translated sign-in/suggestion pages, and mobile layout without horizontal overflow. All three language buttons retain 44×44px hit areas.
- Added tests for Spanish/regional browser preference, saved choices, blocked storage and exact key parity across English, French and Spanish.

## Database scripts and tests

All new database scripts live in `supabase/drafts/`, outside the automatically applied migration directory. In an isolated development database, apply `likes.sql`, then `idea-members.sql`, then `spanish.sql`. They are not a production rollout instruction.

`npm test` passes 33 tests. Build passes with local fixture mode. `scripts/check-draft-likes.mjs` runs a disposable PostgreSQL check using PGlite installed outside the app:

```sh
DRAFT_PGLITE_MODULE=/absolute/path/to/@electric-sql/pglite/dist/index.js node scripts/check-draft-likes.mjs
```

It tests all 1,530 source mappings, the 20 Spanish insertions, shared counts across three languages, duplicate-like prevention, undo, anonymous restrictions, cross-user read/write/delete isolation and account-deletion cascade. No runtime app dependency was added.

Browser verification covered Spanish practice under the French interface, like 12→13, the same selected vote on English, undo 13→12 and English interface labels.

Before a future release: native editorial review of the Spanish pilot, decide full-corpus scope, test actual Supabase sign-in/likes end to end in an isolated hosted project, and refine the sign-in-to-like return journey. No production likes migration, Spanish import or deployment is authorised by this draft's existence.
