-- Agreed rephrases for French Rapid Fire prompts (RF review, both reviewers identical wording).
-- Match by original wording; idempotent if already applied.
do $$
declare
  french_language_id public.languages.id%type;
  revision record;
  updated_rows integer;
begin
  select id into strict french_language_id from public.languages where code = 'fr';

  for revision in
    select * from (values
      ('RF007', 'Quelle politesse appréciez-vous même quand elle semble démodée ?', 'Quelle marque de politesse appréciez-vous même si elle paraît démodée ?'),
      ('RF022', 'Quel conseil pour apprendre vous semble surtout décourageant ?', 'Quel conseil vous décourage plus qu’il ne vous aide à apprendre ?'),
      ('RF047', 'Quel petit effort devrait-on arrêter de féliciter ?', 'Pour quel petit effort félicite-t-on trop facilement les gens ?'),
      ('RF049', 'Quel objet serait plus utile partagé entre voisins qu’acheté individuellement ?', 'Quel objet aurait-on intérêt à partager entre voisins au lieu d’en acheter un chacun ?'),
      ('RF086', 'Qu’est-ce qui vaut la peine d’être réparé sans valeur marchande ?', 'Qu’est-ce qui vaut la peine d’être réparé même si ça ne vaut rien à la revente ?'),
      ('RF088', 'Quel objet serait meilleur sans son écran ?', 'Quel objet gagnerait à se passer d’écran ?'),
      ('RF105', 'Quelle facilité vous a fait perdre une bonne habitude ?', 'Qu’est-ce qui vous a tellement simplifié la vie que vous en avez perdu une bonne habitude ?'),
      ('RF111', 'Quelle habitude dites-vous pratique surtout parce qu’elle vous arrange ?', 'Quelle habitude qualifiez-vous de « pratique » surtout parce qu’elle vous arrange ?'),
      ('RF115', 'Quelle corvée serait mieux partagée que mécanisée ?', 'Quelle corvée vaudrait-il mieux se répartir que confier à une machine ?'),
      ('RF117', 'Quelle économie d’argent coûte trop de tranquillité ?', 'Dans quel cas économiser un peu d’argent vous coûte-t-il trop en tranquillité d’esprit ?'),
      ('RF121', 'Quelle amélioration de confort devient une source de dépendance ?', 'De quel petit confort risque-t-on de ne plus pouvoir se passer ?'),
      ('RF136', 'Quelle promesse minuscule aimez-vous qu’on respecte ?', 'Quelle petite promesse aimez-vous qu’on tienne ?'),
      ('RF146', 'Quel mot donne trop facilement l’air de donner une leçon ?', 'Quel mot vous donne vite l’air de faire la leçon ?'),
      ('RF148', 'Quel comportement est souvent confondu avec de la confiance ?', 'Quel comportement prend-on souvent pour de l’assurance ?'),
      ('RF159', 'Quel effort d’amitié ne devrait pas avoir besoin d’être réclamé ?', 'Entre amis, quel effort devrait-on faire sans attendre que l’autre le demande ?'),
      ('RF161', 'Quelle gentillesse devient gênante quand on insiste ?', 'Quelle attention devient gênante si la personne insiste ?'),
      ('RF166', 'Quel silence mérite qu’on ne le remplisse pas ?', 'Dans quel genre de situation vaut-il mieux laisser le silence s’installer ?'),
      ('RF167', 'Quelle limite devrait être facile à exprimer entre amis ?', 'Entre amis, quelle limite devrait-on pouvoir poser facilement ?'),
      ('RF172', 'Quel genre de conseil vaut mieux donner seulement sur demande ?', 'Quels conseils vaut-il mieux garder pour soi jusqu’à ce qu’on nous les demande ?'),
      ('RF173', 'Quelle politesse devient injuste quand une seule personne la respecte ?', 'Quelle règle de politesse devient injuste si une seule personne fait l’effort de la respecter ?'),
      ('RF179', 'Quel désaccord vous paraît plus facile à vivre en personne ?', 'Quel genre de désaccord est plus facile à gérer en face à face ?'),
      ('RF182', 'Quelle chose vaut mieux proposer deux fois que jamais ?', 'Qu’est-ce qu’il vaut mieux proposer deux fois que ne jamais proposer ?'),
      ('RF186', 'Quelle loyauté devient une mauvaise raison de se taire ?', 'Quand la loyauté envers quelqu’un devient-elle une mauvaise raison de se taire ?'),
      ('RF187', 'Quel désaccord mérite de rester ouvert plutôt que résolu ?', 'Sur quel sujet vaut-il mieux accepter de rester en désaccord ?'),
      ('RF189', 'Quelle franchise sert surtout la personne qui parle ?', 'Quand est-ce que parler franchement sert surtout les intérêts de celui qui parle ?'),
      ('RF196', 'Quel pardon peut-on accorder sans reprendre une relation ?', 'Dans quel cas peut-on pardonner à quelqu’un sans pour autant renouer avec cette personne ?'),
      ('RF201', 'Quelle fourniture donne envie de se mettre au travail ?', 'Quel article de papeterie vous donne envie de vous mettre au travail ?'),
      ('RF202', 'Quel sujet auriez-vous aimé apprendre par la pratique ?', 'Qu’auriez-vous aimé apprendre par la pratique ?'),
      ('RF205', 'Quel mot professionnel est utilisé beaucoup trop souvent ?', 'Au travail, quel mot entend-on beaucoup trop souvent ?'),
      ('RF210', 'Quelle tâche mérite du silence plutôt que de la musique ?', 'Pour quelle tâche vaut-il mieux travailler en silence qu’en musique ?'),
      ('RF217', 'Quelle activité apprend mieux la patience qu’un cours ?', 'Quelle activité vous apprend mieux à être patient qu’un cours ?'),
      ('RF224', 'Quel mot scolaire donne une fausse impression de difficulté ?', 'Quel mot entendu à l’école fait paraître un sujet plus difficile qu’il ne l’est ?'),
      ('RF225', 'Quelle compétence devrait-on enseigner sans lui donner de note ?', 'Quelle compétence devrait-on enseigner sans noter les élèves ?'),
      ('RF236', 'Quel défaut de présentation empêche d’écouter une bonne idée ?', 'Quand quelqu’un présente une bonne idée, qu’est-ce qui peut vous empêcher de l’écouter ?'),
      ('RF239', 'Quelle tâche devrait pouvoir être refusée sans passer pour paresseux ?', 'Quelle tâche devrait-on pouvoir refuser sans passer pour paresseux ?'),
      ('RF247', 'Quelle tâche devient moins efficace quand on la mesure constamment ?', 'Pour quelle tâche devient-on moins efficace à force de mesurer ses résultats ?'),
      ('RF268', 'Quelle limite rend la créativité plus facile ?', 'Quelle contrainte aide à être plus créatif ?'),
      ('RF273', 'Quelle responsabilité devrait venir avec le droit de décider ?', 'Quelle responsabilité devrait aller de pair avec le droit de décider ?'),
      ('RF276', 'Quel fruit mérite davantage de popularité ?', 'Quel fruit mériterait d’être plus populaire ?'),
      ('RF297', 'Quel plat rend les légumes plus convaincants ?', 'Quel plat pourrait faire aimer les légumes à quelqu’un qui n’en raffole pas ?'),
      ('RF298', 'Quelle boisson vous semble meilleure dans un verre précis ?', 'Quelle boisson trouvez-vous meilleure dans un certain type de verre ?'),
      ('RF299', 'Quel aliment a un nom plus appétissant que son goût ?', 'Quel aliment vous fait envie par son nom, puis vous déçoit quand vous le goûtez ?'),
      ('RF302', 'Quel plat devrait être proposé en petite portion aussi ?', 'Quel plat devrait-on aussi pouvoir commander en petite portion ?'),
      ('RF306', 'Quelle habitude de restaurant vous semble inutilement théâtrale ?', 'Au restaurant, quelle façon de faire vous paraît inutilement théâtrale ?'),
      ('RF309', 'Quel plat simple est souvent trop compliqué par les restaurants ?', 'Quel plat tout simple les restaurants ont-ils tendance à compliquer ?'),
      ('RF333', 'Quelle coutume de repas vous semble accueillante pour les nouveaux venus ?', 'À table, quelle habitude aide les nouveaux venus à se sentir les bienvenus ?'),
      ('RF341', 'Quelle habitude de partage rend un repas moins équitable ?', 'Quelle façon de partager un plat désavantage certains convives ?'),
      ('RF344', 'Quel produit fait payer son histoire plus que son goût ?', 'Pour quel produit paie-t-on surtout l’histoire qu’on nous raconte autour de lui ?'),
      ('RF346', 'Quel effort d’hôte peut mettre les invités mal à l’aise ?', 'Que peut faire un hôte pour bien recevoir ses invités, au risque de les mettre mal à l’aise ?'),
      ('RF348', 'Quel aliment mérite qu’on accepte une apparence imparfaite ?', 'Pour quel aliment devrait-on accepter quelques défauts d’aspect ?'),
      ('RF351', 'Quel instrument aimeriez-vous savoir jouer juste pour vous amuser ?', 'De quel instrument aimeriez-vous savoir jouer, juste pour vous amuser ?'),
      ('RF358', 'Quelle danse semble amusante même sans savoir la pratiquer ?', 'Quelle danse a l’air amusante à essayer, même quand on ne connaît pas les pas ?'),
      ('RF378', 'Quel instrument devrait avoir son solo plus souvent ?', 'Quel instrument mériterait plus souvent un solo ?'),
      ('RF386', 'Quelle activité devient pénible dès qu’on veut la publier ?', 'Quelle activité devient pénible dès qu’on veut en partager le résultat en ligne ?'),
      ('RF391', 'Quel cliché de fiction vous plaît malgré sa répétition ?', 'Quel cliché aimez-vous retrouver dans les histoires, même si vous l’avez déjà vu cent fois ?'),
      ('RF408', 'Quel personnage ferait un excellent arbitre de dispute banale ?', 'Quel personnage saurait le mieux arbitrer une dispute pour une broutille ?'),
      ('RF410', 'Quel jeu devient moins intéressant quand tout le monde optimise ?', 'Quel jeu perd de son intérêt quand tout le monde cherche systématiquement le meilleur coup ?'),
      ('RF415', 'Quelle compétition récompense parfois le mauvais type d’effort ?', 'Dans quelle compétition récompense-t-on parfois des efforts mal placés ?'),
      ('RF438', 'Quelle mode ne comprenez-vous pas mais trouvez-vous amusante ?', 'Quelle mode vous amuse même si vous ne la comprenez pas ?'),
      ('RF445', 'Quel objet serait meilleur s’il était vendu à l’unité ?', 'Quel objet gagnerait à être vendu à l’unité ?'),
      ('RF462', 'Quelle chose gagne de la valeur quand on lui consacre moins d’attention ?', 'Qu’est-ce qui prend de la valeur quand on y prête moins d’attention ?'),
      ('RF467', 'Quel produit vend surtout la peur de manquer quelque chose ?', 'Quel produit achète-t-on surtout par peur de passer à côté de quelque chose ?'),
      ('RF471', 'Quel choix paraît personnel alors qu’il suit surtout une habitude collective ?', 'Quel choix croit-on faire librement alors qu’on fait surtout comme tout le monde ?'),
      ('RF478', 'Quelle décision devrait pouvoir être changée sans frais ?', 'Sur quelle décision devrait-on pouvoir revenir sans frais ?'),
      ('RF483', 'Quel luxe devient moins attirant quand on en connaît l’entretien ?', 'Quel luxe vous tente moins quand vous pensez à l’entretien qu’il demande ?'),
      ('RF485', 'Quel avantage vaut surtout parce que tout le monde ne l’a pas ?', 'Quel avantage perdrait de son intérêt si tout le monde en bénéficiait ?'),
      ('RF495', 'Quel progrès mérite qu’on conserve aussi une ancienne possibilité ?', 'Pour quelle nouveauté vaudrait-il la peine de garder aussi l’ancienne option ?')
    ) as revisions(review_id, original_text, replacement_text)
  loop
    if (
      select count(*)
      from public.prompts
      where language_id = french_language_id
        and mode = 'rapid_fire'
        and text in (revision.original_text, revision.replacement_text)
    ) <> 1 then
      raise exception 'Expected exactly one French Rapid Fire prompt for review ID %', revision.review_id;
    end if;

    update public.prompts
    set text = revision.replacement_text
    where language_id = french_language_id
      and mode = 'rapid_fire'
      and text = revision.original_text;

    get diagnostics updated_rows = row_count;
    if updated_rows = 0 and not exists (
      select 1 from public.prompts
      where language_id = french_language_id
        and mode = 'rapid_fire'
        and text = revision.replacement_text
    ) then
      raise exception 'Could not rephrase French Rapid Fire prompt for review ID %', revision.review_id;
    end if;
  end loop;
