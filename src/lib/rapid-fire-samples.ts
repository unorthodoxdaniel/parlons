import bank from '../data/rapid-fire-fr.json';
import type { RapidPrompt, Difficulty } from './rapid-fire';
// Development only. These examples are not a launch bank or database seed.
const examples: [Difficulty, string, string][] = [
  ['easy', 'Que bois-tu habituellement le matin ?', 'What do you usually drink in the morning?'],
  ['easy', 'Quel bruit te dérange le plus ?', 'Which sound bothers you most?'],
  ['moderate', 'Quel petit luxe vaut son prix ?', 'What small luxury is worth the money?'],
  ['stretch', 'Quelle règle du quotidien changerais-tu ?', 'What everyday rule would you change?'],
  ['easy', 'Quel plat sais-tu préparer sans recette ?', 'Which meal can you make without a recipe?'],
  ['moderate', 'Quel conseil donnerais-tu à quelqu’un de timide ?', 'What advice would you give someone shy?'],
  ['easy', 'Qu’emportes-tu toujours en sortant ?', 'What do you always take when you go out?'],
  ['stretch', 'Quelle habitude moderne semblera étrange dans cent ans ?', 'Which modern habit will seem strange in a hundred years?'],
  ['moderate', 'Quelle petite chose améliore ta journée ?', 'What small thing makes your day better?'],
  ['easy', 'Quel aliment n’aimais-tu pas enfant ?', 'Which food did you dislike as a child?'],
];
const legacySamples: RapidPrompt[] = examples.flatMap(([difficulty, fr, en], i) => [
  { id: 900001 + i * 2, text: fr, lang: 'fr', theme: 'everyday-life', difficulty },
  { id: 900002 + i * 2, text: en, lang: 'en', theme: 'everyday-life', difficulty },
]);

// The full French working bank is development-only until its seed is applied.
export const samplePrompts: RapidPrompt[] = [
  ...bank.map(row => ({ id: 900000 + Number(row.draft_id.slice(2)), text: row.text, lang: row.language_code, theme: row.theme_key, difficulty: row.difficulty as Difficulty })),
  ...legacySamples.filter(row => row.lang === 'en'),
];
