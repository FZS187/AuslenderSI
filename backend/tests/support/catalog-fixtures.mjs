// Builds isolated catalog records for the backend API tests.
// Keeps citizenship, shared-document and progress cases out of the administrative seed.

import { randomUUID } from 'node:crypto'
import { api, ok, table } from './local-supabase.mjs'

const label = { en: 'Backend integration test fixture' }

function procedure(code, order, target, country = null) {
  return {
    id: randomUUID(), koda: `qa-catalog-${code}-${randomUUID()}`, naziv: label,
    opis: label, vrstni_red: order, ciljna_skupina: target, drzava_koda: country, aktiven: true,
  }
}

async function insertRows(name, body) {
  ok(await api(table(name), { method: 'POST', admin: true, body }), `Create ${name} fixtures`)
}

async function deleteRows(name, ids) {
  ok(await api(table(name, { id: `in.(${ids.join(',')})` }), { method: 'DELETE', admin: true }), `Remove ${name} fixtures`)
}

export async function createCitizenshipFixtures(t) {
  const fixtures = {
    eu: procedure('eu', 101, 'EU'),
    nonEu: procedure('non-eu', 102, 'NON_EU'),
    serbia: procedure('rs', 103, 'NON_EU', 'RS'),
    all: procedure('all', 104, 'ALL'),
  }
  const procedures = Object.values(fixtures)
  t.after(() => deleteRows('postopki', procedures.map(({ id }) => id)))
  await insertRows('postopki', procedures)
  return fixtures
}

export async function createProgressFixtures(t) {
  const primary = procedure('progress', 101, 'ALL')
  const secondary = procedure('shared', 102, 'ALL')
  const procedures = [primary, secondary]
  const steps = [1, 2, 3].map((vrstni_red) => ({
    id: randomUUID(), postopek_id: primary.id, vrstni_red, naziv: label, opis: label,
  }))
  const documents = [
    { id: randomUUID(), zakljuci_korak_id: steps[0].id },
    { id: randomUUID(), zakljuci_korak_id: steps[1].id },
    { id: randomUUID(), zakljuci_korak_id: null },
  ].map((document) => ({
    ...document, naziv: label, kratek_opis: label, podroben_opis: label, pristojna_ustanova: label,
  }))
  const [shared, otherPair, unlinked] = documents
  const memberships = [
    { postopek_id: primary.id, dokument_id: shared.id, polozaj_na_seznamu: 1 },
    { postopek_id: primary.id, dokument_id: otherPair.id, polozaj_na_seznamu: 2 },
    { postopek_id: secondary.id, dokument_id: shared.id, polozaj_na_seznamu: 1 },
    { postopek_id: secondary.id, dokument_id: unlinked.id, polozaj_na_seznamu: 2 },
  ]

  // Register cleanup before inserting so a partial setup leaves no fixture behind.
  t.after(async () => {
    try {
      await deleteRows('postopki', procedures.map(({ id }) => id))
    } finally {
      await deleteRows('dokumenti', documents.map(({ id }) => id))
    }
  })
  await insertRows('postopki', procedures)
  await insertRows('koraki', steps)
  await insertRows('dokumenti', documents)
  await insertRows('postopek_dokumenti', memberships)
  return { primary, secondary, shared, otherPair, unlinked, unlinkedStep: steps[2] }
}
