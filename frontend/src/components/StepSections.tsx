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
    {step.sections.map((topic, index) => (
      <details key={index}>
        <summary>{topic.title}</summary>
        {'items' in topic
          ? <div className="guide-markdown">
              <ul>{topic.items.map((item, itemIndex) => <li key={itemIndex}>{item}</li>)}</ul>
            </div>
          : <MarkdownContent value={topic.markdown} />}
      </details>
    ))}
  </div>
}
