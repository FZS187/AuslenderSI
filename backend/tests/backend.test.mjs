import assert from 'node:assert/strict'
import { randomUUID } from 'node:crypto'
import test from 'node:test'
import { setTimeout as delay } from 'node:timers/promises'
import { api, createTestUser, deleteTestUser, ok, signIn, table, testIdentity, webOrigin } from './support/local-supabase.mjs'
import { deleteTestEmails, waitForAuthMail } from './support/local-mailpit.mjs'
import { studyPermitChecklist } from './support/study-permit.mjs'
import { createCitizenshipFixtures, createInstitutionFixtures, createProgressFixtures, createStepEndpointFixtures } from './support/catalog-fixtures.mjs'

async function guide(code, checklistOnly = false) {
  const query = {
    koda: `eq.${code}`,
    select: 'id,naziv,koraki(id,vrstni_red,naziv,opis),postopek_dokumenti(polozaj_na_seznamu,dokumenti(id,naziv,kratek_opis,podroben_opis,obrazec_url,zakljuci_korak_id))',
    'koraki.order': 'vrstni_red.asc',
    'postopek_dokumenti.order': 'polozaj_na_seznamu.asc.nullslast',
  }
  if (checklistOnly) query['postopek_dokumenti.polozaj_na_seznamu'] = 'not.is.null'
  const rows = ok(await api(table('postopki', query)), `Read ${code}`)
  assert.equal(rows.length, 1, `Process ${code} must be available`)
  const { postopek_dokumenti, ...process } = rows[0]
  return { ...process, dokumenti: postopek_dokumenti.map((link) => ({
    ...link.dokumenti, polozaj_na_seznamu: link.polozaj_na_seznamu,
  })) }
}

async function account(t, scope, metadata) {
  const user = await createTestUser(scope, metadata)
  t.after(() => deleteTestUser(user))
  const { access_token: token } = ok(await signIn(user), `Sign in ${scope} test user`)
  return Object.assign(user, { token })
}

function authRedirectPath(endpoint, destination = '/') {
  return `/auth/v1/${endpoint}?${new URLSearchParams({ redirect_to: webOrigin + destination })}`
}

function authErrorCode(result) {
  return result.data?.error_code ?? result.data?.code
}

async function followAuthMail(message, expectedPath) {
  const { response } = await api(message.path)
  assert.ok(response.status === 302 || response.status === 303, 'Expected a local auth redirect')
  const redirect = new URL(response.headers.get('location'))
  assert.equal(redirect.origin, webOrigin)
  assert.equal(redirect.pathname, expectedPath)
  const tokens = new URLSearchParams(redirect.hash.slice(1))
  assert.ok(tokens.has('access_token'), 'The verification link did not issue a session')
  return tokens.get('access_token')
}

test('the published study permit has six Serbian steps and an ordered checklist', async () => {
  const { id, naziv, koraki: steps, dokumenti: all } = await guide('prvo_dovoljenje')
  const { dokumenti: checklist } = await guide('prvo_dovoljenje', true)
  const slug = (document) => document.podroben_opis._meta.slug
  assert.deepEqual(steps.map((step) => step.vrstni_red), [1, 2, 3, 4, 5, 6])
  assert.equal(all.length, 10)
  assert.deepEqual(checklist.map((doc) => doc.polozaj_na_seznamu), [1, 2, 3, 4, 5, 6, 7, 8, 9])
  assert.deepEqual(checklist.map(slug), studyPermitChecklist)
  assert.match(checklist[0].obrazec_url, /^https:\/\/infotujci\.si\/.+\.pdf$/)
  assert.ok(['sl', 'en', 'sr'].every((lang) => naziv[lang]?.trim()))
  assert.ok(steps.every((step) => step.naziv.sr?.trim() && step.opis.sr?.trim()))
  assert.ok(checklist.every((doc) => doc.naziv.sr?.trim() && doc.kratek_opis.sr?.trim()))
  for (const step of steps) {
    assert.ok(step.opis._meta.sources.length > 0)
    assert.ok(step.opis._meta.sources.every((source) => source.url.startsWith('https://')))
  }

  const links = ok(await api(table('korak_dokumenti', {
    postopek_id: `eq.${id}`, select: 'korak_id,dokument_id,vloga,obvezen',
  })), 'Read study permit document roles')
  const result = all.find((doc) => slug(doc) === 'study-permit-card')
  assert.equal(result.polozaj_na_seznamu, null)
  const documentSlugs = new Map(all.map((doc) => [doc.id, slug(doc)]))
  const stepOrders = new Map(steps.map((step) => [step.id, step.vrstni_red]))
  const roles = links.map((link) => [
    stepOrders.get(link.korak_id), documentSlugs.get(link.dokument_id), link.vloga, link.obvezen,
  ])
  assert.deepEqual(roles.sort(), [
    [1, 'study-permit-form-11-1', 'potreban', true],
    [1, 'study-permit-form-11-1', 'za_preuzimanje', true],
    [1, 'identity-photo', 'potreban', true],
    [1, 'passport', 'potreban', true],
    [1, 'health-insurance', 'potreban', false],
    [1, 'means-of-support', 'potreban', true],
    [1, 'criminal-record', 'potreban', true],
    [1, 'study-admission', 'potreban', true],
    [1, 'additional-evidence', 'potreban', false],
    [5, 'study-permit-card', 'dobijate', false],
    [6, 'right-to-reside-at-address', 'potreban', false],
  ].sort())

  const countries = ok(await api(table('drzave', { select: 'koda,clanica_eu' })), 'Read public citizenship choices')
  assert.equal(countries.length, 249)
  assert.equal(countries.filter((country) => country.clanica_eu).length, 27)
})

