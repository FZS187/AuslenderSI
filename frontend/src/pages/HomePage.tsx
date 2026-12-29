import { reportFailure } from '../lib/diagnostics'
import { lazy, Suspense, useEffect, useRef, useState, type ReactNode } from 'react'
import { notices } from '../services/details'
import { fetchCatalog, myProcesses } from '../services/processes'
import type { Group, Proces } from '../types/process'
import ProfilePage from './ProfilePage'
import '../auth.css'
import '../home.css'

const ProcessPage = lazy(() => import('./ProcessPage'))
const DocumentsPage = lazy(() => import('./DocumentsPage'))

type AccessMode = 'guest' | 'authenticated'
type Language = 'sl' | 'en' | 'sr' | 'mk' | 'bs' | 'cnr'
type Section = 'home' | 'my' | 'assistant' | 'notifications' | 'process' | 'documents' | 'profile'
type ProcessIconType = 'permit' | 'renewal' | 'bank'
type Props = {
  access: AccessMode
  onRequireLogin: () => void
  onSignOut: () => void
}

const languages: { code: Language; label: string; short: string; emoji: string }[] = [
  { code: 'sl', label: 'Slovenščina', short: 'SL', emoji: '🇸🇮' },
  { code: 'en', label: 'English', short: 'EN', emoji: '🌐' },
  { code: 'sr', label: 'Srpski', short: 'SR', emoji: '🇷🇸' },
  { code: 'mk', label: 'Македонски', short: 'MK', emoji: '🇲🇰' },
  { code: 'bs', label: 'Bosanski', short: 'BS', emoji: '🇧🇦' },
  { code: 'cnr', label: 'Crnogorski', short: 'CG', emoji: '🇲🇪' },
]

