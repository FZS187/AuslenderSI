import { describe, expect, it } from 'vitest'
import { languages, locale, normalizeLanguage, offeredCountries, registrationCountry } from './language'

describe('shared language selection', () => {
  it.each(['sr', 'bs', 'hr', 'cnr'])('loads %s as Serbian Latin', saved => {
    const language = normalizeLanguage(saved)
    expect(language).toBe('sr')
    expect(locale(language)).toBe('sr-Latn')
    expect(registrationCountry(language)).toBe('')
  })

  it('keeps other supported locales and defaults to Slovenian', () => {
    for (const value of ['sl', 'en', 'mk']) expect(normalizeLanguage(value)).toBe(value)
    expect(normalizeLanguage(null)).toBe('sl')
    expect(normalizeLanguage('unknown')).toBe('sl')
  })

  it('keeps citizenship independent of the shared language', () => {
    expect(offeredCountries).toEqual(expect.arrayContaining(['RS', 'BA', 'HR', 'ME']))
    for (const country of offeredCountries) {
      for (const { code } of languages) expect(registrationCountry(code, country)).toBe(country)
    }
    expect(registrationCountry('mk')).toBe('MK')
    expect(registrationCountry('mk', '')).toBe('')
  })
})