test('guests and signed-in users can read separate step summaries and instructions', async (t) => {
  const { koraki: [step] } = await guide('prvo_dovoljenje')
  const endpoint = table('koraki', { id: `eq.${step.id}`, select: 'opis,podroben_opis' })
  const user = await account(t, 'step-details')
  for (const token of [undefined, user.token]) {
    const rows = ok(await api(endpoint, { token }), 'Read published step descriptions')
    assert.equal(rows.length, 1)
    const { opis, podroben_opis: details } = rows[0]
    assert.ok(opis._meta.summary.sr.trim())
    assert.notEqual(details.sr, opis._meta.summary.sr)
    assert.equal(details.sr, step.opis.sr)
    assert.equal('_meta' in details, false)
  }
})

test('published procedures match Serbian and Croatian profiles in catalog order', async (t) => {
  const common = ['davcna_stevilka', 'prijava_zacasnega_prebivalisca']
  const bankAccounts = ['bank_account_nlb', 'bank_account_otp']
  const taxGuides = ['vracilo_davka_nerezidenti', 'ugotovitev_rezidentstva_prihod']
  const licenceExchange = 'zamenjava_tujega_vozniskega_dovoljenja'
  const personalDoctor = 'izbira_osebnega_zdravnika'
  const familyHealthInsurance = 'prijava_druzinskega_clana_v_zavarovanje'
  const studentMedzz = 'pridobitev_potrdila_medzz'
  const nonEu = ['prvo_dovoljenje', ...common, 'podaljsanje_dovoljenja', ...bankAccounts, ...taxGuides, 'tecaj_slovenscine_zip', licenceExchange, personalDoctor, familyHealthInsurance, studentMedzz]
  const eu = [...common, 'eu_residence_registration', ...bankAccounts, ...taxGuides, licenceExchange, personalDoctor, familyHealthInsurance]
  for (const [country, group, expected] of [['RS', 'NON_EU', nonEu], ['HR', 'EU', eu]]) {
    const { token } = await account(t, 'catalog', { puno_ime: 'Test Student', drzavljanstvo: country })
    const profiles = ok(await api(table('uporabniki', {
      select: 'drzavljanstvo,drzavljanstvo_tip',
    }), { token }), 'Read signed-in profile')
    assert.deepEqual(profiles, [{ drzavljanstvo: country, drzavljanstvo_tip: group }])
    const catalog = ok(await api('/rest/v1/rpc/katalog_postopkov', {
      method: 'POST', token, body: { drzavljanstvo: profiles[0].drzavljanstvo },
    }), 'Read published catalog')
    assert.deepEqual(catalog.map(({ koda }) => koda), expected)
    const furs = ok(await api('/rest/v1/rpc/katalog_postopkov', {
      method: 'POST', token, body: { drzavljanstvo: country, ustanova: 'furs' },
    }), 'Read FURS catalog')
    assert.deepEqual(furs.map(({ koda }) => koda), ['davcna_stevilka', ...taxGuides])
    const zzzs = ok(await api('/rest/v1/rpc/katalog_postopkov', {
      method: 'POST', token, body: { drzavljanstvo: country, ustanova: 'zzzs' },
    }), 'Read ZZZS catalog')
    assert.deepEqual(zzzs.map(({ koda }) => koda), [
      personalDoctor, familyHealthInsurance, ...(group === 'NON_EU' ? [studentMedzz] : []),
    ])
  }
})

test('the EU, NLB and OTP guides have ordered steps, checklists and shared documents', async () => {
  const residence = await guide('eu_residence_registration')
  const nlb = await guide('bank_account_nlb')
  const otp = await guide('bank_account_otp')
  const slug = (doc) => doc.podroben_opis._meta.slug

  for (const [process, steps, checklist, result] of [
    [residence, [
      'prepare-eu-application', 'submit-eu-application', 'pay-administrative-fees',
      'application-review', 'collect-registration-certificate', 'register-temporary-address',
    ], [
      'eu-residence-application-form', 'eu-residence-signature-form', 'identity-photo',
      'national-identity-card', 'passport', 'study-admission', 'health-insurance',
      'eu-student-financial-declaration',
    ], 'eu-residence-registration-card'],
    [nlb, [
      'check-nlb-account-options', 'prepare-nlb-documents', 'submit-nlb-application', 'receive-nlb-account',
    ], [
      'national-identity-card', 'passport', 'slovenian-tax-number-certificate', 'nlb-tax-residency-self-certification',
    ], 'nlb-personal-account-agreement'],
    [otp, [
      'check-otp-account-options', 'prepare-otp-documents', 'submit-otp-application', 'receive-otp-account',
    ], [
      'passport', 'national-identity-card', 'slovenian-tax-number-certificate', 'study-admission',
      'eu-residence-registration-card', 'study-permit-card', 'renewed-study-permit-card',
      'temporary-address-registration-certificate', 'foreign-address-proof',
    ], 'otp-personal-account-agreement'],
  ]) {
    assert.deepEqual(process.koraki.map((step) => step.opis._meta.slug), steps)
    assert.deepEqual(process.koraki.map((step) => step.vrstni_red), steps.map((_, index) => index + 1))
    assert.ok(process.koraki.every((step) => step.naziv.sr?.trim() && step.opis.sr?.trim()))
    const actual = process.dokumenti.filter((doc) => doc.polozaj_na_seznamu !== null)
    assert.deepEqual(actual.map(slug), checklist)
    assert.deepEqual(actual.map((doc) => doc.polozaj_na_seznamu), checklist.map((_, index) => index + 1))
    assert.equal(process.dokumenti.find((doc) => slug(doc) === result)?.polozaj_na_seznamu, null)
  }

  const documentId = (process, key) => process.dokumenti.find((doc) => slug(doc) === key).id
  assert.equal(documentId(residence, 'passport'), documentId(nlb, 'passport'))
  assert.equal(documentId(nlb, 'passport'), documentId(otp, 'passport'))
  assert.equal(documentId(nlb, 'slovenian-tax-number-certificate'), documentId(otp, 'slovenian-tax-number-certificate'))
  assert.equal(documentId(residence, 'eu-residence-registration-card'), documentId(otp, 'eu-residence-registration-card'))
})