const labels = {
  sl: {choose: 'Izberite postopek', subtitle: 'Izberite, pri katerem postopku potrebujete pomoč.', home: 'Domov', my: 'Moji postopki', ai: 'AI asistent', notices: 'Obvestila', profile: 'Profil', guest: 'Gost', login: 'Prijava', logout: 'Odjava', chooseLanguage: 'Izberite jezik', noStarted: 'Trenutno nimate začetih postopkov.', mustLogin: 'Za ogled svojih postopkov se morate prijaviti.', mustLoginNotices: 'Za ogled obvestil se morate prijaviti.', demo: 'Demo podatki', introProcess: 'Koraki izbranega postopka bodo prikazani tukaj, ko jih povežemo z bazo.', noNotices: 'Trenutno nimate novih obvestil.', aiSoon: 'Pogovor z AI asistentom bomo povezali s storitvijo ekipe.', back: 'Nazaj', loading: 'Nalaganje postopkov ...', retry: 'Poskusi znova', processError: 'Seznama trenutno ni mogoče naložiti.', soon: 'V pripravi', mySubtitle: 'Pregled vaših začetih postopkov', noticesTitle: 'Vaša obvestila', aiTitle: 'AI asistent', profileLabel: 'Uporabniški profil', app: 'Auslender SI' },
  en: {choose: 'Choose a procedure', subtitle: 'Choose the procedure you need help with.', home: 'Home', my: 'My procedures', ai: 'AI assistant', notices: 'Notifications', profile: 'Profile', guest: 'Guest', login: 'Log in', logout: 'Log out', chooseLanguage: 'Choose language', noStarted: 'You have not started any procedures yet.', mustLogin: 'Log in to see your procedures.', mustLoginNotices: 'Log in to see your notifications.', demo: 'Demo data', introProcess: 'The steps of this procedure will appear here when the database is connected.', noNotices: 'No new notifications.', aiSoon: 'We will connect this screen to the team AI service.', back: 'Back', loading: 'Loading procedures ...', retry: 'Try again', processError: 'Unable to load procedures.', soon: 'Coming soon', mySubtitle: 'Your started procedures', noticesTitle: 'Your notifications', aiTitle: 'AI assistant', profileLabel: 'User profile', app: 'Auslender SI' },
  sr: {choose: 'Izaberite postupak', subtitle: 'Izaberite postupak za koji vam je potrebna pomoć.', home: 'Početna', my: 'Moji postupci', ai: 'AI asistent', notices: 'Obaveštenja', profile: 'Profil', guest: 'Gost', login: 'Prijava', logout: 'Odjava', chooseLanguage: 'Izaberite jezik', noStarted: 'Još nemate započetih postupaka.', mustLogin: 'Prijavite se da vidite svoje postupke.', mustLoginNotices: 'Prijavite se da vidite obaveštenja.', demo: 'Test podaci', introProcess: 'Koraci ovog postupka biće prikazani kada povežemo bazu.', noNotices: 'Trenutno nemate novih obaveštenja.', aiSoon: 'Povezaćemo ovaj ekran sa AI servisom tima.', back: 'Nazad', loading: 'Učitavanje postupaka ...', retry: 'Pokušaj ponovo', processError: 'Nije moguće učitati postupke.', soon: 'U pripremi', mySubtitle: 'Pregled započetih postupaka', noticesTitle: 'Vaša obaveštenja', aiTitle: 'AI asistent', profileLabel: 'Korisnički profil', app: 'Auslender SI' },
  mk: {choose: 'Изберете постапка', subtitle: 'Изберете постапка за која ви треба помош.', home: 'Почетна', my: 'Мои постапки', ai: 'AI асистент', notices: 'Известувања', profile: 'Профил', guest: 'Гостин', login: 'Најава', logout: 'Одјава', chooseLanguage: 'Изберете јазик', noStarted: 'Сè уште немате започнати постапки.', mustLogin: 'Најавете се за да ги видите постапките.', mustLoginNotices: 'Најавете се за известувањата.', demo: 'Тест податоци', introProcess: 'Чекорите ќе се прикажат по поврзување со базата.', noNotices: 'Нема нови известувања.', aiSoon: 'Овој екран ќе го поврземе со AI сервисот.', back: 'Назад', loading: 'Се вчитуваат постапките ...', retry: 'Обиди се повторно', processError: 'Не може да се вчитаат постапките.', soon: 'Во подготовка', mySubtitle: 'Вашите започнати постапки', noticesTitle: 'Ваши известувања', aiTitle: 'AI асистент', profileLabel: 'Профил на корисник', app: 'Auslender SI' },
  bs: {choose: 'Odaberite postupak', subtitle: 'Odaberite postupak za koji trebate pomoć.', home: 'Početna', my: 'Moji postupci', ai: 'AI asistent', notices: 'Obavijesti', profile: 'Profil', guest: 'Gost', login: 'Prijava', logout: 'Odjava', chooseLanguage: 'Odaberite jezik', noStarted: 'Još nemate započetih postupaka.', mustLogin: 'Prijavite se da vidite svoje postupke.', mustLoginNotices: 'Prijavite se da vidite obavijesti.', demo: 'Testni podaci', introProcess: 'Koraci će biti prikazani nakon povezivanja s bazom.', noNotices: 'Trenutno nemate novih obavijesti.', aiSoon: 'Povezat ćemo ovaj ekran s AI servisom.', back: 'Nazad', loading: 'Učitavanje postupaka ...', retry: 'Pokušaj ponovo', processError: 'Nije moguće učitati postupke.', soon: 'U pripremi', mySubtitle: 'Pregled započetih postupaka', noticesTitle: 'Vaše obavijesti', aiTitle: 'AI asistent', profileLabel: 'Korisnički profil', app: 'Auslender SI' },
  cnr: {choose: 'Izaberite postupak', subtitle: 'Izaberite postupak za koji vam je potrebna pomoć.', home: 'Početna', my: 'Moji postupci', ai: 'AI asistent', notices: 'Obavještenja', profile: 'Profil', guest: 'Gost', login: 'Prijava', logout: 'Odjava', chooseLanguage: 'Izaberite jezik', noStarted: 'Još nemate započetih postupaka.', mustLogin: 'Prijavite se da vidite svoje postupke.', mustLoginNotices: 'Prijavite se da vidite obavještenja.', demo: 'Test podaci', introProcess: 'Koraci će se prikazati nakon povezivanja s bazom.', noNotices: 'Trenutno nemate novih obavještenja.', aiSoon: 'Povezaćemo ovaj ekran s AI servisom.', back: 'Nazad', loading: 'Učitavanje postupaka ...', retry: 'Pokušaj ponovo', processError: 'Nije moguće učitati postupke.', soon: 'U pripremi', mySubtitle: 'Pregled započetih postupaka', noticesTitle: 'Vaša obavještenja', aiTitle: 'AI asistent', profileLabel: 'Korisnički profil', app: 'Auslender SI' },
} as const

function getStoredLanguage(): Language {
  try {
    const value = localStorage.getItem('auslender.language')
    if (languages.some((item) => item.code === value)) return value as Language
  } catch { /* localStorage ni vedno na voljo */ }
  return 'sl'
}

