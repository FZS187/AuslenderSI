/**
 * ER: dokumentacija/podatkovni-model.md
 * Dogovorena sprememba: public.users.puno_ime -> public.users.ime.
 * Prijava poteka samo z e-poštnim naslovom in geslom (Supabase Auth).
 */
export type TipDrzavljanstva = 'eu' | 'ne_eu' | 'svi'

export type UserProfile = {
  id: string // UUID -> auth.users.id
  email: string
  ime: string // poimenovanje po dogovorjeni spremembi v bazi
  drzavljanstvo: string // ISO 3166-1 alpha-2: RS, MK, BA, ME
  tip_drzavljanstva: TipDrzavljanstva // določi backend
  jezik: string // sl, en, sr, mk, bs, cnr
}

export type UserSignupMetadata = {
  ime: string
  drzavljanstvo: string
  jezik: string
}