test('the public catalog filters by country and EU group', async (t) => {
  const { eu, nonEu, serbia, all } = await createCitizenshipFixtures(t)
  const fixtureIds = new Set([eu, nonEu, serbia, all].map(({ id }) => id))
  for (const [filters, expected] of [
    [{ drzavljanstvo: 'RS' }, [nonEu, serbia, all]],
    [{ drzavljanstvo: 'BA' }, [nonEu, all]],
    [{ skupina: 'NON_EU' }, [nonEu, all]],
    [{ drzavljanstvo: 'SI', skupina: 'NON_EU' }, [eu, all]],
    [{ skupina: 'EU' }, [eu, all]],
  ]) {
    const actual = ok(await api('/rest/v1/rpc/katalog_postopkov', { method: 'POST', body: filters }), 'Filter public catalog')
    assert.deepEqual(actual.filter(({ id }) => fixtureIds.has(id)).map(({ id }) => id), expected.map(({ id }) => id))
  }
})

test('institutions support procedure filtering, multi-institution links, step assignment and RLS', async (t) => {
  const user = await account(t, 'institutions', { puno_ime: 'Test Student', drzavljanstvo: 'RS' })
  const baseCodes = ['upravna_enota', 'furs', 'banka', 'zzzs', 'predstavnistvo_v_tujini']
  for (const token of [undefined, user.token]) {
    const base = ok(await api(table('ustanove', {
      koda: `in.(${baseCodes.join(',')})`,
      select: 'koda,naziv,opis,ikona,vrstni_red',
      order: 'vrstni_red.asc',
    }), { token }), 'Read base institutions')
    assert.deepEqual(base.map(({ koda }) => koda), baseCodes)
    assert.ok(base.every((row) => ['sl', 'en', 'sr'].every((lang) => row.naziv[lang]?.trim())))
  }

  const {
    alpha, beta, euAlpha, sharedBoth, nonEuBeta, unmapped, inactiveAlpha,
    stepWithInstitution, stepWithoutInstitution,
  } = await createInstitutionFixtures(t)
  const fixtureIds = new Set([euAlpha, sharedBoth, nonEuBeta, unmapped, inactiveAlpha].map(({ id }) => id))

  for (const [filters, expected, token] of [
    // Without citizenship or group, katalog_postopkov returns only ALL procedures.
    [{ ustanova: `  ${alpha.koda.toUpperCase()} ` }, [sharedBoth], undefined],
    [{ ustanova: beta.koda }, [sharedBoth], undefined],
    [{ drzavljanstvo: 'RS', ustanova: alpha.koda }, [sharedBoth], user.token],
    [{ drzavljanstvo: 'RS', ustanova: beta.koda }, [sharedBoth, nonEuBeta], user.token],
    [{ skupina: 'EU', ustanova: alpha.koda }, [euAlpha, sharedBoth], undefined],
    [{ skupina: 'EU', ustanova: beta.koda }, [sharedBoth], undefined],
    [{ skupina: 'NON_EU', ustanova: beta.koda }, [sharedBoth, nonEuBeta], undefined],
    [{ ustanova: 'neobstojeca_ustanova' }, [], undefined],
  ]) {
    const actual = ok(await api('/rest/v1/rpc/katalog_postopkov', {
      method: 'POST', token, body: filters,
    }), 'Filter catalog by institution')
    const ids = actual.filter(({ id }) => fixtureIds.has(id)).map(({ id }) => id)
    assert.deepEqual(ids, expected.map(({ id }) => id))
    assert.equal(new Set(ids).size, ids.length, 'Procedure must appear once per institution filter')
  }

  const embedded = ok(await api(
    `/rest/v1/rpc/katalog_postopkov?${new URLSearchParams({
      select: 'id,koda,postopek_ustanove(vrstni_red,ustanove(id,koda,naziv,ikona,vrstni_red))',
      'postopek_ustanove.order': 'vrstni_red.asc',
      id: `in.(${[sharedBoth.id, unmapped.id, inactiveAlpha.id].join(',')})`,
    })}`,
    { method: 'POST', body: { skupina: 'NON_EU' } },
  ), 'Read catalog with embedded institutions')
  assert.deepEqual(
    embedded.find(({ id }) => id === sharedBoth.id)?.postopek_ustanove.map((link) => link.ustanove.koda),
    [alpha.koda, beta.koda],
  )
  assert.deepEqual(embedded.find(({ id }) => id === unmapped.id)?.postopek_ustanove, [])
  assert.equal(embedded.some(({ id }) => id === inactiveAlpha.id), false)

  for (const token of [undefined, user.token]) {
    const hiddenLinks = ok(await api(table('postopek_ustanove', {
      postopek_id: `eq.${inactiveAlpha.id}`,
      select: 'postopek_id,ustanova_id',
    }), { token }), 'Read inactive procedure institution links')
    assert.deepEqual(hiddenLinks, [])

    const writeInstitution = await api(table('ustanove'), {
      method: 'POST', token, body: { koda: 'qa_forbidden_inst', naziv: { en: 'Forbidden' } },
    })
    assert.ok([401, 403].includes(writeInstitution.response.status), 'Public writes to ustanove must be denied')

    const writeLink = await api(table('postopek_ustanove'), {
      method: 'POST', token, body: { postopek_id: unmapped.id, ustanova_id: alpha.id },
    })
    assert.ok([401, 403].includes(writeLink.response.status), 'Public writes to postopek_ustanove must be denied')
  }

  const steps = ok(await api(table('koraki', {
    postopek_id: `eq.${sharedBoth.id}`,
    select: 'id,vrstni_red,ustanova_id,ustanove(id,koda,naziv)',
    order: 'vrstni_red.asc',
  }), { token: user.token }), 'Read steps with responsible institutions')
  assert.deepEqual(steps.map((step) => ({
    id: step.id,
    ustanova_id: step.ustanova_id,
    koda: step.ustanove?.koda ?? null,
  })), [
    { id: stepWithInstitution.id, ustanova_id: alpha.id, koda: alpha.koda },
    { id: stepWithoutInstitution.id, ustanova_id: null, koda: null },
  ])

  const docAuthorities = ok(await api(table('postopek_dokumenti', {
    select: 'dokumenti(pristojna_ustanova)',
    limit: '5',
  })), 'Verify existing document-level authority metadata')
  assert.ok(docAuthorities.every((row) => row.dokumenti?.pristojna_ustanova && typeof row.dokumenti.pristojna_ustanova === 'object'))
})