function Icon({ name, size = 23 }: { name: string; size?: number }) {
  const shapes: Record<string, ReactNode> = {
    home: <><path d="M3 10.5 12 3l9 7.5V21H4v-10" /><path d="M9 21v-7h6v7" /></>,
    my: <><rect x="5" y="2.5" width="14" height="19" rx="2" /><path d="M9 8h6M9 12h6M9 16h4" /></>,
    ai: <><rect x="4" y="7" width="16" height="13" rx="5" /><path d="M12 3v4M9 12h.01M15 12h.01M9 16c2 2 4 2 6 0" /><circle cx="12" cy="2.7" r=".8" /></>,
    notices: <><path d="M18 8a6 6 0 0 0-12 0c0 8-3 9-3 10h18c0-1-3-2-3-10" /><path d="M10 21h4" /></>,
    user: <><circle cx="12" cy="8" r="3.5" /><path d="M4.5 21c0-4.5 2.8-7 7.5-7s7.5 2.5 7.5 7" /></>,
    permit: <><rect x="2.5" y="5" width="19" height="15" rx="2.5" /><circle cx="8.5" cy="11" r="2" /><path d="M5.5 16c.5-2 2-2.8 3-2.8s2.5.8 3 2.8M14 10h4M14 14h4" /></>,
    renewal: <><rect x="3" y="5" width="18" height="16" rx="2" /><path d="M7 3v4M17 3v4M3 10h18M8 15l3 3 5-5" /></>,
    bank: <><path d="m2 9 10-6 10 6H2ZM4 21h16M6 11v8M10 11v8M14 11v8M18 11v8" /></>,
    chevron: <path d="m9 5 7 7-7 7" />,
    back: <><path d="m14 5-7 7 7 7M7 12h14" /></>,
    logout: <><path d="M9 4H5v16h4M13 8l5 4-5 4M8 12h10" /></>,
    doc: <><path d="M5 2h10l4 4v16H5zM15 2v5h5M8 11h8M8 15h8" /></>,
  }
  return <svg width={size} height={size} viewBox="0 0 24 24" stroke="currentColor" strokeWidth="1.7" strokeLinecap="round" strokeLinejoin="round" fill="none" aria-hidden="true">{shapes[name] ?? shapes.permit}</svg>
}

function MountainLogo() {
  return (
    <svg viewBox="0 0 60 34" className="home-brand-mark" aria-hidden="true">
      <path d="M3 30 17 13 29 27M20 17 32 4 56 29" fill="none" stroke="currentColor" strokeWidth="3" strokeLinecap="round" strokeLinejoin="round" />
    </svg>
  )
}

function LanguageFlag({ language }: { language: Language }) {
  // SVG znaki se enako prikažejo tudi na Windows (brez manjkajočih emoji zastavic).
  const stripes = language === 'sl' ? ['#fff', '#1354a6', '#e73549'] : ['#e42335', '#164f9c', '#fff']
  if (language === 'sl' || language === 'sr') {
    return <svg className="home-flag" viewBox="0 0 30 30" aria-hidden="true">
      {stripes.map((color, i) => <rect x="0" y={i * 10} width="30" height="10" fill={color} key={i} />)}
      <path d="M9 9h12v10l-6 4-6-4z" fill={language === 'sl' ? '#fff' : '#f7cb59'} stroke="#bfc6ce" strokeWidth=".6" />
      <path d="m11 14 3-3 2 2 2-2 2 3M11 17h8" stroke="#21549a" strokeWidth="1.2" fill="none" />
    </svg>
  }
  if (language === 'mk') return <svg className="home-flag" viewBox="0 0 30 30" aria-hidden="true"><rect width="30" height="30" fill="#d22630" />{Array.from({ length: 8 }, (_, i) => <path key={i} d="M14 0h2l.8 12h-3.6z" fill="#f8d246" transform={`rotate(${i * 45} 15 15)`} />)}<circle cx="15" cy="15" r="5" fill="#f8d246" /></svg>
  if (language === 'bs') return <svg className="home-flag" viewBox="0 0 30 30" aria-hidden="true"><rect width="30" height="30" fill="#173a83" /><path d="M7 0H25V27Z" fill="#f9d229" />{Array.from({ length: 5 }, (_, i) => <circle key={i} cx={5.5 + i * 3.4} cy={5 + i * 4} r="1.1" fill="white" />)}</svg>
  if (language === 'cnr') return <svg className="home-flag" viewBox="0 0 30 30" aria-hidden="true"><rect width="30" height="30" fill="#c72136" /><rect x="2" y="2" width="26" height="26" fill="none" stroke="#ebc45b" strokeWidth="2.6" /><path d="m15 8 2 3 4-1-2 4 2 4-5-1-1 4-1-4-5 1 2-4-2-4 4 1Z" fill="#edc45a" /></svg>
  return <svg className="home-flag" viewBox="0 0 30 30" aria-hidden="true"><circle cx="15" cy="15" r="15" fill="#235c94" /><g stroke="white" strokeWidth="1.5" fill="none"><circle cx="15" cy="15" r="10" /><path d="M5 15h20M15 5v20M8 9h14M8 21h14" /></g></svg>
}

