import { describe, expect, it, vi } from 'vitest'
import { checklistRules, fetchChecklist, fetchDocumentProgress, fetchStepDocuments, safeFormUrl } from './documents'

const query = vi.hoisted(() => ({
  from: vi.fn().mockReturnThis(),
  select: vi.fn().mockReturnThis(),
  eq: vi.fn().mockReturnThis(),
  in: vi.fn().mockReturnThis(),
  not: vi.fn().mockReturnThis(),
  order: vi.fn().mockReturnThis(),
  throwOnError: vi.fn(),
}))
vi.mock('../lib/supabase', () => ({ supabase: query }))

it('reuses checklist content by procedure, group and language while reading fresh account progress', async () => {
  query.throwOnError.mockResolvedValue({ data: [] })
  await fetchChecklist('a', 'en', 'EU')
  await fetchChecklist('a', 'en', 'EU')
  await fetchChecklist('a', 'en', 'NON_EU')
  await fetchChecklist('a', 'sl', 'EU')
  await fetchChecklist('b', 'en', 'EU')
  expect(query.throwOnError).toHaveBeenCalledTimes(4)

  query.throwOnError.mockResolvedValueOnce({ data: [{ dokument_id: 'd', pripravljeno: true, vazi_do: null }] })
  expect((await fetchDocumentProgress('one', ['d'])).get('d')?.prepared).toBe(true)
  expect((await fetchDocumentProgress('one', ['d'])).size).toBe(0)
  expect((await fetchDocumentProgress('two', ['d'])).size).toBe(0)
  expect(query.eq).toHaveBeenCalledWith('uporabnik_id', 'two')
})

it('shares step document loads only for the same guide and step', async () => {
  query.throwOnError.mockClear().mockResolvedValue({ data: [] })
  await Promise.all([
    fetchStepDocuments('a', '1', 'en', [], 'EU'),
    fetchStepDocuments('a', '1', 'en', [], 'EU'),
  ])
  await fetchStepDocuments('a', '2', 'en', [], 'EU')
  await fetchStepDocuments('a', '1', 'sl', [], 'EU')
  await fetchStepDocuments('a', '1', 'en', [], 'NON_EU')
  await fetchStepDocuments('b', '1', 'en', [], 'EU')
  expect(query.throwOnError).toHaveBeenCalledTimes(5)
})

const hint = {
  slug: 'proof',
  requirement: 'conditional',
  condition: { sr: 'Ako je potrebno', en: 'If applicable' },
}
const link = {
  vloga: 'potreban',
  obvezen: false,
  koraki: { ciljna_skupina: 'ALL', hints: [hint] },
}

describe('checklistRules', () => {
  it('keeps one translated condition when a form has two roles', () => {
    const download = { ...link, vloga: 'za_preuzimanje' }
    expect(checklistRules([link, download], 'proof', 'EU', 'en')).toEqual({
      requirement: 'conditional', conditions: ['If applicable'],
    })
  })

  it('uses the applicable group and prioritizes mandatory steps', () => {
    const required = { ...link, obvezen: true, koraki: { ciljna_skupina: 'EU', hints: null } }
    expect(checklistRules([link, required], 'proof', 'EU', 'sr')).toEqual({
      requirement: 'required', conditions: [],
    })
    expect(checklistRules([link, required], 'proof', 'NON_EU', 'sr').conditions).toEqual(['Ako je potrebno'])
  })

  it('matches the document slug and keeps optional items distinct', () => {
    const optional = { slug: 'photo', requirement: 'optional' }
    const row = { ...link, koraki: { ...link.koraki, hints: [hint, optional] } }
    expect(checklistRules([row], 'photo', 'EU', 'sr')).toEqual({ requirement: 'optional', conditions: [] })
  })

  it('does not label a document issued by the authority as required', () => {
    const result = { ...link, obvezen: true, vloga: 'dobijate' }
    expect(checklistRules([result], 'proof', 'EU', 'en').requirement).toBeNull()
  })

  it('uses legacy role flags without borrowing conditions from other documents', () => {
    expect(checklistRules([link], undefined, 'EU', 'en')).toEqual({ requirement: 'conditional', conditions: [] })
  })
})

it('only offers web links for forms', () => {
  expect(safeFormUrl('https://example.org/form.pdf')).toBe('https://example.org/form.pdf')
  expect(safeFormUrl('javascript:alert(1)')).toBeNull()
  expect(safeFormUrl(null)).toBeNull()
})
