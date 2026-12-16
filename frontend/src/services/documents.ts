import { db, translated } from './common'
import { enroll } from './processes'

export type DocumentItem = {
  id: string
  title: string
  summary: string
  description: string
  office: string
  formUrl: string | null
  completedStepId: string | null
}

export type DocumentProgress = { prepared: boolean; validUntil: string | null }

export async function fetchChecklist(processId: string, language: string): Promise<DocumentItem[]> {
  const { data } = await db().from('postopek_dokumenti')
    .select('dokument_id,polozaj_na_seznamu,dokumenti(id,naziv,kratek_opis,podroben_opis,pristojna_ustanova,obrazec_url,zakljuci_korak_id)')
    .eq('postopek_id', processId)
    .not('polozaj_na_seznamu', 'is', null)
    .order('polozaj_na_seznamu')
    .throwOnError()

  return data.flatMap(({ dokumenti }) => dokumenti ? [{
    id: dokumenti.id,
    title: translated(dokumenti.naziv, language),
    summary: translated(dokumenti.kratek_opis, language),
    description: translated(dokumenti.podroben_opis, language),
    office: translated(dokumenti.pristojna_ustanova, language),
    formUrl: dokumenti.obrazec_url,
    completedStepId: dokumenti.zakljuci_korak_id,
  }] : [])
}

export async function fetchDocumentProgress(userId: string, documentIds: string[]): Promise<Map<string, DocumentProgress>> {
  if (!documentIds.length) return new Map()
  const { data } = await db().from('uporabnik_dokumenti')
    .select('dokument_id,pripravljeno,vazi_do')
    .eq('uporabnik_id', userId)
    .in('dokument_id', documentIds)
    .throwOnError()
  return new Map(data.map(row => [row.dokument_id, { prepared: row.pripravljeno, validUntil: row.vazi_do }]))
}

export async function saveDocumentProgress(userId: string, processId: string, documentId: string, checked: boolean) {
  // Prva oznaka dokumenta pomeni, da je uporabnik začel ta postopek.
  // Vpis v postopek ne nadomesti upisa statusa dokumenta.
  await enroll(userId, processId)
  await db().from('uporabnik_dokumenti').upsert({
    uporabnik_id: userId,
    dokument_id: documentId,
    pripravljeno: checked,
  }, { onConflict: 'uporabnik_id,dokument_id' }).throwOnError()
}

export function isDocumentReady(progress: DocumentProgress | undefined): boolean {
  if (!progress?.prepared) return false
  // Compare calendar dates without UTC timezone shifts.
  const today = new Date()
  const localDate = [String(today.getFullYear()), String(today.getMonth() + 1).padStart(2, '0'), String(today.getDate()).padStart(2, '0')].join('-')
  return !progress.validUntil || progress.validUntil >= localDate
}
