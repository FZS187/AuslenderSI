// Verifies visible short guides and their Markdown fallbacks.
// Covers the frontend rendering of step content imported into Supabase.

import { renderToStaticMarkup } from 'react-dom/server'
import { describe, expect, it } from 'vitest'
import StepSections from './StepSections'
import type { ProcesKorak } from '../types/step'

const step: ProcesKorak['korak'] = {
  slug: 'prepare',
  naziv: 'Pripremi zahtev',
  kratak_opis: 'Pripremi dokumente.',
  detaljan_opis: '## Priprema\n\n- Popuni obrazac.',
  language: 'sr',
  sections: [],
  documents: [],
  sources: [],
}

describe('StepSections', () => {
  it('shows structured bullets without collapsing them', () => {
    const html = renderToStaticMarkup(<StepSections step={{
      ...step, sections: [{ title: 'Priprema', items: ['Popuni obrazac.', 'Pripremi priloge.'] }],
    }} />)
    expect(html).toContain('<h3>Priprema</h3>')
    expect(html).toContain('<ul><li>Popuni obrazac.</li><li>Pripremi priloge.</li></ul>')
    expect(html).not.toContain('<details')
  })

  it('keeps older Markdown topics expandable', () => {
    const html = renderToStaticMarkup(<StepSections step={{
      ...step, sections: [{ title: 'Priprema', markdown: '- **Popuni obrazac.**' }],
    }} />)
    expect(html).toContain('<details><summary>Priprema</summary>')
    expect(html).toContain('<li><strong>Popuni obrazac.</strong></li>')
  })

  it('renders the full Markdown fallback when sections are missing', () => {
    const html = renderToStaticMarkup(<StepSections step={step} />)
    expect(html).toContain('<h2>Priprema</h2>')
    expect(html).toContain('<li>Popuni obrazac.</li>')
  })
})
