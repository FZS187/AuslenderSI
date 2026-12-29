import { reportFailure, type Operation } from '../lib/diagnostics'
import { useEffect, useState } from 'react'
import { fetchDocumentProgress, fetchStepDocuments, saveDocumentProgress } from '../services/documents'
import type { ProcesKorak } from '../types/step'
import { guideLabels } from './guideLabels'

type Props = {
  row: ProcesKorak
  processId: string
  userId: string | null
  language: keyof typeof guideLabels
  text: { documents: string; loading: string; error: string }
  busy: boolean
  onLogin: () => void
  onSaving: (id: string | null) => void
  onProgress: () => Promise<void>
}

export default function StepDocuments({ row, processId, userId, language, text, busy, onLogin, onSaving, onProgress }: Props) {
  const labels = guideLabels[language]
  const [items, setItems] = useState<Awaited<ReturnType<typeof fetchStepDocuments>>>([])
  const [checked, setChecked] = useState(new Set<string>())
  const [state, setState] = useState<'loading' | 'ready' | 'error'>('loading')
  const [revision, setRevision] = useState(0)
  const [saveError, setSaveError] = useState(false)

  useEffect(() => {
    let active = true
    let operation: Operation = 'load documents'
    async function load() {
      const docs = await fetchStepDocuments(processId, row.korak_id, language, row.korak.documents)
      operation = 'load document progress'
      const progress = userId ? await fetchDocumentProgress(userId, docs.map(doc => doc.id)) : null
      if (!active) return
      setItems(docs)
      setChecked(new Set(docs.filter(doc => progress?.get(doc.id)?.prepared).map(doc => doc.id)))
      setState('ready')
    }
    void load().catch(error => {
      if (!active) return
      reportFailure('StepDocuments', operation, error)
      setState('error')
    })
    return () => { active = false }
  }, [processId, row, userId, language, revision])

  async function toggle(id: string) {
    if (!userId) return onLogin()
    if (busy) return
    const next = new Set(checked)
    if (next.has(id)) next.delete(id)
    else next.add(id)
    onSaving(id)
    setSaveError(false)
    let operation: Operation = 'save document progress'
    try {
      await saveDocumentProgress(userId, processId, id, next.has(id))
      setChecked(next)
      operation = 'load step progress'
      await onProgress()
    } catch (error) {
      reportFailure('StepDocuments', operation, error)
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
    {items.map(item => <div className="step-doc" key={item.id}>
      <label>
        <input type="checkbox" checked={checked.has(item.id)} disabled={busy} onChange={() => void toggle(item.id)} />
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
