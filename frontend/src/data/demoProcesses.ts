import type { Proces } from '../types/process'

/** Začasni podatki. Kasneje jih nadomesti tabela public.proces. */
export const demoProcesses: Proces[] = [
  {
    id: 1,
    slug: 'prvo-dovoljenje-prebivanje',
    naziv: 'Pridobitev prvega dovoljenja za prebivanje',
    opis: 'Koraki za prvo ureditev dovoljenja za prebivanje.',
    tip_drzavljanstva: 'ne_eu',
    aktivan: true,
  },
  {
    id: 2,
    slug: 'podaljsanje-dovoljenja-prebivanje',
    naziv: 'Podaljšanje dovoljenja za prebivanje',
    opis: 'Priprava in oddaja vloge za podaljšanje dovoljenja.',
    tip_drzavljanstva: 'ne_eu',
    aktivan: true,
  },
  {
    id: 3,
    slug: 'odprtje-bancnega-racuna',
    naziv: 'Odprtje bančnega računa',
    opis: 'Pregled postopka odpiranja bančnega računa v Sloveniji.',
    tip_drzavljanstva: 'svi',
    aktivan: true,
  },
]
