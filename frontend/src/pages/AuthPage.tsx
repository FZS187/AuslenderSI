import { contentLanguage } from '../services/common'
import { useEffect, useRef, useState, type FormEvent, type KeyboardEvent, type ReactNode } from 'react'
import { supabase } from '../lib/supabase'
import type { UserSignupMetadata } from '../types/database'
import '../auth.css'

type Mode = 'login' | 'register'
export type AccessMode = 'guest' | 'authenticated'
type CountryCode = 'RS' | 'MK' | 'BA' | 'ME'

type Props = {
  onContinue: (mode: AccessMode) => void
}

// Jeziki vmesnika. Slovenski je privzet; sprememba jezika je ločena od državljanstva.
const TRANSLATIONS = {
  sl: {
    login: 'Prijava', register: 'Registracija', welcome: 'Dobrodošli nazaj!', registerSubtitle: 'Ustvarite svoj račun.',
    email: 'E-poštni naslov', name: 'Ime', country: 'Državljanstvo', chooseCountry: 'Izberite državljanstvo',
    password: 'Geslo', repeatPassword: 'Ponovite geslo', show: 'Pokaži', hide: 'Skrij',
    loginButton: 'Prijava', registerButton: 'Ustvari račun', guest: 'Nadaljuj brez prijave',
    noAccount: 'Še nimate računa?', hasAccount: 'Že imate račun?', backToLogin: 'Nazaj na prijavo',
    loading: 'Prosimo, počakajte ...', chooseLanguage: 'Izberite jezik',
    countryHint: 'Državljanstvo je predlagano glede na izbrani jezik. Lahko ga spremenite.',
    noSupabase: 'Povezava s Supabase še ni nastavljena. Preverite datoteko .env.local.',
    missingCountry: 'Izberite državljanstvo.', missingName: 'Vnesite ime.', mismatch: 'Gesli se ne ujemata.',
    missingEmail: 'Vnesite e-poštni naslov.', invalidLogin: 'Napačni prijavni podatki ali nepotrjen e-poštni naslov.',
    verifyEmail: 'Preverite e-pošto in potrdite svoj račun. Nato se lahko prijavite.',
    genericError: 'Prišlo je do napake. Poskusite znova.',
    countries: { RS: 'Srbija', MK: 'Severna Makedonija', BA: 'Bosna in Hercegovina', ME: 'Črna gora' },
  },
  en: {
    login: 'Log in', register: 'Register', welcome: 'Welcome back!', registerSubtitle: 'Create your account.',
    email: 'Email address', name: 'First name', country: 'Citizenship', chooseCountry: 'Select citizenship',
    password: 'Password', repeatPassword: 'Confirm password', show: 'Show', hide: 'Hide',
    loginButton: 'Log in', registerButton: 'Create account', guest: 'Continue without logging in',
    noAccount: "Don't have an account?", hasAccount: 'Already have an account?', backToLogin: 'Back to login',
    loading: 'Please wait ...', chooseLanguage: 'Choose language',
    countryHint: 'Citizenship is suggested based on language. You can change it.',
    noSupabase: 'Supabase is not configured. Check .env.local.',
    missingCountry: 'Select citizenship.', missingName: 'Enter your name.', mismatch: 'Passwords do not match.',
    missingEmail: 'Enter your email address.', invalidLogin: 'Incorrect login details or unconfirmed email.',
    verifyEmail: 'Check your email and confirm your account, then log in.',
    genericError: 'Something went wrong. Please try again.',
    countries: { RS: 'Serbia', MK: 'North Macedonia', BA: 'Bosnia and Herzegovina', ME: 'Montenegro' },
  },
  sr: {
    login: 'Prijava', register: 'Registracija', welcome: 'Dobro došli nazad!', registerSubtitle: 'Napravite svoj nalog.',
    email: 'E-mail adresa', name: 'Ime', country: 'Državljanstvo', chooseCountry: 'Izaberite državljanstvo',
    password: 'Lozinka', repeatPassword: 'Potvrdite lozinku', show: 'Prikaži', hide: 'Sakrij',
    loginButton: 'Prijava', registerButton: 'Napravi nalog', guest: 'Nastavi bez prijave',
    noAccount: 'Nemate nalog?', hasAccount: 'Već imate nalog?', backToLogin: 'Nazad na prijavu',
    loading: 'Sačekajte ...', chooseLanguage: 'Izaberite jezik',
    countryHint: 'Državljanstvo je predloženo na osnovu jezika. Možete ga promeniti.',
    noSupabase: 'Supabase nije podešen. Proverite .env.local.',
    missingCountry: 'Izaberite državljanstvo.', missingName: 'Unesite ime.', mismatch: 'Lozinke se ne poklapaju.',
    missingEmail: 'Unesite e-mail adresu.', invalidLogin: 'Pogrešni podaci za prijavu ili nepotvrđen e-mail.',
    verifyEmail: 'Proverite e-mail i potvrdite nalog, pa se prijavite.',
    genericError: 'Došlo je do greške. Pokušajte ponovo.',
    countries: { RS: 'Srbija', MK: 'Severna Makedonija', BA: 'Bosna i Hercegovina', ME: 'Crna Gora' },
  },
  mk: {
    login: 'Најава', register: 'Регистрација', welcome: 'Добредојдовте назад!', registerSubtitle: 'Создадете своја сметка.',
    email: 'Е-пошта', name: 'Име', country: 'Државјанство', chooseCountry: 'Изберете државјанство',
    password: 'Лозинка', repeatPassword: 'Потврдете ја лозинката', show: 'Прикажи', hide: 'Сокриј',
    loginButton: 'Најави се', registerButton: 'Создај сметка', guest: 'Продолжи без најава',
    noAccount: 'Немате сметка?', hasAccount: 'Веќе имате сметка?', backToLogin: 'Назад на најава',
    loading: 'Ве молиме почекајте ...', chooseLanguage: 'Изберете јазик',
    countryHint: 'Државјанството е предложено според јазикот. Може да го промените.',
    noSupabase: 'Supabase не е конфигуриран. Проверете ја .env.local.',
    missingCountry: 'Изберете државјанство.', missingName: 'Внесете име.', mismatch: 'Лозинките не се совпаѓаат.',
    missingEmail: 'Внесете е-пошта.', invalidLogin: 'Погрешни податоци за најава или непотврдена е-пошта.',
    verifyEmail: 'Проверете ја е-поштата и потврдете ја сметката, па најавете се.',
    genericError: 'Настана грешка. Обидете се повторно.',
    countries: { RS: 'Србија', MK: 'Северна Македонија', BA: 'Босна и Херцеговина', ME: 'Црна Гора' },
  },
  bs: {
    login: 'Prijava', register: 'Registracija', welcome: 'Dobro došli nazad!', registerSubtitle: 'Kreirajte svoj račun.',
    email: 'E-mail adresa', name: 'Ime', country: 'Državljanstvo', chooseCountry: 'Odaberite državljanstvo',
    password: 'Lozinka', repeatPassword: 'Potvrdite lozinku', show: 'Prikaži', hide: 'Sakrij',
    loginButton: 'Prijava', registerButton: 'Kreiraj račun', guest: 'Nastavi bez prijave',
    noAccount: 'Nemate račun?', hasAccount: 'Već imate račun?', backToLogin: 'Nazad na prijavu',
    loading: 'Molimo sačekajte ...', chooseLanguage: 'Odaberite jezik',
    countryHint: 'Državljanstvo je predloženo prema jeziku. Možete ga promijeniti.',
    noSupabase: 'Supabase nije podešen. Provjerite .env.local.',
    missingCountry: 'Odaberite državljanstvo.', missingName: 'Unesite ime.', mismatch: 'Lozinke se ne podudaraju.',
    missingEmail: 'Unesite e-mail adresu.', invalidLogin: 'Pogrešni podaci za prijavu ili nepotvrđena e-pošta.',
    verifyEmail: 'Provjerite e-poštu i potvrdite račun, zatim se prijavite.',
    genericError: 'Došlo je do greške. Pokušajte ponovo.',
    countries: { RS: 'Srbija', MK: 'Sjeverna Makedonija', BA: 'Bosna i Hercegovina', ME: 'Crna Gora' },
  },
  cnr: {
    login: 'Prijava', register: 'Registracija', welcome: 'Dobro došli nazad!', registerSubtitle: 'Napravite svoj nalog.',
    email: 'E-mail adresa', name: 'Ime', country: 'Državljanstvo', chooseCountry: 'Izaberite državljanstvo',
    password: 'Lozinka', repeatPassword: 'Potvrdite lozinku', show: 'Prikaži', hide: 'Sakrij',
    loginButton: 'Prijava', registerButton: 'Napravi nalog', guest: 'Nastavi bez prijave',
    noAccount: 'Nemate nalog?', hasAccount: 'Već imate nalog?', backToLogin: 'Nazad na prijavu',
    loading: 'Sačekajte ...', chooseLanguage: 'Izaberite jezik',
    countryHint: 'Državljanstvo je predloženo prema jeziku. Možete ga promijeniti.',
    noSupabase: 'Supabase nije podešen. Provjerite .env.local.',
    missingCountry: 'Izaberite državljanstvo.', missingName: 'Unesite ime.', mismatch: 'Lozinke se ne poklapaju.',
    missingEmail: 'Unesite e-mail adresu.', invalidLogin: 'Pogrešni podaci za prijavu ili nepotvrđen e-mail.',
    verifyEmail: 'Provjerite e-mail i potvrdite nalog, pa se prijavite.',
    genericError: 'Došlo je do greške. Pokušajte ponovo.',
    countries: { RS: 'Srbija', MK: 'Sjeverna Makedonija', BA: 'Bosna i Hercegovina', ME: 'Crna Gora' },
  },
} as const

