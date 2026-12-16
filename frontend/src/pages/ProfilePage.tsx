import { useEffect, useState, type ReactNode } from 'react'
import { db } from '../services/common'
import { supabase } from '../lib/supabase'
import type { Tables } from '../types/supabase'
import '../profile.css'

type Language = 'sl' | 'en' | 'sr' | 'mk' | 'bs' | 'cnr'
type Props = {
  language: Language
  languageControl: ReactNode
  userId: string | null
  onRequireLogin: () => void
  onSignOut: () => void
  onProfileUpdated: () => void
}

const messages = {
  sl: { title: 'Moj profil', intro: '', name: 'Ime', email: 'E-poštni naslov', citizenship: 'Državljanstvo', language: 'Jezik aplikacije', save: 'Shrani spremembe', saving: 'Shranjevanje ...', saved: 'Podatki so shranjeni.', updateError: 'Podatkov ni bilo mogoče shraniti.', loading: 'Nalaganje profila ...', login: 'Prijava', guest: 'Za ogled in urejanje profila se prijavite.', logout: 'Odjava', emailNote: 'Za spremembo e-pošte boste morda morali potrditi novi naslov.', pendingEmail: 'Zahteva za spremembo e-pošte je poslana. Preverite e-poštna naslova.', invalidEmail: 'Vnesite veljaven e-poštni naslov.', retry: 'Poskusi znova', choose: 'Izberite državljanstvo' },
  en: { title: 'My profile', intro: 'Manage your account and settings.', name: 'First name', email: 'Email address', citizenship: 'Citizenship', language: 'App language', save: 'Save changes', saving: 'Saving ...', saved: 'Changes saved.', updateError: 'Could not save your changes.', loading: 'Loading profile ...', login: 'Log in', guest: 'Log in to view and edit your profile.', logout: 'Log out', emailNote: 'Changing email may require confirmation of the new address.', pendingEmail: 'Email change requested. Check your email addresses.', invalidEmail: 'Enter a valid email address.', retry: 'Try again', choose: 'Choose citizenship' },
  sr: { title: 'Moj profil', intro: 'Upravljajte nalogom i podešavanjima.', name: 'Ime', email: 'E-mail adresa', citizenship: 'Državljanstvo', language: 'Jezik aplikacije', save: 'Sačuvaj izmene', saving: 'Čuvanje ...', saved: 'Podaci su sačuvani.', updateError: 'Nije moguće sačuvati izmene.', loading: 'Učitavanje profila ...', login: 'Prijava', guest: 'Prijavite se da vidite i uredite svoj profil.', logout: 'Odjava', emailNote: 'Promena e-mail adrese može zahtevati potvrdu nove adrese.', pendingEmail: 'Zahtev za promenu e-mail adrese je poslat. Proverite poštu.', invalidEmail: 'Unesite ispravnu e-mail adresu.', retry: 'Pokušaj ponovo', choose: 'Izaberite državljanstvo' },
  mk: { title: 'Мој профил', intro: 'Уредете ја сметката и поставките.', name: 'Име', email: 'Е-пошта', citizenship: 'Државјанство', language: 'Јазик на апликацијата', save: 'Зачувај', saving: 'Се зачувува ...', saved: 'Промените се зачувани.', updateError: 'Не може да се зачуваат промените.', loading: 'Се вчитува профилот ...', login: 'Најава', guest: 'Најавете се за да го уредите профилот.', logout: 'Одјава', emailNote: 'Можеби ќе треба да ја потврдите новата е-пошта.', pendingEmail: 'Проверете ја вашата е-пошта.', invalidEmail: 'Внесете валидна е-пошта.', retry: 'Обиди се повторно', choose: 'Изберете државјанство' },
  bs: { title: 'Moj profil', intro: 'Upravljajte svojim računom i postavkama.', name: 'Ime', email: 'E-mail adresa', citizenship: 'Državljanstvo', language: 'Jezik aplikacije', save: 'Sačuvaj promjene', saving: 'Čuvanje ...', saved: 'Podaci su sačuvani.', updateError: 'Nije moguće sačuvati promjene.', loading: 'Učitavanje profila ...', login: 'Prijava', guest: 'Prijavite se da uredite profil.', logout: 'Odjava', emailNote: 'Promjena e-mail adrese može zahtijevati potvrdu.', pendingEmail: 'Provjerite svoju e-poštu.', invalidEmail: 'Unesite ispravnu e-mail adresu.', retry: 'Pokušaj ponovo', choose: 'Odaberite državljanstvo' },
  cnr: { title: 'Moj profil', intro: 'Upravljajte svojim nalogom i postavkama.', name: 'Ime', email: 'E-mail adresa', citizenship: 'Državljanstvo', language: 'Jezik aplikacije', save: 'Sačuvaj promjene', saving: 'Čuvanje ...', saved: 'Podaci su sačuvani.', updateError: 'Nije moguće sačuvati promjene.', loading: 'Učitavanje profila ...', login: 'Prijava', guest: 'Prijavite se da uredite profil.', logout: 'Odjava', emailNote: 'Promjena e-mail adrese može zahtijevati potvrdu.', pendingEmail: 'Provjerite svoju e-poštu.', invalidEmail: 'Unesite ispravnu e-mail adresu.', retry: 'Pokušaj ponovo', choose: 'Izaberite državljanstvo' },
} as const

