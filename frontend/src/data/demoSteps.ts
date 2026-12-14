import type { ProcesKorak } from '../types/step'

/** Izključno ponazoritveni koraki za prototip; niso uradna navodila. */
const templates = {
  first: [
    ['preveri-pogoje', 'Preveri pogoje', 'Preverite osnovne pogoje za pridobitev dovoljenja.'],
    ['pripravi-dokumente', 'Pripravi dokumente', 'Zberite dokumente za izbrani postopek.'],
    ['oddaj-vlogo', 'Oddaj vlogo', 'Vlogo oddajte pristojni ustanovi.'],
    ['placaj-takso', 'Plačaj takso', 'Preverite, ali je pri postopku treba plačati takso.'],
    ['prevzemi-odlocbo', 'Prevzemi odločbo', 'Spremljajte odločitev o svoji vlogi.'],
    ['preveri-veljavnost', 'Preveri veljavnost', 'Preverite datum veljavnosti izdanega dovoljenja.'],
    ['shrani-dokazila', 'Shrani dokazila', 'Shranite kopije pomembnih dokumentov.'],
  ],
  renewal: [
    ['preveri-pogoje', 'Preveri pogoje', 'Preverite pogoje in rok za podaljšanje.'],
    ['pripravi-dokumente', 'Pripravi dokumente', 'Pripravite zahtevana dokazila in obrazce.'],
    ['oddaj-vlogo', 'Oddaj vlogo', 'Oddajte vlogo pri pristojni ustanovi.'],
    ['placaj-takso', 'Plačaj takso', 'Preverite višino in način plačila takse.'],
    ['prevzemi-odlocbo', 'Prevzemi odločbo', 'Prevzemite odločitev oziroma dovoljenje.'],
    ['preveri-veljavnost', 'Preveri veljavnost', 'Preverite datum novega dovoljenja.'],
    ['shrani-dokazila', 'Shrani dokazila', 'Shranite dokazila za prihodnje podaljšanje.'],
  ],
  bank: [
    ['izberi-banko', 'Izberi banko', 'Primerjajte možnosti bančnih računov.'],
    ['preveri-pogoje', 'Preveri pogoje', 'Preverite pogoje banke za tuje študente.'],
    ['pripravi-dokumente', 'Pripravi dokumente', 'Pripravite dokazila, ki jih zahteva banka.'],
    ['odpri-racun', 'Oddaj zahtevo', 'Pri banki uredite zahtevo za odprtje računa.'],
    ['aktiviraj-racun', 'Aktiviraj račun', 'Uredite dostop do bančnega računa.'],
  ],
} as const

export function demoStepsForProcess(procesId: number, slug: string): ProcesKorak[] {
  const key = slug.toLowerCase().includes('bank') || slug.toLowerCase().includes('banc') ? 'bank'
    : slug.toLowerCase().includes('podaljs') || slug.toLowerCase().includes('renew') ? 'renewal'
      : 'first'

  return templates[key].map(([stepSlug, title, explanation], index) => ({
    proces_id: procesId,
    // Demo ID-ji so samo za prikaz. Nikoli jih ne pošljemo v bazo.
    korak_id: -(index + 1),
    redosled: index + 1,
    obavezan: true,
    korak: {
      id: -(index + 1),
      slug: stepSlug,
      naziv: title,
      kratak_opis: explanation,
      detaljan_opis: explanation,
    },
  }))
}
