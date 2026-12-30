import { missingSettings } from './supabase'

export class MissingConfiguration extends Error {}

type Screen = 'HomePage' | 'ProcessPage' | 'DocumentsPage' | 'StepDocuments'
export type Operation = 'load catalog' | 'load my procedures' | 'load notifications'
  | 'load steps' | 'load step detail' | 'load step progress' | 'save step progress'
  | 'load documents' | 'load document progress' | 'save document progress'

export function reportFailure(screen: Screen, operation: Operation, error: unknown) {
  if (!import.meta.env.DEV) return

  const context = `[frontend] ${screen} / ${operation}`
  if (error instanceof MissingConfiguration) {
    console.error(`${context}: Missing configuration: ${missingSettings.join(', ')}`)
    return
  }

  // Raw messages, response bodies and URLs can contain personal data.
  const failure = error && typeof error === 'object' ? error : {}
  const status = 'status' in failure ? failure.status : undefined
  const code = 'code' in failure ? failure.code : undefined
  const message = 'message' in failure ? failure.message : undefined
  const http = typeof status === 'number' && Number.isInteger(status) && status >= 400 && status <= 599
  const apiCode = typeof code === 'string' && /^(?:PGRST[A-Z0-9]{3}|[A-Z0-9]{5})$/.test(code)

  if (http || apiCode || (error instanceof Error && error.name === 'PostgrestError')) {
    const details = [http && `HTTP ${status}`, apiCode && code].filter(Boolean).join(', ')
    console.error(`${context}: API request failed${details ? ` (${details})` : ''}`)
  } else if (status === 0 || (typeof message === 'string' && /failed to fetch|networkerror|network request failed|load failed|fetch failed/i.test(message))) {
    console.error(`${context}: Network request failed. Check connectivity and the Supabase endpoint.`)
  } else {
    console.error(`${context}: Unexpected failure`)
  }
}
