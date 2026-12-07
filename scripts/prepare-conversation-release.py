"""Build and validate the approved December bilingual content migration.

Inputs are the reviewed Markdown and temporary translation/audit files; outputs
are the canonical CSV, theme labels and a single additive, atomic migration.
Never reads credentials and never connects to a database.
"""
from pathlib import Path
import csv
import json
import re
import unicodedata

ROOT = Path(__file__).resolve().parents[1]
THEMES = {
    'UR': ('city-life', 'City life', 'Vie urbaine'),
    'IN': ('migration-belonging', 'Migration and belonging', 'Migration et appartenance'),
    'DE': ('migration-belonging', 'Migration and belonging', 'Migration et appartenance'),
    'AM': ('ambition', 'Ambition', 'Ambition'),
    'PR': ('work', 'Work', 'Travail'),
    'RE': ('films-series', 'Films and series', 'Films et séries'),
    'SO': ('sleep-rest', 'Sleep and rest', 'Sommeil et repos'),
    'TE': ('time-availability', 'Time and availability', 'Temps et disponibilité'),
    'AT': ('attention-information', 'Attention and information', 'Attention et information'),
    'VI': ('unwritten-rules', 'Unwritten rules', 'Règles implicites'),
    'FA': ('family', 'Family', 'Famille'),
    'AR': ('money-status', 'Money and status', 'Argent et statut'),
    'VP': ('privacy', 'Privacy', 'Vie privée'),
    'JU': ('fairness', 'Fairness', 'Justice et équité'),
    'CH': ('luck-merit', 'Luck and merit', 'Chance et mérite'),
    'OB': ('possessions', 'Possessions', 'Objets et propriété'),
    'SP': ('sport-competition', 'Sport and competition', 'Sport et compétition'),
    'EX': ('expertise', 'Knowledge and expertise', 'Savoir et expertise'),
    'RI': ('rituals-celebrations', 'Rituals and celebrations', 'Rituels et célébrations'),
    'AN': ('animals', 'Animals', 'Animaux'),
}

def normalise(text):
    return ' '.join(unicodedata.normalize('NFKC', text).replace('’', "'").split()).casefold()

def quoted(text):
    return "'" + str(text).replace("'", "''") + "'"

