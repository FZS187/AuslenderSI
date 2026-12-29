import { supabase } from '../lib/supabase'
import { MissingConfiguration } from '../lib/diagnostics'
import type { Json } from '../types/supabase'

export function db() {
  if (!supabase) throw new MissingConfiguration()
  return supabase
}

export function contentLanguage(lang: string) {
  return lang === 'sl' || lang === 'en' ? lang : 'sr'
}

export function field(value: Json | undefined, key: string): Json | undefined {
  return value !== null && typeof value === 'object' && !Array.isArray(value)
    ? value[key]
    : undefined
}

export function localized(value: Json | undefined, lang: string, legacy?: Json) {
  if (typeof value === 'string') return { text: value, code: lang }
  for (const code of [contentLanguage(lang), 'sl', 'en', 'sr']) {
    for (const source of [value, legacy]) {
      const text = field(source, code)
      if (typeof text === 'string' && text.trim()) return { text, code }
    }
  }
  if (typeof legacy === 'string') return { text: legacy, code: lang }
  return { text: '', code: lang }
}

export function translated(value: Json | undefined, lang: string) {
  return localized(value, lang).text
}
