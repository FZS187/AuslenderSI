import type { Proces } from '../types/process'
import type { ProcesKorak, Topic } from '../types/step'
import { contentLanguage, db, field, localized, translated } from './common'

export async function fetchProcessSteps(
  process: Pick<Proces, 'id' | 'group'>,
  lang: string,
): Promise<ProcesKorak[]> {
  const { data } = await db()
    .from('koraki')
    // Selecting all step columns also works before podroben_opis is deployed.
    .select('*')
    .eq('postopek_id', process.id)
    .in('ciljna_skupina', ['ALL', process.group])
    .order('vrstni_red')
    .throwOnError()
  return data.map((row) => {
    const meta = field(row.opis, '_meta')
    const required = field(meta, 'required')
    const description = localized(row.podroben_opis, lang, row.opis)
    const summaries = field(meta, 'summary')
    const requestedSummary = field(summaries, contentLanguage(lang))
    const allSections = field(meta, 'sections')
    // Some older guides have sections only. New Markdown must override stale sections.
    const language = description.text ? description.code
      : [contentLanguage(lang), 'sl', 'en', 'sr'].find(code => {
          const entries = field(allSections, code)
          return Array.isArray(entries) && entries.length > 0
        }) ?? description.code
    const sections = !description.text || description.text === field(row.opis, language)
      ? field(allSections, language)
      : undefined
    const documents = field(meta, 'documents')
    const sources = field(meta, 'sources')
    // Never hide part of a guide if its structured representation is incomplete.
    const topics = Array.isArray(sections) ? sections.flatMap<Topic>(section => {
      const title = field(section, 'title')
      if (typeof title !== 'string' || !title.trim()) return []
      const items = field(section, 'items')
      if (Array.isArray(items) && items.length &&
          items.every((item): item is string => typeof item === 'string' && Boolean(item.trim()))) {
        return [{ title, items }]
      }
      const markdown = field(section, 'markdown')
      return typeof markdown === 'string' && markdown.trim() ? [{ title, markdown }] : []
    }) : []
    return {
      korak_id: row.id,
      obavezan: typeof required === 'boolean' ? required : undefined,
      korak: {
        slug: String(field(meta, 'slug') ?? ''),
        naziv: translated(row.naziv, lang),
        kratak_opis: typeof requestedSummary === 'string' && requestedSummary.trim()
          ? requestedSummary : translated(summaries, language),
        detaljan_opis: description.text,
        language,
        sections: Array.isArray(sections) && sections.length === topics.length ? topics : [],
        documents: Array.isArray(documents) ? documents.flatMap(document => {
          const slug = field(document, 'slug')
          const requirement = field(document, 'requirement')
          const condition = translated(field(document, 'condition'), lang)
          return typeof slug === 'string' && typeof requirement === 'string' ? [{ slug, requirement, condition }] : []
        }) : [],
        sources: Array.isArray(sources)
          ? sources.flatMap((source) => {
              const url = field(source, 'url')
              return typeof url === 'string' && url.startsWith('https://')
                ? [{ url, title: String(field(source, 'title') ?? url) }]
                : []
            })
          : [],
      },
    }
  })
}

export async function fetchCompletedStepIds(user: string, steps: ProcesKorak[]) {
  if (!steps.length) return []
  const { data } = await db()
    .from('uporabnik_koraki')
    .select('korak_id,opravljeno_ob')
    .eq('uporabnik_id', user)
    .in(
      'korak_id',
      steps.map((step) => step.korak_id),
    )
    .eq('opravljeno', true)
    .throwOnError()
  return [...data].sort((a, b) => {
    const aTime = a.opravljeno_ob ?? ''
    const bTime = b.opravljeno_ob ?? ''
    return aTime.localeCompare(bTime)
  }).map((row) => row.korak_id)
}
