import { supabase } from '../lib/supabase'
import type { Json } from '../types/supabase'

export function db() {
  if (!supabase) throw new Error('Supabase configuration missing')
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

export function translated(value: Json | undefined, lang: string): string {
  if (typeof value === 'string') return value
  for (const code of [contentLanguage(lang), 'sl', 'en', 'sr']) {
    const text = field(value, code)
    if (typeof text === 'string' && text.trim())
      return code === lang ? text : '[' + code.toUpperCase() + '] ' + text
  }
  return ''
}