test('localized step overview and detail RPCs handle fallback, legacy steps, groups and RLS', async (t) => {
  const user = await account(t, 'step-rpcs', { puno_ime: 'Test Student', drzavljanstvo: 'RS' })
  const {
    primary, inactive,
    translatedStep, euOnlyStep, legacySectionsStep, legacyMarkdownStep, otherStep, inactiveStep,
  } = await createStepEndpointFixtures(t)

  const callOverview = (procedureId, group, language, token) =>
    api('/rest/v1/rpc/get_process_step_overview', {
      method: 'POST',
      token,
      body: { procedure_id: procedureId, target_group: group, requested_language: language },
    })
  const callDetail = (procedureId, stepId, group, language, token) =>
    api('/rest/v1/rpc/get_process_step_detail', {
      method: 'POST',
      token,
      body: { procedure_id: procedureId, step_id: stepId, target_group: group, requested_language: language },
    })

  // Guests and signed-in users receive the lightweight overview with only the agreed columns.
  for (const token of [undefined, user.token]) {
    const euRows = ok(await callOverview(primary.id, 'EU', 'sl', token), 'Read EU overview')
    assert.deepEqual(euRows.map((row) => row.id), [translatedStep.id, euOnlyStep.id, legacyMarkdownStep.id])
    for (const row of euRows) {
      assert.deepEqual(Object.keys(row).sort(), ['id', 'jezik', 'naziv', 'obvezen', 'povzetek', 'slug', 'vrstni_red'])
    }
    assert.deepEqual(euRows[0], {
      id: translatedStep.id,
      slug: 'translated-step',
      vrstni_red: 1,
      obvezen: true,
      naziv: 'Slovenski korak',
      povzetek: 'Slovenski povzetek',
      jezik: 'sl',
    })

    const nonEuRows = ok(await callOverview(primary.id, 'NON_EU', 'en', token), 'Read NON_EU overview')
    assert.deepEqual(nonEuRows.map((row) => row.id), [translatedStep.id, legacySectionsStep.id, legacyMarkdownStep.id])
    assert.equal(nonEuRows[1].jezik, 'sr')
    assert.equal(nonEuRows[1].povzetek, 'Kratko')
    // When requested summary is missing, summary falls back to the resolved instruction language (sr), not sl.
    assert.equal(nonEuRows[2].jezik, 'sr')
    assert.equal(nonEuRows[2].povzetek, 'Kratko')
  }

  // Translated step returns localized Markdown, translated document conditions, HTTPS-only sources and ignores stale sections.
  const [slDetail] = ok(await callDetail(primary.id, translatedStep.id, 'NON_EU', 'sl'), 'Read translated step detail')
  assert.deepEqual(slDetail, {
    id: translatedStep.id,
    podroben_opis: '**Novo** slovensko navodilo',
    sekcije: [],
    viri: [{ title: 'Official source', url: 'https://example.gov.si/guide' }],
    dokumenti: [{ slug: 'passport', requirement: 'conditional', condition: 'Slovenski pogoj' }],
    jezik: 'sl',
  })

  // Shared regional language codes normalize to Serbian Latin ('sr').
  for (const code of ['bs', 'hr', 'cnr', 'mk']) {
    const [detail] = ok(await callDetail(primary.id, translatedStep.id, 'NON_EU', code), `Normalize ${code} to sr`)
    assert.equal(detail.jezik, 'sr')
    assert.equal(detail.podroben_opis, '**Novo** srpsko uputstvo')
    assert.equal(detail.dokumenti[0].condition, 'Srpski uslov')
  }

  // Legacy sections-only step keeps sections and resolves fallback language.
  const [sectionsDetail] = ok(await callDetail(primary.id, legacySectionsStep.id, 'NON_EU', 'en', user.token), 'Read legacy sections detail')
  assert.deepEqual(sectionsDetail, {
    id: legacySectionsStep.id,
    podroben_opis: '',
    sekcije: [{ title: 'Naslov', items: ['Stavka'] }],
    viri: [],
    dokumenti: [],
    jezik: 'sr',
  })

  // Legacy Markdown-only step returns fallback Markdown and language.
  const [legacyMdDetail] = ok(await callDetail(primary.id, legacyMarkdownStep.id, 'EU', 'en'), 'Read legacy markdown detail')
  assert.deepEqual(legacyMdDetail, {
    id: legacyMarkdownStep.id,
    podroben_opis: 'Detaljno',
    sekcije: [],
    viri: [],
    dokumenti: [],
    jezik: 'sr',
  })

  // Published study permit works in overview and detail RPCs.
  const { id: permitId } = await guide('prvo_dovoljenje')
  const permitOverview = ok(await callOverview(permitId, 'NON_EU', 'sl'), 'Read published permit overview')
  assert.equal(permitOverview.length, 6)
  assert.deepEqual(permitOverview.map((row) => row.vrstni_red), [1, 2, 3, 4, 5, 6])
  const [firstDetail] = ok(await callDetail(permitId, permitOverview[0].id, 'NON_EU', 'sl'), 'Read published permit step detail')
  assert.equal(firstDetail.id, permitOverview[0].id)
  assert.ok(firstDetail.podroben_opis.length > 0)
  assert.ok(firstDetail.viri.length > 0)

  // Step/procedure mismatch, group mismatch, and inactive procedures return no rows.
  assert.deepEqual(ok(await callDetail(primary.id, otherStep.id, 'NON_EU', 'en'), 'Mismatch procedure/step'), [])
  assert.deepEqual(ok(await callDetail(primary.id, euOnlyStep.id, 'NON_EU', 'en'), 'Mismatch group'), [])
  assert.deepEqual(ok(await callOverview(inactive.id, 'EU', 'en'), 'Inactive overview'), [])
  assert.deepEqual(ok(await callDetail(inactive.id, inactiveStep.id, 'EU', 'en', user.token), 'Inactive detail'), [])
})