function LanguagePicker({ language, onSelect, label }: { language: Language; onSelect: (lang: Language) => void; label: string }) {
  const [open, setOpen] = useState(false)
  const wrapper = useRef<HTMLDivElement>(null)
  const selected = languages.find((item) => item.code === language) ?? languages[0]

  useEffect(() => {
    if (!open) return
    const onOutside = (event: PointerEvent) => { if (!wrapper.current?.contains(event.target as Node)) setOpen(false) }
    const onKey = (event: KeyboardEvent) => { if (event.key === 'Escape') setOpen(false) }
    document.addEventListener('pointerdown', onOutside)
    document.addEventListener('keydown', onKey)
    return () => { document.removeEventListener('pointerdown', onOutside); document.removeEventListener('keydown', onKey) }
  }, [open])

  return <div className="home-lang-wrap" ref={wrapper}>
    <button className="auth-language-trigger home-lang-trigger" type="button" aria-label={`${label}: ${selected.label}`} aria-expanded={open} aria-haspopup="menu" onClick={() => setOpen(!open)}>
      <LanguageFlag language={language} /><span>{selected.short}</span><svg viewBox="0 0 16 16" width="13" height="13" aria-hidden="true"><path d="m3 6 5 5 5-5" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" /></svg>
    </button>
    {open && <div className="auth-language-menu home-language-menu" role="menu" aria-label={label}>
      {languages.map((item) => <button key={item.code} type="button" role="menuitemradio" aria-checked={language === item.code} className={`auth-language-option${language === item.code ? ' auth-language-option-active' : ''}`} onClick={() => { onSelect(item.code); setOpen(false) }}>
        <LanguageFlag language={item.code} /><span className="auth-language-option-name">{item.label}</span><span className="auth-language-option-short">{item.short}</span>
      </button>)}
    </div>}
  </div>
}

function typeForProcess(proces: Proces, index: number): ProcessIconType {
  const slug = proces.slug.toLowerCase()
  if (slug.includes('banc') || slug.includes('bank')) return 'bank'
  if (slug.includes('podaljs') || slug.includes('renew')) return 'renewal'
  if (slug.includes('prvo') || slug.includes('first')) return 'permit'
  return (['permit', 'renewal', 'bank'] as const)[index % 3]
}

