import { createInterface } from 'node:readline/promises'
import { Writable } from 'node:stream'
import { localApiOrigin, readLocalSupabaseStatus } from './local-supabase-status.mjs'

const { stdin, stdout } = process
const authPath = '/auth/v1'
const restPath = '/rest/v1'

function table(name, query) {
  return `${restPath}/${name}?${new URLSearchParams(query)}`
}

function showJson(data) {
  console.log(JSON.stringify(data, (key, value) =>
    /(?:password|token|secret)$/i.test(key) && value ? '[skriveno]' : value, 2))
}

function localClient() {
  let status
  try {
    status = readLocalSupabaseStatus()
  } catch {
    throw new Error('Pokreni Docker i lokalni Supabase iz foldera backend komandom npx supabase@3.2.0 start.')
  }
  if (status.API_URL !== localApiOrigin || !status.PUBLISHABLE_KEY) {
    throw new Error(`Očekujem lokalni Supabase API na ${localApiOrigin} i njegov javni ključ.`)
  }
  const { PUBLISHABLE_KEY: publishableKey } = status

  return async function request(path, { method = 'GET', body, token, prefer } = {}) {
    const url = new URL(path, localApiOrigin)
    if (url.origin !== localApiOrigin) throw new Error('Dostupan je samo lokalni Supabase API.')
    const headers = { apikey: publishableKey }
    if (token) headers.Authorization = `Bearer ${token}`
    if (prefer) headers.Prefer = prefer
    if (body !== undefined) headers['Content-Type'] = 'application/json'

    console.log(`\n> ${method} ${decodeURIComponent(url.pathname + url.search)}`)
    if (body !== undefined) showJson(body)

    let response, raw
    try {
      response = await fetch(url, {
        method,
        headers,
        body: JSON.stringify(body),
        redirect: 'manual',
        signal: AbortSignal.timeout(10_000),
      })
      raw = await response.text()
    } catch {
      throw new Error('Lokalni Supabase API nije odgovorio. Proveri da li je pokrenut.')
    }

    console.log(`< HTTP ${response.status} ${response.statusText}`)
    const json = response.headers.get('content-type')?.includes('json')
    const data = raw && json ? JSON.parse(raw) : null
    if (json && raw) showJson(data)
    else console.log(raw || '(prazan odgovor)')
    if (!response.ok) throw new Error(`API poziv nije uspeo (HTTP ${response.status}).`)
    return data
  }
}

function choose(answer, items) {
  if (!/^\d+$/.test(answer)) return undefined
  return items[Number(answer) - 1]
}

function translated(value) {
  return value?.sr || value?.sl || value?.en || ''
}

async function showDetails(request, token, item) {
  const [detail] = await request(table(item.isStep ? 'koraki' : 'dokumenti', {
    id: `eq.${item.id}`,
    select: item.isStep ? 'naziv,opis' : 'naziv,kratek_opis,podroben_opis,obrazec_url',
  }), { token })
  if (!detail) throw new Error('Stavka više nije dostupna.')
  const description = item.isStep ? detail.opis : detail.podroben_opis ?? detail.kratek_opis
  console.log(`\n${translated(detail.naziv)}\n${translated(description)}`)
  if (detail.obrazec_url) console.log(detail.obrazec_url)
}

async function processBoard(request, ask, session, processId) {
  const { access_token: token, user } = session
  const path = table('postopki', {
    id: `eq.${processId}`,
    select: [
      'naziv',
      'koraki(id,naziv,uporabnik_koraki(opravljeno))',
      'postopek_dokumenti(dokumenti(id,naziv,uporabnik_dokumenti(pripravljeno)))',
    ].join(','),
    'koraki.order': 'vrstni_red.asc',
    'postopek_dokumenti.polozaj_na_seznamu': 'not.is.null',
    'postopek_dokumenti.order': 'polozaj_na_seznamu.asc',
  })

  while (true) {
    const [process] = await request(path, { token })
    if (!process) throw new Error('Proces više nije dostupan.')
    const steps = process.koraki.map((step) => ({
      id: step.id, title: translated(step.naziv), checked: step.uporabnik_koraki[0]?.opravljeno === true, isStep: true,
    }))
    const documents = process.postopek_dokumenti.map(({ dokumenti: doc }) => ({
      id: doc.id, title: translated(doc.naziv), checked: doc.uporabnik_dokumenti[0]?.pripravljeno === true, isStep: false,
    }))
    const items = [...steps, ...documents]
    console.log(`\n${translated(process.naziv)}`)
    console.log(`${steps.filter((step) => step.checked).length}/${steps.length} završenih koraka · ${documents.filter((doc) => doc.checked).length}/${documents.length} prikupljenih dokumenata`)
    console.log('\nKoraci')
    items.forEach((item, index) => {
      if (index === steps.length) console.log('\nDokumenti za predaju')
      console.log(`  ${index + 1}. [${item.checked ? 'x' : ' '}] ${item.title}`)
    })
    console.log('  0. Nazad')

    while (true) {
      const answer = (await ask('Broj za promenu, d <broj> za detalje > ')).trim()
      if (answer === '0') return
      const detailChoice = /^d\s+(\d+)$/i.exec(answer)
      const item = choose(detailChoice?.[1] ?? answer, items)
      if (!item) {
        console.log('Izaberi broj prikazan uz stavku.')
        continue
      }
      if (detailChoice) {
        await showDetails(request, token, item)
        continue
      }
      const tableName = item.isStep ? 'uporabnik_koraki' : 'uporabnik_dokumenti'
      const idColumn = item.isStep ? 'korak_id' : 'dokument_id'
      const statusColumn = item.isStep ? 'opravljeno' : 'pripravljeno'
      await request(table(tableName, { on_conflict: `uporabnik_id,${idColumn}` }), {
        method: 'POST',
        body: { uporabnik_id: user.id, [idColumn]: item.id, [statusColumn]: !item.checked },
        token,
        prefer: 'resolution=merge-duplicates,return=representation',
      })
      break
    }
  }
}

