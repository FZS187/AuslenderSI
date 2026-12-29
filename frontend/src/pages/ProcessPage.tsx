import { reportFailure } from '../lib/diagnostics'
import { lazy, Suspense, useEffect, useLayoutEffect, useRef, useState, type ReactNode } from 'react'
import StepDialog from '../components/StepDialog'
import { guideLabels } from '../components/guideLabels'
import StepDocuments from '../components/StepDocuments'
import type { Proces } from '../types/process'
import type { ProcesKorak, StepOverview, StepDetail } from '../types/step'
import { fetchCompletedStepIds, fetchProcessStepDetail, fetchProcessStepOverview } from '../services/steps'
import { saveStepCompletion } from '../services/processes'
import '../process.css'

const StepSections = lazy(() => import('../components/StepSections'))

type Language = 'sl' | 'en' | 'sr' | 'mk' | 'bs' | 'cnr'
type AccessMode = 'guest' | 'authenticated'

type Props = {
  userId: string | null
  process: Proces
  language: Language
  access: AccessMode
  onBack: () => void
  progressRevision: number
  onProgressChanged: () => void
  onDocuments: () => void
  onRequireLogin: () => void
}

const loadErrors = {
  sl: 'Korakov ni bilo mogoče naložiti.',
  en: 'Unable to load step information.',
  sr: 'Nije moguće učitati podatke o koraku.',
  bs: 'Nije moguće učitati podatke o koraku.',
  cnr: 'Nije moguće učitati podatke o koraku.',
  mk: 'Не може да се вчитаат податоците за чекорот.',
}

const translations = {
  sl: { back: 'Nazaj', documents: 'Seznam dokumentov', step: 'korak', required: 'Obvezen korak',
    completed: 'Opravljeno', checkbox: 'Korak je opravljen', markDone: 'Označi kot opravljeno', markUndone: 'Označi kot nedokončano',
    detail: 'Podrobnosti koraka', close: 'Zapri', login: 'Prijava', guest: 'Samo prijavljeni uporabniki lahko označijo korak kot opravljen in shranijo napredek.', guestTitle: 'Potrebna je prijava',
    loading: 'Nalaganje korakov ...', empty: 'Korakov trenutno ni mogoče prikazati.',
    saving: 'Shranjevanje ...', error: 'Napredka ni bilo mogoče shraniti.', progressError: 'Napredka ni mogoče naložiti.' },
  en: { back: 'Back', documents: 'Documents', step: 'step', required: 'Required step',
    completed: 'Completed', checkbox: 'Step completed', markDone: 'Mark as completed', markUndone: 'Mark as unfinished',
    detail: 'Step details', close: 'Close', login: 'Log in', guest: 'Only signed-in users can mark steps as completed and save their progress.', guestTitle: 'Sign in required',
    loading: 'Loading steps ...', empty: 'Steps are not available.',
    saving: 'Saving ...', error: 'Unable to save progress.', progressError: 'Unable to load progress.' },
  sr: { back: 'Nazad', documents: 'Spisak dokumenata', step: 'korak', required: 'Obavezan korak',
    completed: 'Završeno', checkbox: 'Korak je završen', markDone: 'Označi kao završeno', markUndone: 'Označi kao nezavršeno',
    detail: 'Detalji koraka', close: 'Zatvori', login: 'Prijava', guest: 'Samo prijavljeni korisnici mogu označiti korak kao završen i sačuvati napredak.', guestTitle: 'Potrebna je prijava',
    loading: 'Učitavanje koraka ...', empty: 'Koraci trenutno nisu dostupni.',
    saving: 'Čuvanje ...', error: 'Napredak nije moguće sačuvati.', progressError: 'Napredak nije moguće učitati.' },
  mk: { back: 'Назад', documents: 'Список на документи', step: 'чекор', required: 'Задолжителен чекор',
    completed: 'Завршено', checkbox: 'Чекорот е завршен', markDone: 'Означи како завршено', markUndone: 'Означи како незавршено',
    detail: 'Детали за чекорот', close: 'Затвори', login: 'Најава', guest: 'Само најавени корисници можат да означат завршен чекор и да го зачуваат напредокот.', guestTitle: 'Потребна е најава',
    loading: 'Се вчитуваат чекорите ...', empty: 'Чекорите не се достапни.',
    saving: 'Зачувување ...', error: 'Не може да се зачува напредокот.', progressError: 'Не може да се вчита напредокот.' },
  bs: { back: 'Nazad', documents: 'Spisak dokumenata', step: 'korak', required: 'Obavezan korak',
    completed: 'Završeno', checkbox: 'Korak je završen', markDone: 'Označi kao završeno', markUndone: 'Označi kao nezavršeno',
    detail: 'Detalji koraka', close: 'Zatvori', login: 'Prijava', guest: 'Samo prijavljeni korisnici mogu označiti korak kao završen i sačuvati napredak.', guestTitle: 'Potrebna je prijava',
    loading: 'Učitavanje koraka ...', empty: 'Koraci trenutno nisu dostupni.',
    saving: 'Čuvanje ...', error: 'Napredak nije moguće sačuvati.', progressError: 'Napredak nije moguće učitati.' },
  cnr: { back: 'Nazad', documents: 'Spisak dokumenata', step: 'korak', required: 'Obavezan korak',
    completed: 'Završeno', checkbox: 'Korak je završen', markDone: 'Označi kao završeno', markUndone: 'Označi kao nezavršeno',
    detail: 'Detalji koraka', close: 'Zatvori', login: 'Prijava', guest: 'Samo prijavljeni korisnici mogu označiti korak kao završen i sačuvati napredak.', guestTitle: 'Potrebna je prijava',
    loading: 'Učitavanje koraka ...', empty: 'Koraci trenutno nisu dostupni.',
    saving: 'Čuvanje ...', error: 'Napredak nije moguće sačuvati.', progressError: 'Napredak nije moguće učitati.' },
} as const

