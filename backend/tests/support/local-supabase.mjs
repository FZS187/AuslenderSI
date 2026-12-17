import assert from 'node:assert/strict'
import { randomUUID } from 'node:crypto'
import { localApiOrigin, readLocalSupabaseStatus } from '../../local-supabase-status.mjs'

function loopbackOrigin(defaultOrigin, port) {
  if (port === undefined) return defaultOrigin
  assert.match(port, /^[1-9][0-9]{0,4}$/, 'Expected a numeric local test port')
  return new URL(`http://127.0.0.1:${port}`).origin
}

const apiOrigin = loopbackOrigin(localApiOrigin, process.env.AUSLENDERSI_TEST_API_PORT)
export const webOrigin = 'http://127.0.0.1:5173'
export const mailpitOrigin = loopbackOrigin('http://127.0.0.1:54324', process.env.AUSLENDERSI_TEST_MAILPIT_PORT)
let config

export function localSupabaseConfig() {
  if (config) return config

  let status
  try {
    status = readLocalSupabaseStatus()
  } catch {
    throw new Error('Start local Supabase from backend/ with npx supabase@3.2.0 start before running tests.')
  }
  if (status.API_URL !== apiOrigin || status.MAILPIT_URL !== mailpitOrigin
      || !status.PUBLISHABLE_KEY || !status.SERVICE_ROLE_KEY) {
    throw new Error('Tests require the project’s local Supabase and Mailpit endpoints.')
  }
  config = { url: apiOrigin, publishableKey: status.PUBLISHABLE_KEY, serviceKey: status.SERVICE_ROLE_KEY }
  return config
}

export async function api(path, { method = 'GET', body, token, admin = false, prefer } = {}) {
  const { url, publishableKey, serviceKey } = localSupabaseConfig()
  const target = new URL(path, url)
  assert.equal(target.origin, url, 'Only local Supabase requests are allowed')
  const headers = { apikey: admin ? serviceKey : publishableKey }
  if (admin || token) headers.Authorization = `Bearer ${admin ? serviceKey : token}`
  if (prefer) headers.Prefer = prefer
  if (body !== undefined) headers['Content-Type'] = 'application/json'
  const response = await fetch(target, {
    method,
    headers,
    body: body === undefined ? undefined : JSON.stringify(body),
    redirect: 'manual',
    signal: AbortSignal.timeout(10_000),
  })
  const json = response.headers.get('content-type')?.includes('application/json') ? await response.text() : ''
  return { response, data: json ? JSON.parse(json) : null }
}

export function ok({ response, data }, action) {
  assert.ok(response.ok, `${action} returned HTTP ${response.status}${data?.code ? ` (${data.code})` : ''}`)
  return data
}

export function table(name, query = {}) {
  return `/rest/v1/${name}?${new URLSearchParams(query)}`
}

export function testIdentity(scope) {
  const id = randomUUID()
  return { email: `qa-${scope}-${id}@auslender.test`, password: `QaLocal!${id}` }
}

export async function createTestUser(scope, metadata = { puno_ime: 'Test korisnik', drzavljanstvo: 'RS' }) {
  const identity = testIdentity(scope)
  const data = ok(await api('/auth/v1/admin/users', {
    method: 'POST', admin: true, body: { ...identity, email_confirm: true, user_metadata: metadata },
  }), 'Create test user')
  return { ...identity, id: data.id }
}

export async function deleteTestUser(user) {
  assert.match(user.email, /^qa-[a-z-]+-[0-9a-f-]{36}@auslender\.test$/)
  assert.match(user.id, /^[0-9a-f]{8}(?:-[0-9a-f]{4}){3}-[0-9a-f]{12}$/i)
  const path = `/auth/v1/admin/users/${user.id}`
  const record = ok(await api(path, { admin: true }), 'Find test user for cleanup')
  assert.equal(record.email, user.email, 'Cleanup must target the generated test account')
  ok(await api(path, { method: 'DELETE', admin: true }), 'Delete test user')
}

export function signIn({ email, password }) {
  return api('/auth/v1/token?grant_type=password', { method: 'POST', body: { email, password } })
}
