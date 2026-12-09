-- Editorial rephrases for French speaking prompts.
-- Match by original wording so the migration also works with different seed IDs.
do $$
declare
  french_language_id public.languages.id%type;
  revision record;
  updated_rows integer;
begin
  select id into strict french_language_id from public.languages where code = 'fr';

  for revision in
    select * from (values
      (296, 'Votre futur vous envoie un message de trois mots seulement. Lesquels pourraient-ils être ?', 'La personne que vous serez dans dix ans vous envoie un message de trois mots seulement. Quels seraient ces trois mots ?'),
      (577, 'Comment aideriez-vous quelqu''un qui a envoyé un message à la mauvaise conversation de groupe ?', 'Comment aideriez-vous quelqu''un qui a envoyé un message dans la mauvaise discussion de groupe ?'),
      (1033, 'Vous savez tirer des enseignements d''un échec, mais pas profiter d''une réussite. Qu''est-ce qui vous semble le plus difficile à apprendre ?', 'Pourquoi est-il parfois plus difficile de savourer une réussite que de tirer les leçons d’un échec ?'),
      (1037, 'Vous pouvez aider un autre candidat à repousser ses limites, mais vous visez la même place. Que partagez-vous avec lui ?', 'Vous pouvez aider un autre candidat à mieux se préparer, mais vous visez la même place. Quels conseils seriez-vous prêt à lui donner ?'),
      (1049, 'Vous recueillez un animal que vous trouvez magnifique, puis découvrez qu''il changera complètement d''apparence. Cela révèle-t-il quelque chose de votre choix ?', 'Vous recueillez un animal que vous trouvez magnifique, puis découvrez qu''il changera complètement d''apparence. L''auriez-vous recueilli si vous aviez su dès le départ à quoi il ressemblerait ?'),
      (1059, 'Dans l''économie de l''attention, accepteriez-vous de payer un réseau social qui renoncerait à solliciter votre attention entre deux visites ?', 'Accepteriez-vous de payer pour utiliser un réseau social qui s''engagerait à ne pas vous relancer entre deux visites ?'),
      (1065, 'La surcharge informationnelle vous submerge. Préférez-vous consulter moins de sources ou passer plus de temps à faire la part des choses ?', 'Vous recevez plus d''informations que vous ne pouvez en assimiler. Préférez-vous consulter moins de sources ou passer plus de temps à faire la part des choses ?'),
      (1073, 'Une limite de temps d''écran est susceptible de vous aider à maîtriser vos habitudes, mais vous la désactivez chaque soir. La garderiez-vous ?', 'Vous avez fixé une limite de temps d''écran pour moins utiliser votre téléphone, mais vous la désactivez chaque soir. La garderiez-vous ?'),
      (1077, 'Préserver sa liberté de choix constitue un enjeu majeur pour vous. Quitteriez-vous un réseau social si cela vous éloignait de vos amis ?', 'Vous avez l''impression qu''un réseau social influence trop vos choix. Le quitteriez-vous si cela vous éloignait de vos amis ?'),
      (1121, 'Vous évitez les sorties aux heures de pointe, mais commandez vos repas à ce moment-là. Cela change-t-il votre regard sur votre confort ?', 'Vous évitez les sorties aux heures de pointe, mais commandez vos repas à ce moment-là. Le fait qu''un livreur doive alors se déplacer à votre place change-t-il votre regard sur ce confort ?'),
      (1181, 'Après avoir perdu un jeu, vos amis proposent de changer une règle pour vous inclure davantage. Acceptez-vous ?', 'Vous perdez à un jeu auquel vous avez à peine pu participer. Vos amis proposent de changer une règle pour que vous participiez davantage. Acceptez-vous ?'),
      (1230, 'Votre identification à un personnage vous fait défendre une décision que vous condamneriez chez un ami. Pourquoi lui pardonnez-vous davantage ?', 'Vous vous reconnaissez tellement dans un personnage que vous défendez une décision que vous condamneriez chez un ami. Pourquoi lui pardonnez-vous davantage ?'),
      (1234, 'On vous raconte la même dispute du point de vue de chaque personnage. Le pouvoir narratif suffit-il à vous faire changer de camp ?', 'On vous raconte la même dispute du point de vue de chaque personnage. Le fait d''entendre l''autre version suffit-il à vous faire changer de camp ?'),
      (1242, 'Vos amis rient d''un personnage dans lequel vous vous reconnaissez. Leur rire change-t-il votre identification à ce personnage ?', 'Vos amis rient d''un personnage dans lequel vous vous reconnaissez. Après les avoir entendus rire, vous reconnaissez-vous toujours autant en lui ?'),
      (1252, 'Le pouvoir narratif d''un film vous fait oublier les victimes de son héros. À quel moment auriez-vous voulu que la mise en scène vous réveille ?', 'Un film vous fait tellement prendre le parti de son héros que vous en oubliez ses victimes. À quel moment auriez-vous voulu qu''il vous rappelle leur sort ?'),
      (1282, 'Vous recevez une occasion pour laquelle un ami a travaillé pendant des années. Arrivez-vous à vous en réjouir devant lui ?', 'On vous offre une chance qu''un ami essaie d''obtenir depuis des années. Arrivez-vous à vous en réjouir devant lui ?'),
      (1284, 'Un échec vous conduit finalement vers une vie que vous aimez. Cela rend-il mauvais le conseil de l''éviter ?', 'Un échec vous conduit finalement vers une vie que vous aimez. Avec le recul, diriez-vous qu''on avait tort de vous conseiller d''éviter cet échec ?'),
      (1288, 'Après une réussite, préférez-vous qu''on reconnaisse vos efforts ou les obstacles que vous n''avez pas eu à affronter ?', 'Après une réussite, préférez-vous qu''on souligne vos efforts ou les avantages dont vous avez bénéficié ?'),
      (1290, 'Une bonne action vous apporte un avantage inattendu. Cela change-t-il la façon dont vous racontez votre générosité ?', 'Une bonne action vous apporte un avantage inattendu. Quand vous raconterez ce que vous avez fait, parlerez-vous aussi de ce que vous y avez gagné ?'),
      (1332, 'Votre sentiment d''appartenance naît le jour où quelqu''un compte sur vous. Est-ce plus fort que le jour où l''on vous accueille ?', 'Vous sentez-vous davantage à votre place le jour où l''on vous accueille ou le jour où quelqu''un compte sur vous ?'),
      (1364, 'Votre pays d''accueil vous invite à participer à une fête, mais vous devez travailler ce jour-là. À quoi ressemble l''intégration dans ces conditions ?', 'On vous invite à une fête de quartier dans votre pays d''accueil, mais vous devez travailler ce jour-là. Comment participer à la vie locale quand vos horaires vous en empêchent ?'),
      (1398, 'Votre ami doit joindre les deux bouts, mais refuse votre aide financière. Comment respecter son choix sans vous éloigner ?', 'Votre ami a du mal à joindre les deux bouts, mais refuse votre aide financière. Comment respecter son choix sans vous éloigner ?'),
      (1406, 'Vous prêtez un meuble et votre ami le repeint pour vous faire une surprise. Un objet amélioré peut-il vous avoir été abîmé ?', 'Vous prêtez un meuble et votre ami le repeint pour vous faire une surprise. Votre ami trouve le meuble plus beau. Pouvez-vous quand même considérer qu''il l''a abîmé ?'),
      (1459, 'Après un projet marqué par la privation de sommeil, une équipe reçoit une prime. Préféreriez-vous l''argent ou des jours de repos supplémentaires ?', 'Après un projet qui vous a fait perdre des heures de sommeil, on vous propose de choisir entre une prime et des jours de repos supplémentaires. Que choisiriez-vous ?'),
      (1471, 'Votre hygiène du sommeil suppose de refuser les sorties tardives. Est-ce un choix facile à faire respecter ?', 'Pour bien dormir, vous devez refuser les sorties tardives. Est-ce un choix facile à faire respecter ?'),
      (1477, 'Vos proches vivent dans un autre fuseau horaire et vous appellent quand vous allez dormir. Qui devrait déplacer son moment de tranquillité ?', 'Vos proches vivent dans un autre fuseau horaire et vous appellent quand vous allez dormir. À qui de changer ses habitudes pour trouver une heure d''appel qui convienne à tout le monde ?'),
      (1485, 'Vos amis organisent toutes leurs sorties tard le soir. Jusqu''où leur demanderiez-vous de respecter votre rythme circadien ?', 'Vos amis organisent toutes leurs sorties tard le soir. Jusqu''où leur demanderiez-vous d''adapter leurs horaires à votre rythme de sommeil ?'),
      (1489, 'Votre employeur propose de suivre votre hygiène du sommeil pour adapter vos horaires. Accepteriez-vous de lui donner accès à ces informations ?', 'Votre employeur propose de suivre vos habitudes de sommeil pour adapter vos horaires. Accepteriez-vous de lui donner accès à ces informations ?'),
      (1548, 'Prendre du recul signifie parfois décevoir quelqu''un. Dans quelle situation accepteriez-vous ce prix ?', 'Prendre du recul signifie parfois décevoir quelqu''un. Dans quelle situation accepteriez-vous de payer ce prix ?'),
      (1562, 'Pendant vos vacances, votre équipe absorbe votre travail. Arrivez-vous à prendre du recul sans vous sentir redevable au retour ?', 'Pendant vos vacances, vos collègues prennent en charge votre travail. Arrivez-vous à décrocher sans vous sentir redevable au retour ?'),
      (1564, 'Une semaine réussie doit-elle laisser des souvenirs ou simplement ne rien laisser en retard ?', 'Pour vous, une semaine réussie, est-ce une semaine dont on garde des souvenirs ou simplement une semaine où l''on finit tout à temps ?'),
      (1621, 'Un client refuse un travail, puis reprend votre idée avec un autre prestataire. Qu''estimez-vous lui avoir vendu ?', 'Un client refuse votre proposition, puis reprend votre idée avec un autre prestataire. À vos yeux, le fait de lui avoir présenté cette idée lui donne-t-il le droit de l''utiliser ?'),
      (1629, 'Une mauvaise note menace vos prochains contrats. Accepteriez-vous une demande absente du cahier des charges pour l''éviter ?', 'Un client menace de vous laisser une mauvaise note si vous refusez une demande absente du cahier des charges. Accepteriez-vous pour ne pas compromettre vos prochains contrats ?')
    ) as revisions(audit_id, original_text, replacement_text)
  loop
    if (
      select count(*)
      from public.prompts
      where language_id = french_language_id
        and mode = 'speaking'
        and text in (revision.original_text, revision.replacement_text)
    ) <> 1 then
      raise exception 'Expected exactly one French speaking prompt for audit ID %', revision.audit_id;
    end if;

    update public.prompts
    set text = revision.replacement_text
    where language_id = french_language_id
      and mode = 'speaking'
      and text = revision.original_text;

    get diagnostics updated_rows = row_count;
    if updated_rows = 0 and not exists (
      select 1 from public.prompts
      where language_id = french_language_id
        and mode = 'speaking'
        and text = revision.replacement_text
    ) then
      raise exception 'Could not rephrase French speaking prompt for audit ID %', revision.audit_id;
    end if;
  end loop;
end;
$$;
