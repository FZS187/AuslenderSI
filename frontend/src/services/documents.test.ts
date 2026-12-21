import { describe, expect, it } from 'vitest'
import { checklistRules, safeFormUrl } from './documents'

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
