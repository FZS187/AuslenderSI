import { useEffect } from 'react'
import '../splash.css'

type SplashIntroProps = {
  onComplete: () => void
}

// Trajanje mora ustrezati CSS animacijam v splash.css.
const INTRO_DURATION_MS = 2600

/**
 * Uvod je prehod v pravo prijavno stran: napis potuje v zgornji levi kot,
 * ljubljanska ilustracija se premakne pod glavo, modra glava pa se spusti.
 * Ni gumba za preskok in ni zamenjave celotnega zaslona s praznino.
 */
export default function SplashIntro({ onComplete }: SplashIntroProps) {
  useEffect(() => {
    // Rezervni zaključek, če brskalnik ne sproži dogodka animationend.
    const timer = window.setTimeout(onComplete, INTRO_DURATION_MS + 180)
    return () => window.clearTimeout(timer)
  }, [onComplete])

  return (
    <div
      className="intro-overlay"
      role="status"
      aria-label="Auslender SI – uvodna animacija"
      onAnimationEnd={(event) => {
        if (event.target === event.currentTarget) onComplete()
      }}
    >
      <div className="intro-frame">
        <div className="intro-ambient" aria-hidden="true" />
        <div className="intro-hero" aria-hidden="true" />
        <svg
          className="intro-header-wave"
          viewBox="0 0 430 153"
          preserveAspectRatio="none"
          aria-hidden="true"
          focusable="false"
        >
          <defs>
            <linearGradient id="intro-blue-gradient" x1="0" y1="0" x2="1" y2="0">
              <stop offset="0" stopColor="#245b8e" />
              <stop offset="1" stopColor="#17486f" />
            </linearGradient>
          </defs>
          <path d="M0 0H430V126C355 151 296 136 220 124C141 109 74 119 0 148Z" fill="url(#intro-blue-gradient)" />
        </svg>
        <div className="intro-brand" aria-hidden="true">
          <svg className="intro-logo" viewBox="0 0 60 34" focusable="false">
            <path d="M3 30 17 13 29 27" fill="none" stroke="currentColor" strokeWidth="3" strokeLinecap="round" strokeLinejoin="round" />
            <path d="M20 17 32 4 56 29" fill="none" stroke="currentColor" strokeWidth="3" strokeLinecap="round" strokeLinejoin="round" />
          </svg>
          <span>Auslender SI</span>
        </div>
      </div>
    </div>
  )
}
