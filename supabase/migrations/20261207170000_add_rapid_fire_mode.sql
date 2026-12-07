-- Existing content remains speaking practice. Rapid Fire content is added only
-- after editorial review; this migration deliberately seeds no sample prompts.
begin;
alter table public.prompts
  add column mode text not null default 'speaking',
  add column difficulty text,
  add constraint prompts_mode_check check (mode in ('speaking', 'rapid_fire')),
  add constraint prompts_difficulty_check check (difficulty in ('easy', 'moderate', 'stretch')),
  add constraint rapid_fire_requires_difficulty check (mode <> 'rapid_fire' or difficulty is not null);
create index prompts_mode_language_id_idx on public.prompts(mode, language_id, id);
comment on column public.prompts.mode is 'Exercise mode; existing prompts remain speaking practice';
comment on column public.prompts.difficulty is 'Response demand within a short answer, not a CEFR language level';
-- Preserve public read-only content and existing RLS policies.
alter table public.prompts enable row level security;
revoke insert, update, delete, truncate, references, trigger on public.prompts from anon, authenticated;
grant select on public.prompts to anon, authenticated;
commit;
