// Local-only illustrative pilot. Counts are demo data, never sent to Supabase.
import type {LikeBackend} from './likes';
export const spanishPilotPrompts = [
  {
    "id": 9000000,
    "text": "Would you rather have too little space in a flat with everything close by, or a spacious house far from everything?",
    "lang": "en",
    "theme": "city-life",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "UR01"
  },
  {
    "id": 9000001,
    "text": "Préféreriez-vous manquer d'espace dans un appartement où vous avez tout à portée de main, ou vivre dans une grande maison loin de tout ?",
    "lang": "fr",
    "theme": "city-life",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "UR01"
  },
  {
    "id": 9000002,
    "text": "¿Preferiría tener poco espacio en un piso con todo a mano o vivir en una casa amplia lejos de todo?",
    "lang": "es",
    "theme": "city-life",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "UR01"
  },
  {
    "id": 9000003,
    "text": "A city bans cars from its centre without improving transport from the outskirts. Who should have to adapt?",
    "lang": "en",
    "theme": "city-life",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "UR04"
  },
  {
    "id": 9000004,
    "text": "Une ville ferme son centre aux voitures sans améliorer les transports en périphérie. Qui doit faire l'effort de s'adapter ?",
    "lang": "fr",
    "theme": "city-life",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "UR04"
  },
  {
    "id": 9000005,
    "text": "Una ciudad prohíbe los coches en el centro sin mejorar el transporte desde las afueras. ¿A quién le toca adaptarse?",
    "lang": "es",
    "theme": "city-life",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "UR04"
  },
  {
    "id": 9000006,
    "text": "Your new country gives you opportunities you never had before. Does that mean you should avoid criticising it?",
    "lang": "en",
    "theme": "migration-belonging",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "IN03"
  },
  {
    "id": 9000007,
    "text": "Votre pays d'accueil vous offre des possibilités que vous n'aviez pas auparavant. Cela vous oblige-t-il à éviter de le critiquer ?",
    "lang": "fr",
    "theme": "migration-belonging",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "IN03"
  },
  {
    "id": 9000008,
    "text": "Su país de acogida le ofrece oportunidades que antes no tenía. ¿Eso significa que debería evitar criticarlo?",
    "lang": "es",
    "theme": "migration-belonging",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "IN03"
  },
  {
    "id": 9000009,
    "text": "When does asking people to integrate become demanding cultural assimilation?",
    "lang": "en",
    "theme": "migration-belonging",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "IN07"
  },
  {
    "id": 9000010,
    "text": "À partir de quand une demande d'intégration devient-elle une exigence d'assimilation culturelle ?",
    "lang": "fr",
    "theme": "migration-belonging",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "IN07"
  },
  {
    "id": 9000011,
    "text": "¿Cuándo deja de pedirse integración y empieza a exigirse asimilación cultural?",
    "lang": "es",
    "theme": "migration-belonging",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "IN07"
  },
  {
    "id": 9000012,
    "text": "Your accent fades and your family says you are changing. Does that feel like progress or a loss?",
    "lang": "en",
    "theme": "migration-belonging",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "DE06"
  },
  {
    "id": 9000013,
    "text": "Votre accent devient moins marqué et votre famille vous dit que vous changez. Le vivez-vous comme un progrès ou comme une perte ?",
    "lang": "fr",
    "theme": "migration-belonging",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "DE06"
  },
  {
    "id": 9000014,
    "text": "Su acento se nota cada vez menos y su familia dice que está cambiando. ¿Lo vive como un avance o como una pérdida?",
    "lang": "es",
    "theme": "migration-belonging",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "DE06"
  },
  {
    "id": 9000015,
    "text": "Do you feel like the same person in every language you speak?",
    "lang": "en",
    "theme": "migration-belonging",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "DE11"
  },
  {
    "id": 9000016,
    "text": "Vous sentez-vous la même personne dans toutes les langues que vous parlez ?",
    "lang": "fr",
    "theme": "migration-belonging",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "DE11"
  },
  {
    "id": 9000017,
    "text": "¿Se siente la misma persona en todos los idiomas que habla?",
    "lang": "es",
    "theme": "migration-belonging",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "DE11"
  },
  {
    "id": 9000018,
    "text": "Can you be ambitious and want a quiet life?",
    "lang": "en",
    "theme": "ambition",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "AM02"
  },
  {
    "id": 9000019,
    "text": "Peut-on être ambitieux et vouloir une vie tranquille ?",
    "lang": "fr",
    "theme": "ambition",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "AM02"
  },
  {
    "id": 9000020,
    "text": "¿Se puede tener ambición y querer una vida tranquila?",
    "lang": "es",
    "theme": "ambition",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "AM02"
  },
  {
    "id": 9000021,
    "text": "Being versatile keeps earning you more tasks, never a pay rise. Is it still an advantage?",
    "lang": "en",
    "theme": "work",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "PR06"
  },
  {
    "id": 9000022,
    "text": "Votre polyvalence vous vaut toujours de nouvelles tâches, jamais une augmentation. Est-elle encore un avantage ?",
    "lang": "fr",
    "theme": "work",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "PR06"
  },
  {
    "id": 9000023,
    "text": "Su versatilidad le trae cada vez más tareas, pero nunca un aumento de sueldo. ¿Sigue siendo una ventaja?",
    "lang": "es",
    "theme": "work",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "PR06"
  },
  {
    "id": 9000024,
    "text": "A film accurately portrays your community's struggles but never its joys. Does that portrayal feel fair?",
    "lang": "en",
    "theme": "films-series",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "RE13"
  },
  {
    "id": 9000025,
    "text": "Un film représente fidèlement les difficultés de votre milieu, mais jamais ses joies. Cette représentation vous paraît-elle juste ?",
    "lang": "fr",
    "theme": "films-series",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "RE13"
  },
  {
    "id": 9000026,
    "text": "Una película retrata fielmente las dificultades de su comunidad, pero nunca sus alegrías. ¿Le parece una representación justa?",
    "lang": "es",
    "theme": "films-series",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "RE13"
  },
  {
    "id": 9000027,
    "text": "Your watch reports poor sleep, but you felt rested. Which impression do you trust?",
    "lang": "en",
    "theme": "sleep-rest",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "SO15"
  },
  {
    "id": 9000028,
    "text": "Une montre vous annonce un mauvais sommeil alors que vous vous sentiez reposé. À quelle impression faites-vous confiance ?",
    "lang": "fr",
    "theme": "sleep-rest",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "SO15"
  },
  {
    "id": 9000029,
    "text": "Su reloj indica que ha dormido mal, pero usted se sentía descansado. ¿En qué impresión confía?",
    "lang": "es",
    "theme": "sleep-rest",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "SO15"
  },
  {
    "id": 9000030,
    "text": "People stop interrupting you, but you discover decisions are being made without you. Do you still enjoy the quiet?",
    "lang": "en",
    "theme": "time-availability",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "TE17"
  },
  {
    "id": 9000031,
    "text": "Vous cessez d'être constamment sollicité, mais découvrez que certaines décisions se prennent sans vous. Le calme vous convient-il toujours ?",
    "lang": "fr",
    "theme": "time-availability",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "TE17"
  },
  {
    "id": 9000032,
    "text": "Dejan de interrumpirle, pero descubre que se toman decisiones sin usted. ¿Sigue disfrutando de la tranquilidad?",
    "lang": "es",
    "theme": "time-availability",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "TE17"
  },
  {
    "id": 9000033,
    "text": "Your nuanced posts go unnoticed; your strong opinions get reactions. Could that change what you think?",
    "lang": "en",
    "theme": "attention-information",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "AT19"
  },
  {
    "id": 9000034,
    "text": "Vos publications les plus nuancées passent inaperçues, vos avis tranchés attirent les réactions. Cela pourrait-il changer ce que vous pensez ?",
    "lang": "fr",
    "theme": "attention-information",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "AT19"
  },
  {
    "id": 9000035,
    "text": "Sus publicaciones más matizadas pasan desapercibidas; sus opiniones tajantes generan reacciones. ¿Podría eso cambiar lo que piensa?",
    "lang": "es",
    "theme": "attention-information",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "AT19"
  },
  {
    "id": 9000036,
    "text": "You delete your couple photos after a breakup, but your ex keeps theirs online. Who decides what happens to a shared memory?",
    "lang": "en",
    "theme": "privacy",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "VP06"
  },
  {
    "id": 9000037,
    "text": "Vous supprimez vos photos de couple après une séparation, mais votre ex les garde en ligne. Qui décide du souvenir partagé ?",
    "lang": "fr",
    "theme": "privacy",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "VP06"
  },
  {
    "id": 9000038,
    "text": "Borra sus fotos de pareja tras una ruptura, pero su expareja las mantiene en internet. ¿Quién decide sobre un recuerdo compartido?",
    "lang": "es",
    "theme": "privacy",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "VP06"
  },
  {
    "id": 9000039,
    "text": "An unfair rule benefits you for once. Would you challenge it before taking advantage?",
    "lang": "en",
    "theme": "fairness",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "JU03"
  },
  {
    "id": 9000040,
    "text": "Une règle injuste vous avantage pour une fois. La contesteriez-vous avant d'en profiter ?",
    "lang": "fr",
    "theme": "fairness",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "JU03"
  },
  {
    "id": 9000041,
    "text": "Por una vez, una norma injusta le beneficia. ¿La cuestionaría antes de aprovecharla?",
    "lang": "es",
    "theme": "fairness",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "JU03"
  },
  {
    "id": 9000042,
    "text": "A chance meeting changes your life. What advice could you honestly give someone wanting to follow your path?",
    "lang": "en",
    "theme": "luck-merit",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "CH02"
  },
  {
    "id": 9000043,
    "text": "Une rencontre due au hasard change votre vie. Quel conseil pourriez-vous honnêtement donner à quelqu'un qui veut suivre votre parcours ?",
    "lang": "fr",
    "theme": "luck-merit",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "CH02"
  },
  {
    "id": 9000044,
    "text": "Un encuentro casual le cambia la vida. ¿Qué consejo podría dar honestamente a alguien que quiera seguir sus pasos?",
    "lang": "es",
    "theme": "luck-merit",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "CH02"
  },
  {
    "id": 9000045,
    "text": "You find old letters in furniture bought second-hand. Do they belong to you as much as the furniture does?",
    "lang": "en",
    "theme": "possessions",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "OB06"
  },
  {
    "id": 9000046,
    "text": "Vous trouvez de vieilles lettres dans un meuble acheté d'occasion. Vous appartiennent-elles autant que le meuble ?",
    "lang": "fr",
    "theme": "possessions",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "OB06"
  },
  {
    "id": 9000047,
    "text": "Encuentra cartas antiguas en un mueble comprado de segunda mano. ¿Le pertenecen tanto como el mueble?",
    "lang": "es",
    "theme": "possessions",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "OB06"
  },
  {
    "id": 9000048,
    "text": "A player follows every rule but makes the match boring to win. Have they played well?",
    "lang": "en",
    "theme": "sport-competition",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "SP04"
  },
  {
    "id": 9000049,
    "text": "Un joueur respecte toutes les règles, mais rend le match ennuyeux pour gagner. A-t-il bien joué ?",
    "lang": "fr",
    "theme": "sport-competition",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "SP04"
  },
  {
    "id": 9000050,
    "text": "Un jugador respeta todas las reglas, pero para ganar vuelve aburrido el partido. ¿Ha jugado bien?",
    "lang": "es",
    "theme": "sport-competition",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "SP04"
  },
  {
    "id": 9000051,
    "text": "An expert admits they cannot answer your question. Does that increase or reduce your trust?",
    "lang": "en",
    "theme": "expertise",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "EX02"
  },
  {
    "id": 9000052,
    "text": "Un expert reconnaît qu'il ne sait pas répondre à votre question. Cela augmente-t-il ou diminue-t-il votre confiance ?",
    "lang": "fr",
    "theme": "expertise",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "EX02"
  },
  {
    "id": 9000053,
    "text": "Una persona experta reconoce que no sabe responder a su pregunta. ¿Eso aumenta o reduce su confianza?",
    "lang": "es",
    "theme": "expertise",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "EX02"
  },
  {
    "id": 9000054,
    "text": "Your birthday becomes an annual obligation to be happy. Would you change the plans or stop celebrating?",
    "lang": "en",
    "theme": "rituals-celebrations",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "RI08"
  },
  {
    "id": 9000055,
    "text": "Votre anniversaire devient chaque année une obligation d'être heureux. Changeriez-vous le programme ou renonceriez-vous à le fêter ?",
    "lang": "fr",
    "theme": "rituals-celebrations",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "RI08"
  },
  {
    "id": 9000056,
    "text": "Su cumpleaños se convierte cada año en una obligación de estar feliz. ¿Cambiaría los planes o dejaría de celebrarlo?",
    "lang": "es",
    "theme": "rituals-celebrations",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "RI08"
  },
  {
    "id": 9000057,
    "text": "Your cat spends more time at your neighbour's than at yours. Who do you feel it belongs to?",
    "lang": "en",
    "theme": "animals",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "AN02"
  },
  {
    "id": 9000058,
    "text": "Un chat passe plus de temps chez votre voisin que chez vous. À qui appartient-il dans votre esprit ?",
    "lang": "fr",
    "theme": "animals",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "AN02"
  },
  {
    "id": 9000059,
    "text": "Su gato pasa más tiempo en casa del vecino que en la suya. ¿De quién siente que es?",
    "lang": "es",
    "theme": "animals",
    "createdAt": "2026-12-07T00:00:00Z",
    "ideaKey": "AN02"
  }
];
const votes = new Map<string, boolean>();
const idea = (id: number) => { const row = spanishPilotPrompts.find(p=>p.id===id); if(!row) throw new Error('Unknown preview prompt'); return row.ideaKey; };
const initial = (key: string) => key==='AM02'?12:3;
export const previewLikeBackend: LikeBackend = {
  async read(id) { const key=idea(id); const liked=votes.get(key)??false; return {total:initial(key)+(liked?1:0),liked}; },
  async write(id, liked) { votes.set(idea(id),liked); return this.read(id); },
};