type Language = keyof typeof TRANSLATIONS
const LANGUAGES: { code: Language; short: string; label: string; flag: string }[] = [
  { code: 'sl', short: 'SL', label: 'Slovenščina', flag: '🇸🇮' },
  { code: 'en', short: 'EN', label: 'English', flag: '🌐' },
  { code: 'sr', short: 'SR', label: 'Srpski', flag: '🇷🇸' },
  { code: 'mk', short: 'MK', label: 'Македонски', flag: '🇲🇰' },
  { code: 'bs', short: 'BS', label: 'Bosanski', flag: '🇧🇦' },
  { code: 'cnr', short: 'CG', label: 'Crnogorski', flag: '🇲🇪' },
]
const COUNTRY_CODES: CountryCode[] = ['RS', 'MK', 'BA', 'ME']
const COUNTRY_FOR_LANGUAGE: Partial<Record<Language, CountryCode>> = {
  sr: 'RS', mk: 'MK', bs: 'BA', cnr: 'ME',
}

function initialLanguage(): Language {
  try {
    const stored = localStorage.getItem('auslender.language')
    if (LANGUAGES.some((item) => item.code === stored)) return stored as Language
  } catch { /* Shramba ni vedno dovoljena, npr. v zasebnem načinu. */ }
  return 'sl'
}

