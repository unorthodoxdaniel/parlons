# Remembered practice settings

Published 7 December 2026 at https://parlons.nielparle.com.

The four practice dropdowns remember explicit choices between visits: practice language, theme, preparation time (including Spontaneous) and speaking duration. Interface language remains independent.

## Storage and behaviour

- The existing `parlons:practice-lang` key continues to hold the explicit practice-language choice, preserving existing users' preferences.
- `parlons:practice-settings` stores a versioned object containing only theme, preparation seconds and speaking seconds. No account ID, prompt ID, practice content, timer progress or recording is saved in this object.
- Preferences use local storage, so they survive closing the tab/browser and returning another day. They remain local to that browser until changed or cleared, and do not sync between devices or to the account.
- Saved settings are validated. Invalid JSON, unsupported versions and invalid values fall back safely; a valid zero is preserved for Spontaneous. A theme unavailable in the selected language falls back to Random after the catalogue loads.
- Storage failures do not interrupt practice. The interface retains its current choices, but persistence depends on the browser allowing local storage.
- Only explicit dropdown changes save preferences. History replay and return-from-sign-in do not silently overwrite saved defaults. A running timer is not resumed after reload.
- Privacy wording in English, French and Spanish discloses the settings, their browser-local lifetime and how clearing browser storage removes them. Existing account/history disclosures remain in place.

## Verification and release

- All 37 app tests pass; production build passes.
- Local browser checks verified a non-default theme with 2-minute preparation and 5-minute speaking across reload, then French + Random + Spontaneous + 2:30 in a newly opened tab. Changing the interface to Spanish left the practice settings unchanged.
- Live browser reload verified French, Random, Spontaneous and 2:30 restored correctly, with the action reading “Start speaking”.
- No database migration or new dependency.
- Source commit: `91375a7`, pushed to GitHub on `codex/release-likes-spanish`.
- Cloudflare version: `26c4e82f-4b2e-47a2-a1c2-aa6c6f78e88d`.
- Unrelated Rapid Fire work and main were left untouched.
