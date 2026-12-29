const freshness = 5 * 60_000
const content = new Map<string, { expires: number; request: Promise<unknown> }>()

// Only public guide data belongs here. Account progress is always loaded separately.
export function cachedGuide<T>(key: readonly string[], load: () => Promise<T>): Promise<T> {
  const now = Date.now()
  for (const [id, entry] of content) {
    if (entry.expires <= now) content.delete(id)
  }
  const id = JSON.stringify(key)
  const hit = content.get(id)
  if (hit) return hit.request as Promise<T>

  // Start the freshness window when the response arrives, not while it is pending.
  const entry = { expires: Infinity, request: Promise.resolve().then(load) }
  content.set(id, entry)
  entry.request.then(
    () => { entry.expires = Date.now() + freshness },
    () => { content.delete(id) },
  )
  return entry.request
}