test('signup validates the password, confirms email, supports resend and resets credentials', { timeout: 45_000 }, async (t) => {
  const identity = testIdentity('registration')
  t.after(() => deleteTestEmails(identity.email))
  const signupPath = authRedirectPath('signup')
  const metadata = { puno_ime: 'Test Student', drzavljanstvo: 'RS' }
  const weak = await api(signupPath, { method: 'POST', body: { ...identity, password: 'short', data: metadata } })
  assert.equal(authErrorCode(weak), 'weak_password')
  const registered = ok(await api(signupPath, { method: 'POST', body: { ...identity, data: metadata } }), 'Register')
  t.after(() => deleteTestUser({ ...identity, id: registered.id }))

  const unconfirmed = await signIn(identity)
  assert.equal(authErrorCode(unconfirmed), 'email_not_confirmed')
  const first = await waitForAuthMail(identity.email, 'signup')
  const resend = () => api(authRedirectPath('resend'), { method: 'POST', body: { type: 'signup', email: identity.email } })
  let resent = await resend()
  if (resent.response.status === 429) {
    // The local Auth config limits how quickly confirmation mail can be resent.
    await delay(1_100)
    resent = await resend()
  }
  ok(resent, 'Resend confirmation')
  await followAuthMail(await waitForAuthMail(identity.email, 'signup', first.id), '/')

  const session = ok(await signIn(identity), 'Sign in after confirming')
  assert.equal(session.user.email, identity.email)
  const profiles = table('uporabniki', { select: 'id,puno_ime,drzavljanstvo,drzavljanstvo_tip' })
  assert.deepEqual(ok(await api(profiles, { token: session.access_token }), 'Read own profile'), [
    { id: registered.id, ...metadata, drzavljanstvo_tip: 'NON_EU' },
  ])
  ok(await api(table('uporabniki', { id: `eq.${registered.id}` }), {
    method: 'PATCH', token: session.access_token, body: { puno_ime: 'Novo Ime', drzavljanstvo: 'SI' },
  }), 'Edit profile')
  assert.deepEqual(ok(await api(profiles, { token: session.access_token }), 'Read edited profile'), [
    { id: registered.id, puno_ime: 'Novo Ime', drzavljanstvo: 'SI', drzavljanstvo_tip: 'EU' },
  ])

  ok(await api('/auth/v1/logout?scope=local', { method: 'POST', token: session.access_token }), 'Sign out')
  const refresh = await api('/auth/v1/token?grant_type=refresh_token', {
    method: 'POST', body: { refresh_token: session.refresh_token },
  })
  assert.equal(refresh.response.ok, false, 'A logged-out session must not be refreshable')

  ok(await api(authRedirectPath('recover', '/reset-password'), { method: 'POST', body: { email: identity.email } }), 'Request reset')
  const recoveryToken = await followAuthMail(await waitForAuthMail(identity.email, 'recovery'), '/reset-password')
  const password = `${identity.password}!New`
  ok(await api('/auth/v1/user', { method: 'PUT', token: recoveryToken, body: { password } }), 'Update password')
  assert.equal(authErrorCode(await signIn(identity)), 'invalid_credentials')
  assert.equal(ok(await signIn({ ...identity, password }), 'Sign in with new password').user.id, registered.id)
})

