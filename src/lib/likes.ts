export interface LikeSummary { total: number; liked: boolean; }
export interface LikeBackend {
  read(promptId: number): Promise<LikeSummary>;
  write(promptId: number, liked: boolean): Promise<LikeSummary>;
}
export interface LikeState {
  promptId: number | null;
  userId: string | null;
  summary: LikeSummary | null;
  loading: boolean;
  saving: boolean;
  error: boolean;
}
export function parseLikeSummary(value: unknown): LikeSummary {
  const row = Array.isArray(value) ? value[0] : value;
  if (!row || typeof row !== 'object') throw new Error('Missing like summary');
  const {total, liked} = row as Record<string, unknown>;
  if (typeof total !== 'number' || !Number.isSafeInteger(total) || total < 0 || typeof liked !== 'boolean') {
    throw new Error('Invalid like summary');
  }
  return {total, liked};
}

/** Ignore old prompt/account requests; confirmed server results own the count. */
export class LikeController {
  state: LikeState = {promptId: null, userId: null, summary: null, loading: false, saving: false, error: false};
  private version = 0;
  private loaded = false;
  private backend: LikeBackend;
  private changed: (state: LikeState) => void;
  constructor(backend: LikeBackend, changed: (state: LikeState) => void) {
    this.backend = backend; this.changed = changed;
  }
  private emit() { this.changed({...this.state}); }
  async select(promptId: number | null, userId: string | null, force = false) {
    if (!force && this.loaded && promptId === this.state.promptId && userId === this.state.userId) return;
    const version = ++this.version;
    this.loaded = true;
    this.state = {promptId, userId, summary: null, loading: promptId !== null, saving: false, error: false};
    this.emit();
    if (promptId === null) return;
    try {
      const summary = await this.backend.read(promptId);
      if (version !== this.version) return;
      // An anonymous visitor must never inherit a prior account's selected state.
      this.state.summary = {...summary, liked: userId !== null && summary.liked};
    } catch { if (version === this.version) this.state.error = true; }
    finally { if (version === this.version) { this.state.loading = false; this.emit(); } }
  }
  async toggle() {
    const {promptId, userId, summary, loading, saving} = this.state;
    if (promptId === null || !userId || !summary || loading || saving) return;
    const version = this.version;
    this.state.saving = true; this.state.error = false; this.emit();
    try {
      const result = await this.backend.write(promptId, !summary.liked);
      if (version === this.version) this.state.summary = result;
    } catch { if (version === this.version) this.state.error = true; }
    finally { if (version === this.version) { this.state.saving = false; this.emit(); } }
  }
}
