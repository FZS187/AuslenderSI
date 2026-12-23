import { createElement } from 'react'
import { renderToStaticMarkup } from 'react-dom/server'
import { describe, expect, it, vi } from 'vitest'
import StepSections from '../components/StepSections'
import type { Json } from '../types/supabase'
import { fetchProcessSteps } from './steps'

const query = vi.hoisted(() => ({
  from: vi.fn().mockReturnThis(),
  select: vi.fn().mockReturnThis(),
  eq: vi.fn().mockReturnThis(),
  in: vi.fn().mockReturnThis(),
  order: vi.fn().mockReturnThis(),
  throwOnError: vi.fn(),
}))
vi.mock('../lib/supabase', () => ({ supabase: query }))

async function renderStep(opis: Json, details?: Json, lang = 'sr') {
  const row = { id: '1', naziv: { sr: 'Korak' }, opis, podroben_opis: details }
  query.throwOnError.mockResolvedValueOnce({ data: [row] })
  const [{ korak }] = await fetchProcessSteps({ id: '1', group: 'NON_EU' }, lang)
  return { ...korak, html: renderToStaticMarkup(createElement(StepSections, { step: korak })) }
}

describe('published step descriptions', () => {
  const meta = { summary: { sr: 'Kratko' }, sections: { sr: [{ title: 'Naslov', items: ['Stavka'] }] } }

  it('renders newer instructions instead of outdated sections', async () => {
    const step = await renderStep({ sr: 'Staro', _meta: meta }, { sr: '**Novo**' })
    expect(step.kratak_opis).toBe('Kratko')
    expect(step.html).toContain('<strong>Novo</strong>')
    expect(step.html).not.toContain('Stavka')
  })

  it('keeps sections when a legacy step has no Markdown', async () => {
    const step = await renderStep({ _meta: meta }, undefined, 'en')
    expect(step.language).toBe('sr')
    expect(step.html).toContain('<li>Stavka</li>')
  })

  it('uses the language of the instructions when the requested summary is missing', async () => {
    const summary = { sl: 'Povzetek', sr: 'Kratko' }
    const step = await renderStep({ sr: 'Detaljno', _meta: { summary } }, {}, 'en')
    expect(step.language).toBe('sr')
    expect(step.kratak_opis).toBe('Kratko')
    expect(step.html).toContain('Detaljno')
  })
})