// SVG zastavice: prikaz deluje tudi na Windows, kjer emoji zastavice niso podprte.
function LanguageFlag({ language }: { language: Language }) {
  const stripes = {
    sl: ['#ffffff', '#1354a6', '#e73549'],
    sr: ['#e42335', '#164f9c', '#ffffff'],
  } as const

  return (
    <svg className="auth-language-flag" viewBox="0 0 30 30" aria-hidden="true" focusable="false">
      {(language === 'sl' || language === 'sr') && (
        <>
          {stripes[language].map((color, index) => <rect key={color} x="0" y={index * 10} width="30" height="10" fill={color} />)}
          {language === 'sl' ? (
            <>
              <path d="M7 6.2h7v7.2c-.2 2.8-2.1 4.7-3.5 5.2-1.6-.6-3.3-2.5-3.5-5.2Z" fill="#fff" stroke="#c5cbd6" strokeWidth=".6" />
              <path d="m7.9 12.6 2.6-3.1 1.1 1.3 1.2-1.5 1.1 3.3" fill="none" stroke="#174c9a" strokeWidth="1" />
              <path d="M8 14.2q2.5 1.6 5.4 0M8.5 15.3q2 1.3 4.4 0" stroke="#1c65ba" strokeWidth=".7" fill="none" />
            </>
          ) : (
            <>
              <path d="M9 10h8l-.5 8-3.5 2-3.5-2Z" fill="#f7c74d" stroke="#ffffff" strokeWidth=".6" />
              <path d="M11 12h4v5h-4z" fill="#ffffff" />
              <path d="M13 11.6v5.8M11 14.6h4" stroke="#c9373b" strokeWidth=".7" />
            </>
          )}
        </>
      )}
      {language === 'mk' && (
        <>
          <rect width="30" height="30" fill="#d22630" />
          {Array.from({ length: 8 }, (_, index) => (
            <path key={index} d="M14 0h2l.8 12h-3.6Z" fill="#f8d246" transform={`rotate(${index * 45} 15 15)`} />
          ))}
          <circle cx="15" cy="15" r="5.1" fill="#f8d246" />
        </>
      )}
      {language === 'bs' && (
        <>
          <rect width="30" height="30" fill="#173a83" />
          <path d="M7 0H25V27Z" fill="#f9d229" />
          {Array.from({ length: 5 }, (_, index) => (
            <text key={index} x={4.5 + index * 3.5} y={5 + index * 4.2} fontSize="5.2" fill="#ffffff">★</text>
          ))}
        </>
      )}
      {language === 'cnr' && (
        <>
          <rect width="30" height="30" fill="#c72136" />
          <rect x="2" y="2" width="26" height="26" fill="none" stroke="#ebc45b" strokeWidth="2.6" />
          <path d="m15 8 2 3 4-1-2 4 2 4-5-1-1 4-1-4-5 1 2-4-2-4 4 1Z" fill="#edc45a" />
          <circle cx="15" cy="14" r="2.8" fill="#ffffff" stroke="#d5a848" strokeWidth="1" />
        </>
      )}
      {language === 'en' && (
        <>
          <circle cx="15" cy="15" r="15" fill="#235c94" />
          <g stroke="#fff" fill="none" strokeWidth="1.6">
            <circle cx="15" cy="15" r="9.6" />
            <path d="M5.5 15h19M15 5.4c-6 5.2-6 14 0 19.2M15 5.4c6 5.2 6 14 0 19.2M8 9.3h14M8 20.7h14" />
          </g>
        </>
      )}
    </svg>
  )
}

