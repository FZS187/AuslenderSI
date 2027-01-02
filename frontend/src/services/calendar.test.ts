import { describe, expect, it } from 'vitest'
import { groupDeadlines, localDateKey, monthDays, shiftMonth } from './calendar'

describe('localDateKey', () => {
  it('uses the local day at both ends of the day', () => {
    expect(localDateKey(new Date(2026, 0, 2, 0, 1))).toBe('2026-01-02')
    expect(localDateKey(new Date(2026, 0, 2, 23, 59))).toBe('2026-01-02')
  })
})

describe('monthDays', () => {
  it('fits a Monday-to-Sunday February into four weeks', () => {
    const days = monthDays(new Date(2021, 1, 12))
    expect(days).toEqual(Array.from({ length: 28 }, (_, i) => new Date(2021, 1, i + 1)))
  })

  it('includes leap day and pads both ends to complete weeks', () => {
    const days = monthDays(new Date(2024, 1, 1))
    expect(days).toHaveLength(35)
    expect(days.slice(0, 4)).toEqual([null, null, null, new Date(2024, 1, 1)])
    expect(days.slice(-4)).toEqual([new Date(2024, 1, 29), null, null, null])
  })

  it('puts a Sunday start in the last column and allows a sixth week', () => {
    const days = monthDays(new Date(2026, 2, 1))
    expect(days).toHaveLength(42)
    expect(days[6]).toEqual(new Date(2026, 2, 1))
    expect(days[36]).toEqual(new Date(2026, 2, 31))
  })
})

describe('shiftMonth', () => {
  it('crosses years and resets the day before entering a shorter month', () => {
    const january = new Date(2026, 0, 31)
    expect(shiftMonth(january, -1)).toEqual(new Date(2025, 11, 1))
    expect(shiftMonth(january, 1)).toEqual(new Date(2026, 1, 1))
    expect(shiftMonth(january, 12)).toEqual(new Date(2027, 0, 1))
  })
})

describe('groupDeadlines', () => {
  it('returns no dates for an empty list', () => {
    expect(groupDeadlines([]).size).toBe(0)
  })

  it('keeps a single deadline on its local date', () => {
    const item = { dueAt: new Date(2026, 0, 1, 0, 1).toISOString() }
    expect(groupDeadlines([item])).toEqual(new Map([['2026-01-01', [item]]]))
  })

  it('sorts by instant across offsets without changing the input', () => {
    const earlier = { dueAt: '2026-01-02T01:00:00+03:00' }
    const later = { dueAt: '2026-01-01T21:00:00-02:00' }
    const items = [later, earlier]
    const groups = groupDeadlines(items)
    expect([...groups.values()].flat()).toEqual([earlier, later])
    expect(items).toEqual([later, earlier])
  })

  it('groups multiple deadlines and separates adjacent local days', () => {
    const first = { dueAt: new Date(2026, 0, 1, 9).toISOString() }
    const last = { dueAt: new Date(2026, 0, 1, 23, 59).toISOString() }
    const next = { dueAt: new Date(2026, 0, 2).toISOString() }
    expect(groupDeadlines([next, last, first])).toEqual(new Map([
      ['2026-01-01', [first, last]],
      ['2026-01-02', [next]],
    ]))
  })
})
