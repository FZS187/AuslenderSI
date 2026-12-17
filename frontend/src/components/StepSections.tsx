import Markdown from 'react-markdown'
import type { ProcesKorak } from '../types/step'
import { safeFormUrl } from '../services/documents'

function MarkdownContent({ value }: { value: string }) {
  return <div className="guide-markdown">
    <Markdown skipHtml components={{
      a: ({ href, children }) => {
        const url = safeFormUrl(href ?? null)
        return url ? <a href={url} target="_blank" rel="noopener noreferrer">{children}</a> : <>{children}</>
      },
      img: ({ alt }) => <>{alt}</>,
    }}>{value}</Markdown>
  </div>
}

export default function StepSections({ step }: { step: ProcesKorak['korak'] }) {
  if (!step.sections.length) {
    return step.detaljan_opis && step.detaljan_opis !== step.kratak_opis
      ? <MarkdownContent value={step.detaljan_opis} /> : null
  }
  return <div className="guide-topics">
    {step.sections.map((topic, index) => 'items' in topic
      ? <section key={index} className="guide-markdown">
          <h3>{topic.title}</h3>
          <ul>{topic.items.map((item, itemIndex) => <li key={itemIndex}>{item}</li>)}</ul>
        </section>
      : <details key={index}>
          <summary>{topic.title}</summary>
          <MarkdownContent value={topic.markdown} />
        </details>)}
  </div>
}
