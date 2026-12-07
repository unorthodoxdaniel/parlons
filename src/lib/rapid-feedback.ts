import type { RapidPrompt } from './rapid-fire.ts';
export interface QuestionFeedback { liked: boolean; hidden: boolean; revisitAt: number | null }
export type Feedback = Record<string, QuestionFeedback>;
export type FeedbackAction = 'like' | 'hide' | 'later';
export const REVISIT_DELAY = 7 * 24 * 60 * 60 * 1000;
export const emptyFeedback = (): QuestionFeedback => ({ liked: false, hidden: false, revisitAt: null });

export function parseFeedback(raw: string | null): Feedback {
  try {
    const parsed: unknown = JSON.parse(raw ?? '{}');
    if (!parsed || typeof parsed !== 'object' || Array.isArray(parsed)) return {};
    const result: Feedback = {};
    for (const [id, value] of Object.entries(parsed).slice(-10000)) {
      if (!/^\d+$/.test(id) || !Number.isSafeInteger(Number(id)) || Number(id) <= 0 || !value || typeof value !== 'object') continue;
      const entry = value as Partial<QuestionFeedback>;
      const hidden = entry.hidden === true;
      result[id] = { liked: entry.liked === true, hidden,
        revisitAt: !hidden && typeof entry.revisitAt === 'number' && Number.isFinite(entry.revisitAt) && entry.revisitAt > 0 && entry.revisitAt <= 8640000000000000 ? entry.revisitAt : null };
    }
    return result;
  } catch { return {}; }
}

/** Like is independent. Hiding cancels a revisit; choosing later unhides.
 * Repeating either action undoes it, without erasing an independent like. */
export function changeFeedback(current: QuestionFeedback, action: FeedbackAction, now = Date.now()): QuestionFeedback {
  if (action === 'like') return { ...current, liked: !current.liked };
  if (action === 'hide') return { ...current, hidden: !current.hidden, revisitAt: null };
  return { ...current, hidden: false, revisitAt: current.revisitAt !== null ? null : now + REVISIT_DELAY };
}

export function roundPool(prompts: RapidPrompt[], seen: readonly number[], feedback: Feedback, now = Date.now(), repeat = false): RapidPrompt[] {
  const recent = new Set(seen);
  return prompts.filter(prompt => {
    const state = feedback[prompt.id];
    if (state?.hidden || (state?.revisitAt != null && state.revisitAt > now)) return false;
    // A due revisit bypasses recent history once. The caller clears revisitAt
    // when it reveals this question, then normal recent-history rules resume.
    const due = state?.revisitAt != null && state.revisitAt <= now;
    return repeat || due || !recent.has(prompt.id);
  });
}
