import type { DocumentHint } from '../types/step'
import type { Group } from '../types/process'
import type { Json } from '../types/supabase'
import { db, field, translated } from './common'
import { cachedGuide } from './guideCache'
import { enroll } from './processes'

export type DocumentItem = {
  id: string
  title: string
  summary: string
  description: string
  office: string
  formUrl: string | null
  completedStepId: string | null
  requirement: 'required' | 'conditional' | 'optional' | null
  conditions: string[]
}

export type DocumentProgress = { prepared: boolean; validUntil: string | null }

type ChecklistLink = {
  obvezen: boolean
  vloga: string
  koraki: { ciljna_skupina: string; hints: Json | null } | null
}

// The same document may be required for one procedure and conditional for another.
export function checklistRules(links: ChecklistLink[], slug: Json | undefined, group: Group, language: string) {
  const conditions = new Set<string>()
  let requirement: DocumentItem['requirement'] = null
  for (const { obvezen, vloga, koraki } of links) {
    if (!koraki || (koraki.ciljna_skupina !== 'ALL' && koraki.ciljna_skupina !== group) || vloga === 'dobijate') continue
    const hint = typeof slug === 'string' && Array.isArray(koraki.hints)
      ? koraki.hints.find(item => field(item, 'slug') === slug) : undefined
    const rule = field(hint, 'requirement')
    if (obvezen || rule === 'required') return { requirement: 'required' as const, conditions: [] }
    if (rule === 'conditional' || (!rule && vloga === 'potreban')) {
      requirement = 'conditional'
      const condition = translated(field(hint, 'condition'), language)
      if (condition) conditions.add(condition)
    } else if (rule === 'optional' && !requirement) requirement = 'optional'
  }
  return { requirement, conditions: [...conditions] }
}

export function fetchChecklist(processId: string, language: string, group: Group) {
  return cachedGuide(['checklist', processId, group, language], () => loadChecklist(processId, language, group))
}

async function loadChecklist(processId: string, language: string, group: Group): Promise<DocumentItem[]> {
  const { data } = await db().from('postopek_dokumenti')
    .select(`
      polozaj_na_seznamu,
      dokumenti(id,naziv,kratek_opis,podroben_opis,pristojna_ustanova,obrazec_url,zakljuci_korak_id),
      korak_dokumenti(obvezen,vloga,koraki(ciljna_skupina,hints:opis->_meta->documents))
    `)
    .eq('postopek_id', processId)
    .not('polozaj_na_seznamu', 'is', null)
    .order('polozaj_na_seznamu')
    .throwOnError()

  return data.flatMap(({ dokumenti, korak_dokumenti }) => dokumenti ? [{
    ...checklistRules(korak_dokumenti, field(field(dokumenti.podroben_opis, '_meta'), 'slug'), group, language),
    id: dokumenti.id,
    title: translated(dokumenti.naziv, language),
    summary: translated(dokumenti.kratek_opis, language),
    description: translated(dokumenti.podroben_opis, language),
    office: translated(dokumenti.pristojna_ustanova, language),
    formUrl: safeFormUrl(dokumenti.obrazec_url),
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

export function safeFormUrl(url: string | null): string | null {
  if (!url) return null
  try {
    const parsed = new URL(url)
    return parsed.protocol === 'https:' || parsed.protocol === 'http:' ? parsed.href : null
  } catch { return null }
}

export function fetchStepDocuments(processId: string, stepId: string, language: string, hints: DocumentHint[], group: Group) {
  return cachedGuide(['step-docs', processId, group, language, stepId], () => loadStepDocuments(processId, stepId, language, hints))
}

async function loadStepDocuments(processId: string, stepId: string, language: string, hints: DocumentHint[]) {
  const { data: links } = await db().from('korak_dokumenti')
    .select('dokument_id,obvezen,vloga')
    .eq('postopek_id', processId)
    .eq('korak_id', stepId)
    .throwOnError()
  if (!links.length) return []

  // One form may be both required and downloadable. Show one row per document.
  const ids = [...new Set(links.map(link => link.dokument_id))]
  const { data } = await db().from('dokumenti')
    .select('id,naziv,podroben_opis,obrazec_url')
    .in('id', ids)
    .throwOnError()
  return data.map(doc => {
    const roles = links.filter(link => link.dokument_id === doc.id)
    const slug = field(field(doc.podroben_opis, '_meta'), 'slug')
    const index = hints.findIndex(item => item.slug === slug)
    const hint = hints[index]
    return {
      id: doc.id,
      title: translated(doc.naziv, language),
      order: index < 0 ? hints.length : index,
      required: roles.some(role => role.obvezen),
      result: roles.some(role => role.vloga === 'dobijate'),
      condition: hint?.condition,
      optional: hint?.requirement === 'optional',
      url: safeFormUrl(doc.obrazec_url),
    }
  }).sort((a, b) => a.order - b.order || a.title.localeCompare(b.title))
}