function Glyph({ name, size = 22 }: { name: string; size?: number }) {
  const paths: Record<string, ReactNode> = {
    permit: <><rect x="3" y="5" width="18" height="15" rx="2" /><circle cx="9" cy="11" r="2" /><path d="M6 17c0-2 2-3 3-3s3 1 3 3M14 10h4M14 14h4" /></>,
    search: <><circle cx="10" cy="10" r="6" /><path d="m15 15 6 6" /></>,
    paper: <><path d="M5 2h10l4 4v16H5zM15 2v5h5M8 12h8M8 16h8" /></>,
    calendar: <><rect x="3" y="5" width="18" height="16" rx="2" /><path d="M7 3v4M17 3v4M3 10h18M8 15h3" /></>,
    card: <><rect x="3" y="5" width="18" height="15" rx="3" /><path d="M3 11h18M7 16h5" /></>,
    flag: <><path d="M5 21V3m0 1 6-2 7 3-7 4-6-2" /></>,
    doc: <><path d="M5 2h10l4 4v16H5zM15 2v5h5M8 11h8M8 15h8" /></>,
    back: <path d="m14 5-7 7 7 7M7 12h14" />,
    check: <path d="m5 12 4 4L19 6" />,
    close: <path d="M5 5 19 19M19 5 5 19" />,
    arrow: <path d="m9 5 7 7-7 7" />,
  }
  return <svg viewBox="0 0 24 24" width={size} height={size} fill="none" stroke="currentColor" strokeWidth="1.7" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true">{paths[name] ?? paths.paper}</svg>
}

function stepIcon(step: StepOverview, index: number): string {
  const token = `${step.korak.slug} ${step.korak.naziv}`.toLowerCase()
  if (token.includes('bank') || token.includes('racun') || token.includes('taks') || token.includes('plač')) return 'card'
  if (token.includes('vlog') || token.includes('oddaj') || token.includes('termin')) return 'calendar'
  if (token.includes('odloč') || token.includes('odloc') || token.includes('prevzem') || token.includes('kartic')) return 'flag'
  if (token.includes('pogo') || token.includes('preveri')) return 'search'
  return index % 2 === 0 ? 'paper' : 'doc'
}

