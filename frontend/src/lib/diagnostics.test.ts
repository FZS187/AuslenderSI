import { afterEach, expect, it, vi } from 'vitest'
import { db } from '../services/common'
import { MissingConfiguration, reportFailure } from './diagnostics'

vi.mock('./supabase', () => ({
  supabase: null,
  missingSettings: ['VITE_SUPABASE_URL'],
}))

afterEach(() => {
  vi.restoreAllMocks()
  vi.unstubAllEnvs()
})

it('reports only the missing setting at the screen boundary', () => {
  const log = vi.spyOn(console, 'error').mockImplementation(() => {})
  expect(db).toThrow(MissingConfiguration)
  expect(log).not.toHaveBeenCalled()
  reportFailure('HomePage', 'load catalog', new MissingConfiguration())
  expect(log).toHaveBeenCalledExactlyOnceWith('[frontend] HomePage / load catalog: Missing configuration: VITE_SUPABASE_URL')
})

it.each([
  [new TypeError('Failed to fetch private-url'), 'Network request failed'],
  [{ status: 0 }, 'Network request failed'],
  [{ status: 403, code: '42501', message: 'private', details: 'private' }, 'API request failed (HTTP 403, 42501)'],
  [{ code: 'PGRST301', hint: 'private' }, 'API request failed (PGRST301)'],
  [{ code: 'private-token', headers: { authorization: 'private' } }, 'Unexpected failure'],
  [null, 'Unexpected failure'],
] as const)('logs one sanitized diagnostic for case %#', (error, expected) => {
  const log = vi.spyOn(console, 'error').mockImplementation(() => {})
  reportFailure('DocumentsPage', 'save document progress', error)
  expect(log).toHaveBeenCalledTimes(1)
  expect(log.mock.calls[0][0]).toContain('[frontend] DocumentsPage / save document progress: ' + expected)
  expect(JSON.stringify(log.mock.calls)).not.toContain('private')
})

it('stays silent outside development', () => {
  vi.stubEnv('DEV', false)
  const log = vi.spyOn(console, 'error').mockImplementation(() => {})
  reportFailure('ProcessPage', 'load steps', new TypeError('Failed to fetch'))
  expect(log).not.toHaveBeenCalled()
})
