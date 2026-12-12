import assert from 'node:assert/strict'
import { setTimeout as delay } from 'node:timers/promises'
import { localSupabaseConfig, mailpitOrigin } from './local-supabase.mjs'

async function mailRequest(path, options) {
  const response = await fetch(new URL(path, mailpitOrigin), {
    ...options, redirect: 'error', signal: AbortSignal.timeout(5_000),
  })
  assert.ok(response.ok, `Local Mailpit returned HTTP ${response.status}`)
  return response
}

async function messagesFor(email) {
  assert.match(email, /^qa-[a-z-]+-[0-9a-f-]{36}@auslender\.test$/)
  const response = await mailRequest(`/api/v1/search?${new URLSearchParams({ query: `to:${email}` })}`)
  const { messages } = await response.json()
  return (messages ?? []).filter((message) => message.To.length === 1 && message.To[0].Address === email)
}

export async function waitForAuthMail(email, type, previousId) {
  const subject = type === 'signup' ? /confirm/i : /reset/i
  const deadline = Date.now() + 10_000
  while (Date.now() < deadline) {
    const message = (await messagesFor(email)).find((item) => item.ID !== previousId && subject.test(item.Subject))
    if (message) {
      const response = await mailRequest(`/api/v1/message/${encodeURIComponent(message.ID)}`)
      const { HTML } = await response.json()
      const links = [...HTML.matchAll(/href="([^"]+)"/g)].map(([, href]) => href.replaceAll('&amp;', '&'))
      const url = links.filter((link) => URL.canParse(link)).map((link) => new URL(link)).find((link) =>
        link.origin === localSupabaseConfig().url && link.pathname === '/auth/v1/verify' && link.searchParams.get('type') === type)
      assert.ok(url, `Missing local verification URL in the ${type} email`)
      return { id: message.ID, path: url.pathname + url.search }
    }
    await delay(200)
  }
  throw new Error(`Mailpit did not receive the ${type} email`)
}

export async function deleteTestEmails(email) {
  const IDs = (await messagesFor(email)).map((message) => message.ID)
  if (IDs.length) {
    await mailRequest('/api/v1/messages', {
      method: 'DELETE', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ IDs }),
    })
  }
}