function MountainLogo() {
  // Dva preprosta gorska vrhova, v slogu iz potrjenega mockupa.
  return (
    <svg viewBox="0 0 60 34" aria-hidden="true" focusable="false" className="auth-logo-mark">
      <path d="M3 30 17 13 29 27" fill="none" stroke="currentColor" strokeWidth="3" strokeLinecap="round" strokeLinejoin="round" />
      <path d="M20 17 32 4 56 29" fill="none" stroke="currentColor" strokeWidth="3" strokeLinecap="round" strokeLinejoin="round" />
    </svg>
  )
}

// Prilagojen meni namesto sistemskega <select>, da ima enak izgled na Windows in Androidu.
function LanguagePicker({ language, onChange, label }: {
  language: Language
  onChange: (value: Language) => void
  label: string
}) {
  const [open, setOpen] = useState(false)
  const rootRef = useRef<HTMLDivElement>(null)
  const triggerRef = useRef<HTMLButtonElement>(null)
  const optionRefs = useRef<(HTMLButtonElement | null)[]>([])
  const selected = LANGUAGES.find((item) => item.code === language) ?? LANGUAGES[0]

  useEffect(() => {
    if (!open) return
    function onPointerDown(event: PointerEvent) {
      if (!rootRef.current?.contains(event.target as Node)) setOpen(false)
    }
    function onEscape(event: globalThis.KeyboardEvent) {
      if (event.key === 'Escape') {
        setOpen(false)
        triggerRef.current?.focus()
      }
    }
    document.addEventListener('pointerdown', onPointerDown)
    document.addEventListener('keydown', onEscape)
    return () => {
      document.removeEventListener('pointerdown', onPointerDown)
      document.removeEventListener('keydown', onEscape)
    }
  }, [open])

  function selectLanguage(next: Language) {
    onChange(next)
    setOpen(false)
    triggerRef.current?.focus()
  }

  function menuKeyDown(event: KeyboardEvent<HTMLDivElement>) {
    if (!['ArrowDown', 'ArrowUp', 'Home', 'End'].includes(event.key)) return
    event.preventDefault()
    const currentIndex = optionRefs.current.findIndex((item) => item === document.activeElement)
    const count = LANGUAGES.length
    const nextIndex = event.key === 'Home' ? 0
      : event.key === 'End' ? count - 1
      : event.key === 'ArrowDown' ? (currentIndex + 1 + count) % count
      : (currentIndex - 1 + count) % count
    optionRefs.current[nextIndex]?.focus()
  }

  return (
    <div className="auth-language-picker" ref={rootRef}>
      <button
        ref={triggerRef}
        className="auth-language-trigger"
        type="button"
        aria-label={`${label}: ${selected.label}`}
        aria-haspopup="menu"
        aria-expanded={open}
        onClick={() => setOpen((current) => !current)}
      >
        <LanguageFlag language={language} />
        <span className="auth-language-code">{selected.short}</span>
        <svg className={`auth-language-chevron${open ? ' auth-language-chevron-open' : ''}`} viewBox="0 0 16 16" aria-hidden="true">
          <path d="m3 6 5 5 5-5" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" />
        </svg>
      </button>
      {open && (
        <div className="auth-language-menu" role="menu" aria-label={label} onKeyDown={menuKeyDown}>
          {LANGUAGES.map((item, index) => (
            <button
              key={item.code}
              ref={(node) => { optionRefs.current[index] = node }}
              className={`auth-language-option${item.code === language ? ' auth-language-option-active' : ''}`}
              type="button"
              role="menuitemradio"
              aria-checked={item.code === language}
              onClick={() => selectLanguage(item.code)}
            >
              <LanguageFlag language={item.code} />
              <span className="auth-language-option-name">{item.label}</span>
              <span className="auth-language-option-short">{item.short}</span>
              {item.code === language && (
                <svg className="auth-language-selected-icon" viewBox="0 0 16 16" aria-hidden="true">
                  <path d="m3 8 3.2 3.2L13 4.5" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" />
                </svg>
              )}
            </button>
          ))}
        </div>
      )}
    </div>
  )
}

