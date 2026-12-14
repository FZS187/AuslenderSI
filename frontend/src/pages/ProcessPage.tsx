import { useEffect, useState, type ReactNode } from 'react'
import { createPortal } from 'react-dom'
import type { Proces } from '../types/process'
import type { ProcesKorak } from '../types/step'
import { fetchCompletedStepIds, fetchProcessSteps } from '../services/steps'
import { saveStepCompletion } from '../services/processes'
import '../process.css'

type Language = 'sl' | 'en' | 'sr' | 'mk' | 'bs' | 'cnr'
type AccessMode = 'guest' | 'authenticated'

type Props = {
  userId: string | null
  process: Proces
  language: Language
  access: AccessMode
  onBack: () => void
  onDocuments: () => void
  onRequireLogin: () => void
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

// The seed uses inline emphasis and HTTPS links inside plain-text paragraphs.
function guideText(value: string) {
  return value.split(/(\*\*[^*\n]+\*\*|\[[^\]\n]+\]\(https:\/\/[^\s)]+\))/g).map((part, index) => {
    if (part.startsWith('**') && part.endsWith('**')) return <strong key={index}>{part.slice(2, -2)}</strong>
    const link = part.match(/^\[([^\]\n]+)\]\((https:\/\/[^\s)]+)\)$/)
    return link ? <a key={index} href={link[2]} target="_blank" rel="noreferrer">{link[1]}</a> : part
  })
}

function stepIcon(step: ProcesKorak, index: number): string {
  const token = `${step.korak.slug} ${step.korak.naziv}`.toLowerCase()
  if (token.includes('bank') || token.includes('racun') || token.includes('taks') || token.includes('plač')) return 'card'
  if (token.includes('vlog') || token.includes('oddaj') || token.includes('termin')) return 'calendar'
  if (token.includes('odloč') || token.includes('odloc') || token.includes('prevzem') || token.includes('kartic')) return 'flag'
  if (token.includes('pogo') || token.includes('preveri')) return 'search'
  return index % 2 === 0 ? 'paper' : 'doc'
}

