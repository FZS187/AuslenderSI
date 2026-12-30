import { locale } from '../language'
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

export async function notices(user: string, language: string) {
  const { data } = await db().from('opomniki').select('id,naslov,rok_ob')
    .eq('uporabnik_id', user).order('rok_ob').throwOnError()
  const date = new Intl.DateTimeFormat(locale(language), {
    dateStyle: 'medium', timeStyle: 'short',
  })
  return data.map(row => ({ id: row.id, title: row.naslov + ' · ' + date.format(new Date(row.rok_ob)) }))
}
