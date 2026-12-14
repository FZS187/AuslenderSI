/** Imena polj sledijo tabeli public.proces v ER-modelu. */
export type TipDrzavljanstvaProcesa = 'eu' | 'ne_eu' | 'svi'

export type Proces = {
  id: number
  slug: string
  naziv: string
  opis: string | null
  tip_drzavljanstva: TipDrzavljanstvaProcesa
  aktivan: boolean
}

export type ProcesSource = 'supabase' | 'demo'
export type ProcesResult = { items: Proces[]; source: ProcesSource }
