import type { Proces } from '../types/process'
import type { StepDetail, StepOverview, Topic } from '../types/step'
import type { Json } from '../types/supabase'
import { db, field } from './common'
import { cachedGuide } from './guideCache'

type GuideProcess = Pick<Proces, 'id' | 'group'>

export function fetchProcessStepOverview(process: GuideProcess, language: string): Promise<StepOverview[]> {
  return cachedGuide(['overview', process.id, process.group, language], async () => {
    const { data } = await db().rpc('get_process_step_overview', {
      procedure_id: process.id,
      target_group: process.group,
      requested_language: language,
    }).throwOnError()
    return data.map(row => ({
      korak_id: row.id,
      obavezan: row.obvezen ?? undefined,
      korak: {
        slug: row.slug,
        naziv: row.naziv,
        kratak_opis: row.povzetek,
        language: row.jezik,
      },
    }))
  })
}

function parseSections(sections: Json): Topic[] {
  if (!Array.isArray(sections)) return []
  const topics = sections.flatMap<Topic>(section => {
    const title = field(section, 'title')
    if (typeof title !== 'string' || !title.trim()) return []
    const items = field(section, 'items')
    if (Array.isArray(items) && items.length &&
        items.every((item): item is string => typeof item === 'string' && Boolean(item.trim()))) {
      return [{ title, items }]
    }
    const markdown = field(section, 'markdown')
    return typeof markdown === 'string' && markdown.trim() ? [{ title, markdown }] : []
  })
  // Fall back to the full Markdown if structured sections would omit instructions.
  return sections.length === topics.length ? topics : []
}

export function fetchProcessStepDetail(
  process: GuideProcess,
  stepId: string,
  language: string,
): Promise<StepDetail> {
  return cachedGuide(['detail', process.id, process.group, language, stepId], async () => {
    const { data } = await db().rpc('get_process_step_detail', {
      procedure_id: process.id,
      step_id: stepId,
      target_group: process.group,
      requested_language: language,
    }).throwOnError()
    const [row] = data
    if (data.length !== 1 || row.id !== stepId) throw new Error('Expected details for the requested step')
    return {
      detaljan_opis: row.podroben_opis,
      language: row.jezik,
      sections: parseSections(row.sekcije),
      documents: Array.isArray(row.dokumenti) ? row.dokumenti.flatMap(document => {
        const slug = field(document, 'slug')
        const requirement = field(document, 'requirement')
        const condition = field(document, 'condition')
        return typeof slug === 'string' && typeof requirement === 'string'
          ? [{ slug, requirement, condition: typeof condition === 'string' ? condition : '' }]
          : []
      }) : [],
      sources: Array.isArray(row.viri) ? row.viri.flatMap(source => {
        const url = field(source, 'url')
        return typeof url === 'string' && url.startsWith('https://')
          ? [{ url, title: String(field(source, 'title') ?? url) }]
          : []
      }) : [],
    }
  })
}

export async function fetchCompletedStepIds(user: string, steps: StepOverview[]) {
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
