import {INTENT_KEY, parseIntent} from './practice-rules.ts';
export const LIKE_RETURN_KEY = 'parlons:like-return';

/** Fixed internal paths only; no caller-provided redirect URL. */
export function postAuthPath(storage?: Pick<Storage, 'getItem'>, now = Date.now()): string {
  try {
    const source = storage ?? sessionStorage;
    if (parseIntent(source.getItem(INTENT_KEY), now)) return '/?restore=hide';
    if (parseIntent(source.getItem(LIKE_RETURN_KEY), now)) return '/?restore=like';
  } catch {}
  return '/';
}
