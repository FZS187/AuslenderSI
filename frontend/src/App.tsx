import { useCallback, useEffect, useState } from 'react'
import AuthPage, { type AccessMode } from './pages/AuthPage'
import SplashIntro from './components/SplashIntro'
import HomePage from './pages/HomePage'
import { supabase } from './lib/supabase'
import { initialLanguage, languageKey, locale } from './language'

function shouldShowIntro(): boolean {
  // Uvod predvajamo samo ob nalaganju aplikacije (F5 za preizkus),
  // ne ob prehodu med stranmi. Spoštujemo nastavitev manj animacij.
  return typeof window !== 'undefined' &&
    !window.matchMedia('(prefers-reduced-motion: reduce)').matches
}

export default function App() {
  const [access, setAccess] = useState<AccessMode | null>(null)
  const [language, setLanguage] = useState(initialLanguage)
  useEffect(() => {
    document.documentElement.lang = locale(language)
    try {
      localStorage.setItem(languageKey, language)
    } catch { /* The in-memory selection still works when storage is blocked. */ }
  }, [language])
  const [introVisible, setIntroVisible] = useState(shouldShowIntro)

  const completeIntro = useCallback(() => setIntroVisible(false), [])

  useEffect(() => {
    if (!supabase) return
    let active = true

    void supabase.auth.getSession().then(({ data }) => {
      if (active && data.session) setAccess('authenticated')
    }).catch(() => {
      // Ob nedosegljivem strežniku je prijava še vedno na voljo.
    })

    const { data: { subscription } } = supabase.auth.onAuthStateChange((_event, session) => {
      if (session) setAccess('authenticated')
      else setAccess((previous) => previous === 'authenticated' ? null : previous)
    })

    return () => {
      active = false
      subscription.unsubscribe()
    }
  }, [])

  return (
    <div className={introVisible ? 'app-root app-root--intro' : 'app-root'}>
      <div aria-hidden={introVisible} inert={introVisible}>
        {!access ? (
          <AuthPage language={language} onLanguageChange={setLanguage} onContinue={setAccess} />
        ) : (
          <HomePage
            language={language}
            onLanguageChange={setLanguage}
            access={access}
            onRequireLogin={() => setAccess(null)}
            onSignOut={() => {
              if (access === 'authenticated') void supabase?.auth.signOut()
              setAccess(null)
            }}
          />
        )}
      </div>
      {introVisible && <SplashIntro onComplete={completeIntro} />}
    </div>
  )
}