def main():
    english = dict(line.split('\t', 1) for line in Path('/tmp/parlons-conversation-english.txt').read_text().splitlines())
    french = []
    for name in ['prompt-bank-conversation-learning-review.md', 'prompt-bank-learning-second-pass.md']:
        french.extend(re.findall(r'^- \*\*([A-Z]{2}\d{2})\.\*\* (.+)$', (ROOT / 'docs' / name).read_text(), re.M))
    assert len(french) == len(english) == 280
    assert {key for key, _ in french} == english.keys()
    rows = []
    for key, text in french:
        if key == 'AT06':
            text = 'La surcharge informationnelle vous submerge. Préférez-vous consulter moins de sources ou passer plus de temps à faire la part des choses ?'
        for lang, wording in [('en', english[key]), ('fr', text)]:
            rows.append(dict(draft_id=key, theme_key=THEMES[key[:2]][0], language_code=lang, text=wording, source_prompt_id=''))

    before = json.loads(Path('/tmp/parlons-prompts-before-20261207.json').read_text())
    by_id = {row['id']: row for row in before}
    backfill = dict(line.split('\t', 1) for line in Path('/tmp/parlons-backfill-english.txt').read_text().splitlines())
    assert set(map(int, backfill)) == set(range(924, 998)) | {2, 4, 7}
    for source_id, text in backfill.items():
        source = by_id[int(source_id)]
        assert source['languages']['code'] == 'fr'
        rows.append(dict(draft_id=f'BACKFILL-{source_id}', theme_key=source['themes']['key'], language_code='en', text=text, source_prompt_id=source_id))
    rows.append(dict(draft_id='BACKFILL-3', theme_key='technology', language_code='fr', text='La technologie vous a-t-elle simplifié la vie ou l’a-t-elle compliquée ?', source_prompt_id=3))
    assert len(rows) == 638
    keys = [(r['language_code'], normalise(r['text'])) for r in rows]
    assert len(set(keys)) == len(rows), 'Repeated wording within proposed release'
    existing = {(r['languages']['code'], normalise(r['text'])) for r in before}
    assert not set(keys) & existing, 'Proposed wording already exists in live bank'

    with (ROOT / 'docs/prompt-bank-december-release.csv').open('w', newline='') as handle:
        writer = csv.DictWriter(handle, fieldnames=list(rows[0]), lineterminator='\n')
        writer.writeheader()
        writer.writerows(rows)

    themes = sorted(set(THEMES.values()))
    (ROOT / 'src/i18n/expansion-themes.ts').write_text(
        '// Theme labels for the December conversation expansion. Interface language only.\n'
        'export const expansionThemeNames = ' + json.dumps({lang: {key: en if lang == 'en' else fr for key, en, fr in themes} for lang in ['en', 'fr']}, ensure_ascii=False, indent=2) + ';\n'
    )

    source_checks = []
    for source_id in sorted({int(r['source_prompt_id']) for r in rows if r['source_prompt_id']}):
        source = by_id[source_id]
        source_checks.append('    (' + ', '.join([str(source_id), quoted(source['languages']['code']), quoted(source['themes']['key']), quoted(source['text'])]) + ')')

    sql = '-- Approved December conversation expansion and missing bilingual counterparts.\n'
    sql += '-- Source: docs/prompt-bank-december-release.csv. Additive only; no grants or policies changed.\n'
    sql += 'do $import$\nbegin\n'
    sql += '  insert into public.themes (key, name) values\n' + ',\n'.join('    (' + quoted(key) + ', ' + quoted(en) + ')' for key, en, fr in themes) + '\n  on conflict (key) do nothing;\n\n'
    sql += '  create temporary table parlons_source_check (id bigint primary key, language_code text, theme_key text, text text) on commit drop;\n'
    sql += '  insert into parlons_source_check values\n' + ',\n'.join(source_checks) + ';\n'
    sql += '''  if exists (
    select 1 from parlons_source_check s
    left join public.prompts p on p.id = s.id
    left join public.languages l on l.id = p.language_id
    left join public.themes t on t.id = p.theme_id
    where p.id is null or p.text is distinct from s.text
      or l.code is distinct from s.language_code or t.key is distinct from s.theme_key
  ) then raise exception 'Translation source changed since editorial audit'; end if;

  create temporary table parlons_december_bank (
    draft_id text not null,
    theme_key text not null,
    language_code text not null check (language_code in ('en', 'fr')),
    text text not null,
    primary key (draft_id, language_code),
    unique (language_code, text)
  ) on commit drop;
  insert into parlons_december_bank values
'''
    sql += ',\n'.join('    (' + ', '.join(quoted(row[k]) for k in ['draft_id', 'theme_key', 'language_code', 'text']) + ')' for row in rows) + ';\n'
    sql += '''
  if (select count(*) from parlons_december_bank) <> 638 then
    raise exception 'Expected 638 release rows';
  end if;
  if (select count(*) from parlons_december_bank b
    join public.languages l on l.code = b.language_code
    join public.themes t on t.key = b.theme_key) <> 638 then
    raise exception 'Missing release language or theme';
  end if;

  insert into public.prompts (language_id, theme_id, text)
  select l.id, t.id, b.text from parlons_december_bank b
  join public.languages l on l.code = b.language_code
  join public.themes t on t.key = b.theme_key
  where not exists (
    select 1 from public.prompts p where p.language_id = l.id
    and lower(btrim(p.text)) = lower(btrim(b.text))
  )
  order by b.theme_key, b.draft_id, b.language_code;

  if exists (
    select 1 from parlons_december_bank b
    where (select count(*) from public.prompts p
      join public.languages l on l.id = p.language_id
      join public.themes t on t.id = p.theme_id
      where l.code = b.language_code and t.key = b.theme_key and p.text = b.text) <> 1
  ) then raise exception 'Release readback verification failed'; end if;
end
$import$;
'''
    (ROOT / 'supabase/migrations/20261207120000_expand_conversation_and_complete_translations.sql').write_text(sql)
    print(f'Prepared {len(rows)} rows: 560 new bilingual rows, 78 counterpart repairs; {len(themes) - 2} new themes.')

if __name__ == '__main__':
    main()
