// Builds isolated catalog records for the backend API tests.
// Keeps citizenship, shared-document and progress cases out of the administrative seed.

import { randomUUID } from 'node:crypto'
import { api, ok, table } from './local-supabase.mjs'

const label = { en: 'Backend integration test fixture' }

function procedure(code, order, target, country = null, active = true) {
  return {
    id: randomUUID(), koda: `qa-catalog-${code}-${randomUUID()}`, naziv: label,
    opis: label, vrstni_red: order, ciljna_skupina: target, drzava_koda: country, aktiven: active,
  }
}

function institution(code, order) {
  const suffix = randomUUID().replaceAll('-', '_')
  return {
    id: randomUUID(),
    koda: `qa_inst_${code}_${suffix}`,
    naziv: { sl: `Ustanova ${code}`, en: `Institution ${code}`, sr: `Ustanova ${code}` },
    opis: { sl: `Testna ustanova ${code}`, en: `Test institution ${code}`, sr: `Testna ustanova ${code}` },
    ikona: 'building',
    vrstni_red: order,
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

export async function createInstitutionFixtures(t) {
  const alpha = institution('alpha', 901)
  const beta = institution('beta', 902)
  const institutions = [alpha, beta]
  const euAlpha = procedure('inst-eu-alpha', 201, 'EU')
  const sharedBoth = procedure('inst-shared-both', 202, 'ALL')
  const nonEuBeta = procedure('inst-non-eu-beta', 203, 'NON_EU')
  const unmapped = procedure('inst-unmapped', 204, 'ALL')
  const inactiveAlpha = procedure('inst-inactive-alpha', 205, 'ALL', null, false)
  const procedures = [euAlpha, sharedBoth, nonEuBeta, unmapped, inactiveAlpha]
  const links = [
    { postopek_id: euAlpha.id, ustanova_id: alpha.id, vrstni_red: 1 },
    { postopek_id: sharedBoth.id, ustanova_id: alpha.id, vrstni_red: 1 },
    { postopek_id: sharedBoth.id, ustanova_id: beta.id, vrstni_red: 2 },
    { postopek_id: nonEuBeta.id, ustanova_id: beta.id, vrstni_red: 1 },
    { postopek_id: inactiveAlpha.id, ustanova_id: alpha.id, vrstni_red: 1 },
  ]
  const stepWithInstitution = {
    id: randomUUID(), postopek_id: sharedBoth.id, vrstni_red: 1,
    naziv: label, opis: label, ustanova_id: alpha.id,
  }
  const stepWithoutInstitution = {
    id: randomUUID(), postopek_id: sharedBoth.id, vrstni_red: 2,
    naziv: label, opis: label, ustanova_id: null,
  }

  // Register cleanup before inserting so a partial setup leaves no fixture behind.
  t.after(async () => {
    try {
      await deleteRows('postopki', procedures.map(({ id }) => id))
    } finally {
      await deleteRows('ustanove', institutions.map(({ id }) => id))
    }
  })
  await insertRows('ustanove', institutions)
  await insertRows('postopki', procedures)
  await insertRows('postopek_ustanove', links)
  await insertRows('koraki', [stepWithInstitution, stepWithoutInstitution])
  return {
    alpha, beta, euAlpha, sharedBoth, nonEuBeta, unmapped, inactiveAlpha,
    stepWithInstitution, stepWithoutInstitution,
  }
}

export async function createStepEndpointFixtures(t) {
  const primary = procedure('step-rpc-primary', 301, 'ALL')
  const other = procedure('step-rpc-other', 302, 'ALL')
  const inactive = procedure('step-rpc-inactive', 303, 'ALL', null, false)
  const procedures = [primary, other, inactive]

  const translatedStep = {
    id: randomUUID(),
    postopek_id: primary.id,
    vrstni_red: 1,
    ciljna_skupina: 'ALL',
    naziv: { sl: 'Slovenski korak', en: 'English step', sr: 'Srpski korak' },
    opis: {
      sl: 'Staro slovensko besedilo',
      en: 'Old English text',
      sr: 'Stari srpski tekst',
      _meta: {
        slug: 'translated-step',
        required: true,
        summary: { sl: 'Slovenski povzetek', en: 'English summary', sr: 'Srpski sažetak' },
        sections: {
          sl: [{ title: 'Zastarela sekcija', items: ['Ne sme se prikazati'] }],
          sr: [{ title: 'Zastarela sekcija', items: ['Ne sme se prikazati'] }],
        },
        sources: [
          { title: 'Official source', url: 'https://example.gov.si/guide' },
          { title: 'Insecure ignored', url: 'http://example.invalid/insecure' },
        ],
        documents: [
          {
            slug: 'passport',
            requirement: 'conditional',
            condition: { sl: 'Slovenski pogoj', en: 'English condition', sr: 'Srpski uslov' },
          },
        ],
      },
    },
    podroben_opis: {
      sl: '**Novo** slovensko navodilo',
      en: '**New** English instruction',
      sr: '**Novo** srpsko uputstvo',
    },
  }
  const euOnlyStep = {
    id: randomUUID(),
    postopek_id: primary.id,
    vrstni_red: 2,
    ciljna_skupina: 'EU',
    naziv: { sl: 'Samo za EU', en: 'EU only', sr: 'Samo za EU' },
    opis: {
      _meta: { slug: 'eu-only-step', required: false, summary: { en: 'EU step summary' } },
    },
    podroben_opis: { en: 'EU detailed guide' },
  }
  const legacySectionsStep = {
    id: randomUUID(),
    postopek_id: primary.id,
    vrstni_red: 3,
    ciljna_skupina: 'NON_EU',
    naziv: { sr: 'Stari korak sa sekcijama' },
    opis: {
      _meta: {
        slug: 'legacy-sections-step',
        required: true,
        summary: { sr: 'Kratko' },
        sections: { sr: [{ title: 'Naslov', items: ['Stavka'] }] },
      },
    },
    podroben_opis: {},
  }
  const legacyMarkdownStep = {
    id: randomUUID(),
    postopek_id: primary.id,
    vrstni_red: 4,
    ciljna_skupina: 'ALL',
    naziv: { sr: 'Stari markdown korak' },
    opis: {
      sr: 'Detaljno',
      _meta: {
        slug: 'legacy-markdown-step',
        summary: { sl: 'Povzetek', sr: 'Kratko' },
      },
    },
    podroben_opis: {},
  }
  const otherStep = {
    id: randomUUID(),
    postopek_id: other.id,
    vrstni_red: 1,
    ciljna_skupina: 'ALL',
    naziv: { en: 'Other procedure step' },
    opis: { _meta: { slug: 'other-step' } },
    podroben_opis: { en: 'Should not leak' },
  }
  const inactiveStep = {
    id: randomUUID(),
    postopek_id: inactive.id,
    vrstni_red: 1,
    ciljna_skupina: 'ALL',
    naziv: { en: 'Inactive step' },
    opis: { _meta: { slug: 'inactive-step' } },
    podroben_opis: { en: 'Hidden by RLS' },
  }

  t.after(() => deleteRows('postopki', procedures.map(({ id }) => id)))
  await insertRows('postopki', procedures)
  await insertRows('koraki', [
    translatedStep, euOnlyStep, legacySectionsStep, legacyMarkdownStep, otherStep, inactiveStep,
  ])
  return {
    primary, other, inactive,
    translatedStep, euOnlyStep, legacySectionsStep, legacyMarkdownStep, otherStep, inactiveStep,
  }
}
