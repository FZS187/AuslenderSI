import { supabase } from '../lib/supabase'
import { demoProcesses } from '../data/demoProcesses'
import type { Proces, ProcesResult } from '../types/process'

/**
 * Enotna vstopna točka za katalog. Ko je Supabase na voljo in vsebuje
 * aktivne procese, se podatki berejo iz public.proces.
 * Dokler baza še ni pripravljena, se uporabi začasen demo katalog.
 */
export async function fetchProcesses(): Promise<ProcesResult> {
  if (!supabase) return { items: demoProcesses, source: 'demo' }

  try {
    const { data, error } = await supabase
      .from('proces')
      .select('id, slug, naziv, opis, tip_drzavljanstva, aktivan')
      .eq('aktivan', true)
      .order('id', { ascending: true })

    if (error || !data || data.length === 0) return { items: demoProcesses, source: 'demo' }
    return { items: data as Proces[], source: 'supabase' }
  } catch {
    return { items: demoProcesses, source: 'demo' }
  }
}

/**
 * Brez dodatne tabele user_proces: postopek se prikaže v »Moji postopki«,
 * ko ima prijavljeni uporabnik vsaj en zaključen korak (zavrsen=true)
 * v public.user_korak.
 * proces.aktivan označuje razpoložljivost postopka v katalogu, ne stanja uporabnika.
 * Ne ustvarjamo izmišljenih uporabniških podatkov.
 */
export async function fetchStartedProcessIds(userId: string): Promise<number[]> {
  if (!supabase) return []
  const { data, error } = await supabase
    .from('user_korak')
    .select('proces_id')
    .eq('user_id', userId)
    .eq('zavrsen', true)
  if (error) throw new Error('Napredka trenutno ni mogoče naložiti.')
  return [...new Set((data ?? []).map((row) => Number(row.proces_id)))]
}

/**
 * Shrani uporabnikov napredek. Pokliči iz bodočega zaslona korakov,
 * ko uporabnik označi ali odznači korak. Uporablja obstoječi sestavljeni PK
 * (user_id, proces_id, korak_id); nova tabela ni potrebna.
 * Funkcija zahteva prijavljeno sejo in konfiguriran Supabase.
 */
export async function saveStepCompletion(procesId: number, korakId: number, completed: boolean): Promise<void> {
  if (!supabase) throw new Error('Baza podatkov še ni povezana.')
  const { data: { user }, error: authError } = await supabase.auth.getUser()
  if (authError || !user) throw new Error('Za shranjevanje napredka se morate prijaviti.')

  const { error } = await supabase.from('user_korak').upsert({
    user_id: user.id,
    proces_id: procesId,
    korak_id: korakId,
    zavrsen: completed,
    zavrsen_at: completed ? new Date().toISOString() : null,
  }, { onConflict: 'user_id,proces_id,korak_id' })
  if (error) throw new Error('Napredka ni mogoče shraniti.')
}