test('profiles synchronize OAuth-style name, language and email and support incomplete citizenship', async (t) => {
  const user = await account(t, 'onboarding', { full_name: 'Novi Student', locale: 'en-US' })
  const endpoint = table('uporabniki', { select: 'id,email,puno_ime,jezik,drzavljanstvo,drzavljanstvo_tip' })
  assert.deepEqual(ok(await api(endpoint, { token: user.token }), 'Read incomplete profile'), [
    { id: user.id, email: user.email, puno_ime: 'Novi Student', jezik: 'en', drzavljanstvo: null, drzavljanstvo_tip: null },
  ])
  ok(await api(table('uporabniki', { id: `eq.${user.id}` }), {
    method: 'PATCH', token: user.token, body: { puno_ime: 'Novo Ime', drzavljanstvo: 'HR' },
  }), 'Complete profile')
  const newEmail = testIdentity('changed-email').email
  ok(await api(`/auth/v1/admin/users/${user.id}`, {
    method: 'PUT', admin: true, body: { email: newEmail, email_confirm: true },
  }), 'Update the Auth email')
  user.email = newEmail
  assert.deepEqual(ok(await api(endpoint, { token: user.token }), 'Read completed profile'), [
    { id: user.id, email: newEmail, puno_ime: 'Novo Ime', jezik: 'en', drzavljanstvo: 'HR', drzavljanstvo_tip: 'EU' },
  ])
  const other = await account(t, 'name-fallback', { puno_ime: ' ', name: 'Drugi Student', jezik: 'sr' })
  assert.deepEqual(ok(await api(endpoint, { token: other.token }), 'Read fallback metadata'), [
    { id: other.id, email: other.email, puno_ime: 'Drugi Student', jezik: 'sr', drzavljanstvo: null, drzavljanstvo_tip: null },
  ])
})

test('Google OAuth follows the local provider configuration', async () => {
  const settings = ok(await api('/auth/v1/settings'), 'Read auth settings')
  const authorization = await api(`/auth/v1/authorize?${new URLSearchParams({ provider: 'google', redirect_to: `${webOrigin}/` })}`)
  if (settings.external.google) {
    assert.equal(authorization.response.status, 302)
    const google = new URL(authorization.response.headers.get('location'))
    assert.equal(google.origin, 'https://accounts.google.com')
    assert.ok(google.searchParams.has('state'))
  } else {
    assert.ok([400, 422].includes(authorization.response.status))
    assert.equal(authorization.response.headers.has('location'), false)
  }
})

test('process enrollment is idempotent and private progress is isolated per account', async (t) => {
  const owner = await account(t, 'owner')
  const visitor = await account(t, 'visitor')
  const { id: processId, koraki: [step], dokumenti: [document] } = await guide('prvo_dovoljenje', true)
  const enrollment = { uporabnik_id: owner.id, postopek_id: processId }
  const stepProgress = { uporabnik_id: owner.id, korak_id: step.id, opravljeno: true }
  const docProgress = { uporabnik_id: owner.id, dokument_id: document.id, pripravljeno: true }
  const enrollments = table('uporabnik_postopki', { on_conflict: 'uporabnik_id,postopek_id' })
  for (let attempt = 0; attempt < 2; attempt++) {
    ok(await api(enrollments, {
      method: 'POST', token: owner.token, body: enrollment, prefer: 'resolution=ignore-duplicates',
    }), 'Enroll in the process')
  }
  assert.deepEqual(ok(await api(enrollments, { token: owner.token }), 'Read enrollment'), [enrollment])
  ok(await api(table('uporabnik_koraki'), { method: 'POST', token: owner.token, body: stepProgress }), 'Save a step')

  for (const [name, data] of Object.entries({ uporabnik_postopki: enrollment, uporabnik_koraki: stepProgress, uporabnik_dokumenti: docProgress })) {
    const endpoint = table(name)
    assert.ok([401, 403].includes((await api(endpoint)).response.status), `${name} must be private`)
    assert.deepEqual(ok(await api(endpoint, { token: visitor.token }), `Read ${name} as another user`), [])
    assert.equal((await api(endpoint, { method: 'POST', token: visitor.token, body: data })).response.status, 403)
  }
  const otherProfile = await api(table('uporabniki', { id: `eq.${owner.id}` }), { token: visitor.token })
  assert.deepEqual(ok(otherProfile, 'Check profile visibility for another user'), [])
  const edit = await api(table('uporabniki', { id: `eq.${owner.id}` }), {
    method: 'PATCH', token: visitor.token, body: { puno_ime: 'Forbidden' }, prefer: 'return=representation',
  })
  assert.deepEqual(ok(edit, 'Check profile update permissions'), [])
  for (const user of [visitor, owner]) {
    ok(await api(table('uporabnik_postopki', { postopek_id: `eq.${processId}` }), {
      method: 'DELETE', token: user.token,
    }), 'Leave the process')
    assert.equal(ok(await api(enrollments, { token: owner.token }), 'Read enrollment after withdrawal').length, user === owner ? 0 : 1)
  }
  assert.equal(ok(await api(table('uporabnik_koraki', { select: 'opravljeno' }), { token: owner.token }), 'Check progress after withdrawal')[0].opravljeno, true)
})

