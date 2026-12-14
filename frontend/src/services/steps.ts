import { supabase } from '../lib/supabase'
import { demoStepsForProcess } from '../data/demoSteps'
import type { Korak, KorakiResult, ProcesKorak } from '../types/step'

// Supabase PostgREST vrne korak pri povezavi mnogo-proti-ena običajno kot objekt.
// Normalizacija podpira tudi polje z enim elementom.
function parseJoinedStep(value: unknown): Korak | null {
  const item = Array.isArray(value) ? value[0] : value
  if (!item || typeof item !== 'object') return null
  const record = item as Record<string, unknown>
  if (typeof record.id !== 'number' || typeof record.naziv !== 'string') return null
  return {
    id: record.id,
    slug: typeof record.slug === 'string' ? record.slug : '',
    naziv: record.naziv,
    kratak_opis: typeof record.kratak_opis === 'string' ? record.kratak_opis : null,
    detaljan_opis: typeof record.detaljan_opis === 'string' ? record.detaljan_opis : null,
  }
}

/**
 * ER: public.proces_korak (proces_id, korak_id, redosled, obavezan)
 *     -> public.korak (id, slug, naziv, kratak_opis, detaljan_opis).
 * Ustrezna FK-povezava mora biti v Supabase shemi; RLS dovoljuje javno branje.
 */
export async function fetchProcessSteps(procesId: number, procesSlug: string): Promise<KorakiResult> {
  const demo = (): KorakiResult => ({ items: demoStepsForProcess(procesId, procesSlug), source: 'demo' })
  if (!supabase) return demo()

  try {
    const { data, error } = await supabase
      .from('proces_korak')
      .select('proces_id, korak_id, redosled, obavezan, korak(id, slug, naziv, kratak_opis, detaljan_opis)')
      .eq('proces_id', procesId)
      .order('redosled', { ascending: true })

    if (error || !data?.length) return demo()

    const result: ProcesKorak[] = []
    for (const raw of data) {
      const joined = parseJoinedStep(raw.korak)
      if (!joined) return demo()
      result.push({
        proces_id: Number(raw.proces_id),
        korak_id: Number(raw.korak_id),
        redosled: Number(raw.redosled),
        obavezan: Boolean(raw.obavezan),
        korak: joined,
      })
    }
    return { items: result, source: 'supabase' }
  } catch {
    return demo()
  }
}

/** Dokler ni prijave in pravih vrstic v bazi, uporabnikov napredek ni ponarejen. */
export async function fetchCompletedStepIds(procesId: number): Promise<number[]> {
  if (!supabase) return []
  const { data: { user }, error: authError } = await supabase.auth.getUser()
  if (authError || !user) return []

  const { data, error } = await supabase
    .from('user_korak')
    .select('korak_id')
    .eq('user_id', user.id)
    .eq('proces_id', procesId)
    .eq('zavrsen', true)
  if (error) throw new Error('Napredka ni mogoče naložiti.')
  return (data ?? []).map((row) => Number(row.korak_id))
}
