import { useEffect, useLayoutEffect, useRef, useState } from 'react'
import { reportFailure } from '../lib/diagnostics'
import { groupDeadlines, localDateKey, monthDays, shiftMonth } from '../services/calendar'
import { notices, type Deadline } from '../services/details'
import '../notifications.css'

const sr = {
  previous: 'Prethodni mesec', next: 'Sledeći mesec', today: 'Danas', deadlines: 'Rokovi za predaju',
  none: 'Nema rokova za predaju ovog meseca.', reminders: 'Podsetnici', close: 'Zatvori',
  loading: 'Učitavanje obaveštenja…', error: 'Nije moguće učitati obaveštenja.',
}
const bs = {
  ...sr, previous: 'Prethodni mjesec', next: 'Sljedeći mjesec', none: 'Nema rokova za predaju ovog mjeseca.',
  reminders: 'Podsjetnici', loading: 'Učitavanje obavještenja…', error: 'Nije moguće učitati obavještenja.',
}
const copy = {
  sr, bs, cnr: bs,
  sl: {
    previous: 'Prejšnji mesec', next: 'Naslednji mesec', today: 'Danes', deadlines: 'Roki za oddajo',
    none: 'Ta mesec ni rokov za oddajo.', reminders: 'Opomniki', close: 'Zapri',
    loading: 'Nalaganje obvestil…', error: 'Obvestil ni mogoče naložiti.',
  },
  en: {
    previous: 'Previous month', next: 'Next month', today: 'Today', deadlines: 'Submission deadlines',
    none: 'No submission deadlines this month.', reminders: 'Reminders', close: 'Close',
    loading: 'Loading notifications…', error: 'Unable to load notifications.',
  },
  mk: {
    previous: 'Претходен месец', next: 'Следен месец', today: 'Денес', deadlines: 'Рокови за поднесување',
    none: 'Нема рокови за поднесување овој месец.', reminders: 'Потсетници', close: 'Затвори',
    loading: 'Се вчитуваат известувањата…', error: 'Не може да се вчитаат известувањата.',
  },
}

// Some Android WebViews lack these locales or return placeholder month names.
const calendarNames = {
  bs: {
    months: 'januar februar mart april maj juni juli august septembar oktobar novembar decembar'.split(' '),
    days: 'nedjelja ponedjeljak utorak srijeda četvrtak petak subota'.split(' '),
    short: 'ned pon uto sri čet pet sub'.split(' '),
  },
  mk: {
    months: 'јануари февруари март април мај јуни јули август септември октомври ноември декември'.split(' '),
    days: 'недела понеделник вторник среда четврток петок сабота'.split(' '),
    short: 'нед пон вто сре чет пет саб'.split(' '),
  },
}

function dateLabels(language: keyof typeof copy) {
  const names = language === 'mk' || language === 'bs' ? calendarNames[language] : undefined
  const locale = names || language === 'cnr' || language === 'sr' ? 'sr-Latn' : language
  const full = new Intl.DateTimeFormat(locale, { dateStyle: 'full' })
  const weekday = new Intl.DateTimeFormat(locale, { weekday: 'short' })
  const time = new Intl.DateTimeFormat(locale, { timeStyle: 'short' })
  const reminder = new Intl.DateTimeFormat(locale, { dateStyle: 'medium', timeStyle: 'short' })
  const period = language === 'mk' ? '' : '.'
  const month = (date: Date) => names
    ? names.months[date.getMonth()] + ' ' + date.getFullYear() + period
    : date.toLocaleDateString(locale, { month: 'long', year: 'numeric' })
  const day = (date: Date) => date.getDate() + period + ' ' + month(date)
  return {
    month, time,
    full: (date: Date) => names ? names.days[date.getDay()] + ', ' + day(date) : full.format(date),
    weekday: (i: number) => names ? names.short[(i + 1) % 7] : weekday.format(new Date(2024, 0, i + 1)).replace(/\.$/, ''),
    reminder: (date: Date) => names ? day(date) + ' · ' + time.format(date) : reminder.format(date),
  }
}

type Props = {
  userId: string | null
  language: keyof typeof copy
  failed: boolean
  onRetry: () => void
  empty: string
  retry: string
}

