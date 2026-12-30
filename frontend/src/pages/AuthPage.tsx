import LanguagePicker from '../components/LanguagePicker'
import { offeredCountries, registrationCountry, type CountryCode, type Language } from '../language'
import { contentLanguage } from '../services/common'
import { useEffect, useState, type FormEvent, type ReactNode } from 'react'
import { supabase } from '../lib/supabase'
import type { UserSignupMetadata } from '../types/database'
import '../auth.css'

type Mode = 'login' | 'register'
export type AccessMode = 'guest' | 'authenticated'

type Props = {
  language: Language
  onLanguageChange: (language: Language) => void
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
    countries: { RS: 'Srbija', MK: 'Severna Makedonija', BA: 'Bosna in Hercegovina', HR: 'Hrvaška', ME: 'Črna gora' },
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
    countries: { RS: 'Serbia', MK: 'North Macedonia', BA: 'Bosnia and Herzegovina', HR: 'Croatia', ME: 'Montenegro' },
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
    countries: { RS: 'Srbija', MK: 'Severna Makedonija', BA: 'Bosna i Hercegovina', HR: 'Hrvatska', ME: 'Crna Gora' },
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
    countries: { RS: 'Србија', MK: 'Северна Македонија', BA: 'Босна и Херцеговина', HR: 'Хрватска', ME: 'Црна Гора' },
  },
} as const

function MountainLogo() {
  // Dva preprosta gorska vrhova, v slogu iz potrjenega mockupa.
  return (
    <svg viewBox="0 0 60 34" aria-hidden="true" focusable="false" className="auth-logo-mark">
      <path d="M3 30 17 13 29 27" fill="none" stroke="currentColor" strokeWidth="3" strokeLinecap="round" strokeLinejoin="round" />
      <path d="M20 17 32 4 56 29" fill="none" stroke="currentColor" strokeWidth="3" strokeLinecap="round" strokeLinejoin="round" />
    </svg>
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

export default function AuthPage({ onContinue, language, onLanguageChange }: Props) {
  const [mode, setMode] = useState<Mode>('login')
  const [loginEmail, setLoginEmail] = useState('')
  const [name, setName] = useState('')
  const [email, setEmail] = useState('')
  const [selectedCountry, setSelectedCountry] = useState<CountryCode | ''>()
  const country = registrationCountry(language, selectedCountry)
  const [availableCountries, setAvailableCountries] = useState<readonly CountryCode[]>(offeredCountries)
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
      const { data, error } = await supabase.from('drzave').select('koda').in('koda', offeredCountries)
      if (cancelled || error || !Array.isArray(data)) return
      const codes = data.map((item) => item.koda)
      if (codes.length > 0) setAvailableCountries(offeredCountries.filter((code) => codes.includes(code)))
    })()
    return () => { cancelled = true }
  }, [mode])

  function changeLanguage(next: Language) {
    onLanguageChange(next)
    setErrorMessage('')
    setSuccessMessage('')
  }

  function switchMode(next: Mode) {
    setMode(next)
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
      <section className="auth-shell" aria-label="Auslender SI">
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
                  <select aria-label={t.country} value={country} required onChange={event => setSelectedCountry(event.target.value as CountryCode | '')}>
                    <option value="">{t.chooseCountry}</option>
                    {availableCountries.map((code) => <option value={code} key={code}>{t.countries[code]}</option>)}
                  </select>
                </div>
                {country && selectedCountry === undefined && <p className="auth-helper">{t.countryHint}</p>}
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
