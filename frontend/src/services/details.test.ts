import { beforeEach, describe, expect, it, vi } from 'vitest'
import { notices } from './details'

const query = vi.hoisted(() => ({
  from: vi.fn().mockReturnThis(),
  select: vi.fn().mockReturnThis(),
  eq: vi.fn().mockReturnThis(),
  order: vi.fn().mockReturnThis(),
  range: vi.fn().mockReturnThis(),
  throwOnError: vi.fn(),
}))
vi.mock('../lib/supabase', () => ({ supabase: query }))

const reminder = {
  id: 'first', naslov: 'Check passport', rok_ob: '2027-01-01T09:00:00Z',
  postopek_id: 'visa', postopki: { naziv: { sl: 'Vizum', en: 'Visa' } },
  dokument_id: 'passport', postopek_dokumenti: { dokumenti: { naziv: { sl: 'Potni list', en: 'Passport' } } },
  rok_oddaje_ob: '2027-01-03T12:00:00Z',
}

describe('notices', () => {
  beforeEach(() => { vi.clearAllMocks() })

  it('loads deadlines after a full page of reminders with the same reminder time', async () => {
    const data = Array.from({ length: 1000 }, (_, i) => ({ ...reminder, id: String(i), rok_oddaje_ob: null }))
    query.throwOnError.mockResolvedValueOnce({ data }).mockResolvedValueOnce({ data: [reminder] })
    const { reminders, deadlines } = await notices('user', 'en')
    expect(query.order.mock.calls).toEqual([['rok_ob'], ['id'], ['rok_ob'], ['id']])
    expect(query.range.mock.calls).toEqual([[0, 999], [1000, 1999]])
    expect(reminders).toHaveLength(1001)
    expect(deadlines).toHaveLength(1)
  })

  it('loads reminders alone when the submission deadline column is missing', async () => {
    const { id, naslov, rok_ob } = reminder
    query.throwOnError.mockRejectedValueOnce({ code: '42703' })
      .mockResolvedValueOnce({ data: [{ id, naslov, rok_ob }] })
    expect(await notices('user', 'en')).toEqual({
      reminders: [{ id, title: naslov, at: rok_ob }], deadlines: [],
    })
    expect(query.select).toHaveBeenLastCalledWith('id,naslov,rok_ob')
  })

  it('propagates other errors without retrying', async () => {
    const error = { code: '42501' }
    query.throwOnError.mockRejectedValueOnce(error)
    await expect(notices('user', 'en')).rejects.toBe(error)
    expect(query.throwOnError).toHaveBeenCalledTimes(1)
  })

  it('keeps reminders separate from explicit, localized submission deadlines', async () => {
    const ordinary = { ...reminder, id: 'ordinary', rok_oddaje_ob: null }
    const general = { ...ordinary, id: 'general', dokument_id: null, postopek_dokumenti: null }
    const data = [ordinary, general, reminder]
    query.throwOnError.mockResolvedValueOnce({ data })
    const { reminders, deadlines } = await notices('user', 'en')
    expect(query.eq).toHaveBeenCalledWith('uporabnik_id', 'user')
    expect(reminders).toEqual(data.map(row => ({ id: row.id, title: row.naslov, at: row.rok_ob })))
    expect(deadlines).toEqual([{
      id: expect.any(String), document: 'Passport', procedure: 'Visa', dueAt: reminder.rok_oddaje_ob,
    }])
  })

  it('merges repeated reminders only for the same procedure, document and deadline', async () => {
    query.throwOnError.mockResolvedValueOnce({ data: [
      reminder,
      { ...reminder, id: 'second', rok_ob: '2027-01-02T09:00:00Z' },
      { ...reminder, id: 'third', postopek_id: 'other' },
      { ...reminder, id: 'fourth', dokument_id: 'other' },
      { ...reminder, id: 'fifth', rok_oddaje_ob: '2027-01-03T13:00:00Z' },
    ] })
    const { reminders, deadlines } = await notices('user', 'sl')
    expect(reminders).toHaveLength(5)
    expect(deadlines).toHaveLength(4)
    expect(new Set(deadlines.map(item => item.id)).size).toBe(4)
  })
})
