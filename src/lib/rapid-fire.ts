export const RAPID_THEMES = ['everyday-life', 'people-relationships', 'work-learning', 'food-habits', 'leisure-culture', 'choices-opinions'] as const;
export const RAPID_DURATIONS = [10, 15, 20] as const;
export type Difficulty = 'easy' | 'moderate' | 'stretch';
export interface RapidPrompt {
  id: number;
  text: string;
  lang: string;
  theme: string;
  difficulty: Difficulty;
}

export function timerStage(milliseconds: number, seconds: number): 'normal' | 'warning' | 'urgent' {
  if (milliseconds <= 3000) return 'urgent';
  return milliseconds <= seconds * 500 ? 'warning' : 'normal';
}

/** A finite, shuffled deck. Exhaustion is explicit; no automatic repeats.
 * Start with two approachable questions; then mix response demand 40/40/20,
 * avoiding consecutive stretch questions when alternatives remain. */
export class RapidDeck {
  private remaining: RapidPrompt[];
  private drawn = 0;
  private previous: Difficulty | null = null;
  private random: () => number;

  constructor(prompts: RapidPrompt[], seen: readonly number[] = [], random = Math.random) {
    const excluded = new Set(seen);
    const ids = new Set<number>();
    const texts = new Set<string>();
    this.remaining = prompts.filter(p => {
      const text = p.text.trim().toLocaleLowerCase();
      if (excluded.has(p.id) || ids.has(p.id) || texts.has(text)) return false;
      ids.add(p.id); texts.add(text); return true;
    });
    this.random = random;
  }

  get size() { return this.remaining.length; }

  next(): RapidPrompt | null {
    if (!this.remaining.length) return null;
    const roll = this.random();
    let desired: Difficulty = this.drawn < 2 ? 'easy' : roll < .4 ? 'easy' : roll < .8 ? 'moderate' : 'stretch';
    if (this.previous === 'stretch' && desired === 'stretch') desired = 'moderate';
    let candidates = this.remaining.filter(p => p.difficulty === desired);
    if (!candidates.length) {
      candidates = this.previous === 'stretch' ? this.remaining.filter(p => p.difficulty !== 'stretch') : this.remaining;
      if (!candidates.length) candidates = this.remaining;
    }
    const prompt = candidates[Math.min(candidates.length - 1, Math.floor(this.random() * candidates.length))];
    this.remaining = this.remaining.filter(p => p.id !== prompt.id);
    this.drawn++; this.previous = prompt.difficulty;
    return prompt;
  }
}

/** Treat local storage as untrusted; bound it to avoid unlimited growth. */
export function parseRecent(raw: string | null): number[] {
  try {
    const value: unknown = JSON.parse(raw ?? '[]');
    if (!Array.isArray(value)) return [];
    return [...new Set(value.filter((id): id is number => Number.isSafeInteger(id) && id > 0))].slice(-10000);
  } catch { return []; }
}