export default function HomePage({ access, onRequireLogin, onSignOut }: Props) {
  const [section, setSection] = useState<Section>('home')
  const mainScrollRef = useRef<HTMLDivElement>(null)
  const [selectedProcess, setSelectedProcess] = useState<Proces | null>(null)
  const [processOrigin, setProcessOrigin] = useState<'home' | 'my'>('home')
  const [processes, setProcesses] = useState<Proces[]>([])
  const [busy, setBusy] = useState(true)
  const [language, setLanguage] = useState<Language>(getStoredLanguage)
  const [displayName, setDisplayName] = useState('')
  const firstName = displayName.trim().split(/\s+/)[0]
  const [userId, setUserId] = useState<string | null>(null)
  const [started, setStarted] = useState<Proces[]>([])
  const [group, setGroup] = useState<Group>('NON_EU')
  const [catalogError, setCatalogError] = useState(false)
  const [revision, setRevision] = useState(0)
  const [progressRevision, setProgressRevision] = useState(0)
  const refreshProgress = () => setProgressRevision(n => n + 1)
  const retry = () => setRevision(n => n + 1)
  const [details, setDetails] = useState<{ id: string; title: string }[]>([])
  const [detailError, setDetailError] = useState(false)
  const [detailLoading, setDetailLoading] = useState(true)
  const [myLoading, setMyLoading] = useState(false)
  const [myError, setMyError] = useState(false)
  const text = labels[language]
  const processId = selectedProcess?.id

  const guideKey = [userId, processId, group, language].join(':')

  // Main area is one shared scroll container: entering another screen starts at its top.
  useEffect(() => { if (mainScrollRef.current) mainScrollRef.current.scrollTop = 0 }, [section, processId])

  useEffect(() => {
    let mounted = true
    async function load() {
      setBusy(true)
      setCatalogError(false)
      const result = await fetchCatalog(language, access === 'authenticated')
      if (!mounted) return
      setProcesses(result.items)
      setGroup(result.group)
      setUserId(result.profile?.id ?? null)
      setDisplayName(result.profile?.puno_ime ?? '')
    }
    void load().catch(error => {
      if (!mounted) return
      reportFailure('HomePage', 'load catalog', error)
      setCatalogError(true)
    })
      .finally(() => { if (mounted) setBusy(false) })
    return () => { mounted = false }
  }, [access, language, revision])

  // Saving a document can enroll its owner even when the guide was opened from Home.
  const needsMyProcedures = section === 'my' || progressRevision > 0 || (processOrigin === 'my' && Boolean(processId))
  useEffect(() => {
    if (!userId || !needsMyProcedures) return
    const owner = userId
    let mounted = true
    async function load() {
      setMyLoading(true)
      setMyError(false)
      const rows = await myProcesses(language, group, owner)
      if (mounted) setStarted(rows)
    }
    void load().catch(error => {
      if (!mounted) return
      reportFailure('HomePage', 'load my procedures', error)
      setMyError(true)
    })
      .finally(() => { if (mounted) setMyLoading(false) })
    return () => { mounted = false }
  }, [userId, needsMyProcedures, language, group, revision, progressRevision])

  const current = (processOrigin === 'my' ? started : processes)
    .find(row => row.id === selectedProcess?.id) ?? selectedProcess

  useEffect(() => {
    const request = section === 'notifications' && userId ? notices(userId, language) : null
    if (!request) return
    let mounted = true
    void Promise.resolve().then(() => {
      if (mounted) { setDetailLoading(true); setDetailError(false) }
    })
    void request.then(rows => { if (mounted) setDetails(rows) })
      .catch(error => {
        if (!mounted) return
        reportFailure('HomePage', 'load notifications', error)
        setDetailError(true)
      })
      .finally(() => { if (mounted) setDetailLoading(false) })
    return () => { mounted = false }
  }, [section, processId, language, userId, revision])

  function detailRows(empty: string) {
    if (detailError || catalogError) return <p role="alert">{text.processError} <button className="home-action" onClick={retry}>{text.retry}</button></p>
    if (detailLoading) return <p role="status">{text.loading}</p>
    return details.length ? details.map(item => <p key={item.id}>{item.title}</p>) : <p>{empty}</p>
  }

  function chooseLanguage(next: Language) {
    setLanguage(next)
    try { localStorage.setItem('auslender.language', next) } catch { /* Opcionalno. */ }
  }

  function openSection(next: Section) {
    setDetails([])
    setDetailLoading(true)
    setSelectedProcess(null)
    setSection(next)
  }

  function openProcess(process: Proces) {
    setProcessOrigin(section === 'my' ? 'my' : 'home')
    setSelectedProcess(process)
    setSection('process')
  }

  function processCards(items: Proces[]) {
    return <div className="home-process-list">{items.map((proces, index) => {
      const iconType = typeForProcess(proces, index)
      return <button key={proces.id} type="button" className="home-process-card" onClick={() => openProcess(proces)}>
        <span className={`home-process-icon home-process-icon--${iconType}`}><Icon name={iconType} size={27} /></span>
        <span className="home-process-name" dir="auto">{proces.naziv}</span><Icon name="chevron" size={21} />
      </button>
    })}</div>
  }

  return <main className="home-page" lang={language === 'cnr' ? 'sr' : language}>
    <div className={`home-shell${section === 'process' || section === 'documents' ? ' home-shell--process' : ''}`}>
      <header className="home-header">
        <svg className="home-header-shape" viewBox="0 0 430 185" preserveAspectRatio="none" aria-hidden="true">
          <defs><linearGradient id="home-header-gradient" x1="0" y1="0" x2="1" y2="0"><stop offset="0" stopColor="#245b8e" /><stop offset="1" stopColor="#17486f" /></linearGradient></defs>
          <path d="M0 0H430V158C357 183 293 164 221 153C140 137 72 147 0 181Z" fill="url(#home-header-gradient)" />
        </svg>
        <div className="home-header-top">
          <button type="button" className="home-brand" onClick={() => openSection('home')} aria-label={text.app}><MountainLogo /><span>Auslender SI</span></button>
        </div>
      </header>

      <section className="home-hero" aria-label="Ljubljana" />

      <div className={`home-main-area${section === 'process' || section === 'documents' ? ' home-main-area--detail' : ''}`} ref={mainScrollRef}>
        {section === 'home' && <section className="home-view">
          <h1>{text.choose}</h1>
          {catalogError ? <div className="home-info-panel"><p role="alert">{text.processError}</p><button className="home-action" onClick={retry}>{text.retry}</button></div> : busy ? <p className="home-state" role="status">{text.loading}</p> : processCards(processes)}
        </section>}

        {section === 'my' && <section className="home-view home-inner-view">
          <h1>{text.my}</h1>
          {access === 'guest' ? <div className="home-info-panel"><Icon name="my" size={35} /><p>{text.mustLogin}</p><button type="button" className="home-action" onClick={onRequireLogin}>{text.login}</button></div>
            : busy || myLoading ? <p className="home-state" role="status">{text.loading}</p>
            : myError || catalogError ? <div className="home-info-panel"><p>{text.processError}</p><button type="button" onClick={retry} className="home-action">{text.retry}</button></div>
            : started.length === 0 ? <div className="home-info-panel"><Icon name="my" size={35} /><p>{text.noStarted}</p><button className="home-action" type="button" onClick={() => openSection('home')}>{text.choose}</button></div>
            : processCards(started)}
        </section>}

        {section === 'assistant' && <section className="home-view home-inner-view">
          <h1>{text.aiTitle}</h1><div className="home-info-panel"><Icon name="ai" size={42} /><p>{text.aiSoon}</p></div>
        </section>}

        {section === 'notifications' && <section className="home-view home-inner-view">
          <h1>{text.noticesTitle}</h1><div className="home-info-panel"><Icon name="notices" size={38} />{access === 'guest' ? <p>{text.mustLoginNotices}</p> : detailRows(text.noNotices)}{access === 'guest' && <button className="home-action" type="button" onClick={onRequireLogin}>{text.login}</button>}</div>
        </section>}

        {section === 'profile' && <ProfilePage
          language={language}
          languageControl={<LanguagePicker language={language} onSelect={chooseLanguage} label={text.chooseLanguage} />}
          userId={access === 'authenticated' ? userId : null}
          onRequireLogin={onRequireLogin}
          onSignOut={onSignOut}
          onProfileUpdated={retry}
        />}

        <Suspense fallback={<p role="status" className="home-state">{text.loading}</p>}>
          {section === 'process' && current && <ProcessPage
            key={guideKey}
            progressRevision={progressRevision}
            onProgressChanged={refreshProgress}
            process={current}
            userId={userId}
            language={language}
            access={access}
            onBack={() => setSection(processOrigin)}
            onDocuments={() => { setDetailLoading(true); setSection('documents') }}
            onRequireLogin={onRequireLogin}
          />}

          {section === 'documents' && current && <DocumentsPage
            key={guideKey}
            process={current}
            language={language}
            userId={access === 'authenticated' ? userId : null}
            onBack={() => setSection('process')}
            onRequireLogin={onRequireLogin}
            progressRevision={progressRevision}
            onProgressChanged={refreshProgress}
          />}
        </Suspense>
      </div>

      <nav className="home-bottom-nav" aria-label="Glavna navigacija">
        {([['home', 'home', text.home], ['my', 'my', text.my], ['assistant', 'ai', text.ai], ['notifications', 'notices', text.notices], ['profile', 'user', access === 'authenticated' && firstName && firstName.length <= 8 ? firstName : text.profile]] as const).map(([key, icon, label]) => (
          <button key={key} type="button" className={`home-nav-item${section === key || ((section === 'process' || section === 'documents') && key === processOrigin) ? ' home-nav-item--active' : ''}`} aria-current={section === key ? 'page' : undefined} onClick={() => openSection(key)}>
            <span className="home-nav-icon"><Icon name={icon} size={24} /></span><span className="home-nav-label">{label}</span>
          </button>
        ))}
      </nav>
    </div>
  </main>
}