const offeredCountries = ['RS', 'MK', 'BA', 'ME'] as const

export default function ProfilePage({ language, languageControl, userId, onRequireLogin, onSignOut, onProfileUpdated }: Props) {
  const t = messages[language]
  const [profile, setProfile] = useState<Tables<'uporabniki'> | null>(null)
  const [name, setName] = useState('')
  const [email, setEmail] = useState('')
  const [citizenship, setCitizenship] = useState('')
  const [loading, setLoading] = useState(Boolean(userId))
  const [saving, setSaving] = useState(false)
  const [error, setError] = useState('')
  const [, setSuccess] = useState('')
  const [revision, setRevision] = useState(0)

  useEffect(() => {
    if (!userId) return
    let active = true
    void (async () => {
      try {
        const { data: { user }, error: authError } = await db().auth.getUser()
        if (authError || !user || user.id !== userId) throw new Error('Invalid session')
        const { data } = await db().from('uporabniki').select('*').eq('id', userId).single().throwOnError()
        if (!active) return
        setProfile(data)
        setName(data.puno_ime ?? '')
        setEmail(data.email ?? user.email ?? '')
        setCitizenship(data.drzavljanstvo ?? '')
        setError('')
      } catch { if (active) setError(t.updateError) }
      finally { if (active) setLoading(false) }
    })()
    return () => { active = false }
  }, [userId, revision, t.updateError])

  type EditableField = 'name' | 'email' | 'citizenship'
  const [menuField, setMenuField] = useState<EditableField | null>(null)
  const [editingField, setEditingField] = useState<EditableField | null>(null)

  const editText = {
    sl: { edit: 'Uredi', cancel: 'Prekliči', confirm: 'Potrdi spremembo', emptyName: 'Vnesite ime.' },
    en: { edit: 'Edit', cancel: 'Cancel', confirm: 'Save change', emptyName: 'Enter your name.' },
    sr: { edit: 'Izmeni', cancel: 'Otkaži', confirm: 'Sačuvaj izmenu', emptyName: 'Unesite ime.' },
    mk: { edit: 'Измени', cancel: 'Откажи', confirm: 'Зачувај', emptyName: 'Внесете име.' },
    bs: { edit: 'Izmijeni', cancel: 'Otkaži', confirm: 'Sačuvaj izmjenu', emptyName: 'Unesite ime.' },
    cnr: { edit: 'Izmijeni', cancel: 'Otkaži', confirm: 'Sačuvaj izmjenu', emptyName: 'Unesite ime.' },
  }[language]

  function cancelEdit() {
    setName(profile?.puno_ime ?? '')
    setEmail(profile?.email ?? '')
    setCitizenship(profile?.drzavljanstvo ?? '')
    setEditingField(null)
    setMenuField(null)
    setError('')
  }

  async function saveField(field: EditableField) {
    if (!userId || !profile || saving) return
    const cleaned = field === 'name' ? name.trim() : field === 'email' ? email.trim() : citizenship
    if (field === 'name' && !cleaned) { setError(editText.emptyName); return }
    if (field === 'email' && !/^\S+@\S+\.\S+$/.test(cleaned)) { setError(t.invalidEmail); return }
    setSaving(true)
    setError('')
    setSuccess('')
    try {
      const { data: { user }, error: authError } = await db().auth.getUser()
      if (authError || !user || user.id !== userId) throw new Error('Invalid session')
      if (field === 'email') {
        if (!supabase) throw new Error('Missing client')
        if (cleaned !== user.email) {
          const { error: emailError } = await supabase.auth.updateUser({ email: cleaned })
          if (emailError) throw emailError
          setSuccess(t.pendingEmail)
        }
        // Mail is synced to public.uporabniki by the backend trigger after confirmation.
        setEmail(profile.email ?? user.email ?? '')
      } else {
        const update = field === 'name' ? { puno_ime: cleaned } : { drzavljanstvo: cleaned || null }
        await db().from('uporabniki').update(update).eq('id', userId).throwOnError()
        setProfile(old => old ? { ...old, ...update } : old)
        setSuccess(t.saved)
        onProfileUpdated()
      }
      setEditingField(null)
      setMenuField(null)
    } catch { setError(t.updateError) }
    finally { setSaving(false) }
  }

  function detailRow(field: EditableField, label: string, value: string) {
    const active = editingField === field
    return <div className="profile-detail-row" key={field}>
      <span className="profile-detail-label">{label}</span>
      {!active ? <div className="profile-detail-value-row">
        <button type="button" className="profile-detail-value" onClick={() => setMenuField(old => old === field ? null : field)} aria-expanded={menuField === field}>
          <span>{value || '—'}</span><span className="profile-detail-chevron" aria-hidden="true">›</span>
        </button>
        {menuField === field && <button type="button" className="profile-edit-option" onClick={() => { setEditingField(field); setMenuField(null); setError(''); setSuccess('') }}>{editText.edit}</button>}
      </div> : <div className="profile-detail-edit">
        {field === 'citizenship' ? <select aria-label={label} value={citizenship} onChange={event => setCitizenship(event.target.value)}>
          <option value="">{t.choose}</option>
          {[...offeredCountries, ...(citizenship && !offeredCountries.some(code => code === citizenship) ? [citizenship] : [])].map(code => <option value={code} key={code}>{countryNames(code)}</option>)}
        </select> : <input aria-label={label} autoFocus type={field === 'email' ? 'email' : 'text'} maxLength={field === 'name' ? 80 : undefined} value={field === 'email' ? email : name} onChange={event => field === 'email' ? setEmail(event.target.value) : setName(event.target.value)} onKeyDown={event => { if (event.key === 'Enter') { event.preventDefault(); void saveField(field) } if (event.key === 'Escape') cancelEdit() }} />}
        <button type="button" className="profile-field-confirm" disabled={saving} title={editText.confirm} aria-label={editText.confirm} onClick={() => { void saveField(field) }}>✓</button>
        <button type="button" className="profile-field-cancel" disabled={saving} title={editText.cancel} aria-label={editText.cancel} onClick={cancelEdit}>×</button>
      </div>}
    </div>
  }

  const countryNames = (code: string) => {
    try { return code === 'MK' ? ({ sl: 'Makedonija', en: 'Macedonia', sr: 'Makedonija', mk: 'Македонија', bs: 'Makedonija', cnr: 'Makedonija' }[language]) : (new Intl.DisplayNames([language === 'cnr' ? 'sr-Latn' : language], { type: 'region' }).of(code) ?? code) }
    catch { return code }
  }

  return <section className="profile-page">
    <h1>{t.title}</h1>
    {!userId ? <div className="profile-card profile-guest"><p>{t.guest}</p><button className="profile-primary" type="button" onClick={onRequireLogin}>{t.login}</button></div>
      : loading ? <p role="status">{t.loading}</p>
        : !profile ? <div className="profile-card"><p role="alert">{error || t.updateError}</p><button className="profile-primary" type="button" onClick={() => { setLoading(true); setRevision(value => value + 1) }}>{t.retry}</button></div>
          : <div className="profile-card profile-card--details">
            <div className="profile-language-row"><span>{t.language}</span>{languageControl}</div>
            {detailRow('name', t.name, profile.puno_ime ?? '')}
            {detailRow('email', t.email, profile.email ?? '')}
            {detailRow('citizenship', t.citizenship, profile.drzavljanstvo ? countryNames(profile.drzavljanstvo) : '')}
            {error && <p className="profile-message profile-message--error" role="alert">{error}</p>}
          </div>}
    {userId && <button className="profile-signout" type="button" onClick={onSignOut}>
      <svg viewBox="0 0 24 24" stroke="currentColor" strokeWidth="1.8" strokeLinecap="round" strokeLinejoin="round" fill="none" aria-hidden="true"><path d="M10 4H5v16h5M14 8l5 4-5 4M9 12h10" /></svg>
      <span>{t.logout}</span>
    </button>}
  </section>
}