export default function ProcessPage({ process, language, access, onBack, onDocuments, onRequireLogin, userId }: Props) {
  const text = translations[language]
  const [steps, setSteps] = useState<ProcesKorak[]>([])
  const [completedIds, setCompletedIds] = useState<string[]>([])
  const [loading, setLoading] = useState(true)
  const [selectedId, setSelectedId] = useState<string | null>(null)
  const [loginNoticeOpen, setLoginNoticeOpen] = useState(false)
  const [savingId, setSavingId] = useState<string | null>(null)
  const [error, setError] = useState('')

  useEffect(() => {
    let mounted = true
    void (async () => {
      try {
        const rows = await fetchProcessSteps(process, language)
        if (!mounted) return
        setSteps(rows)
        const completed = userId ? await fetchCompletedStepIds(userId, rows) : []
        if (!mounted) return
        setCompletedIds(completed)
        setError('')
      } catch {
        if (mounted) setError(text.progressError)
      } finally {
        if (mounted) setLoading(false)
      }
    })()
    return () => { mounted = false }
  }, [process, language, userId, text.progressError])

  useEffect(() => {
    if (selectedId === null && !loginNoticeOpen) return
    const onEscape = (event: KeyboardEvent) => {
      if (event.key !== 'Escape') return
      if (loginNoticeOpen) setLoginNoticeOpen(false)
      else setSelectedId(null)
    }
    window.addEventListener('keydown', onEscape)
    return () => window.removeEventListener('keydown', onEscape)
  }, [selectedId, loginNoticeOpen])

  const selectedStep = steps.find((row) => row.korak_id === selectedId) ?? null
  const nextUnfinished = steps.findIndex((row) => !completedIds.includes(row.korak_id))
  const isComplete = (id: string) => completedIds.includes(id)

  async function toggleCompletion(row: ProcesKorak) {
    if (access === 'guest') { setLoginNoticeOpen(true); return }
    if (savingId !== null) return
    if (!userId) { setError(text.error); return }
    const next = !isComplete(row.korak_id)
    setError('')
    setSavingId(row.korak_id)
    try {
      await saveStepCompletion(userId, process.id, row.korak_id, next)
      setCompletedIds((previous) => next
        ? [...previous, row.korak_id]
        : previous.filter((id) => id !== row.korak_id))
    } catch {
      setError(text.error)
    } finally {
      setSavingId(null)
    }
  }

  return <section className="process-detail" aria-label={process.naziv}>
    <div className="process-detail-title-row">
      <button type="button" className="process-back" onClick={onBack} aria-label={text.back}><Glyph name="back" /></button>
      <span className="process-title-icon"><Glyph name="permit" size={27} /></span>
      <h1 className="process-title">{process.naziv}</h1>
    </div>

    <button className="process-documents-cta" type="button" onClick={onDocuments}>
      <span className="process-documents-cta-icon"><Glyph name="doc" size={22} /></span>
      <span>{text.documents}</span>
      <Glyph name="arrow" size={22} />
    </button>

    {loading ? <p className="process-loading" role="status">{text.loading}</p>
      : steps.length === 0 ? <p className="process-loading">{text.empty}</p>
        : <div className="process-roadmap" aria-label={text.detail}>
          {steps.map((row, index) => {
            const done = isComplete(row.korak_id)
            const current = !done && nextUnfinished === index
            const status = done ? 'done' : current ? 'current' : 'pending'
            return <div key={`${process.id}-${row.korak_id}`} className={`process-roadmap-row process-roadmap-row--${index % 2 === 0 ? 'right' : 'left'}`}>
              {index < steps.length - 1 && <svg className={`process-roadmap-connector${done && isComplete(steps[index + 1].korak_id) ? ' process-roadmap-connector--done' : ''}`} viewBox="0 0 100 70" preserveAspectRatio="none" aria-hidden="true">
                <path d={index % 2 === 0 ? 'M78 0 C85 35 23 25 22 70' : 'M22 0 C15 35 77 25 78 70'} />
              </svg>}
              <div className={`process-step process-step--${status}`}>
                <button type="button" className="process-step-open"
                  onClick={() => setSelectedId(row.korak_id)}
                  aria-label={`${index + 1}. ${text.step}: ${row.korak.naziv}`}>
                  <span className="process-step-symbol"><Glyph name={stepIcon(row, index)} size={26} /></span>
                  <span className="process-step-text"><strong>{index + 1}. {text.step}</strong><span>{row.korak.naziv}</span></span>
                </button>
                <button type="button" className="process-step-toggle"
                  aria-pressed={done}
                  aria-label={`${done ? text.markUndone : text.markDone}: ${row.korak.naziv}`}
                  disabled={savingId !== null}
                  onClick={() => { void toggleCompletion(row) }}>
                  <span className="process-step-status">{done ? <Glyph name="check" size={16} /> : null}</span>
                </button>
              </div>
            </div>
          })}
        </div>}

    {error && <p role="alert" className="process-error">{error}</p>}

    {(selectedStep || loginNoticeOpen) && createPortal(
      <div className="process-modal-overlay" onClick={() => {
        if (loginNoticeOpen) setLoginNoticeOpen(false)
        else setSelectedId(null)
      }}>
        <div role="dialog" aria-labelledby="process-modal-title" className="process-modal" onClick={(event) => event.stopPropagation()}>
          <button type="button" className="process-modal-close" aria-label={text.close}
            onClick={() => {
              if (loginNoticeOpen) setLoginNoticeOpen(false)
              else setSelectedId(null)
            }}><Glyph name="close" size={23} /></button>
          {loginNoticeOpen ? (
            <div className="process-login-notice">
              <span className="process-login-notice-icon" aria-hidden="true"><Glyph name="permit" size={28} /></span>
              <h2 id="process-modal-title">{text.guestTitle}</h2>
              <p>{text.guest}</p>
              <button className="process-modal-action" type="button" onClick={onRequireLogin}>{text.login}</button>
            </div>
          ) : selectedStep ? (
            <>
              <h2 id="process-modal-title">{selectedStep.korak.naziv}</h2>
              {selectedStep.korak.kratak_opis && <p className="process-modal-short">{selectedStep.korak.kratak_opis}</p>}
              {selectedStep.korak.detaljan_opis && selectedStep.korak.detaljan_opis !== selectedStep.korak.kratak_opis && <div className="process-modal-description">{guideText(selectedStep.korak.detaljan_opis)}</div>}
              <label className="process-completion-row">
                <input type="checkbox" checked={isComplete(selectedStep.korak_id)}
                  disabled={savingId !== null}
                  onChange={() => { void toggleCompletion(selectedStep) }} />
                <span>{text.checkbox}</span>
              </label>
              {savingId === selectedStep.korak_id && <p className="process-saving-note" role="status">{text.saving}</p>}
              {error && <p role="alert" className="process-error">{error}</p>}
            </>
          ) : null}
        </div>
      </div>, document.querySelector('.home-shell') ?? document.body)
    }
  </section>
}
