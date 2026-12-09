-- Keep the canonical work prompt and preserve references to its duplicate.
do $$
declare
  canonical public.prompts%rowtype;
  duplicate public.prompts%rowtype;
  canonical_idea public.prompt_idea_members.idea_id%type;
  duplicate_idea public.prompt_idea_members.idea_id%type;
begin
  select * into duplicate from public.prompts where id = 5 for update;
  if not found then
    return;
  end if;

  select * into strict canonical from public.prompts where id = 2 for update;
  if canonical.text <> 'Quel aspect de ton travail trouves-tu le plus intéressant ?'
    or canonical.text is distinct from duplicate.text
    or canonical.mode <> 'speaking'
    or canonical.mode is distinct from duplicate.mode
    or canonical.theme_id is distinct from duplicate.theme_id
    or canonical.language_id is distinct from duplicate.language_id
    or not exists (
      select 1 from public.languages where id = canonical.language_id and code = 'fr'
    )
  then
    raise exception 'Expected prompts 2 and 5 to be the same French speaking prompt';
  end if;

  select idea_id into strict canonical_idea from public.prompt_idea_members where prompt_id = 2;
  select idea_id into strict duplicate_idea from public.prompt_idea_members where prompt_id = 5;
  if canonical_idea <> duplicate_idea then
    raise exception 'Expected duplicate prompts 2 and 5 to share the same idea and likes';
  end if;

  update public.practice_sessions set prompt_id = 2 where prompt_id = 5;
  insert into public.hidden_prompts (user_id, prompt_id, created_at)
  select user_id, 2, created_at from public.hidden_prompts where prompt_id = 5
  on conflict (user_id, prompt_id) do update
    set created_at = least(hidden_prompts.created_at, excluded.created_at);

  delete from public.prompts where id = 5;
end;
$$;
