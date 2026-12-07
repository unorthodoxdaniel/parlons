import {DEFAULTS, PREPARATION_SECONDS, SPEAKING_SECONDS} from './roulette.ts';

export const PRACTICE_SETTINGS_KEY = 'parlons:practice-settings';
export interface PracticeSettings {
  theme: string;
  preparationSeconds: number;
  speakingSeconds: number;
}

/** Storage is untrusted: keep valid fields and fall back for anything obsolete. */
export function parsePracticeSettings(raw: string | null): PracticeSettings {
  const defaults = {...DEFAULTS};
  try {
    if (!raw || raw.length > 4096) return defaults;
    const value = JSON.parse(raw);
    if (!value || typeof value !== 'object' || Array.isArray(value) || value.version !== 1) return defaults;
    return {
      theme: typeof value.theme === 'string' && /^[a-z][a-z0-9-]{0,63}$/.test(value.theme) ? value.theme : defaults.theme,
      preparationSeconds: typeof value.preparationSeconds === 'number' && PREPARATION_SECONDS.includes(value.preparationSeconds) ? value.preparationSeconds : defaults.preparationSeconds,
      speakingSeconds: typeof value.speakingSeconds === 'number' && SPEAKING_SECONDS.includes(value.speakingSeconds) ? value.speakingSeconds : defaults.speakingSeconds,
    };
  } catch { return defaults; }
}

/** Only persist dropdown preferences; never a prompt, timer progress or identity. */
export function savePracticeSettings(storage: Pick<Storage, 'setItem'>, settings: PracticeSettings): void {
  storage.setItem(PRACTICE_SETTINGS_KEY, JSON.stringify({
    version: 1,
    theme: settings.theme,
    preparationSeconds: settings.preparationSeconds,
    speakingSeconds: settings.speakingSeconds,
  }));
}
