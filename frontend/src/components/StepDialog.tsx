import { useLayoutEffect, useRef, type ReactNode } from 'react'

type Props = {
  title: string
  close: string
  onDismiss: () => void
  children: ReactNode
  footer?: ReactNode
}

export default function StepDialog({ title, close, onDismiss, children, footer }: Props) {
  const ref = useRef<HTMLDialogElement>(null)
  useLayoutEffect(() => {
    const dialog = ref.current!
    dialog.showModal()
    return () => dialog.close()
  }, [])

  return <dialog ref={ref} className="step-dialog" aria-label={title}
    onCancel={event => { event.preventDefault(); onDismiss() }}
    onClick={event => { if (event.target === event.currentTarget) onDismiss() }}>
    <div className="step-panel">
      <header className="step-bar">
        <h2>{title}</h2>
        <button type="button" aria-label={close} onClick={onDismiss}>
          <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" aria-hidden="true"><path d="M6 6l12 12M18 6 6 18" /></svg>
        </button>
      </header>
      <div className="step-body" tabIndex={0}>{children}</div>
      {footer && <footer>{footer}</footer>}
    </div>
  </dialog>
}
