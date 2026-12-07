-- 75 French conversation prompts; revised 61–75 include Qu'en penses-tu ?.
-- Add only missing wording. #31 reuses the existing equivalent without changing it.
do $import$
begin
  lock table public.prompts in share row exclusive mode;
  create temporary table french_20261205_bank (
    number integer primary key,
    theme_key text not null,
    text text not null unique,
    equivalent_text text
  ) on commit drop;
  insert into french_20261205_bank values
    (1, 'memories', 'Pourquoi avons-nous tendance à idéaliser le passé ?', null),
    (2, 'learning', 'Est-ce que l''ennui est nécessaire à la créativité ?', null),
    (3, 'learning', 'Pourquoi est-il parfois plus facile de conseiller les autres que soi-même ?', null),
    (4, 'everyday-life', 'Peut-on être ambitieux et pleinement satisfait de sa vie ?', null),
    (5, 'relationships', 'Pourquoi cherchons-nous à impressionner des gens que nous n''aimons même pas ?', null),
    (6, 'learning', 'Est-ce que la confiance en soi vient avant ou après la compétence ?', null),
    (7, 'everyday-life', 'Pourquoi avons-nous parfois peur de réussir ?', null),
    (8, 'everyday-life', 'Peut-on vraiment changer sa personnalité ?', null),
    (9, 'everyday-life', 'Pourquoi certaines personnes ont-elles besoin de toujours être occupées ?', null),
    (10, 'everyday-life', 'Est-ce que le fait de trop réfléchir nous empêche de vivre ?', null),
    (11, 'society', 'Pourquoi valorisons-nous autant la jeunesse ?', null),
    (12, 'relationships', 'Est-ce que la politesse nous empêche parfois d''être sincères ?', null),
    (13, 'society', 'Sommes-nous devenus moins tolérants à l''inconfort ?', null),
    (14, 'society', 'Pourquoi associons-nous souvent la richesse à l''intelligence ?', null),
    (15, 'travel', 'Est-ce que vivre à l''étranger change notre identité ?', null),
    (16, 'relationships', 'Pourquoi est-il plus difficile de se faire des amis à l''âge adulte ?', null),
    (17, 'technology', 'Est-ce que le confort moderne nous rend moins débrouillards ?', null),
    (18, 'culture', 'Pourquoi certaines traditions survivent-elles alors que d''autres disparaissent ?', null),
    (19, 'everyday-life', 'Est-ce que tout le monde devrait vivre seul au moins une fois dans sa vie ?', null),
    (20, 'culture', 'Peut-on réellement comprendre une culture sans parler sa langue ?', null),
    (21, 'imagination', 'Si tu pouvais effacer un souvenir, le ferais-tu ?', null),
    (22, 'imagination', 'Préférerais-tu être excellent dans un seul domaine ou compétent dans plusieurs ?', null),
    (23, 'imagination', 'Si personne ne pouvait te juger, que ferais-tu différemment ?', null),
    (24, 'imagination', 'Préférerais-tu connaître la date de ta mort ou la cause de ta mort ?', null),
    (25, 'imagination', 'Si l''argent n''existait plus, comment mesurerions-nous la réussite ?', null),
    (26, 'imagination', 'Accepterais-tu de recommencer ta vie à zéro en conservant tes connaissances actuelles ?', null),
    (27, 'imagination', 'Si tu pouvais interdire une invention, laquelle choisirais-tu ?', null),
    (28, 'imagination', 'Préférerais-tu avoir plus de temps ou plus d''énergie ?', null),
    (29, 'imagination', 'Si tu pouvais connaître toute la vérité sur un seul mystère, lequel choisirais-tu ?', null),
    (30, 'imagination', 'Accepterais-tu une vie parfaitement heureuse mais entièrement prévisible ?', null),
    (31, 'technology', 'Est-ce que la technologie nous fait réellement gagner du temps ?', 'Est-ce que la technologie nous fait gagner du temps ?'),
    (32, 'technology', 'Quelles compétences risquent de disparaître dans les prochaines générations ?', null),
    (33, 'technology', 'Les algorithmes nous connaissent-ils mieux que nous-mêmes ?', null),
    (34, 'technology', 'Est-ce que l''intelligence artificielle pourrait rendre la créativité humaine plus précieuse ?', null),
    (35, 'society', 'À quoi ressemblerait une société sans publicité ?', null),
    (36, 'technology', 'Avons-nous encore le droit de disparaître d''Internet ?', null),
    (37, 'everyday-life', 'Pourquoi continuons-nous à acheter des objets dont nous n''avons pas besoin ?', null),
    (38, 'technology', 'Est-ce que l''accès illimité à l''information nous rend plus intelligents ?', null),
    (39, 'society', 'Quelles habitudes actuelles sembleront absurdes dans cinquante ans ?', null),
    (40, 'technology', 'Est-ce que la facilité d''accès au divertissement nous empêche de découvrir nos passions ?', null),
    (41, 'everyday-life', 'Est-ce qu''une vie ordinaire peut être une vie extraordinaire ?', null),
    (42, 'learning', 'Faut-il toujours chercher à devenir une meilleure version de soi-même ?', null),
    (43, 'everyday-life', 'Est-ce que toutes les expériences ont besoin d''avoir un sens ?', null),
    (44, 'learning', 'À partir de quel moment la persévérance devient-elle de l''entêtement ?', null),
    (45, 'society', 'Peut-on être libre sans être financièrement indépendant ?', null),
    (46, 'learning', 'Est-ce que nos regrets sont plus utiles que nos réussites ?', null),
    (47, 'everyday-life', 'Le bonheur est-il une conséquence ou un objectif ?', null),
    (48, 'learning', 'Est-ce que renoncer à un rêve peut être une forme de courage ?', null),
    (49, 'everyday-life', 'Sommes-nous propriétaires de notre temps ?', null),
    (50, 'learning', 'Est-ce qu''une décision peut être bonne même si elle mène à un mauvais résultat ?', null),
    (51, 'films-series', 'Pourquoi aimons-nous revoir des films dont nous connaissons déjà la fin ?', null),
    (52, 'travel', 'Qu''est-ce qui rend une ville agréable à vivre ?', null),
    (53, 'memories', 'Pourquoi certaines odeurs réveillent-elles autant de souvenirs ?', null),
    (54, 'everyday-life', 'Pourquoi les vacances semblent-elles passer plus vite que les journées de travail ?', null),
    (55, 'everyday-life', 'Quel objet du quotidien est largement sous-estimé ?', null),
    (56, 'everyday-life', 'Pourquoi aimons-nous collectionner des choses ?', null),
    (57, 'relationships', 'Qu''est-ce qui fait qu''une conversation devient mémorable ?', null),
    (58, 'memories', 'Pourquoi sommes-nous attachés à certains objets sans valeur financière ?', null),
    (59, 'technology', 'Quelle invention banale mérite beaucoup plus de reconnaissance ?', null),
    (60, 'culture', 'Pourquoi certaines chansons nous plaisent-elles davantage après plusieurs écoutes ?', null),
    (61, 'learning', 'La discipline est surestimée. Qu''en penses-tu ?', null),
    (62, 'everyday-life', 'Tout le monde n''a pas besoin d''une passion. Qu''en penses-tu ?', null),
    (63, 'memories', 'La nostalgie embellit ce qui était autrefois banal. Qu''en penses-tu ?', null),
    (64, 'society', 'Avoir trop de choix peut limiter notre liberté. Qu''en penses-tu ?', null),
    (65, 'learning', 'La curiosité est plus importante que l''intelligence. Qu''en penses-tu ?', null),
    (66, 'society', 'La patience est devenue un avantage compétitif. Qu''en penses-tu ?', null),
    (67, 'everyday-life', 'Les meilleures expériences sont rarement planifiées. Qu''en penses-tu ?', null),
    (68, 'relationships', 'L''indépendance est parfois une forme de solitude. Qu''en penses-tu ?', null),
    (69, 'learning', 'Le talent est souvent le résultat d''un travail que personne n''a vu. Qu''en penses-tu ?', null),
    (70, 'everyday-life', 'Une vie intéressante n''est pas forcément une vie heureuse. Qu''en penses-tu ?', null),
    (71, 'work', 'La productivité peut devenir une forme de procrastination. Qu''en penses-tu ?', null),
    (72, 'society', 'L''authenticité est parfois une forme de mise en scène. Qu''en penses-tu ?', null),
    (73, 'everyday-life', 'Il est possible de perdre son temps intelligemment. Qu''en penses-tu ?', null),
    (74, 'everyday-life', 'Nous avons davantage besoin de nouvelles expériences que de nouveaux objets. Qu''en penses-tu ?', null),
    (75, 'learning', 'Savoir abandonner est aussi important que savoir persévérer. Qu''en penses-tu ?', null);

  if (select count(*) from french_20261205_bank b
      join public.languages l on l.code = 'fr'
      join public.themes t on t.key = b.theme_key) <> 75 then
    raise exception 'Expected 75 prompts and all language/theme references';
  end if;

  insert into public.prompts (language_id, theme_id, text)
  select l.id, t.id, b.text
  from french_20261205_bank b
  join public.languages l on l.code = 'fr'
  join public.themes t on t.key = b.theme_key
  where not exists (
    select 1 from public.prompts p
    where p.language_id = l.id
    and (
      lower(regexp_replace(translate(btrim(p.text), '’', ''''), '[[:space:]]+', ' ', 'g'))
      = lower(regexp_replace(translate(btrim(b.text), '’', ''''), '[[:space:]]+', ' ', 'g'))
      or p.text = b.equivalent_text
    )
  )
  order by b.number;

  if (select count(*) from french_20261205_bank b
      where exists (
        select 1 from public.prompts p
        join public.languages l on l.id = p.language_id
        join public.themes t on t.id = p.theme_id
        where l.code = 'fr' and (p.text = b.text or p.text = b.equivalent_text)
      )) <> 75 then
    raise exception 'French prompt availability verification failed';
  end if;
end
$import$;
;
