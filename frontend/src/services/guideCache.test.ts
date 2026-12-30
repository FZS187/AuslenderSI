import { afterEach, expect, it, vi } from 'vitest'
import { cachedGuide } from './guideCache'

afterEach(() => { vi.useRealTimers() })

it('shares a pending request and expires five minutes after it resolves', async () => {
  vi.useFakeTimers()
  const key = ['overview', 'permit', 'EU', 'sr']
  const load = vi.fn(async () => ['step'])
  const pending = cachedGuide(key, load)
  vi.advanceTimersByTime(300_000)
  expect(cachedGuide(key, load)).toBe(pending)
  await pending
  vi.advanceTimersByTime(299_999)
  expect(cachedGuide(key, load)).toBe(pending)
  vi.advanceTimersByTime(1)
  await cachedGuide(key, load)
  expect(load).toHaveBeenCalledTimes(2)
})

it('allows a fresh request after a shared request fails', async () => {
  const key = ['detail', 'permit', 'NON_EU', 'sl', 'step']
  const load = vi.fn().mockRejectedValueOnce(new Error('offline')).mockResolvedValueOnce('ok')
  const pending = cachedGuide(key, load)
  expect(cachedGuide(key, load)).toBe(pending)
  await expect(pending).rejects.toThrow('offline')
  await expect(cachedGuide(key, load)).resolves.toBe('ok')
})
