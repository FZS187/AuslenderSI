import { createElement } from 'react'
import { renderToStaticMarkup } from 'react-dom/server'
import { beforeEach, describe, expect, it, vi } from 'vitest'
import StepSections from '../components/StepSections'
import { fetchProcessStepDetail, fetchProcessStepOverview } from './steps'

const query = vi.hoisted(() => ({
  rpc: vi.fn().mockReturnThis(),
  throwOnError: vi.fn(),
}))
vi.mock('../lib/supabase', () => ({ supabase: query }))

const process = { id: 'procedure', group: 'NON_EU' } as const
const overview = {
  id: '1', slug: 'first', obvezen: false, naziv: 'Korak', povzetek: 'Kratko', jezik: 'sr', vrstni_red: 1,
}
const detail = { id: '1', podroben_opis: '**Novo**', sekcije: [], dokumenti: [], viri: [], jezik: 'sr' }

beforeEach(() => {
  query.rpc.mockClear()
  query.throwOnError.mockReset()
})

describe('localized guide RPCs', () => {
  it('loads only the ordered summaries and preserves optional flags and fallback language', async () => {
    query.throwOnError.mockResolvedValueOnce({ data: [overview, { ...overview, id: '2', obvezen: null }] })
    const steps = await fetchProcessStepOverview(process, 'en')
    expect(query.rpc).toHaveBeenCalledExactlyOnceWith('get_process_step_overview', {
      procedure_id: 'procedure', target_group: 'NON_EU', requested_language: 'en',
    })
    expect(steps[0]).toEqual({
      korak_id: '1', obavezan: false,
      korak: { slug: 'first', naziv: 'Korak', kratak_opis: 'Kratko', language: 'sr' },
    })
    expect(steps[1].korak_id).toBe('2')
    expect(steps[1].obavezan).toBeUndefined()
  })

  it('requests one step and maps its localized documents and sources', async () => {
    const documents = [{ slug: 'passport', requirement: 'required', condition: 'Always' }]
    const sources = [{ title: 'Info', url: 'https://example.org' }]
    query.throwOnError.mockResolvedValueOnce({ data: [{ ...detail, dokumenti: documents, viri: sources }] })
    expect(await fetchProcessStepDetail(process, '1', 'hr')).toEqual({
      detaljan_opis: '**Novo**', language: 'sr', sections: [], documents, sources,
    })
    expect(query.rpc).toHaveBeenCalledExactlyOnceWith('get_process_step_detail', {
      procedure_id: 'procedure', target_group: 'NON_EU', requested_language: 'hr', step_id: '1',
    })
  })

  it('separates cached guides by group, language, procedure and step', async () => {
    const guide = { ...process, id: 'cache' }
    query.throwOnError.mockResolvedValue({ data: [overview] })
    for (const group of ['EU', 'NON_EU'] as const) {
      for (const language of ['en', 'sr']) {
        await fetchProcessStepOverview({ ...guide, group }, language)
        await fetchProcessStepOverview({ ...guide, group }, language)
      }
    }
    expect(query.rpc).toHaveBeenCalledTimes(4)
    query.rpc.mockClear()
    query.throwOnError.mockResolvedValue({ data: [detail] })
    await fetchProcessStepDetail(guide, '1', 'en')
    await fetchProcessStepDetail(guide, '1', 'en')
    await fetchProcessStepDetail(guide, '1', 'sr')
    await fetchProcessStepDetail({ ...guide, group: 'EU' }, '1', 'en')
    await fetchProcessStepDetail({ ...guide, id: 'other' }, '1', 'en')
    query.throwOnError.mockResolvedValueOnce({ data: [{ ...detail, id: '2' }] })
    await fetchProcessStepDetail(guide, '2', 'en')
    expect(query.rpc).toHaveBeenCalledTimes(5)
  })

  it('rejects missing or mismatched details and allows retries', async () => {
    const guide = { ...process, id: 'retry' }
    query.throwOnError.mockResolvedValueOnce({ data: [] })
      .mockResolvedValueOnce({ data: [{ ...detail, id: 'other' }] })
      .mockResolvedValueOnce({ data: [detail] })
    await expect(fetchProcessStepDetail(guide, '1', 'sr')).rejects.toThrow()
    await expect(fetchProcessStepDetail(guide, '1', 'sr')).rejects.toThrow()
    await expect(fetchProcessStepDetail(guide, '1', 'sr')).resolves.toMatchObject({ language: 'sr' })
  })
})

describe('published step descriptions', () => {
  const section = { title: 'Naslov', items: ['Stavka'] }

  async function renderStep(id: string, podroben_opis: string, sekcije: unknown[]) {
    const guide = { ...process, id }
    query.throwOnError.mockResolvedValueOnce({ data: [overview] })
      .mockResolvedValueOnce({ data: [{ ...detail, podroben_opis, sekcije }] })
    const [{ korak }] = await fetchProcessStepOverview(guide, 'en')
    const step = { ...korak, ...await fetchProcessStepDetail(guide, '1', 'en') }
    return renderToStaticMarkup(createElement(StepSections, { step }))
  }

  it('renders Markdown in full if a structured section is incomplete', async () => {
    const html = await renderStep('markdown', '**Novo**', [section, { title: 'Broken' }])
    expect(html).toContain('<strong>Novo</strong>')
    expect(html).not.toContain('Stavka')
  })

  it('keeps sections when a legacy step has no Markdown', async () => {
    expect(await renderStep('legacy', '', [section])).toContain('<li>Stavka</li>')
  })
})
