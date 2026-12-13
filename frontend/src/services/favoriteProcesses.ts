/** Začasna lokalna hramba do dodane relacije uporabnik–proces v Supabase. */
function key(userId: string): string {
  return `auslender.favorites.${userId}`
}

export function getFavoriteProcessIds(userId: string): number[] {
  try {
    const raw = localStorage.getItem(key(userId))
    const value: unknown = raw ? JSON.parse(raw) : []
    return Array.isArray(value)
      ? value.filter((id): id is number => typeof id === 'number' && Number.isSafeInteger(id) && id > 0)
      : []
  } catch { return [] }
}

export function setFavoriteProcessIds(userId: string, processIds: number[]): void {
  try { localStorage.setItem(key(userId), JSON.stringify(processIds)) }
  catch { /* Hramba morda ni dovoljena. */ }
}
