-- DRAFT ONLY: Spanish pilot, not approved for production. Apply after idea-members.sql.
begin;
insert into public.languages(code,name) values ('es','Spanish') on conflict(code) do nothing;
create temporary table draft_spanish(source_prompt_id bigint primary key, idea_key text not null, theme_key text not null, text text not null) on commit drop;
insert into draft_spanish values
  (1095, 'prompt-1094', 'city-life', '¿Preferiría tener poco espacio en un piso con todo a mano o vivir en una casa amplia lejos de todo?'),
  (1101, 'prompt-1100', 'city-life', 'Una ciudad prohíbe los coches en el centro sin mejorar el transporte desde las afueras. ¿A quién le toca adaptarse?'),
  (1340, 'prompt-1339', 'migration-belonging', 'Su país de acogida le ofrece oportunidades que antes no tenía. ¿Eso significa que debería evitar criticarlo?'),
  (1348, 'prompt-1347', 'migration-belonging', '¿Cuándo deja de pedirse integración y empieza a exigirse asimilación cultural?'),
  (1306, 'prompt-1305', 'migration-belonging', 'Su acento se nota cada vez menos y su familia dice que está cambiando. ¿Lo vive como un avance o como una pérdida?'),
  (1316, 'prompt-1315', 'migration-belonging', '¿Se siente la misma persona en todos los idiomas que habla?'),
  (1001, 'prompt-1000', 'ambition', '¿Se puede tener ambición y querer una vida tranquila?'),
  (1607, 'prompt-1606', 'work', 'Su versatilidad le trae cada vez más tareas, pero nunca un aumento de sueldo. ¿Sigue siendo una ventaja?'),
  (1238, 'prompt-1237', 'films-series', 'Una película retrata fielmente las dificultades de su comunidad, pero nunca sus alegrías. ¿Le parece una representación justa?'),
  (1481, 'prompt-1480', 'sleep-rest', 'Su reloj indica que ha dormido mal, pero usted se sentía descansado. ¿En qué impresión confía?'),
  (1560, 'prompt-1559', 'time-availability', 'Dejan de interrumpirle, pero descubre que se toman decisiones sin usted. ¿Sigue disfrutando de la tranquilidad?'),
  (1087, 'prompt-1086', 'attention-information', 'Sus publicaciones más matizadas pasan desapercibidas; sus opiniones tajantes generan reacciones. ¿Podría eso cambiar lo que piensa?'),
  (1426, 'prompt-1425', 'privacy', 'Borra sus fotos de pareja tras una ruptura, pero su expareja las mantiene en internet. ¿Quién decide sobre un recuerdo compartido?'),
  (1177, 'prompt-1176', 'fairness', 'Por una vez, una norma injusta le beneficia. ¿La cuestionaría antes de aprovecharla?'),
  (1278, 'prompt-1277', 'luck-merit', 'Un encuentro casual le cambia la vida. ¿Qué consejo podría dar honestamente a alguien que quiera seguir sus pasos?'),
  (1410, 'prompt-1409', 'possessions', 'Encuentra cartas antiguas en un mueble comprado de segunda mano. ¿Le pertenecen tanto como el mueble?'),
  (1508, 'prompt-1507', 'sport-competition', 'Un jugador respeta todas las reglas, pero para ganar vuelve aburrido el partido. ¿Ha jugado bien?'),
  (1159, 'prompt-1158', 'expertise', 'Una persona experta reconoce que no sabe responder a su pregunta. ¿Eso aumenta o reduce su confianza?'),
  (1451, 'prompt-1450', 'rituals-celebrations', 'Su cumpleaños se convierte cada año en una obligación de estar feliz. ¿Cambiaría los planes o dejaría de celebrarlo?'),
  (1041, 'prompt-1040', 'animals', 'Su gato pasa más tiempo en casa del vecino que en la suya. ¿De quién siente que es?');
do $$ begin
  if (select count(*) from draft_spanish s join public.prompt_idea_members m on m.prompt_id=s.source_prompt_id join public.prompt_ideas i on i.id=m.idea_id and i.key=s.idea_key) <> 20 then raise exception 'Missing pilot idea mapping'; end if;
end $$;
insert into public.prompts(language_id,theme_id,text)
select l.id,t.id,s.text from draft_spanish s join public.languages l on l.code='es' join public.themes t on t.key=s.theme_key
where not exists(select 1 from public.prompts p where p.language_id=l.id and p.text=s.text);
insert into public.prompt_idea_members(prompt_id,idea_id)
select p.id,i.id from draft_spanish s join public.prompt_ideas i on i.key=s.idea_key join public.prompts p on p.text=s.text join public.languages l on l.id=p.language_id and l.code='es'
on conflict(prompt_id) do nothing;
commit;