async function selectProcess(request, ask, session, profile) {
  const token = session.access_token
  let country = profile.drzavljanstvo
  while (!country) {
    const answer = (await ask('Državljanstvo za katalog (npr. RS, Enter za opšti katalog) > ')).trim().toUpperCase()
    if (!answer || /^[A-Z]{2}$/.test(answer)) {
      country = answer
      break
    }
    console.log('Unesi dvoslovnu šifru države.')
  }
  const filters = country ? { drzavljanstvo: country } : { skupina: profile.drzavljanstvo_tip }
  const catalog = await request(table('rpc/katalog_postopkov', { select: 'id,koda,naziv' }), {
    method: 'POST', body: filters, token,
  })
  if (!catalog.length) {
    console.log('Nema dostupnih procesa za ovaj katalog.')
    return
  }
  console.log('\nDostupni procesi')
  catalog.forEach((process, index) => console.log(`  ${index + 1}. ${translated(process.naziv)}`))
  console.log('  0. Nazad')
  while (true) {
    const answer = (await ask('Izaberi proces > ')).trim()
    if (answer === '0') return
    const process = choose(answer, catalog)
    if (!process) {
      console.log('Izaberi broj prikazan uz proces.')
      continue
    }
    const enrolled = await request(table('uporabnik_postopki', { on_conflict: 'uporabnik_id,postopek_id' }), {
      method: 'POST',
      body: { uporabnik_id: session.user.id, postopek_id: process.id },
      token,
      prefer: 'resolution=ignore-duplicates,return=representation',
    })
    console.log(enrolled.length ? 'Prijava na proces je uspešna.' : 'Proces je već prijavljen.')
    await processBoard(request, ask, session, process.id)
    return
  }
}

async function runMenu(request, ask, signal) {
  console.log('Auslender SI · lokalni API meni')
  while (!signal.aborted) {
    console.log('\n  1. Prijava\n  0. Izlaz')
    const choice = (await ask('Izbor > ')).trim()
    if (choice === '0') return
    if (choice !== '1') continue

    try {
      const email = (await ask('Email > ')).trim()
      const password = await ask('Lozinka > ', true)
      const session = await request(`${authPath}/token?grant_type=password`, { method: 'POST', body: { email, password } })
      const [profile] = await request(table('uporabniki', {
        id: `eq.${session.user.id}`,
        select: 'puno_ime,email,drzavljanstvo,drzavljanstvo_tip',
      }), { token: session.access_token })
      if (!profile) throw new Error('Profil korisnika nije dostupan.')

      while (!signal.aborted) {
        console.log(`\nUlogovan korisnik: ${profile.puno_ime || profile.email}`)
        console.log('  1. Prijava na proces / otvori proces\n  0. Odjava')
        const action = (await ask('Izbor > ')).trim()
        if (action === '0') {
          await request(`${authPath}/logout?scope=local`, { method: 'POST', token: session.access_token })
          break
        }
        if (action === '1') {
          try {
            await selectProcess(request, ask, session, profile)
          } catch (error) {
            if (!signal.aborted) console.log(error.message)
          }
        }
      }
    } catch (error) {
      if (!signal.aborted) console.log(error.message)
    }
  }
}

async function main() {
  if (process.argv.includes('--help')) {
    console.log('Pokreni api-demo.cmd ili node api-menu.mjs dok radi lokalni Supabase.')
    console.log('Prijavi se, izaberi proces i unesi broj stavke da promeniš njen status.')
    return
  }
  const request = localClient()
  const terminal = !!(stdin.isTTY && stdout.isTTY)
  let hidden = false
  const output = new Writable({
    write(chunk, encoding, done) {
      if (hidden) done()
      else stdout.write(chunk, encoding, done)
    },
  })
  const reader = createInterface({ input: stdin, output, terminal, historySize: 0 })
  const controller = new AbortController()
  reader.once('close', () => controller.abort())
  reader.on('SIGINT', () => reader.close())

  async function ask(prompt, hide = false) {
    if (hide) stdout.write(prompt)
    hidden = hide
    try {
      return await reader.question(hide ? '' : prompt, { signal: controller.signal })
    } finally {
      hidden = false
      if (hide || !terminal) stdout.write('\n')
    }
  }

  try {
    await runMenu(request, ask, controller.signal)
  } catch (error) {
    if (!controller.signal.aborted) throw error
  } finally {
    reader.close()
  }
}

try {
  await main()
} catch (error) {
  console.error(error.message)
  process.exitCode = 1
}
