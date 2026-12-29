// Verifies expandable short guides and their Markdown fallbacks.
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
  it('keeps structured topics collapsed by default and preserves topic and bullet order', () => {
    const html = renderToStaticMarkup(<StepSections step={{
      ...step, sections: [
        { title: 'Priprema', items: ['Popuni obrazac.', 'Pripremi priloge.'] },
        { title: 'Predaja', items: ['Predaj zahtev.'] },
      ],
    }} />)
    const topics = html.match(/<details>.*?<\/details>/g) ?? []
    expect(topics).toHaveLength(2)
    expect(topics[0]).toContain('<details><summary>Priprema</summary>')
    expect(topics[0]).toContain('<ul><li>Popuni obrazac.</li><li>Pripremi priloge.</li></ul>')
    expect(topics[1]).toContain('<details><summary>Predaja</summary>')
    expect(topics[1]).toContain('<ul><li>Predaj zahtev.</li></ul>')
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
