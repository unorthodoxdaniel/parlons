-- DRAFT ONLY. Not in migrations/ and never applied to the production database.
-- Apply to an isolated test database, followed by idea-members.sql.
begin;
create table public.prompt_ideas (
  id bigint generated always as identity primary key,
  key text not null unique
);
create table public.prompt_idea_members (
  prompt_id bigint primary key references public.prompts(id) on delete cascade,
  idea_id bigint not null references public.prompt_ideas(id) on delete cascade
);
create index prompt_idea_members_idea on public.prompt_idea_members(idea_id);
create table public.prompt_likes (
  idea_id bigint not null references public.prompt_ideas(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (idea_id, user_id)
);
create index prompt_likes_user on public.prompt_likes(user_id);

alter table public.prompt_ideas enable row level security;
alter table public.prompt_idea_members enable row level security;
alter table public.prompt_likes enable row level security;
revoke all on public.prompt_ideas, public.prompt_idea_members, public.prompt_likes from public, anon, authenticated;
revoke all on sequence public.prompt_ideas_id_seq from public, anon, authenticated;
grant select on public.prompt_ideas, public.prompt_idea_members to anon, authenticated;
grant select, insert, delete on public.prompt_likes to authenticated;
create policy "Public idea labels" on public.prompt_ideas for select to anon, authenticated using (true);
create policy "Public idea membership" on public.prompt_idea_members for select to anon, authenticated using (true);
create policy "Read own likes" on public.prompt_likes for select to authenticated using ((select auth.uid()) = user_id);
create policy "Add own like" on public.prompt_likes for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "Remove own like" on public.prompt_likes for delete to authenticated using ((select auth.uid()) = user_id);

-- Aggregate only: never returns voter IDs. Fixed search path and explicit grants.
create function public.get_prompt_likes(p_prompt_id bigint)
returns table (total bigint, liked boolean)
language sql stable security definer set search_path = '' as $$
  select count(pl.user_id), coalesce(bool_or(pl.user_id = (select auth.uid())), false)
  from public.prompt_idea_members m
  left join public.prompt_likes pl on pl.idea_id = m.idea_id
  where m.prompt_id = p_prompt_id
  group by m.idea_id;
$$;
revoke all on function public.get_prompt_likes(bigint) from public, anon, authenticated;
grant execute on function public.get_prompt_likes(bigint) to anon, authenticated;

-- Request the desired state, not "toggle": retries cannot create duplicate likes.
create function public.set_prompt_like(p_prompt_id bigint, p_liked boolean)
returns table (total bigint, liked boolean)
language plpgsql security invoker set search_path = '' as $$
declare target_idea bigint; viewer uuid := (select auth.uid());
begin
  if viewer is null then raise exception 'Sign in to like a prompt' using errcode = '42501'; end if;
  if p_liked is null then raise exception 'Like state is required' using errcode = '22004'; end if;
  select m.idea_id into target_idea from public.prompt_idea_members m where m.prompt_id = p_prompt_id;
  if target_idea is null then raise exception 'Prompt is not linked to an idea' using errcode = '22023'; end if;
  if p_liked then
    insert into public.prompt_likes (idea_id, user_id) values (target_idea, viewer) on conflict do nothing;
  else
    delete from public.prompt_likes where idea_id = target_idea and user_id = viewer;
  end if;
  return query select * from public.get_prompt_likes(p_prompt_id);
end;
$$;
revoke all on function public.set_prompt_like(bigint, boolean) from public, anon, authenticated;
grant execute on function public.set_prompt_like(bigint, boolean) to authenticated;
commit;
