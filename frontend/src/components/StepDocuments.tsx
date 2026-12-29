import { reportFailure } from '../lib/diagnostics'
import { useEffect, useState } from 'react'
import { useDocumentProgress } from '../hooks/useDocumentProgress'
import { fetchStepDocuments, saveDocumentProgress } from '../services/documents'
import type { Group } from '../types/process'
import type { ProcesKorak } from '../types/step'
import { guideLabels } from './guideLabels'

type Props = {
  row: ProcesKorak
  processId: string
  group: Group
  progressRevision: number
  userId: string | null
  language: keyof typeof guideLabels
  text: { documents: string; loading: string; error: string }
  busy: boolean
  onLogin: () => void
  onSaving: (id: string | null) => void
  onProgressChanged: () => void
}

export default function StepDocuments({ row, processId, group, progressRevision, userId, language, text, busy, onLogin, onSaving, onProgressChanged }: Props) {
  const labels = guideLabels[language]
  const [items, setItems] = useState<Awaited<ReturnType<typeof fetchStepDocuments>>>([])
  const { progress, pending, loading, failed, refresh, markSaved } = useDocumentProgress('StepDocuments', items, userId, progressRevision)
  const [state, setState] = useState<'loading' | 'ready' | 'error'>('loading')
  const [revision, setRevision] = useState(0)
  const [saveError, setSaveError] = useState(false)

  useEffect(() => {
    let active = true
    void fetchStepDocuments(processId, row.korak_id, language, row.korak.documents, group).then(docs => {
      if (!active) return
      setItems(docs)
      setState('ready')
    }).catch(error => {
      if (!active) return
      reportFailure('StepDocuments', 'load documents', error)
      setState('error')
    })
    return () => { active = false }
  }, [processId, row.korak_id, row.korak.documents, group, language, revision])

  async function toggle(id: string) {
    if (!userId) return onLogin()
    if (busy || pending || failed) return
    const next = !progress.get(id)?.prepared
    onSaving(id)
    setSaveError(false)
    try {
      await saveDocumentProgress(userId, processId, id, next)
      markSaved(id, next)
      onProgressChanged()
    } catch (error) {
      reportFailure('StepDocuments', 'save document progress', error)
      setSaveError(true)
    } finally {
      onSaving(null)
    }
  }

  if (state === 'loading') return <p role="status">{text.loading}</p>
  if (state === 'error') return <p role="alert">{labels.failure} <button type="button" className="home-action"
    onClick={() => { setState('loading'); setRevision(n => n + 1) }}>{labels.retry}</button></p>
  if (!items.length) return null
  return <section className="step-docs">
    <h3>{text.documents}</h3>
    {loading && <p role="status">{text.loading}</p>}
    {failed && <p role="alert">{labels.failure} <button type="button" className="home-action" onClick={refresh}>{labels.retry}</button></p>}
    {items.map(item => <div className="step-doc" key={item.id}>
      <label>
        <input type="checkbox" checked={Boolean(progress.get(item.id)?.prepared)} disabled={busy || pending || failed} onChange={() => void toggle(item.id)} />
        <span>{item.title}</span>
      </label>
      {item.result && <small>{labels.result}</small>}
      {item.required && <small className="step-doc-required">{labels.required}</small>}
      {!item.required && (!item.result || item.condition) && <small>{item.optional ? labels.optional : labels.conditional}</small>}
      {item.condition && <p>{item.condition}</p>}
      {item.url && <a className="step-download" href={item.url} target="_blank" rel="noopener noreferrer">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" aria-hidden="true"><path d="M12 3v12m-5-5 5 5 5-5M4 16v5h16v-5"/></svg>
        {labels.download}{/\.pdf($|[?#])/i.test(item.url) && ' (PDF)'}
      </a>}
    </div>)}
    {saveError && <p role="alert" className="process-error">{text.error}</p>}
  </section>
}
