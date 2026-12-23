import { describe, expect, it } from 'vitest'
import { contentLanguage, field, localized, translated } from './common'

describe('contentLanguage', () => {
  it('keeps supported languages', () => {
    expect(contentLanguage('sl')).toBe('sl')
    expect(contentLanguage('en')).toBe('en')
    expect(contentLanguage('sr')).toBe('sr')
  })

  it('falls back to sr for unsupported languages', () => {
    expect(contentLanguage('de')).toBe('sr')
  })
})

describe('translated', () => {
  it('returns plain strings unchanged', () => {
    expect(translated('Navaden tekst', 'en')).toBe('Navaden tekst')
  })

  it('returns matching localized value without prefix', () => {
    expect(translated({ sl: 'Dovoljenje', en: 'Permit', sr: 'Dozvola' }, 'en')).toBe('Permit')
  })

  it('falls back to available text and exposes its language for the guide notice', () => {
    expect(translated({ sl: 'Dovoljenje' }, 'en')).toBe('Dovoljenje')
    expect(localized({ sl: 'Dovoljenje' }, 'en')).toEqual({ text: 'Dovoljenje', code: 'sl' })
  })

  it('skips whitespace-only values when falling back', () => {
    expect(localized({ sl: '  ', en: 'Permit' }, 'sr')).toEqual({ text: 'Permit', code: 'en' })
  })

  it('returns empty string for undefined', () => {
    expect(translated(undefined, 'sl')).toBe('')
  })
})

describe('localized step instructions', () => {
  it('prefers the dedicated translation when both fields contain it', () => {
    expect(localized({ sr: 'Novo' }, 'sr', { sr: 'Staro' })).toEqual({ text: 'Novo', code: 'sr' })
  })

  it('reads the legacy translation before switching languages', () => {
    expect(localized({ sl: 'Novo', en: ' ' }, 'en', { en: 'Instructions' }))
      .toEqual({ text: 'Instructions', code: 'en' })
  })

  it('supports an older schema and reports the actual fallback language', () => {
    expect(localized(undefined, 'sl', { sr: 'Uputstvo' })).toEqual({ text: 'Uputstvo', code: 'sr' })
  })
})

describe('field', () => {
  it('reads keys from plain JSON objects', () => {
    expect(field({ a: 1 }, 'a')).toBe(1)
  })

  it('returns undefined for arrays', () => {
    expect(field(['x'], '0')).toBeUndefined()
  })

  it('returns undefined for null', () => {
    expect(field(null, 'a')).toBeUndefined()
  })

  it('returns undefined for primitive strings', () => {
    expect(field('tekst', 'a')).toBeUndefined()
  })
})
