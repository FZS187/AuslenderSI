import type { QueryData } from '@supabase/supabase-js'
import { db, translated } from './common'

export async function documentNames(id: string, language: string) {
  const { data } = await db()
    .from('postopek_dokumenti')
    .select('dokument_id,dokumenti(naziv)')
    .eq('postopek_id', id)
    .not('polozaj_na_seznamu', 'is', null)
    .order('polozaj_na_seznamu')
    .throwOnError()
  return data.map(row => ({ id: row.dokument_id, title: translated(row.dokumenti.naziv, language) }))
}

export type Deadline = { id: string; document: string; procedure: string; dueAt: string }

const reminderColumns = 'id,naslov,rok_ob'
const deadlineColumns = `
  id,naslov,rok_ob,rok_oddaje_ob,postopek_id,dokument_id,
  postopki(naziv),postopek_dokumenti(dokumenti(naziv))
`

function noticePage(user: string, includeDeadlines: boolean) {
  const table = db().from('opomniki')
  const query = includeDeadlines ? table.select(deadlineColumns) : table.select(reminderColumns)
  return query.eq('uporabnik_id', user).order('rok_ob').order('id')
}

async function noticeRows(user: string, includeDeadlines: boolean) {
  const pageSize = 1000
  type Row = QueryData<ReturnType<typeof noticePage>>[number]
  const rows: Row[] = []
  for (let start = 0; ; start += pageSize) {
    const { data } = await noticePage(user, includeDeadlines)
      .range(start, start + pageSize - 1).throwOnError()
    rows.push(...data)
    if (data.length < pageSize) return rows
  }
}

export async function notices(user: string, language: string) {
  const data = await noticeRows(user, true).catch((error: unknown) => {
    // Keep reminders available while the deadline migration is pending.
    if (error && typeof error === 'object' && 'code' in error && error.code === '42703') {
      return noticeRows(user, false)
    }
    throw error
  })
  const reminders = data.map(row => ({ id: row.id, title: row.naslov, at: row.rok_ob }))
  const deadlines = new Map<string, Deadline>()
  for (const row of data) {
    if (!('rok_oddaje_ob' in row)) continue
    const document = row.postopek_dokumenti?.dokumenti
    if (!row.rok_oddaje_ob || !document || !row.postopki) continue
    // Several reminders can refer to one submission.
    const id = `${row.postopek_id}:${row.dokument_id}:${row.rok_oddaje_ob}`
    deadlines.set(id, {
      id,
      document: translated(document.naziv, language),
      procedure: translated(row.postopki.naziv, language),
      dueAt: row.rok_oddaje_ob,
    })
  }
  return { reminders, deadlines: [...deadlines.values()] }
}
