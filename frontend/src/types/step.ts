export type ProcesKorak = {
  korak_id: string
  obavezan?: boolean
  korak: {
    slug: string
    naziv: string
    kratak_opis: string
    detaljan_opis: string
    sources: { title: string; url: string }[]
  }
}
