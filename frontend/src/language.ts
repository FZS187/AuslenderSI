export const languages = [
  { code: 'sl', short: 'SL', label: 'Slovenščina' },
  { code: 'en', short: 'EN', label: 'English' },
  { code: 'sr', short: 'SR', label: 'Srpski / Bosanski / Hrvatski / Crnogorski' },
  { code: 'mk', short: 'MK', label: 'Македонски' },
] as const

export type Language = typeof languages[number]['code']
export const languageKey = 'auslender.language'
export const offeredCountries = ['RS', 'MK', 'BA', 'HR', 'ME'] as const
export type CountryCode = typeof offeredCountries[number]

export function registrationCountry(language: Language, selected?: CountryCode | '') {
  return selected ?? (language === 'mk' ? 'MK' : '')
}

export function locale(language: string) {
  return language === 'sr' ? 'sr-Latn' : language
}

export function normalizeLanguage(value: string | null): Language {
  if (value === 'bs' || value === 'hr' || value === 'cnr') return 'sr'
  return languages.find(item => item.code === value)?.code ?? 'sl'
}

export function initialLanguage(): Language {
  try {
    return normalizeLanguage(localStorage.getItem(languageKey))
  } catch {
    return 'sl'
  }
}
