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
    {step.sections.map(({ title, markdown }, index) =>
      <details key={index}>
        <summary>{title}</summary>
        <MarkdownContent value={markdown} />
      </details>
    )}
  </div>
}
