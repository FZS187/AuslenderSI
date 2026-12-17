export type Topic = { title: string; items: string[] } | { title: string; markdown: string }
export type DocumentHint = { slug: string; requirement: string; condition: string }

export type ProcesKorak = {
  korak_id: string
  obavezan?: boolean
  korak: {
    slug: string
    naziv: string
    kratak_opis: string
    detaljan_opis: string
    language: string
    sections: Topic[]
    documents: DocumentHint[]
    sources: { title: string; url: string }[]
  }
}