function FieldIcon({ type }: { type: 'user' | 'mail' | 'lock' | 'globe' }) {
  const paths: Record<typeof type, ReactNode> = {
    user: <><circle cx="12" cy="8" r="3" /><path d="M5 21v-2a7 7 0 0 1 14 0v2" /></>,
    mail: <><rect x="3" y="5" width="18" height="14" rx="2" /><path d="m4 7 8 6 8-6" /></>,
    lock: <><rect x="5" y="10" width="14" height="11" rx="2" /><path d="M8 10V7a4 4 0 0 1 8 0v3M12 14v3" /></>,
    globe: <><circle cx="12" cy="12" r="9" /><path d="M3 12h18M12 3a15 15 0 0 1 0 18M12 3a15 15 0 0 0 0 18" /></>,
  }
  return (
    <svg viewBox="0 0 24 24" className="auth-field-icon" aria-hidden="true" fill="none" stroke="currentColor" strokeWidth="1.7" strokeLinecap="round" strokeLinejoin="round">
      {paths[type]}
    </svg>
  )
}

function PasswordField({ value, onChange, placeholder, autoComplete, showText, hideText }: {
  value: string
  onChange: (value: string) => void
  placeholder: string
  autoComplete: 'current-password' | 'new-password'
  showText: string
  hideText: string
}) {
  const [visible, setVisible] = useState(false)
  return (
    <div className="auth-input-wrap">
      <span className="auth-field-label" aria-hidden="true">{placeholder}</span>
      <FieldIcon type="lock" />
      <input
        aria-label={placeholder}
        autoComplete={autoComplete}
        type={visible ? 'text' : 'password'}
        value={value}
        minLength={8}
        required
        placeholder={placeholder}
        onChange={(event) => onChange(event.target.value)}
      />
      <button type="button" className="auth-eye" aria-label={visible ? hideText : showText} onClick={() => setVisible((v) => !v)}>
        {visible ? hideText : showText}
      </button>
    </div>
  )
}