function DeadlineDialog({ title, close, items, dates, dismiss }: {
  title: string; close: string; items: Deadline[]; dates: ReturnType<typeof dateLabels>; dismiss: () => void
}) {
  const ref = useRef<HTMLDialogElement>(null)
  useLayoutEffect(() => {
    const dialog = ref.current!
    dialog.showModal()
    return () => dialog.close()
  }, [])
  return <dialog className="deadline-dialog" ref={ref} aria-labelledby="deadline-date"
    onCancel={dismiss} onClick={event => { if (event.target === event.currentTarget) dismiss() }}>
    <div>
      <header>
        <div>
          <p>{title}</p>
          <h2 id="deadline-date">{dates.full(new Date(items[0].dueAt))}</h2>
        </div>
        <button type="button" aria-label={close} onClick={dismiss}>
          <svg width="20" height="20" viewBox="0 0 20 20" aria-hidden="true"><path d="M4 4l12 12M16 4L4 16" /></svg>
        </button>
      </header>
      <ul tabIndex={0} aria-label={title}>
        {items.map(item => <li key={item.id}>
          <time dateTime={item.dueAt}>{dates.time.format(new Date(item.dueAt))}</time>
          <div><strong>{item.document}</strong><p>{item.procedure}</p></div>
        </li>)}
      </ul>
    </div>
  </dialog>
}

export default function Notifications({ userId, language, failed, onRetry, empty, retry }: Props) {
  const [result, setResult] = useState<Awaited<ReturnType<typeof notices>>>()
  const [error, setError] = useState(false)
  const [attempt, setAttempt] = useState(0)
  const [today, setToday] = useState(() => localDateKey(new Date()))
  const [month, setMonth] = useState(() => new Date())
  useEffect(() => {
    const now = new Date()
    const midnight = new Date(now.getFullYear(), now.getMonth(), now.getDate() + 1)
    const timer = window.setTimeout(() => setToday(localDateKey(new Date())), midnight.getTime() - now.getTime())
    return () => window.clearTimeout(timer)
  }, [today])
  const [selected, setSelected] = useState<string>()
  const opener = useRef<HTMLButtonElement | null>(null)
  useLayoutEffect(() => {
    if (!selected && opener.current) {
      opener.current.focus()
      opener.current = null
    }
  }, [selected])
  const text = copy[language]
  const dates = dateLabels(language)

  useEffect(() => {
    if (!userId) return
    let active = true
    void notices(userId, language).then(rows => {
      if (active) setResult(rows)
    }).catch(reason => {
      if (!active) return
      reportFailure('HomePage', 'load notifications', reason)
      setError(true)
    })
    return () => { active = false }
  }, [userId, language, attempt])

  if (failed || error) return <div className="home-info-panel" role="alert">
    <p>{text.error}</p>
    <button className="home-action" type="button" onClick={() => {
      if (failed) onRetry()
      if (error) { setError(false); setAttempt(n => n + 1) }
    }}>{retry}</button>
  </div>
  if (!result) return <p role="status" className="home-state">{text.loading}</p>

  const days = monthDays(month)
  const byDate = groupDeadlines(result.deadlines)
  const hasDates = days.some(day => day && byDate.has(localDateKey(day)))
  const active = selected ? byDate.get(selected) : undefined

  return <>
    <section className="deadline-calendar" aria-label={text.deadlines}>
      <header>
        <button type="button" aria-label={text.previous} onClick={() => setMonth(shiftMonth(month, -1))}>
          <svg width="20" height="20" viewBox="0 0 20 20" aria-hidden="true"><path d="M12 4l-6 6 6 6" /></svg>
        </button>
        <h2 aria-live="polite">{dates.month(month)}</h2>
        <button type="button" aria-label={text.next} onClick={() => setMonth(shiftMonth(month, 1))}>
          <svg width="20" height="20" viewBox="0 0 20 20" aria-hidden="true"><path d="M8 4l6 6-6 6" /></svg>
        </button>
      </header>
      <div className="deadline-grid">
        {Array.from({ length: 7 }, (_, i) => <span className="deadline-weekday" key={i}>
          {dates.weekday(i)}
        </span>)}
        {days.map((day, index) => {
          if (!day) return <span key={index} />
          const key = localDateKey(day)
          const count = byDate.get(key)?.length
          const current = key === today ? 'date' : undefined
          return count ? <button key={key} type="button" className="deadline-day" aria-current={current}
            aria-label={dates.full(day) + ' · ' + text.deadlines + ' (' + count + ')'} aria-haspopup="dialog"
            onClick={event => { opener.current = event.currentTarget; setSelected(key) }}>
            {day.getDate()}
          </button> : <span key={key} className="deadline-day" aria-current={current}>{day.getDate()}</span>
        })}
      </div>
      <footer>
        {hasDates ? <><span>{text.today}</span><span>{text.deadlines}</span></> : text.none}
      </footer>
    </section>
    <section className="notice-list">
      <h2>{text.reminders}</h2>
      {result.reminders.length ? <ul>{result.reminders.map(item => <li key={item.id}>
        <strong>{item.title}</strong>
        <time dateTime={item.at}>{dates.reminder(new Date(item.at))}</time>
      </li>)}</ul> : <p>{empty}</p>}
    </section>
    {active && <DeadlineDialog title={text.deadlines} close={text.close} items={active} dates={dates}
      dismiss={() => setSelected(undefined)} />}
  </>
}
