import { reportFailure, type Operation } from '../lib/diagnostics'
import { useEffect, useRef, useState, type ReactNode } from 'react'
import { createPortal } from 'react-dom'
import type { Proces } from '../types/process'
import { guideLabels } from '../components/guideLabels'
import { fetchChecklist, fetchDocumentProgress, isDocumentReady, saveDocumentProgress, type DocumentItem, type DocumentProgress } from '../services/documents'
import '../documents.css'

type Language = 'sl' | 'en' | 'sr' | 'mk' | 'bs' | 'cnr'
type Props = {
  process: Proces
  language: Language
  userId: string | null
  onBack: () => void
  onRequireLogin: () => void
  onProgressChanged: () => void
}

const copy = {
  sl: { heading: 'Seznam dokumentov', back: 'Nazaj', loading: 'Nalaganje dokumentov ...', error: 'Dokumentov ni mogoče naložiti.', saveError: 'Spremembe ni mogoče shraniti.', retry: 'Poskusi znova', empty: 'Za ta postopek dokumenti še niso dodani.', prepared: 'pripravljenih', ready: 'Dokument je pripravljen', mark: 'Označi dokument kot pripravljen', details: 'Podrobnosti dokumenta', description: 'Opis dokumenta', office: 'Kje pridobiti dokument', download: 'Prenesi uradni obrazec', notAvailable: 'Za ta dokument trenutno ni povezave do obrazca.', loginTitle: 'Potrebna je prijava', loginText: 'Prijavite se, da označite pripravljene dokumente in shranite napredek.', login: 'Prijava', cancel: 'Zapri', expired: 'Dokumentu je potekla veljavnost', validUntil: 'Velja do' },
  en: { heading: 'Document checklist', back: 'Back', loading: 'Loading documents ...', error: 'Could not load documents.', saveError: 'Could not save your change.', retry: 'Try again', empty: 'No documents have been added to this procedure.', prepared: 'prepared', ready: 'Document prepared', mark: 'Mark document as prepared', details: 'Document details', description: 'About this document', office: 'Where to obtain it', download: 'Download official form', notAvailable: 'There is no form link for this document.', loginTitle: 'Log in required', loginText: 'Log in to mark documents as prepared and save your progress.', login: 'Log in', cancel: 'Close', expired: 'Document expired', validUntil: 'Valid until' },
  sr: { heading: 'Spisak dokumenata', back: 'Nazad', loading: 'Učitavanje dokumenata ...', error: 'Dokumenti nisu dostupni.', saveError: 'Promena nije sačuvana.', retry: 'Pokušaj ponovo', empty: 'Za ovaj postupak još nema dokumenata.', prepared: 'pripremljeno', ready: 'Dokument je pripremljen', mark: 'Označi da imam dokument', details: 'Detalji dokumenta', description: 'Opis dokumenta', office: 'Gde se nabavlja', download: 'Preuzmi zvanični obrazac', notAvailable: 'Za ovaj dokument nema linka do obrasca.', loginTitle: 'Potrebna je prijava', loginText: 'Prijavite se da označite dokumente koje imate i sačuvate napredak.', login: 'Prijava', cancel: 'Zatvori', expired: 'Dokument je istekao', validUntil: 'Važi do' },
  mk: { heading: 'Список на документи', back: 'Назад', loading: 'Се вчитуваат документи ...', error: 'Документите не се достапни.', saveError: 'Промената не е зачувана.', retry: 'Обиди се повторно', empty: 'Нема документи за оваа постапка.', prepared: 'подготвени', ready: 'Документот е подготвен', mark: 'Означи како подготвен', details: 'Детали за документот', description: 'Опис', office: 'Каде да се добие', download: 'Преземи образец', notAvailable: 'Нема образец за преземање.', loginTitle: 'Потребна е најава', loginText: 'Најавете се за да го зачувате напредокот.', login: 'Најава', cancel: 'Затвори', expired: 'Документот е истечен', validUntil: 'Важи до' },
  bs: { heading: 'Spisak dokumenata', back: 'Nazad', loading: 'Učitavanje dokumenata ...', error: 'Dokumenti nisu dostupni.', saveError: 'Promjena nije sačuvana.', retry: 'Pokušaj ponovo', empty: 'Za ovaj postupak nema dokumenata.', prepared: 'pripremljeno', ready: 'Dokument je pripremljen', mark: 'Označi dokument kao pripremljen', details: 'Detalji dokumenta', description: 'Opis', office: 'Gdje se pribavlja', download: 'Preuzmi službeni obrazac', notAvailable: 'Nema obrasca za preuzimanje.', loginTitle: 'Potrebna je prijava', loginText: 'Prijavite se da sačuvate napredak.', login: 'Prijava', cancel: 'Zatvori', expired: 'Dokument je istekao', validUntil: 'Važi do' },
  cnr: { heading: 'Spisak dokumenata', back: 'Nazad', loading: 'Učitavanje dokumenata ...', error: 'Dokumenti nisu dostupni.', saveError: 'Promjena nije sačuvana.', retry: 'Pokušaj ponovo', empty: 'Za ovaj postupak nema dokumenata.', prepared: 'pripremljeno', ready: 'Dokument je pripremljen', mark: 'Označi dokument kao pripremljen', details: 'Detalji dokumenta', description: 'Opis', office: 'Gdje se pribavlja', download: 'Preuzmi zvanični obrazac', notAvailable: 'Nema obrasca za preuzimanje.', loginTitle: 'Potrebna je prijava', loginText: 'Prijavite se da sačuvate napredak.', login: 'Prijava', cancel: 'Zatvori', expired: 'Dokument je istekao', validUntil: 'Važi do' },
} as const

