# December conversation release

Published 7 December 2026 to https://parlons.nielparle.com.

## Added content

- 280 new ideas, each in French and English: 560 rows. The first review contributes 144 main questions and the further sets contribute 136. The two alternatives AT13–AT14 remain unpublished.
- 74 missing English adaptations for the French-only batch from 5 December.
- Four older missing counterparts: three English, one French. Legacy duplicate rows were preserved rather than deleted; one counterpart serves each distinct starter idea.
- **638 added rows; 1,530 live rows total, 765 French and 765 English.**
- 17 new themes, bringing the live selector to 29. Migration and belonging combines the integration and uprooting groups; work and film additions also extend existing themes.

Canonical wording and audit IDs: [release CSV](prompt-bank-december-release.csv). The final AT06 wording uses “La surcharge informationnelle vous submerge” to retain the target verb naturally without publishing its alternative.

## Import safeguards and evidence

- Confirmed the linked Supabase project matches the application's public Supabase hostname.
- Captured all 892 existing public rows before release; compared every source text before creating a translation counterpart.
- Checked 638 proposed rows for unique wording within language and conflicts against the live bank. Editorial neighbour checks remain documented in the two review drafts; no claim of complete semantic uniqueness.
- Recovered the already-applied `20261205070000_add_french_conversation_prompts.sql` from migration history and added it to Git. The Games migration was already applied remotely and was not reapplied.
- Used an isolated migration workspace containing the already-applied history and only the new content migration. The unrelated pending account-deletion migration was excluded. Vault updates were skipped.
- The dry run listed only `20261207120000_expand_conversation_and_complete_translations.sql`.
- Applied one atomic, additive content migration. It verifies source prompts, language/theme lookups and exactly one resulting match per expected release row. No existing prompts, grants or RLS policies were changed.
- Public readback verified all 638 additions and every original row, including its ID, text, language, theme and creation time. All 892 original rows are unchanged.

## Interface and deployment

- Published bilingual labels for the new themes and the New / Nouveau marker. Practice language remains independent of interface language.
- `npm test`: all 25 release tests passed. `npm run build` passed.
- Deployed the Worker and static assets together with existing Cloudflare variables preserved.
- Cloudflare version: `e1258da9-c9fd-456c-a845-7a19accdcec4`.
- Production browser check displayed new English and French city-life prompts with the French theme label and Nouveau marker. The production practice selector contains only English and French; no likes UI was included.
- Source release commit: `a6a3006` on the existing feature branch. No merge to main.

## Separate drafts

Likes and Spanish are isolated on `codex/draft-likes-spanish`; their SQL and UI have not been deployed. Production has zero Spanish rows. See [draft overview](draft-likes-spanish.md).
