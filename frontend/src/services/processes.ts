import { db, translated } from './common'
import type { Group, Proces } from '../types/process'
import type { Tables } from '../types/supabase'

function process(row: Tables<'postopki'>, language: string, group: Group): Proces {
  return {
    id: row.id,
    slug: row.koda,
    naziv: translated(row.naziv, language),
    group: row.ciljna_skupina === 'ALL' ? group : row.ciljna_skupina === 'EU' ? 'EU' : 'NON_EU',
  }
}

export async function fetchCatalog(language: string, authenticated: boolean) {
  const profile = authenticated
    ? (await db().from('uporabniki')
        .select('id,email,puno_ime,drzavljanstvo,drzavljanstvo_tip')
        .single().throwOnError()).data
    : null
  const group: Group = profile?.drzavljanstvo_tip === 'EU' ? 'EU' : 'NON_EU'
  // Guests have no country selector. Show every published guide.
  const { data } = profile?.drzavljanstvo
    ? await db().rpc('katalog_postopkov', { drzavljanstvo: profile.drzavljanstvo }).throwOnError()
    : await db().from('postopki').select('*').eq('aktiven', true).order('vrstni_red').order('koda').throwOnError()
  return { profile, group, items: data.map(row => process(row, language, group)) }
}

export async function myProcesses(language: string, group: Group, user: string) {
  const { data } = await db()
    .from('uporabnik_postopki')
    .select('postopki(*)')
    .eq('uporabnik_id', user)
    .throwOnError()
  return data.flatMap(({ postopki }) => (postopki ? [process(postopki, language, group)] : []))
}

export async function enroll(user: string, id: string) {
  await db()
    .from('uporabnik_postopki')
    .upsert(
      { uporabnik_id: user, postopek_id: id },
      { onConflict: 'uporabnik_id,postopek_id', ignoreDuplicates: true },
    )
    .throwOnError()
}

export async function saveStepCompletion(user: string, id: string, step: string, done: boolean) {
  await enroll(user, id)
  await db()
    .from('uporabnik_koraki')
    .upsert({ uporabnik_id: user, korak_id: step, opravljeno: done }, { onConflict: 'uporabnik_id,korak_id' })
    .throwOnError()
}
