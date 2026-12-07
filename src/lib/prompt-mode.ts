/** Before the additive mode migration, PostgreSQL can resolve `mode` to its
 * built-in ordered-set aggregate instead of returning undefined_column.
 * Only these specific missing-column cases allow legacy speaking reads. */
export function isMissingModeColumn(error: { code?: string; message?: string } | null): boolean {
  if (!error) return false;
  return (error.code === '42703' && !!error.message?.includes('mode')) ||
    (error.code === '42809' && error.message === 'WITHIN GROUP is required for ordered-set aggregate mode');
}