async function saveProgress(user, kind, id, checked) {
  const step = kind === 'step'
  const endpoint = step
    ? table('uporabnik_koraki', { on_conflict: 'uporabnik_id,korak_id' })
    : table('uporabnik_dokumenti', { on_conflict: 'uporabnik_id,dokument_id' })
  const timestamp = checked ? new Date().toISOString() : null
  const progress = step
    ? { korak_id: id, opravljeno: checked, opravljeno_ob: timestamp }
    : { dokument_id: id, pripravljeno: checked, pripravljeno_ob: timestamp }
  ok(await api(endpoint, {
    method: 'POST', token: user.token, body: { uporabnik_id: user.id, ...progress }, prefer: 'resolution=merge-duplicates',
  }), `Save ${kind} with status ${checked}`)
}

test('passport progress survives sign-in across the first permit and renewal checklists', async (t) => {
  const user = await account(t, 'passport')
  async function passport(code) {
    const { dokumenti } = await guide(code, true)
    const matches = dokumenti.filter(doc => doc.podroben_opis._meta.slug === 'passport')
    assert.equal(matches.length, 1, `Expected one passport in ${code}`)
    return matches[0].id
  }
  const id = await passport('prvo_dovoljenje')
  await saveProgress(user, 'document', id, true)
  const { access_token: token } = ok(await signIn(user), 'Sign in again to reload progress')
  const renewalId = await passport('podaljsanje_dovoljenja')
  assert.equal(renewalId, id)
  const progress = table('uporabnik_dokumenti', { select: 'pripravljeno', dokument_id: `eq.${renewalId}` })
  assert.deepEqual(ok(await api(progress, { token }), 'Reload passport status'), [{ pripravljeno: true }])
})

async function pairStatus(user, document) {
  const { token } = user
  const [steps, documents] = await Promise.all([
    api(table('uporabnik_koraki', { korak_id: `eq.${document.zakljuci_korak_id}` }), { token }),
    api(table('uporabnik_dokumenti', { dokument_id: `eq.${document.id}` }), { token }),
  ])
  const [step] = ok(steps, 'Read mirrored step progress')
  const [doc] = ok(documents, 'Read mirrored document progress')
  assert.equal(step.opravljeno, doc.pripravljeno)
  return { step, doc }
}

test('linked pairs check and uncheck in both directions while unlinked items stay independent', async (t) => {
  const user = await account(t, 'progress')
  const { shared, otherPair, unlinked, unlinkedStep } = await createProgressFixtures(t)
  for (const document of [shared, otherPair]) {
    for (const [kind, id] of [['step', document.zakljuci_korak_id], ['document', document.id]]) {
      for (const checked of [true, false]) {
        await saveProgress(user, kind, id, checked)
        const { step, doc } = await pairStatus(user, document)
        assert.equal(step.opravljeno, checked)
        assert.equal(step.opravljeno_ob, doc.pripravljeno_ob)
        if (checked) assert.ok(step.opravljeno_ob)
        else assert.equal(step.opravljeno_ob, null)
      }
    }
  }

  const first = shared
  await Promise.all([true, false, true, false].map((value) => saveProgress(user, 'step', first.zakljuci_korak_id, value)))
  await pairStatus(user, first)
  await saveProgress(user, 'step', first.zakljuci_korak_id, false)
  await saveProgress(user, 'step', unlinkedStep.id, true)
  const documents = ok(await api(table('uporabnik_dokumenti', { pripravljeno: 'eq.true' }), { token: user.token }), 'Read obtained docs')
  assert.deepEqual(documents, [])

  await saveProgress(user, 'document', unlinked.id, true)
  const steps = ok(await api(table('uporabnik_koraki', { opravljeno: 'eq.true', select: 'korak_id' }), { token: user.token }), 'Read completed steps')
  assert.deepEqual(steps, [{ korak_id: unlinkedStep.id }])
})

