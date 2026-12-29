import { useEffect, useState } from 'react'
import { reportFailure } from '../lib/diagnostics'
import { fetchDocumentProgress, type DocumentProgress } from '../services/documents'

type Marks = Map<string, DocumentProgress>
type Documents = readonly { id: string }[]
const empty: Marks = new Map()

export function useDocumentProgress(
  screen: 'DocumentsPage' | 'StepDocuments',
  documents: Documents,
  userId: string | null,
  progressRevision: number,
) {
  const [retry, setRetry] = useState(0)
  const [result, setResult] = useState<{
    userId: string
    documents: Documents
    progressRevision: number
    retry: number
    failed: boolean
    marks: Marks | null
  }>()

  useEffect(() => {
    if (!userId || !documents.length) return
    let active = true
    const request = { userId, documents, progressRevision, retry }
    void fetchDocumentProgress(userId, documents.map(doc => doc.id)).then(marks => {
      if (active) setResult({ ...request, marks, failed: false })
    }).catch(error => {
      if (!active) return
      reportFailure(screen, 'load document progress', error)
      setResult(previous => ({
        ...request,
        failed: true,
        marks: previous?.userId === userId && previous.documents === documents ? previous.marks : null,
      }))
    })
    return () => { active = false }
  }, [screen, documents, userId, progressRevision, retry])

  // Hide the previous account's marks immediately, before effects run.
  const current = result && result.userId === userId && result.documents === documents ? result : undefined
  const pending = Boolean(userId && documents.length && (current?.progressRevision !== progressRevision || current.retry !== retry))
  return {
    progress: current?.marks ?? empty,
    pending,
    loading: pending && !current?.marks,
    failed: !pending && Boolean(current?.failed),
    refresh: () => setRetry(value => value + 1),
    markSaved(id: string, prepared: boolean) {
      if (!current?.marks) return
      const validUntil = current.marks.get(id)?.validUntil ?? null
      const marks = new Map(current.marks).set(id, { prepared, validUntil })
      setResult(previous => previous === current ? { ...current, marks } : previous)
    },
  }
}