function Icon({ name }: { name: 'doc' | 'back' | 'right' | 'check' | 'download' }) {
  const paths: Record<typeof name, ReactNode> = {
    doc: <><path d="M5 2h10l4 4v16H5zM15 2v5h5M8 11h8M8 15h8" /></>,
    back: <path d="m14 5-7 7 7 7M7 12h14" />,
    right: <path d="m9 5 7 7-7 7" />,
    check: <path d="m4 12 5 5 11-11" />,
    download: <><path d="M12 3v12m-5-5 5 5 5-5M4 17v4h16v-4" /></>,
  }
  return <svg viewBox="0 0 24 24" width="21" height="21" fill="none" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true">{paths[name]}</svg>
}

function DocumentLabels({ doc, language }: { doc: DocumentItem; language: Language }) {
  const labels = guideLabels[language]
  if (!doc.requirement && !doc.formUrl) return null
  return <span className="documents-labels">
    {doc.requirement && <span className={`documents-label--${doc.requirement}`}>{labels[doc.requirement]}</span>}
    {doc.formUrl && <span>{/\.pdf($|[?#])/i.test(doc.formUrl) ? 'PDF' : labels.download}</span>}
  </span>
}

export default function DocumentsPage({ process, language, userId, onBack, onRequireLogin, onProgressChanged }: Props) {
  const t = copy[language]
  const [documents, setDocuments] = useState<DocumentItem[]>([])
  const [progress, setProgress] = useState<Map<string, DocumentProgress>>(new Map())
  const [selectedId, setSelectedId] = useState<string | null>(null)
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState('')
  const [savingId, setSavingId] = useState<string | null>(null)
  const [loginPrompt, setLoginPrompt] = useState(false)
  const [revision, setRevision] = useState(0)
  const listScrollRef = useRef<HTMLDivElement>(null)

  // Change between the checklist and one document without reusing its scroll position.
  useEffect(() => {
    if (listScrollRef.current) listScrollRef.current.scrollTop = 0
  }, [selectedId])

  useEffect(() => {
    let active = true
    let operation: Operation = 'load documents'
    void (async () => {
      try {
        const list = await fetchChecklist(process.id, language, process.group)
        operation = 'load document progress'
        const statuses = userId ? await fetchDocumentProgress(userId, list.map(item => item.id)) : new Map<string, DocumentProgress>()
        if (!active) return
        setDocuments(list)
        setProgress(statuses)
        setError('')
      } catch (error) {
        if (!active) return
        reportFailure('DocumentsPage', operation, error)
        setError(t.error)
      } finally {
        if (active) setLoading(false)
      }
    })()
    return () => { active = false }
  }, [process.id, process.group, language, userId, revision, t.error])

  const selected = documents.find(doc => doc.id === selectedId) ?? null
  const prepared = documents.filter(doc => isDocumentReady(progress.get(doc.id))).length
  const ratio = documents.length ? Math.round(prepared / documents.length * 100) : 0

  async function toggle(doc: DocumentItem) {
    if (!userId) { setLoginPrompt(true); return }
    if (savingId) return
    setSavingId(doc.id)
    setError('')
    let operation: Operation = 'save document progress'
    try {
      const next = !progress.get(doc.id)?.prepared
      await saveDocumentProgress(userId, process.id, doc.id, next)
      // A linked step may be updated by a database trigger; refetch authoritative status.
      operation = 'load document progress'
      const latest = await fetchDocumentProgress(userId, documents.map(item => item.id))
      setProgress(latest)
      onProgressChanged()
    } catch (error) {
      reportFailure('DocumentsPage', operation, error)
      setError(t.saveError)
    } finally { setSavingId(null) }
  }

  const documentCard = (doc: DocumentItem) => {
    const status = progress.get(doc.id)
    const checked = Boolean(status?.prepared)
    return <div key={doc.id} className={`documents-card${checked ? ' documents-card--ready' : ''}`}>
      <button type="button" className="documents-card-main" onClick={() => setSelectedId(doc.id)}>
        <span className="documents-card-icon"><Icon name="doc" /></span>
        <span className="documents-card-text">
          <strong>{doc.title}</strong>
          <DocumentLabels doc={doc} language={language} />
          {doc.summary && <small>{doc.summary}</small>}
          {status?.validUntil && <small className={isDocumentReady(status) ? '' : 'documents-expired'}>{t.validUntil}: {status.validUntil}{!isDocumentReady(status) && ` · ${t.expired}`}</small>}
        </span>
        <Icon name="right" />
      </button>
      <label className="documents-card-check" title={t.mark}>
        <input type="checkbox" checked={checked} disabled={Boolean(savingId)} onChange={() => { void toggle(doc) }} aria-label={`${t.mark}: ${doc.title}`} />
        <span aria-hidden="true"><Icon name="check" /></span>
      </label>
    </div>
  }

  return <section className="documents-page">
    <div className="documents-fixed-top">
      <div className="documents-heading-row">
        <button className="documents-back" type="button" onClick={() => { if (selected) setSelectedId(null); else onBack() }}><Icon name="back" /> <span>{t.back}</span></button>
        <h1>{selected ? selected.title : t.heading}</h1>
      </div>
      {!selected && !loading && documents.length > 0 && <div className="documents-progress-group">
        <div className="documents-progress-row"><span>{prepared} / {documents.length} {t.prepared}</span><strong>{ratio}%</strong></div>
        <div className="documents-progress-track" role="progressbar" aria-valuenow={prepared} aria-valuemax={documents.length} aria-valuemin={0}><span style={{ width: `${ratio}%` }} /></div>
      </div>}
    </div>

    <div className="documents-scroll" role="region" aria-label={selected ? selected.title : t.heading} tabIndex={0} ref={listScrollRef}>
      {selected ? <div className="documents-details">
        <div className="documents-details-icon"><Icon name="doc" /></div>
        <label className="documents-detail-check"><input type="checkbox" checked={Boolean(progress.get(selected.id)?.prepared)} disabled={Boolean(savingId)} onChange={() => { void toggle(selected) }} /> <span>{t.ready}</span></label>
        <DocumentLabels doc={selected} language={language} />
        {selected.conditions.map(condition => <p key={condition} className="documents-condition">{condition}</p>)}
        {selected.summary && <p className="documents-details-summary">{selected.summary}</p>}
        {selected.description && <section><h2>{t.description}</h2><p>{selected.description}</p></section>}
        {selected.office && <section><h2>{t.office}</h2><p>{selected.office}</p></section>}
        {selected.formUrl ? <a className="documents-download" href={selected.formUrl} target="_blank" rel="noopener noreferrer"><Icon name="download" /> {t.download}</a> : <p className="documents-no-form">{t.notAvailable}</p>}
      </div> : loading ? <p className="documents-state" role="status">{t.loading}</p>
        : error && !documents.length ? <button className="home-action" type="button" onClick={() => { setLoading(true); setRevision(value => value + 1) }}>{t.retry}</button>
        : documents.length ? <div className="documents-list">{documents.map(documentCard)}</div>
        : <p className="documents-state">{t.empty}</p>}
      {error && <p className="documents-error" role="alert">{error}</p>}
    </div>
    {loginPrompt && createPortal(<div className="documents-login-cover" onClick={() => setLoginPrompt(false)}><div className="documents-login-prompt" role="dialog" aria-label={t.loginTitle} onClick={e => e.stopPropagation()}><h2>{t.loginTitle}</h2><p>{t.loginText}</p><div className="documents-login-actions"><button type="button" onClick={() => setLoginPrompt(false)}>{t.cancel}</button><button type="button" onClick={onRequireLogin}>{t.login}</button></div></div></div>, document.querySelector('.home-shell') ?? document.body)}
  </section>
}
