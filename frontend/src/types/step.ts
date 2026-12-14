/** Imena so usklajena z ER: korak + proces_korak. */
export type Korak = {
  id: number
  slug: string
  naziv: string
  kratak_opis: string | null
  detaljan_opis: string | null
}

export type ProcesKorak = {
  proces_id: number
  korak_id: number
  redosled: number
  obavezan: boolean
  korak: Korak
}

export type KorakiSource = 'supabase' | 'demo'
export type KorakiResult = { items: ProcesKorak[]; source: KorakiSource }