export default function AuthPage({ onContinue }: Props) {
  const [mode, setMode] = useState<Mode>('login')
  const [language, setLanguage] = useState<Language>(initialLanguage)
  const [loginEmail, setLoginEmail] = useState('')
  const [name, setName] = useState('')
  const [email, setEmail] = useState('')
  const [country, setCountry] = useState<CountryCode | ''>(() => COUNTRY_FOR_LANGUAGE[initialLanguage()] ?? '')
  const [countryManuallySelected, setCountryManuallySelected] = useState(false)
  const [availableCountries, setAvailableCountries] = useState<CountryCode[]>(COUNTRY_CODES)
  const [password, setPassword] = useState('')
  const [passwordRepeat, setPasswordRepeat] = useState('')
  const [busy, setBusy] = useState(false)
  const [errorMessage, setErrorMessage] = useState('')
  const [successMessage, setSuccessMessage] = useState('')
  const t = TRANSLATIONS[language]

  useEffect(() => {
    if (mode !== 'register' || !supabase) return
    let cancelled = false
    void (async () => {
      const { data, error } = await supabase.from('drzave').select('koda').in('koda', COUNTRY_CODES)
      if (cancelled || error || !Array.isArray(data)) return
      const codes = data.map((item) => item.koda)
      if (codes.length > 0) setAvailableCountries(COUNTRY_CODES.filter((code) => codes.includes(code)))
    })()
    return () => { cancelled = true }
  }, [mode])

  function changeLanguage(next: Language) {
    setLanguage(next)
    if (!countryManuallySelected) setCountry(COUNTRY_FOR_LANGUAGE[next] ?? '')
    setErrorMessage('')
    setSuccessMessage('')
    try { localStorage.setItem('auslender.language', next) } catch { /* Opcionalno. */ }
  }

  function switchMode(next: Mode) {
    setMode(next)
    if (next === 'register' && !countryManuallySelected) setCountry(COUNTRY_FOR_LANGUAGE[language] ?? '')
    setErrorMessage('')
    setSuccessMessage('')
    setPassword('')
    setPasswordRepeat('')
  }

  async function submit(event: FormEvent<HTMLFormElement>) {
    event.preventDefault()
    setErrorMessage('')
    setSuccessMessage('')

    if (!supabase) {
      setErrorMessage(t.noSupabase)
      return
    }

    setBusy(true)
    try {
      if (mode === 'register') {
        const normalizedName = name.trim()
        const normalizedEmail = email.trim().toLowerCase()
        if (!normalizedName) throw new Error(t.missingName)
        if (!country) throw new Error(t.missingCountry)
        if (password !== passwordRepeat) throw new Error(t.mismatch)

        const { data, error } = await supabase.auth.signUp({
          email: normalizedEmail,
          password,
          options: {
            data: { puno_ime: normalizedName, drzavljanstvo: country, jezik: contentLanguage(language) } satisfies UserSignupMetadata,
          },
        })
        if (error) throw error
        if (data.session) {
          onContinue('authenticated')
        } else {
          setSuccessMessage(t.verifyEmail)
          setPassword('')
          setPasswordRepeat('')
        }
      } else {
        const normalizedEmail = loginEmail.trim().toLowerCase()
        if (!normalizedEmail) throw new Error(t.missingEmail)
        const { error } = await supabase.auth.signInWithPassword({ email: normalizedEmail, password })
        if (error) throw new Error(t.invalidLogin)
        onContinue('authenticated')
      }
    } catch (error) {
      setErrorMessage(error instanceof Error ? error.message : t.genericError)
    } finally {
      setBusy(false)
    }
  }

  return (
    <main className="auth-page">
      <section className="auth-shell" aria-label="Auslender SI" lang={language === 'cnr' ? 'sr' : language}>
        <header className="auth-header">
          <svg className="auth-header-shape" viewBox="0 0 430 153" preserveAspectRatio="none" aria-hidden="true" focusable="false">
            <defs>
              <linearGradient id="auth-header-gradient" x1="0" y1="0" x2="1" y2="0">
                <stop offset="0" stopColor="#245b8e" />
                <stop offset="1" stopColor="#17486f" />
              </linearGradient>
            </defs>
            <path d="M0 0H430V126C355 151 296 136 220 124C141 109 74 119 0 148Z" fill="url(#auth-header-gradient)" />
          </svg>
          <a className="auth-brand" href="#" onClick={(event) => event.preventDefault()} aria-label="Auslender SI">
            <MountainLogo />
            <span>Auslender SI</span>
          </a>
          <LanguagePicker language={language} onChange={changeLanguage} label={t.chooseLanguage} />
        </header>

        <div className="auth-illustration" role="img" aria-label="Ljubljana" />

        <div className="auth-body">
          <h1>{mode === 'login' ? t.login : t.register}</h1>
          <p className="auth-subtitle">{mode === 'login' ? t.welcome : t.registerSubtitle}</p>

          {mode === 'login' && (
            <button type="button" className="auth-guest auth-guest-prominent" onClick={() => onContinue('guest')}>
              {t.guest} <span aria-hidden="true">→</span>
            </button>
          )}

          <form onSubmit={(event) => { void submit(event) }} className="auth-form">
            {mode === 'login' ? (
              <>
                <div className="auth-input-wrap">
                  <span className="auth-field-label" aria-hidden="true">{t.email}</span>
                  <FieldIcon type="mail" />
                  <input aria-label={t.email} autoComplete="email" type="email" placeholder={t.email} value={loginEmail} onChange={(event) => setLoginEmail(event.target.value)} required />
                </div>
                <PasswordField value={password} onChange={setPassword} placeholder={t.password} autoComplete="current-password" showText={t.show} hideText={t.hide} />
              </>
            ) : (
              <>
                <div className="auth-input-wrap">
                  <span className="auth-field-label" aria-hidden="true">{t.name}</span>
                  <FieldIcon type="user" />
                  <input aria-label={t.name} autoComplete="given-name" type="text" placeholder={t.name} value={name} maxLength={60} onChange={(event) => setName(event.target.value)} required />
                </div>
                <div className="auth-input-wrap">
                  <span className="auth-field-label" aria-hidden="true">{t.email}</span>
                  <FieldIcon type="mail" />
                  <input aria-label={t.email} autoComplete="email" type="email" placeholder={t.email} value={email} onChange={(event) => setEmail(event.target.value)} required />
                </div>
                <div className="auth-input-wrap">
                  <span className="auth-field-label" aria-hidden="true">{t.country}</span>
                  <FieldIcon type="globe" />
                  <select aria-label={t.country} value={country} required onChange={(event) => { setCountry(event.target.value as CountryCode | ''); setCountryManuallySelected(true) }}>
                    <option value="">{t.chooseCountry}</option>
                    {availableCountries.map((code) => <option value={code} key={code}>{t.countries[code]}</option>)}
                  </select>
                </div>
                {COUNTRY_FOR_LANGUAGE[language] && !countryManuallySelected && <p className="auth-helper">{t.countryHint}</p>}
                <PasswordField value={password} onChange={setPassword} placeholder={t.password} autoComplete="new-password" showText={t.show} hideText={t.hide} />
                <PasswordField value={passwordRepeat} onChange={setPasswordRepeat} placeholder={t.repeatPassword} autoComplete="new-password" showText={t.show} hideText={t.hide} />
              </>
            )}

            {errorMessage && <p role="alert" className="auth-feedback auth-feedback-error">{errorMessage}</p>}
            {successMessage && <p role="status" className="auth-feedback auth-feedback-success">{successMessage}</p>}

            <button type="submit" className="auth-primary" disabled={busy}>
              {busy ? t.loading : mode === 'login' ? t.loginButton : t.registerButton} <span aria-hidden="true">→</span>
            </button>
          </form>

          <div className="auth-secondary">
            {mode === 'login' ? (
              <><p>{t.noAccount}</p><button className="auth-register" type="button" onClick={() => switchMode('register')}>{t.register}</button></>
            ) : (
              <><p>{t.hasAccount}</p><button className="auth-register" type="button" onClick={() => switchMode('login')}>{t.backToLogin}</button>
                <button type="button" className="auth-guest" onClick={() => onContinue('guest')}>{t.guest}</button></>
            )}
          </div>
        </div>
        <div className="auth-bottom-waves" aria-hidden="true" />
      </section>
    </main>
  )
}