end;
$$;

-- Remove French Rapid Fire prompts the two reviews did not agree on (one flagged it,
-- or both flagged it with different rewordings). Checked beforehand: no practice
-- sessions, hidden-prompt rows or idea links reference them.
do $$
declare
  french_language_id public.languages.id%type;
  removal record;
begin
  select id into strict french_language_id from public.languages where code = 'fr';

  for removal in
    select * from (values
      ('RF004', 'Quelle corvée mérite d’être faite à moitié ?'),
      ('RF006', 'Quelle attente vous paraît plus longue qu’elle ne l’est ?'),
      ('RF019', 'Quelle matière scolaire méritait plus de place ?'),
      ('RF036', 'Quel plaisir culturel défendez-vous même quand on le dit mauvais ?'),
      ('RF048', 'Quelle chose gratuite paieriez-vous volontiers pour garder ?'),
      ('RF063', 'Quelle chose propre donne immédiatement une impression d’ordre ?'),
      ('RF065', 'Quel vêtement a besoin de meilleures fermetures ?'),
      ('RF079', 'Quelle petite attente supportez-vous sans problème ?'),
      ('RF085', 'Quel achat mérite d’attendre une semaine avant de décider ?'),
      ('RF096', 'Quelle petite commodité paie-t-on surtout par impatience ?'),
      ('RF097', 'Quel rangement semble organisé mais complique tout ?'),
      ('RF098', 'Quel objet devient agaçant uniquement quand il manque ?'),
      ('RF099', 'Quelle chose devrait être conçue pour les gauchers aussi ?'),
      ('RF113', 'Quelle chose acceptons-nous de remplacer beaucoup trop souvent ?'),
      ('RF114', 'Quel inconfort distingue un plaisir occasionnel d’une mauvaise habitude ?'),
      ('RF116', 'Quel objet montre qu’on confond parfois simplicité et minimalisme ?'),
      ('RF119', 'Quelle facilité devrait-on pouvoir refuser sans devoir se justifier ?'),
      ('RF145', 'Quel petit désaccord trouve toujours son public ?'),
      ('RF155', 'Quelle manière de célébrer quelqu’un vous semble la plus chaleureuse ?'),
      ('RF158', 'Quelle demande polie reste malgré tout une demande excessive ?'),
      ('RF168', 'Quel service perd sa générosité quand on le rappelle sans cesse ?'),
      ('RF171', 'Quelle attention faut-il demander avant de l’offrir ?'),
      ('RF177', 'Quel geste montre qu’on veut comprendre plutôt que gagner ?'),
      ('RF178', 'Quelle demande d’aide laisse vraiment le droit de refuser ?'),
      ('RF183', 'Quel sujet devrait pouvoir rester sans réponse dans une conversation ?'),
      ('RF193', 'Quelle chose peut-on devoir à quelqu’un sans lui devoir obéissance ?'),
      ('RF195', 'Quelle gentillesse devrait inclure la possibilité de ne rien recevoir ?'),
      ('RF200', 'Quelle preuve de confiance consiste à laisser quelqu’un faire autrement ?'),
      ('RF234', 'Quel savoir devient utile au moment le moins prévu ?'),
      ('RF242', 'Quelle chose devrait-on expliquer avant de demander de mémoriser ?'),
      ('RF253', 'Quelle connaissance devient trompeuse quand on la répète sans contexte ?'),
      ('RF261', 'Quelle forme d’excellence devient difficile à transmettre aux autres ?'),
      ('RF265', 'Quelle erreur faut-il laisser faire pour permettre d’apprendre ?'),
      ('RF271', 'Quelle réussite peut cacher une méthode impossible à reproduire ?'),
      ('RF272', 'Quel apprentissage change surtout la manière de poser les questions ?'),
      ('RF274', 'Quel savoir vaut davantage quand on reconnaît ses limites ?'),
      ('RF275', 'Quelle ambition peut-on poursuivre sans transformer chaque plaisir en objectif ?'),
      ('RF277', 'Quel légume accuse-t-on injustement d’être mauvais ?'),
      ('RF288', 'Quel aliment mérite une portion plus généreuse ?'),
      ('RF307', 'Quel ingrédient rend parfois un plat moins bon en voulant l’améliorer ?'),
      ('RF311', 'Quel aliment vaut la peine de salir plusieurs casseroles ?'),
      ('RF324', 'Quelle petite portion donne plus de satisfaction qu’une grande ?'),
      ('RF330', 'Quelle boisson ne mérite pas tout le matériel qu’on lui consacre ?'),
      ('RF337', 'Quelle règle de table protège une tradition plutôt que le plaisir ?'),
      ('RF343', 'Quelle chose « authentique » peut-on quand même préférer autrement ?'),
      ('RF362', 'Quelle chanson fonctionne mieux chantée faux entre amis ?'),
      ('RF377', 'Quelle activité créative tolère très bien les débutants ?'),
      ('RF380', 'Quel thème ferait une soirée déguisée facile à préparer ?'),
      ('RF389', 'Quel genre de talent impressionne surtout ceux qui ne le pratiquent pas ?'),
      ('RF402', 'Quel talent invisible rend un spectacle réussi ?'),
      ('RF416', 'Quel loisir révèle qu’on aime davantage préparer que pratiquer ?'),
      ('RF421', 'Quelle qualité artistique devient un défaut quand elle prend toute la place ?'),
      ('RF423', 'Quelle tradition de spectacle protège surtout les habitudes du public ?'),
      ('RF424', 'Quel talent appréciez-vous davantage depuis que vous savez sa difficulté ?'),
      ('RF428', 'Quelle chose petite vaut mieux que sa version géante ?'),
      ('RF430', 'Quelle odeur mérite d’exister en bougie ?'),
      ('RF444', 'Quelle petite dépense mérite d’être décidée sans comparaison interminable ?'),
      ('RF457', 'Quel choix mérite moins de commentaires des autres ?'),
      ('RF460', 'Quelle règle publique deviendrait plus claire avec un exemple ?'),
      ('RF475', 'Quel produit devrait indiquer sa durée de vie attendue ?'),
      ('RF482', 'Quelle comparaison donne l’impression de choisir sans vraiment aider ?'),
      ('RF486', 'Quelle bonne idée devient mauvaise quand on veut l’imposer à tous ?'),
      ('RF487', 'Quel choix protège notre tranquillité en déplaçant le problème ailleurs ?'),
      ('RF489', 'Quel compromis ressemble à un sacrifice seulement pour une des personnes ?'),
      ('RF493', 'Quel privilège présente-t-on trop facilement comme du bon sens ?'),
      ('RF498', 'Quelle simplicité cache le travail compliqué de quelqu’un d’autre ?'),
      ('RF499', 'Quel confort collectif exige qu’on renonce à une petite préférence ?')
    ) as removals(review_id, original_text)
  loop
    if (
      select count(*) from public.prompts
      where language_id = french_language_id and mode = 'rapid_fire' and text = removal.original_text
    ) > 1 then
      raise exception 'More than one French Rapid Fire prompt matches review ID %', removal.review_id;
    end if;

    delete from public.prompts
    where language_id = french_language_id
      and mode = 'rapid_fire'
      and text = removal.original_text;
  end loop;
end;
$$;
