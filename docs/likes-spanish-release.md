# Likes and Spanish release

Published 7 December 2026 at https://parlons.nielparle.com.

## Released

- Shared prompt likes: one active like per account per underlying idea, across translations; public totals, private voters and undo.
- FR / EN / ES interface, including all 165 strings and all theme labels. Interface and practice choices remain independent and persisted separately.
- 20 Spanish starter questions. French and English retain 765 rows each: **1,550 live prompt rows total**.
- Theme choices now show only themes with content in the selected practice language.
- Sign-in-to-like remembers the question through email or OAuth login and through choosing to continue anonymously. It returns to that question without automatically voting. Return paths are fixed and the intent expires after 15 minutes.
- Updated privacy wording/date, plus layout allowance for the likes controls. Demo fixtures and the preview switch are removed from the release branch; the original preview remains in Git history.

## General review and verification

- All 34 app tests pass, including stale-request handling, duplicate-click prevention, write failures, sign-out races, language detection, dictionary completeness and internal auth return paths.
- Production build passes. Its output contains the real RPC calls and Spanish UI, with no fixture backend.
- Disposable PostgreSQL tests execute the exact production migration. They simulate Supabase public-schema default grants and verify 1,530 original mappings, Spanish insertions, cross-language counts, one-vote uniqueness, undo, anonymous restrictions, cross-user isolation and account-deletion cascade.
- One atomic migration, `20261207160000_shared_prompt_likes_and_spanish_pilot.sql`, was committed before application. The isolated dry run listed only this migration. The unrelated account-deletion and Rapid Fire migrations were excluded; vault updates were skipped.
- Live public readback verified all 1,530 prior prompt rows unchanged and all 20 Spanish rows added. All 1,550 rows have explicit membership in 764 shared ideas; the 20 Spanish questions join existing English/French pairs.
- Live aggregate RPC returned real zero totals; anonymous access to private voter rows and the voting RPC both returned HTTP 401.
- Live browser checks: Spanish UI, Spanish question and populated themes; sign-in-to-like navigation and cancellation back to the exact question; spontaneous speaking, pause/resume and completion; English interface with the Spanish prompt/language preserved. No actual user login or lasting vote was created during the smoke test; authenticated write/isolation tests ran in disposable PostgreSQL.

## Version control and deployment

- Production source commit: `8b234a0` on **`codex/release-likes-spanish`**.
- Preserved draft commits: `9e0e521` and `eb8ed76` on **`codex/draft-likes-spanish`**.
- Cloudflare version: `63d93c13-8de5-43a4-b896-ec4e22716fe4`.
- Worker and static assets deployed together with existing Cloudflare variables preserved. No merge to main.
- Uncommitted Rapid Fire work in the main workspace was left untouched and was not deployed.
- GitHub push was attempted but automatic approval review rejected it because the user had not explicitly authorised the destination and branch push. The user subsequently authorised the push, and both release and original draft branches were pushed to the existing GitHub remote.

## Follow-up

- Expand the Spanish bank beyond its 20-question starter set after further editorial review.
- New prompt imports must create or join a `prompt_ideas` record and add each translation to `prompt_idea_members`; adjacent prompt IDs do not define translation pairs. The same account then contributes one like to the idea, whichever language version it uses.
- Any future popularity filter is separate product work.

## Practice library update — 7 December 2026

- Published History / Likes tabs on Your practice, with keyboard navigation, paged liked questions and removal. Hidden prompts remain below the tabs.
- Shared ideas appear once, preferring the independently saved practice language. English, French and Spanish interface strings are included.
- Source: `b62746d` on `codex/release-likes-spanish`; pushed to the existing GitHub remote. No merge to main or database migration.
- Cloudflare version: `f64cf4c7-ebf0-459b-bd98-39dad0f9cd74`, deployed with production variables preserved.
- Build and all 37 tests passed. Targeted account-script smoke checks covered keyboard navigation, language independence, remove success/failure, empty state, owner-scoped writes and sign-out cleanup.
- Production `/account/` returned HTTP 200 with both tabs and all three translations; both referenced script assets returned HTTP 200 and the account script contains the liked-question query. Actual signed-in production interaction remains unverified.
