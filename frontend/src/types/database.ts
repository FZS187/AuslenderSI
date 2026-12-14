import type { Tables } from './supabase'
export type UserProfile = Pick<Tables<'uporabniki'>, 'id' | 'email' | 'puno_ime' | 'drzavljanstvo' | 'jezik'>
export type UserSignupMetadata = { puno_ime: string; drzavljanstvo: string; jezik: string }