test('partial updates normalize both timestamps, DELETE clears the counterpart, and validity is shared', async (t) => {
  const user = await account(t, 'progress-edge-cases')
  const { primary, secondary, shared } = await createProgressFixtures(t)
  const [primaryGuide, secondaryGuide] = await Promise.all([guide(primary.koda, true), guide(secondary.koda, true)])
  const [firstDocument] = primaryGuide.dokumenti
  const [secondDocument] = secondaryGuide.dokumenti
  assert.equal(firstDocument.id, shared.id)
  assert.equal(secondDocument.id, shared.id)
  const step = table('uporabnik_koraki', { korak_id: `eq.${shared.zakljuci_korak_id}` })
  const doc = table('uporabnik_dokumenti', { dokument_id: `eq.${secondDocument.id}` })
  const change = async (endpoint, method, body) => ok(await api(endpoint, { token: user.token, method, body }), `${method} progress`)

  await saveProgress(user, 'document', shared.id, true)
  await change(doc, 'PATCH', { vazi_do: '2032-01-01' })
  await change(step, 'PATCH', { opravljeno: false })
  assert.equal((await pairStatus(user, shared)).step.opravljeno_ob, null)
  await change(doc, 'PATCH', { pripravljeno: true })
  const completed = await pairStatus(user, shared)
  assert.ok(completed.step.opravljeno_ob)
  assert.equal(completed.step.opravljeno_ob, completed.doc.pripravljeno_ob)
  await change(doc, 'PATCH', { pripravljeno: false })
  assert.equal((await pairStatus(user, shared)).doc.pripravljeno_ob, null)
  await change(step, 'PATCH', { opravljeno: true })
  assert.equal((await pairStatus(user, shared)).doc.vazi_do, '2032-01-01')
  await change(step, 'DELETE')
  assert.deepEqual(ok(await api(step, { token: user.token }), 'Read deleted step'), [])
  const [remainingDoc] = ok(await api(doc, { token: user.token }), 'Read document after deleting step')
  assert.equal(remainingDoc.pripravljeno, false)
  assert.equal(remainingDoc.pripravljeno_ob, null)
  assert.equal(remainingDoc.vazi_do, '2032-01-01')

  await saveProgress(user, 'step', shared.zakljuci_korak_id, true)
  await change(doc, 'DELETE')
  assert.deepEqual(ok(await api(doc, { token: user.token }), 'Read deleted document'), [])
  const [remainingStep] = ok(await api(step, { token: user.token }), 'Read step after deleting document')
  assert.equal(remainingStep.opravljeno, false)
  assert.equal(remainingStep.opravljeno_ob, null)

  const duplicateId = randomUUID()
  t.after(async () => {
    ok(await api(table('dokumenti', { id: `eq.${duplicateId}` }), { method: 'DELETE', admin: true }), 'Remove duplicate document fixture')
  })
  const duplicate = await api(table('dokumenti'), { method: 'POST', admin: true, body: {
    id: duplicateId, naziv: { en: 'Duplicate completion document' }, kratek_opis: {}, podroben_opis: {}, pristojna_ustanova: {},
    zakljuci_korak_id: shared.zakljuci_korak_id,
  } })
  assert.equal(duplicate.data?.code, '23505', 'Only one document may complete a step')
})

test('progress keys cannot be moved to another step or document', async (t) => {
  const user = await account(t, 'progress-keys')
  const { shared: original, otherPair: other } = await createProgressFixtures(t)
  await saveProgress(user, 'step', original.zakljuci_korak_id, true)
  const options = { method: 'PATCH', token: user.token }
  const [stepMove, docMove] = await Promise.all([
    api(table('uporabnik_koraki', { korak_id: `eq.${original.zakljuci_korak_id}` }), {
      ...options, body: { korak_id: other.zakljuci_korak_id },
    }),
    api(table('uporabnik_dokumenti', { dokument_id: `eq.${original.id}` }), {
      ...options, body: { dokument_id: other.id },
    }),
  ])
  assert.equal(stepMove.data?.code, '23514', 'Updating the step key must be rejected')
  assert.equal(docMove.data?.code, '23514', 'Updating the document key must be rejected')
  const { step, doc } = await pairStatus(user, original)
  assert.equal(step.opravljeno, true)
  assert.equal(doc.pripravljeno, true)
  assert.equal(step.opravljeno_ob, doc.pripravljeno_ob)
})

test('simultaneous writes from both sides of a progress pair succeed', async (t) => {
  const user = await account(t, 'progress-concurrency')
  const { shared: document } = await createProgressFixtures(t)
  const stepPath = table('uporabnik_koraki', { uporabnik_id: `eq.${user.id}`, korak_id: `eq.${document.zakljuci_korak_id}` })
  const docPath = table('uporabnik_dokumenti', { uporabnik_id: `eq.${user.id}`, dokument_id: `eq.${document.id}` })

  for (const stepWriter of [{ token: user.token }, { admin: true }]) {
    for (let attempt = 0; attempt < 4; attempt++) {
      await saveProgress(user, 'step', document.zakljuci_korak_id, false)
      const results = await Promise.all([
        api(stepPath, { method: 'PATCH', ...stepWriter, body: { opravljeno: true } }),
        api(docPath, { method: 'PATCH', token: user.token, body: { pripravljeno: true } }),
      ])
      results.forEach((result) => ok(result, 'Write linked progress concurrently'))
      const { step, doc } = await pairStatus(user, document)
      assert.equal(step.opravljeno, true)
      assert.ok(step.opravljeno_ob)
      assert.equal(step.opravljeno_ob, doc.pripravljeno_ob)
    }
  }
})
