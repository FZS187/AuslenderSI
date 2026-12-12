import { useCallback, useEffect, useState } from 'react'
import AuthPage, { type AccessMode } from './pages/AuthPage'
import SplashIntro from './components/SplashIntro'
import { supabase } from './lib/supabase'

function shouldShowIntro(): boolean {
  // Uvod predvajamo samo ob nalaganju aplikacije (F5 za preizkus),
  // ne ob prehodu med stranmi. Spoštujemo nastavitev manj animacij.
  return typeof window !== 'undefined' &&
    !window.matchMedia('(prefers-reduced-motion: reduce)').matches
}

export default function App() {
  const [access, setAccess] = useState<AccessMode | null>(null)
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
      else setAccess((previous: AccessMode | null) => previous === 'authenticated' ? null : previous)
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
          <AuthPage onContinue={setAccess} />
        ) : (
          <main className="mx-auto flex min-h-svh max-w-xl flex-col justify-center gap-5 px-7 text-center">
            <h1 className="text-3xl font-bold text-[#102b55]">Auslender SI</h1>
            <p className="text-lg text-slate-600">
              {access === 'guest' ? 'Nadaljevali ste brez prijave.' : 'Uspešno ste prijavljeni.'}
            </p>
            <p className="text-sm text-slate-500">Tukaj bomo v naslednjem koraku dodali zaslon »Izberite postopek«.</p>
            <button className="rounded-2xl bg-[#205887] p-4 font-semibold text-white" onClick={() => {
              if (access === 'authenticated') void supabase?.auth.signOut()
              setAccess(null)
            }}>
              {access === 'guest' ? 'Nazaj na prijavo' : 'Odjava'}
            </button>
          </main>
        )}
      </div>
      {introVisible && <SplashIntro onComplete={completeIntro} />}
    </div>
  )
}
