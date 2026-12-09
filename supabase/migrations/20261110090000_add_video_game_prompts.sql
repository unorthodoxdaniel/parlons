-- Add the Games theme with 15 speaking prompts in English and French.
do $import$
begin
  insert into public.themes (key, name) values ('video-games', 'Games')
  on conflict (key) do nothing;

  create temporary table parlons_expansion_bank (
    draft_id text not null,
    theme_key text not null,
    language_code text not null,
    text text not null,
    primary key (draft_id, language_code),
    unique (language_code, text)
  ) on commit drop;

  insert into parlons_expansion_bank (draft_id, theme_key, language_code, text) values
    ('VG01', 'video-games', 'en', 'You can only keep one. PS5 or Xbox?'),
    ('VG01', 'video-games', 'fr', 'Tu ne peux en garder qu’une. PS5 ou Xbox ?'),
    ('VG02', 'video-games', 'en', 'Would you rather buy a next-gen console or build your own PC?'),
    ('VG02', 'video-games', 'fr', 'Tu préfères acheter une console de nouvelle génération ou monter ton propre PC ?'),
    ('VG03', 'video-games', 'en', 'Did you grow up with Mario or Sonic?'),
    ('VG03', 'video-games', 'fr', 'T’as grandi avec Mario ou Sonic ?'),
    ('VG04', 'video-games', 'en', 'Your friends are coming over. FIFA or NBA 2K?'),
    ('VG04', 'video-games', 'fr', 'Les potes passent à la maison. FIFA ou NBA 2K ?'),
    ('VG05', 'video-games', 'en', 'If you could play one game again for the first time, which would you pick?'),
    ('VG05', 'video-games', 'fr', 'Tu peux rejouer à un jeu comme si tu ne l’avais jamais découvert. Tu choisis lequel ?'),
    ('VG06', 'video-games', 'en', 'The whole squad’s online. Fortnite or Call of Duty?'),
    ('VG06', 'video-games', 'fr', 'Toute l’équipe est connectée. Fortnite ou Call of Duty ?'),
    ('VG07', 'video-games', 'en', 'If you could bring back one console from your childhood, which one would it be?'),
    ('VG07', 'video-games', 'fr', 'Si tu pouvais retrouver une console de ton enfance, laquelle tu choisirais ?'),
    ('VG08', 'video-games', 'en', 'What’s a game everyone loves that you never managed to finish?'),
    ('VG08', 'video-games', 'fr', 'Un jeu que tout le monde adore et que t’as jamais réussi à finir ?'),
    ('VG09', 'video-games', 'en', 'Playing solo tonight or getting online with friends?'),
    ('VG09', 'video-games', 'fr', 'Ce soir, tu joues en solo ou en ligne avec les potes ?'),
    ('VG10', 'video-games', 'en', 'Would you rather see your favorite game get a sequel or a remake?'),
    ('VG10', 'video-games', 'fr', 'Ton jeu préféré mérite une suite ou un remake ?'),
    ('VG11', 'video-games', 'en', 'A story you can finish this weekend or a world you can get lost in for weeks?'),
    ('VG11', 'video-games', 'fr', 'Une histoire à finir ce week-end ou un monde où te perdre pendant des semaines ?'),
    ('VG12', 'video-games', 'en', 'What’s the last game that had you saying “five more minutes” at 2 a.m.?'),
    ('VG12', 'video-games', 'fr', 'C’est quoi le dernier jeu qui t’a fait dire « encore cinq minutes » à deux heures du matin ?'),
    ('VG13', 'video-games', 'en', 'Do you still buy games on disc or do you download them?'),
    ('VG13', 'video-games', 'fr', 'Tu prends encore le jeu en boîte ou tu le télécharges ?'),
    ('VG14', 'video-games', 'en', 'Are you here for the story or are you fighting the same boss all night?'),
    ('VG14', 'video-games', 'fr', 'Tu joues pour l’histoire ou tu passes la soirée sur le même boss ?'),
    ('VG15', 'video-games', 'en', 'Do you start something new or go back to the game you know by heart?'),
    ('VG15', 'video-games', 'fr', 'Tu lances un nouveau jeu ou tu relances celui que tu connais par cœur ?');

  if (select count(*) from parlons_expansion_bank) <> 30 then
    raise exception 'Prompt expansion requires exactly 30 bilingual rows';
  end if;

  if (select count(*) from parlons_expansion_bank b
      join public.languages l on l.code = b.language_code
      join public.themes t on t.key = b.theme_key) <> 30 then
    raise exception 'Prompt expansion requires all existing language and theme rows';
  end if;

  -- Skip existing exact wording within a language, matching the original import.
  insert into public.prompts (language_id, theme_id, text)
  select l.id, t.id, b.text
  from parlons_expansion_bank b
  join public.languages l on l.code = b.language_code
  join public.themes t on t.key = b.theme_key
  where not exists (
    select 1 from public.prompts p
    where p.language_id = l.id and lower(btrim(p.text)) = lower(btrim(b.text))
  )
  order by b.theme_key, b.draft_id, b.language_code;

  -- Also catch a wording conflict in a different theme rather than silently skip it.
  if (select count(*) from parlons_expansion_bank b
      where exists (
        select 1 from public.prompts p
        join public.languages l on l.id = p.language_id
        join public.themes t on t.id = p.theme_id
        where l.code = b.language_code and t.key = b.theme_key and p.text = b.text
      )) <> 30 then
    raise exception 'Prompt expansion verification failed';
  end if;
end
$import$;
