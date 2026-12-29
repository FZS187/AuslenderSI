import { useEffect, useRef, useState, type KeyboardEvent } from 'react'
import { languages, locale, type Language } from '../language'

function LanguageFlag({ language }: { language: Language }) {
  const stripes = ['#ffffff', '#1354a6', '#e73549']

  return (
    <svg className="auth-language-flag" viewBox="0 0 30 30" aria-hidden="true" focusable="false">
      {language === 'sl' && (
        <>
          {stripes.map((color, index) => <rect key={color} x="0" y={index * 10} width="30" height="10" fill={color} />)}
          <path d="M7 6.2h7v7.2c-.2 2.8-2.1 4.7-3.5 5.2-1.6-.6-3.3-2.5-3.5-5.2Z" fill="#fff" stroke="#c5cbd6" strokeWidth=".6" />
          <path d="m7.9 12.6 2.6-3.1 1.1 1.3 1.2-1.5 1.1 3.3" fill="none" stroke="#174c9a" strokeWidth="1" />
          <path d="M8 14.2q2.5 1.6 5.4 0M8.5 15.3q2 1.3 4.4 0" stroke="#1c65ba" strokeWidth=".7" fill="none" />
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
      {(language === 'en' || language === 'sr') && (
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

export default function LanguagePicker({ language, onChange, label }: {
  language: Language
  onChange: (value: Language) => void
  label: string
}) {
  const [open, setOpen] = useState(false)
  const rootRef = useRef<HTMLDivElement>(null)
  const triggerRef = useRef<HTMLButtonElement>(null)
  const menuRef = useRef<HTMLDivElement>(null)
  const optionRefs = useRef<(HTMLButtonElement | null)[]>([])
  const selected = languages.find((item) => item.code === language) ?? languages[0]

  useEffect(() => {
    if (!open) return
    optionRefs.current.find(item => item?.getAttribute('aria-checked') === 'true')?.focus()
    menuRef.current?.scrollIntoView({ block: 'nearest' })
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
    const count = languages.length
    const nextIndex = event.key === 'Home' ? 0
      : event.key === 'End' ? count - 1
      : event.key === 'ArrowDown' ? (currentIndex + 1 + count) % count
      : (currentIndex - 1 + count) % count
    optionRefs.current[nextIndex]?.focus()
  }

  return (
    <div className="auth-language-picker" ref={rootRef} onBlur={event => {
      if (!event.currentTarget.contains(event.relatedTarget)) setOpen(false)
    }}>
      <button
        ref={triggerRef}
        className="auth-language-trigger"
        type="button"
        aria-label={`${label}: ${selected.label}`}
        aria-haspopup="menu"
        aria-expanded={open}
        onKeyDown={event => {
          if (event.key === 'ArrowDown' || event.key === 'ArrowUp') {
            event.preventDefault()
            setOpen(true)
          }
        }}
        onClick={() => setOpen((current) => !current)}
      >
        <LanguageFlag language={language} />
        <span className="auth-language-code">{selected.short}</span>
        <svg className={`auth-language-chevron${open ? ' auth-language-chevron-open' : ''}`} viewBox="0 0 16 16" aria-hidden="true">
          <path d="m3 6 5 5 5-5" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" />
        </svg>
      </button>
      {open && (
        <div ref={menuRef} className="auth-language-menu" role="menu" aria-label={label} onKeyDown={menuKeyDown}>
          {languages.map((item, index) => (
            <button
              key={item.code}
              ref={(node) => { optionRefs.current[index] = node }}
              className={`auth-language-option${item.code === language ? ' auth-language-option-active' : ''}`}
              type="button"
              role="menuitemradio"
              lang={locale(item.code)}
              tabIndex={-1}
              aria-checked={item.code === language}
              onClick={() => selectLanguage(item.code)}
            >
              <LanguageFlag language={item.code} />
              <span className="auth-language-option-name">{item.label}</span>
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