export default function ProcessPage({ process, language, access, onBack, onDocuments, onRequireLogin, userId, progressRevision, onProgressChanged }: Props) {
  const text = translations[language]
  const [steps, setSteps] = useState<StepOverview[]>([])
  const [completedIds, setCompletedIds] = useState<string[]>([])
  const [overviewState, setOverviewState] = useState<'loading' | 'error' | 'ready'>('loading')
  const [overviewAttempt, setOverviewAttempt] = useState(0)
  const [progressAttempt, setProgressAttempt] = useState(0)
  const [progress, setProgress] = useState<{ revision: number; attempt: number; failed: boolean }>()
  const progressPending = steps.length > 0 && Boolean(userId) && (progress?.revision !== progressRevision || progress.attempt !== progressAttempt)
  const progressFailed = !progressPending && progress?.failed

  const [selectedId, setSelectedId] = useState<string | null>(null)
  const [loginNoticeOpen, setLoginNoticeOpen] = useState(false)
  const [savingId, setSavingId] = useState<string | null>(null)
  const disabled = savingId !== null || Boolean(progressPending || progressFailed)
  const [error, setError] = useState('')
  const { id, group } = process
  const rowNodes = useRef(new Map<string, HTMLDivElement>())
  const beforeMove = useRef(new Map<string, DOMRect>())

  useEffect(() => {
    let active = true
    void fetchProcessStepOverview({ id, group }, language).then(rows => {
      if (!active) return
      setSteps(rows)
      setOverviewState('ready')
    }).catch(error => {
      if (!active) return
      reportFailure('ProcessPage', 'load steps', error)
      setOverviewState('error')
    })
    return () => { active = false }
  }, [id, group, language, overviewAttempt])

  useEffect(() => {
    if (!userId || !steps.length) return
    let active = true
    const request = { revision: progressRevision, attempt: progressAttempt }
    void fetchCompletedStepIds(userId, steps).then(ids => {
      if (!active) return
      setCompletedIds(ids)
      setProgress({ ...request, failed: false })
    }).catch(error => {
      if (!active) return
      reportFailure('ProcessPage', 'load step progress', error)
      setProgress({ ...request, failed: true })
    })
    return () => { active = false }
  }, [userId, steps, progressRevision, progressAttempt])

  const progressAlert = progressFailed && <p role="alert" className="process-error">{text.progressError}{' '}
    <button type="button" className="home-action" onClick={() => setProgressAttempt(n => n + 1)}>
      {guideLabels[language].retry}
    </button>
  </p>
  const fallback = [...new Set(steps.map(row => row.korak.language).filter(code => code !== language))]
  const names = fallback.length ? new Intl.DisplayNames([language === 'cnr' ? 'sr-Latn' : language], { type: 'language' }) : null
  const selectedStep = steps.find((row) => row.korak_id === selectedId) ?? null
  // Completed steps first, in their completion order. Unfinished retain database vrstni_red.
  // Only the visual order changes: the stored progress and process steps are untouched.
  const completedOrder = new Map(completedIds.map((id, index) => [id, index]))
  const orderedSteps = [...steps].sort((a, b) => {
    const aOrder = completedOrder.get(a.korak_id)
    const bOrder = completedOrder.get(b.korak_id)
    if (aOrder !== undefined && bOrder !== undefined) return aOrder - bOrder
    if (aOrder !== undefined) return -1
    if (bOrder !== undefined) return 1
    return 0
  })
  const nextUnfinished = orderedSteps.findIndex((row) => !completedIds.includes(row.korak_id))
  useLayoutEffect(() => {
    if (!beforeMove.current.size) return
    if (!window.matchMedia('(prefers-reduced-motion: reduce)').matches) {
      rowNodes.current.forEach((element, id) => {
        const before = beforeMove.current.get(id)
        if (!before) return
        const after = element.getBoundingClientRect()
        const offset = before.top - after.top
        if (Math.abs(offset) > 1) element.animate(
          [{ transform: `translateY(${offset}px)` }, { transform: 'translateY(0)' }],
          { duration: 520, easing: 'cubic-bezier(.2,.8,.2,1)' },
        )
      })
    }
    beforeMove.current.clear()
  }, [completedIds])
  const isComplete = (id: string) => completedIds.includes(id)

  async function toggleCompletion(row: StepOverview) {
    if (access === 'guest') { setLoginNoticeOpen(true); return }
    if (disabled) return
    if (!userId) { setError(text.error); return }
    const next = !isComplete(row.korak_id)
    setError('')
    setSavingId(row.korak_id)
    try {
      await saveStepCompletion(userId, process.id, row.korak_id, next)
      onProgressChanged()
      beforeMove.current = new Map(Array.from(rowNodes.current, ([id, element]) => [id, element.getBoundingClientRect()]))
      setCompletedIds((previous) => next
        ? [...previous, row.korak_id]
        : previous.filter((id) => id !== row.korak_id))
    } catch (error) {
      reportFailure('ProcessPage', 'save step progress', error)
      setError(text.error)
    } finally {
      setSavingId(null)
    }
  }

  return <section className="process-detail" aria-label={process.naziv}>
    <div className="process-fixed-top">
      <div className="process-detail-title-row">
        <button type="button" className="process-back" onClick={onBack} aria-label={text.back}><Glyph name="back" /></button>
        <h1 className="process-title">{process.naziv}</h1>
      </div>

      <button className="process-documents-cta" type="button" onClick={onDocuments}>
        <span className="process-documents-cta-icon"><Glyph name="doc" size={22} /></span>
        <span>{text.documents}</span>
        <Glyph name="arrow" size={22} />
      </button>
    </div>

    <div className="process-steps-scroll" role="region" aria-label={text.detail} tabIndex={0}>
    {names && <p className="guide-notice">{guideLabels[language].notice} · {fallback.map(code => names.of(code)).join(', ')}</p>}
    {!selectedStep && progressAlert}
    {overviewState === 'error' ? <p className="process-error" role="alert">{loadErrors[language]}{' '}
      <button type="button" className="home-action" onClick={() => {
        setOverviewState('loading')
        setOverviewAttempt(n => n + 1)
      }}>{guideLabels[language].retry}</button>
    </p> : overviewState === 'loading' || (progressPending && !progress) ? <p className="process-loading" role="status">{text.loading}</p>
      : steps.length === 0 ? <p className="process-loading">{text.empty}</p>
        : <div className="process-roadmap" aria-label={text.detail}>
          {orderedSteps.map((row, index) => {
            const done = isComplete(row.korak_id)
            const current = !done && nextUnfinished === index
            const status = done ? 'done' : current ? 'current' : 'pending'
            return <div ref={node => { if (node) rowNodes.current.set(row.korak_id, node); else rowNodes.current.delete(row.korak_id) }} key={`${process.id}-${row.korak_id}`} className={`process-roadmap-row process-roadmap-row--${index % 2 === 0 ? 'right' : 'left'}`}>
              {index < steps.length - 1 && <svg className={`process-roadmap-connector${done && isComplete(orderedSteps[index + 1].korak_id) ? ' process-roadmap-connector--done' : ''}`} viewBox="0 0 100 70" preserveAspectRatio="none" aria-hidden="true">
                <path d={index % 2 === 0 ? 'M78 0 C85 35 23 25 22 70' : 'M22 0 C15 35 77 25 78 70'} />
              </svg>}
              <div className={`process-step process-step--${status}`}>
                <button type="button" className="process-step-open"
                  onClick={() => setSelectedId(row.korak_id)}
                  aria-haspopup="dialog" aria-label={row.korak.naziv}>
                  <span className="process-step-symbol"><Glyph name={stepIcon(row, index)} size={26} /></span>
                  <span className="process-step-text"><strong>{row.korak.naziv}</strong></span>
                </button>
                <button type="button" className="process-step-toggle"
                  aria-pressed={done}
                  aria-label={`${done ? text.markUndone : text.markDone}: ${row.korak.naziv}`}
                  disabled={disabled}
                  onClick={() => { void toggleCompletion(row) }}>
                  <span className="process-step-status">{done ? <Glyph name="check" size={16} /> : null}</span>
                </button>
              </div>
            </div>
          })}
        </div>}

    {!selectedStep && error && <p role="alert" className="process-error">{error}</p>}
    </div>

    {selectedStep && <StepDialog title={selectedStep.korak.naziv} close={text.close}
      onDismiss={() => setSelectedId(null)}
      footer={<>
        {progressAlert}
        {error && <p role="alert" className="process-error">{error}</p>}
        <button type="button" className="process-modal-action" disabled={disabled}
          aria-pressed={isComplete(selectedStep.korak_id)} onClick={() => void toggleCompletion(selectedStep)}>
          <Glyph name="check" size={19} />
          {savingId ? text.saving : isComplete(selectedStep.korak_id) ? text.markUndone : text.markDone}
        </button>
      </>}>
      <div lang={selectedStep.korak.language}>
        {selectedStep.korak.kratak_opis && <p className="step-summary">{selectedStep.korak.kratak_opis}</p>}
        {selectedStep.obavezan && <span className="process-required-tag" lang={language}>{text.required}</span>}
      </div>
      <StepContent key={selectedStep.korak_id} overview={selectedStep} process={process} language={language}>
        {row => <>
          <Suspense fallback={<p role="status">{text.loading}</p>}>
            <div lang={row.korak.language}><StepSections step={row.korak} /></div>
          </Suspense>
          <StepDocuments progressRevision={progressRevision} group={group} onProgressChanged={onProgressChanged}
            row={row} processId={process.id} language={language} userId={userId} text={text}
            busy={savingId !== null} onSaving={setSavingId} onLogin={() => setLoginNoticeOpen(true)} />
          {row.korak.sources.length > 0 && <section className="step-sources">
            <h3>{guideLabels[language].sources}</h3>
            {row.korak.sources.map(source =>
              <a key={source.url} href={source.url} rel="noopener noreferrer" target="_blank">{source.title} ↗</a>)}
          </section>}
        </>}
      </StepContent>
    </StepDialog>}
    {loginNoticeOpen && <StepDialog title={text.guestTitle} close={text.close} onDismiss={() => setLoginNoticeOpen(false)}
      footer={<button type="button" className="process-modal-action" onClick={onRequireLogin}>{text.login}</button>}>
      <p>{text.guest}</p>
    </StepDialog>}
  </section>
}

type StepContentProps = {
  overview: StepOverview
  process: Proces
  language: Language
  children: (row: ProcesKorak) => ReactNode
}

function StepContent({ overview, process: { id, group }, language, children }: StepContentProps) {
  const [detail, setDetail] = useState<StepDetail | null>(null)
  const [failed, setFailed] = useState(false)
  const [attempt, setAttempt] = useState(0)
  const stepId = overview.korak_id
  const text = translations[language]

  useEffect(() => {
    let active = true
    void fetchProcessStepDetail({ id, group }, stepId, language).then(result => {
      if (active) setDetail(result)
    }).catch(error => {
      if (!active) return
      reportFailure('ProcessPage', 'load step detail', error)
      setFailed(true)
    })
    return () => { active = false }
  }, [id, group, stepId, language, attempt])

  if (failed) return <p role="alert" className="process-error">{loadErrors[language]}{' '}
    <button type="button" className="home-action" onClick={() => {
      setFailed(false)
      setAttempt(n => n + 1)
    }}>{guideLabels[language].retry}</button>
  </p>
  if (!detail) return <p role="status">{text.loading}</p>
  return children({ ...overview, korak: { ...overview.korak, ...detail } })
}
