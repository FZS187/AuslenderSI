-- Guide: bank_account_nlb
-- Imports one validated guide atomically. Generated seed data comes from process.json and Markdown.
-- Used by the AuslenderSI Python importer and local Supabase initialization.
do $import$
declare
    content jsonb := '{
  "koda": "bank_account_nlb",
  "ciljna_skupina": "ALL",
  "drzava_koda": null,
  "documents": {
    "national-identity-card": {
      "id": "4971891d-f595-50ea-b39c-5dace08e7a63",
      "naziv": {
        "sr": "Lična karta"
      },
      "kratek_opis": {
        "sr": "Ličnom kartom možeš da dokažeš identitet."
      },
      "podroben_opis": {
        "sr": "Ličnu kartu izdaje nadležni organ države koja ti izdaje dokument.",
        "_meta": {
          "slug": "national-identity-card",
          "type": "licni_dokument"
        }
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje lične karte"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 1
    },
    "passport": {
      "id": "3a80059b-4c17-5be4-b9e4-cfdba6774d6d",
      "naziv": {
        "sr": "Važeći pasoš"
      },
      "kratek_opis": {
        "sr": "Pripremi važeći pasoš."
      },
      "podroben_opis": {
        "sr": "Ako ti treba novi pasoš, obrati se nadležnom organu svoje države. Način predaje i posebne uslove važenja proveri u uputstvu za korak.",
        "_meta": {
          "slug": "passport",
          "type": "licni_dokument"
        }
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje pasoša"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 2
    },
    "slovenian-tax-number-certificate": {
      "id": "be1abfd7-4194-5d40-8932-b1041d1b4f8c",
      "naziv": {
        "sr": "Potrdilo o dodeljeni davčni številki"
      },
      "kratek_opis": {
        "sr": "Potvrda FURS-a na kojoj se nalazi dodeljeni slovenački poreski broj."
      },
      "podroben_opis": {
        "sr": "Potvrda se po pravilu dostavlja poštom. Proveri lične podatke i sačuvaj potvrdu.",
        "_meta": {
          "slug": "slovenian-tax-number-certificate",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Finančna uprava Republike Slovenije (FURS)"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 3
    },
    "nlb-tax-residency-self-certification": {
      "id": "f704c762-0b41-5e7b-b196-5ec4f783c970",
      "naziv": {
        "sr": "Samopotrdilo o davčnem rezidentstvu posameznika"
      },
      "kratek_opis": {
        "sr": "Popuni izjavu o poreskoj rezidentnosti pre zaključenja ugovora."
      },
      "podroben_opis": {
        "sr": "Preuzmi obrazac sa sajta NLB-a ili ga uzmi u poslovalnici. Navedi sve države u kojima si poreski rezident i odgovarajuće poreske brojeve.",
        "_meta": {
          "slug": "nlb-tax-residency-self-certification",
          "type": "obrazac"
        }
      },
      "pristojna_ustanova": {
        "sr": "Nova Ljubljanska banka (NLB)"
      },
      "obrazec_url": "https://www.nlb.si/content/dam/nlb/pdf-files/o-banki/samopotrdilo_slo.pdf",
      "polozaj_na_seznamu": 4
    },
    "nlb-personal-account-agreement": {
      "id": "a2a47285-34b8-546c-ab03-7cb4fa28222d",
      "naziv": {
        "sr": "Pogodba o ustanovitvi in vodenju osebnega računa"
      },
      "kratek_opis": {
        "sr": "Sačuvaj primerak ugovora i podatke o računu."
      },
      "podroben_opis": {
        "sr": "NLB zaključuje ugovor nakon provere zahteva i dokumentacije. Traži primerak ugovora i proveri podatke o računu.",
        "_meta": {
          "slug": "nlb-personal-account-agreement",
          "type": "ostalo"
        }
      },
      "pristojna_ustanova": {
        "sr": "Nova Ljubljanska banka (NLB)"
      },
      "obrazec_url": null
    }
  },
  "naziv": {
    "sr": "Otvori račun u NLB-u"
  },
  "opis": {
    "sr": "Proveri uslove NLB Paketa Moj svet, pripremi dokumente i podnesi zahtev u poslovalnici.",
    "_meta": {
      "target": "ALL",
      "status": "published"
    }
  },
  "vrstni_red": 6,
  "steps": [
    {
      "id": "34db8cec-4434-518c-95f0-a140f392d342",
      "vrstni_red": 1,
      "naziv": {
        "sr": "Proveri koji NLB račun možeš da otvoriš"
      },
      "opis": {
        "sr": "## Za koga je Paket Moj svet?\n\n- Ako imaš najmanje 18 godina, još nisi napunio 27 i imaš punu poslovnu sposobnost, proveri uslove za NLB Paket Moj svet.\n- Opšti uslovi NLB-a predviđaju ovaj paket i za strane državljane i nerezidente. U poslovalnici proveri koje dokaze banka traži za tvoj status.\n- Ako imaš 27 ili više godina ili ne ispunjavaš uslove za Paket Moj svet, pitaj koje su ti druge vrste računa dostupne.\n\n## Kada da pitaš za osnovni platni račun?\n\n- Ako zakonito boraviš u EU i nemaš odgovarajući platni račun u Sloveniji ili se postojeći zatvara, raspitaj se za NLB Osnovni plačilni račun.\n- U poslovalnici ga zatraži izričito. Zahtev za redovni račun ne podnosi automatski i zahtev za osnovni platni račun.",
        "_meta": {
          "slug": "check-nlb-account-options",
          "summary": {
            "sr": "Proveri da li ispunjavaš uslove za Paket Moj svet ili pitaj za drugu vrstu računa."
          },
          "required": true,
          "sources": [
            {
              "title": "NLB – Paket Moj svet",
              "url": "https://www.nlb.si/osebno/racuni-in-paketi/paket-moj-svet"
            },
            {
              "title": "NLB – Splošni pogoji poslovanja z NLB Osebnimi računi",
              "url": "https://www.nlb.si/content/dam/nlb/pdf-files/osebne-finance/racuni-paketi/splosni-pogoji-OR.pdf"
            },
            {
              "title": "NLB – Osnovni plačilni račun",
              "url": "https://www.nlb.si/osebno/racuni-in-paketi/osnovni-paketni-racun"
            },
            {
              "title": "Banka Slovenije – Pravica do osnovnega plačilnega računa",
              "url": "https://www.bsi.si/sl/fizicne-osebe/pravica-do-osnovnega-placilnega-racuna"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Za koga je Paket Moj svet?",
                "markdown": "- Ako imaš najmanje 18 godina, još nisi napunio 27 i imaš punu poslovnu sposobnost, proveri uslove za NLB Paket Moj svet.\n- Opšti uslovi NLB-a predviđaju ovaj paket i za strane državljane i nerezidente. U poslovalnici proveri koje dokaze banka traži za tvoj status.\n- Ako imaš 27 ili više godina ili ne ispunjavaš uslove za Paket Moj svet, pitaj koje su ti druge vrste računa dostupne.",
                "type": "eligibility",
                "items": [
                  "Ako imaš najmanje 18 godina, još nisi napunio 27 i imaš punu poslovnu sposobnost, proveri uslove za NLB Paket Moj svet.",
                  "Opšti uslovi NLB-a predviđaju ovaj paket i za strane državljane i nerezidente. U poslovalnici proveri koje dokaze banka traži za tvoj status.",
                  "Ako imaš 27 ili više godina ili ne ispunjavaš uslove za Paket Moj svet, pitaj koje su ti druge vrste računa dostupne."
                ]
              },
              {
                "title": "Kada da pitaš za osnovni platni račun?",
                "markdown": "- Ako zakonito boraviš u EU i nemaš odgovarajući platni račun u Sloveniji ili se postojeći zatvara, raspitaj se za NLB Osnovni plačilni račun.\n- U poslovalnici ga zatraži izričito. Zahtev za redovni račun ne podnosi automatski i zahtev za osnovni platni račun.",
                "type": "actions",
                "items": [
                  "Ako zakonito boraviš u EU i nemaš odgovarajući platni račun u Sloveniji ili se postojeći zatvara, raspitaj se za NLB Osnovni plačilni račun.",
                  "U poslovalnici ga zatraži izričito. Zahtev za redovni račun ne podnosi automatski i zahtev za osnovni platni račun."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "3799f197-d083-51da-bd8b-d14c1aed5231",
      "vrstni_red": 2,
      "naziv": {
        "sr": "Pripremi dokumente za NLB"
      },
      "opis": {
        "sr": "## Šta da poneseš?\n\n- Ako si državljanin EU, ponesi važeću ličnu kartu ili pasoš.\n- Ako si državljanin zemlje van EU, ponesi važeći pasoš.\n- Pripremi poreski broj koji NLB traži za otvaranje. Ako ti treba slovenački poreski broj, pogledaj vodič za dobijanje davčne številke. Ako imaš potvrdu FURS-a, možeš je poneti kao dokaz o broju.\n- Kontaktiraj izabranu poslovalnicu i pitaj da li za tvoj status traži dodatne priloge, kao što su dokaz o boravku ili adresi.\n- Preuzmi Samopotrdilo o davčnem rezidentstvu posameznika ili ga popuni u poslovalnici.\n\n## Kako popunjavaš podatke o sebi?\n\n- U polja Ime i Priimek upiši ime i prezime kao na važećoj ispravi.\n- U Stalni naslov upiši stalnu adresu, poštanski broj, mesto i državu. U Začasni naslov upiši privremenu adresu ako je imaš.\n- Popuni Datum rojstva, Kraj/mesto rojstva i Država rojstva prema podacima sa isprave.\n- U E-naslov i Telefonska številka upiši adresu e-pošte i broj telefona na kojima si dostupan.\n\n## Kako popunjavaš poreske podatke i potpis?\n\n- U Država rezidentstva za davčne namene navedi svaku državu u kojoj si poreski rezident. Ako nisi siguran u svoj status, proveri ga kod FURS-a ili nadležnog poreskog organa.\n- U Davčna številka države rezidentstva upiši poreski broj koji odgovara svakoj navedenoj državi.\n- Ako nemaš strani poreski broj jer ga država ne izdaje svojim rezidentima, u polju 12 označi razlog A.\n- Ako strani poreski broj ili odgovarajuću oznaku ne možeš da dobiješ, u polju 12 označi razlog B i upiši obrazloženje.\n- Pročitaj izjavu, upiši ime i prezime štampanim slovima, mesto i datum, pa potpiši obrazac u Podpis imetnika.\n- Polje Osnova za podpis koristi samo zastupnik. Ako potpisuje po ovlašćenju, prilaže kopiju ovlašćenja. Odeljak Izpolni banka ostavljaš banci.",
        "_meta": {
          "slug": "prepare-nlb-documents",
          "summary": {
            "sr": "Pripremi važeći pasoš ili, ako si državljanin EU, ličnu kartu. Pripremi i poreski broj i izjavu o poreskoj rezidentnosti."
          },
          "required": true,
          "sources": [
            {
              "title": "NLB – Paket Moj svet",
              "url": "https://www.nlb.si/osebno/racuni-in-paketi/paket-moj-svet"
            },
            {
              "title": "NLB – Davčno rezidentstvo in samopotrdila",
              "url": "https://www.nlb.si/osebno/pravna-obvestila/oecd"
            },
            {
              "title": "NLB – Samopotrdilo o davčnem rezidentstvu posameznika",
              "url": "https://www.nlb.si/content/dam/nlb/pdf-files/o-banki/samopotrdilo_slo.pdf"
            },
            {
              "title": "FURS – Pridobitev davčne številke za tujca",
              "url": "https://www.fu.gov.si/zivljenjski_dogodki_prebivalci/pridobitev_davcne_stevilke_za_tujca/"
            }
          ],
          "documents": [
            {
              "slug": "national-identity-card",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ponesi važeću ličnu kartu ako si državljanin EU i koristiš je umesto pasoša."
              }
            },
            {
              "slug": "passport",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ponesi važeći pasoš ako si državljanin zemlje van EU ili ako ga kao državljanin EU koristiš umesto lične karte."
              }
            },
            {
              "slug": "slovenian-tax-number-certificate",
              "roles": [
                "potreban"
              ],
              "requirement": "optional",
              "condition": null
            },
            {
              "slug": "nlb-tax-residency-self-certification",
              "roles": [
                "potreban",
                "za_preuzimanje"
              ],
              "requirement": "required",
              "condition": null
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Šta da poneseš?",
                "markdown": "- Ako si državljanin EU, ponesi važeću ličnu kartu ili pasoš.\n- Ako si državljanin zemlje van EU, ponesi važeći pasoš.\n- Pripremi poreski broj koji NLB traži za otvaranje. Ako ti treba slovenački poreski broj, pogledaj vodič za dobijanje davčne številke. Ako imaš potvrdu FURS-a, možeš je poneti kao dokaz o broju.\n- Kontaktiraj izabranu poslovalnicu i pitaj da li za tvoj status traži dodatne priloge, kao što su dokaz o boravku ili adresi.\n- Preuzmi Samopotrdilo o davčnem rezidentstvu posameznika ili ga popuni u poslovalnici.",
                "type": "actions",
                "items": [
                  "Ako si državljanin EU, ponesi važeću ličnu kartu ili pasoš.",
                  "Ako si državljanin zemlje van EU, ponesi važeći pasoš.",
                  "Pripremi poreski broj koji NLB traži za otvaranje. Ako ti treba slovenački poreski broj, pogledaj vodič za dobijanje davčne številke. Ako imaš potvrdu FURS-a, možeš je poneti kao dokaz o broju.",
                  "Kontaktiraj izabranu poslovalnicu i pitaj da li za tvoj status traži dodatne priloge, kao što su dokaz o boravku ili adresi.",
                  "Preuzmi Samopotrdilo o davčnem rezidentstvu posameznika ili ga popuni u poslovalnici."
                ]
              },
              {
                "title": "Kako popunjavaš podatke o sebi?",
                "markdown": "- U polja Ime i Priimek upiši ime i prezime kao na važećoj ispravi.\n- U Stalni naslov upiši stalnu adresu, poštanski broj, mesto i državu. U Začasni naslov upiši privremenu adresu ako je imaš.\n- Popuni Datum rojstva, Kraj/mesto rojstva i Država rojstva prema podacima sa isprave.\n- U E-naslov i Telefonska številka upiši adresu e-pošte i broj telefona na kojima si dostupan.",
                "type": "actions",
                "items": [
                  "U polja Ime i Priimek upiši ime i prezime kao na važećoj ispravi.",
                  "U Stalni naslov upiši stalnu adresu, poštanski broj, mesto i državu. U Začasni naslov upiši privremenu adresu ako je imaš.",
                  "Popuni Datum rojstva, Kraj/mesto rojstva i Država rojstva prema podacima sa isprave.",
                  "U E-naslov i Telefonska številka upiši adresu e-pošte i broj telefona na kojima si dostupan."
                ]
              },
              {
                "title": "Kako popunjavaš poreske podatke i potpis?",
                "markdown": "- U Država rezidentstva za davčne namene navedi svaku državu u kojoj si poreski rezident. Ako nisi siguran u svoj status, proveri ga kod FURS-a ili nadležnog poreskog organa.\n- U Davčna številka države rezidentstva upiši poreski broj koji odgovara svakoj navedenoj državi.\n- Ako nemaš strani poreski broj jer ga država ne izdaje svojim rezidentima, u polju 12 označi razlog A.\n- Ako strani poreski broj ili odgovarajuću oznaku ne možeš da dobiješ, u polju 12 označi razlog B i upiši obrazloženje.\n- Pročitaj izjavu, upiši ime i prezime štampanim slovima, mesto i datum, pa potpiši obrazac u Podpis imetnika.\n- Polje Osnova za podpis koristi samo zastupnik. Ako potpisuje po ovlašćenju, prilaže kopiju ovlašćenja. Odeljak Izpolni banka ostavljaš banci.",
                "type": "actions",
                "items": [
                  "U Država rezidentstva za davčne namene navedi svaku državu u kojoj si poreski rezident. Ako nisi siguran u svoj status, proveri ga kod FURS-a ili nadležnog poreskog organa.",
                  "U Davčna številka države rezidentstva upiši poreski broj koji odgovara svakoj navedenoj državi.",
                  "Ako nemaš strani poreski broj jer ga država ne izdaje svojim rezidentima, u polju 12 označi razlog A.",
                  "Ako strani poreski broj ili odgovarajuću oznaku ne možeš da dobiješ, u polju 12 označi razlog B i upiši obrazloženje.",
                  "Pročitaj izjavu, upiši ime i prezime štampanim slovima, mesto i datum, pa potpiši obrazac u Podpis imetnika.",
                  "Polje Osnova za podpis koristi samo zastupnik. Ako potpisuje po ovlašćenju, prilaže kopiju ovlašćenja. Odeljak Izpolni banka ostavljaš banci."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "81ae65b7-1636-5b02-98b0-d7b07dbca74e",
      "vrstni_red": 3,
      "naziv": {
        "sr": "Podnesi zahtev i proveri naknade"
      },
      "opis": {
        "sr": "## Gde podnosiš zahtev?\n\n- Idi u izabranu NLB poslovalnicu sa važećom ispravom i pripremljenim podacima.\n- Zatraži račun ili paket koji si izabrao. Banka proverava identitet i može zatražiti dodatnu dokumentaciju za tvoj status.\n- Zatraži pregled ugovora i primenljivih naknada pre potpisa.\n\n## Koje naknade da proveriš?\n\n- NLB za Paket Moj svet navodi osnovnu mesečnu cenu paketa od 0 EUR.\n- Tarifa navodi 20 EUR za pripremu dokumentacije i identifikaciju pri otvaranju računa ili paketa stranom državljaninu ili nerezidentu.\n- Tarifa navodi i 2 EUR mesečno za upravljanje računom stranca ili nerezidenta. Proveri koje stavke banka primenjuje na tvoj račun.\n- Za NLB Osnovni plačilni račun tarifa predviđa izuzetke od te dve naknade i posebno navodi cenu vođenja računa.",
        "_meta": {
          "slug": "submit-nlb-application",
          "summary": {
            "sr": "Predaj zahtev u NLB poslovalnici i proveri cenu otvaranja i vođenja računa."
          },
          "required": true,
          "sources": [
            {
              "title": "NLB – Paket Moj svet",
              "url": "https://www.nlb.si/osebno/racuni-in-paketi/paket-moj-svet"
            },
            {
              "title": "NLB – Splošni pogoji poslovanja z NLB Osebnimi računi",
              "url": "https://www.nlb.si/content/dam/nlb/pdf-files/osebne-finance/racuni-paketi/splosni-pogoji-OR.pdf"
            },
            {
              "title": "NLB – Izvleček iz tarife za prebivalstvo",
              "url": "https://www.nlb.si/content/dam/nlb/pdf-files/osebne-finance/racuni-paketi/Izvlecek-iz-tarife-osebni-racun-STP.pdf"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Gde podnosiš zahtev?",
                "markdown": "- Idi u izabranu NLB poslovalnicu sa važećom ispravom i pripremljenim podacima.\n- Zatraži račun ili paket koji si izabrao. Banka proverava identitet i može zatražiti dodatnu dokumentaciju za tvoj status.\n- Zatraži pregled ugovora i primenljivih naknada pre potpisa.",
                "type": "location",
                "items": [
                  "Idi u izabranu NLB poslovalnicu sa važećom ispravom i pripremljenim podacima.",
                  "Zatraži račun ili paket koji si izabrao. Banka proverava identitet i može zatražiti dodatnu dokumentaciju za tvoj status.",
                  "Zatraži pregled ugovora i primenljivih naknada pre potpisa."
                ]
              },
              {
                "title": "Koje naknade da proveriš?",
                "markdown": "- NLB za Paket Moj svet navodi osnovnu mesečnu cenu paketa od 0 EUR.\n- Tarifa navodi 20 EUR za pripremu dokumentacije i identifikaciju pri otvaranju računa ili paketa stranom državljaninu ili nerezidentu.\n- Tarifa navodi i 2 EUR mesečno za upravljanje računom stranca ili nerezidenta. Proveri koje stavke banka primenjuje na tvoj račun.\n- Za NLB Osnovni plačilni račun tarifa predviđa izuzetke od te dve naknade i posebno navodi cenu vođenja računa.",
                "type": "fees",
                "items": [
                  "NLB za Paket Moj svet navodi osnovnu mesečnu cenu paketa od 0 EUR.",
                  "Tarifa navodi 20 EUR za pripremu dokumentacije i identifikaciju pri otvaranju računa ili paketa stranom državljaninu ili nerezidentu.",
                  "Tarifa navodi i 2 EUR mesečno za upravljanje računom stranca ili nerezidenta. Proveri koje stavke banka primenjuje na tvoj račun.",
                  "Za NLB Osnovni plačilni račun tarifa predviđa izuzetke od te dve naknade i posebno navodi cenu vođenja računa."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "d3cede27-b9d5-5484-a565-526a38b27f50",
      "vrstni_red": 4,
      "naziv": {
        "sr": "Potpiši ugovor i preuzmi podatke o računu"
      },
      "opis": {
        "sr": "## Šta proveravaš u ugovoru?\n\n- Proveri ime, adresu i naziv računa ili paketa pre potpisa.\n- Zatraži svoj primerak ugovora i proveri IBAN računa.\n- Pitaj kako dobijaš karticu i kako aktiviraš NLB Klik ako je dostupan za tvoj račun.\n\n## Kada možeš koristiti račun?\n\n- Prema opštim uslovima NLB-a, račun možeš da koristiš najkasnije narednog radnog dana od zaključenja ugovora.\n- Kad ti studentski servis ili davalac stipendije traži podatke za uplatu, dostavi ime i IBAN koje si dobio od banke.",
        "_meta": {
          "slug": "receive-nlb-account",
          "summary": {
            "sr": "Sačuvaj ugovor i proveri IBAN, karticu i pristup NLB Kliku."
          },
          "required": true,
          "sources": [
            {
              "title": "NLB – Splošni pogoji poslovanja z NLB Osebnimi računi",
              "url": "https://www.nlb.si/content/dam/nlb/pdf-files/osebne-finance/racuni-paketi/splosni-pogoji-OR.pdf"
            },
            {
              "title": "NLB – Paket Moj svet",
              "url": "https://www.nlb.si/osebno/racuni-in-paketi/paket-moj-svet"
            }
          ],
          "documents": [
            {
              "slug": "nlb-personal-account-agreement",
              "roles": [
                "dobijate"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Dobijaš nakon odobrenja zahteva i potpisa ugovora."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Šta proveravaš u ugovoru?",
                "markdown": "- Proveri ime, adresu i naziv računa ili paketa pre potpisa.\n- Zatraži svoj primerak ugovora i proveri IBAN računa.\n- Pitaj kako dobijaš karticu i kako aktiviraš NLB Klik ako je dostupan za tvoj račun.",
                "type": "actions",
                "items": [
                  "Proveri ime, adresu i naziv računa ili paketa pre potpisa.",
                  "Zatraži svoj primerak ugovora i proveri IBAN računa.",
                  "Pitaj kako dobijaš karticu i kako aktiviraš NLB Klik ako je dostupan za tvoj račun."
                ]
              },
              {
                "title": "Kada možeš koristiti račun?",
                "markdown": "- Prema opštim uslovima NLB-a, račun možeš da koristiš najkasnije narednog radnog dana od zaključenja ugovora.\n- Kad ti studentski servis ili davalac stipendije traži podatke za uplatu, dostavi ime i IBAN koje si dobio od banke.",
                "type": "result",
                "items": [
                  "Prema opštim uslovima NLB-a, račun možeš da koristiš najkasnije narednog radnog dana od zaključenja ugovora.",
                  "Kad ti studentski servis ili davalac stipendije traži podatke za uplatu, dostavi ime i IBAN koje si dobio od banke."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "ALL"
    }
  ]
}'::jsonb;
    process_id uuid;
    step record;
    doc record;
    doc_id uuid;
    link jsonb;
    document_ids jsonb := '{}';
begin
    insert into public.postopki as p (koda, naziv, opis, vrstni_red, ciljna_skupina, drzava_koda, aktiven)
    values (content->>'koda', content->'naziv', content->'opis', (content->>'vrstni_red')::integer,
            content->>'ciljna_skupina', content->>'drzava_koda', true)
    on conflict (koda) do update
        set naziv = p.naziv || excluded.naziv, opis = p.opis || excluded.opis,
            vrstni_red = excluded.vrstni_red, ciljna_skupina = excluded.ciljna_skupina,
            drzava_koda = excluded.drzava_koda, aktiven = true
    returning id into process_id;

    -- Never mix an unrelated demo or a renamed step with an existing user's guide.
    if exists (
        select 1 from public.koraki k where k.postopek_id = process_id
        and not exists (select 1 from jsonb_array_elements(content->'steps') s
                        where (s->>'id')::uuid = k.id)
    ) then
        raise exception 'Unmanaged steps in %. Review existing data before importing.', content->>'koda';
    end if;

    -- Resolve old step-scoped UUIDs by slug. New documents have a shared, step-independent UUID.
    for doc in select key, value from jsonb_each(content->'documents')
    loop
        doc_id := coalesce(
            (select d.id from public.dokumenti d where d.podroben_opis#>>'{_meta,slug}' = doc.key),
            (doc.value->>'id')::uuid
        );
        document_ids := document_ids || jsonb_build_object(doc.key, doc_id);
    end loop;
    if exists (
        select 1 from public.postopek_dokumenti pd
        where pd.postopek_id = process_id
          and not exists (select 1 from jsonb_each_text(document_ids) item where item.value::uuid = pd.dokument_id)
    ) then
        raise exception 'Unmanaged documents in %. Review existing links before importing.', content->>'koda';
    end if;

    -- Clear positions first so checklist items can swap places without a uniqueness conflict.
    update public.postopek_dokumenti set polozaj_na_seznamu = null where postopek_id = process_id;
    for doc in select key, value from jsonb_each(content->'documents')
    loop
        doc_id := (document_ids->>doc.key)::uuid;
        insert into public.dokumenti as d
            (id, naziv, kratek_opis, podroben_opis, pristojna_ustanova, obrazec_url)
        values (doc_id, doc.value->'naziv', doc.value->'kratek_opis', doc.value->'podroben_opis',
                doc.value->'pristojna_ustanova', doc.value->>'obrazec_url')
        on conflict (id) do update
            set naziv = d.naziv || excluded.naziv, kratek_opis = d.kratek_opis || excluded.kratek_opis,
                podroben_opis = d.podroben_opis || excluded.podroben_opis,
                pristojna_ustanova = d.pristojna_ustanova || excluded.pristojna_ustanova,
                obrazec_url = excluded.obrazec_url
            where d.podroben_opis#>>'{_meta,slug}' = doc.key;
        if not found then
            raise exception 'Conflicting document ID for %', doc.key;
        end if;
        insert into public.postopek_dokumenti (postopek_id, dokument_id, polozaj_na_seznamu)
        values (process_id, doc_id, (doc.value->>'polozaj_na_seznamu')::smallint)
        on conflict (postopek_id, dokument_id) do update
            set polozaj_na_seznamu = excluded.polozaj_na_seznamu;
    end loop;

    for step in select * from jsonb_to_recordset(content->'steps')
        as data(id uuid, naziv jsonb, opis jsonb, vrstni_red integer, ciljna_skupina text)
    loop
        -- The validated opis contains localized Markdown and one metadata object.
        insert into public.koraki as k (id, postopek_id, naziv, opis, podroben_opis, vrstni_red, ciljna_skupina)
        values (step.id, process_id, step.naziv, step.opis, step.opis - '_meta', step.vrstni_red, step.ciljna_skupina)
        on conflict (id) do update
            set naziv = k.naziv || excluded.naziv,
                -- A shallow merge would lose summaries and sections in languages omitted by this import.
                opis = k.opis || excluded.opis || jsonb_build_object('_meta',
                    coalesce(k.opis->'_meta', '{}') || (excluded.opis->'_meta') || jsonb_build_object(
                        'summary', coalesce(k.opis#>'{_meta,summary}', '{}') || (excluded.opis#>'{_meta,summary}'),
                        'sections', coalesce(k.opis#>'{_meta,sections}', '{}') || (excluded.opis#>'{_meta,sections}')
                    )),
                podroben_opis = k.podroben_opis || excluded.podroben_opis,
                vrstni_red = excluded.vrstni_red, ciljna_skupina = excluded.ciljna_skupina
            where k.postopek_id = process_id;
        if not found then
            raise exception 'Step % belongs to another process', step.id;
        end if;

        -- Replace only this step's role links, including placeholder roles from the catalog migration.
        delete from public.korak_dokumenti where postopek_id = process_id and korak_id = step.id;
        for link in select value from jsonb_array_elements(step.opis#>'{_meta,documents}')
        loop
            insert into public.korak_dokumenti (postopek_id, korak_id, dokument_id, vloga, obvezen)
            select process_id, step.id, (document_ids->>(link->>'slug'))::uuid, role, link->>'requirement' = 'required'
            from jsonb_array_elements_text(link->'roles') as roles(role);
        end loop;
    end loop;
end
$import$;

-- Guide: bank_account_otp
-- Imports one validated guide atomically. Generated seed data comes from process.json and Markdown.
-- Used by the AuslenderSI Python importer and local Supabase initialization.
do $import$
declare
    content jsonb := '{
  "koda": "bank_account_otp",
  "ciljna_skupina": "ALL",
  "drzava_koda": null,
  "documents": {
    "passport": {
      "id": "3a80059b-4c17-5be4-b9e4-cfdba6774d6d",
      "naziv": {
        "sr": "Važeći pasoš"
      },
      "kratek_opis": {
        "sr": "Pripremi važeći pasoš."
      },
      "podroben_opis": {
        "sr": "Ako ti treba novi pasoš, obrati se nadležnom organu svoje države. Način predaje i posebne uslove važenja proveri u uputstvu za korak.",
        "_meta": {
          "slug": "passport",
          "type": "licni_dokument"
        }
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje pasoša"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 1
    },
    "national-identity-card": {
      "id": "4971891d-f595-50ea-b39c-5dace08e7a63",
      "naziv": {
        "sr": "Lična karta"
      },
      "kratek_opis": {
        "sr": "Ličnom kartom možeš da dokažeš identitet."
      },
      "podroben_opis": {
        "sr": "Ličnu kartu izdaje nadležni organ države koja ti izdaje dokument.",
        "_meta": {
          "slug": "national-identity-card",
          "type": "licni_dokument"
        }
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje lične karte"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 2
    },
    "slovenian-tax-number-certificate": {
      "id": "be1abfd7-4194-5d40-8932-b1041d1b4f8c",
      "naziv": {
        "sr": "Potrdilo o dodeljeni davčni številki"
      },
      "kratek_opis": {
        "sr": "Potvrda FURS-a na kojoj se nalazi dodeljeni slovenački poreski broj."
      },
      "podroben_opis": {
        "sr": "Potvrda se po pravilu dostavlja poštom. Proveri lične podatke i sačuvaj potvrdu.",
        "_meta": {
          "slug": "slovenian-tax-number-certificate",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Finančna uprava Republike Slovenije (FURS)"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 3
    },
    "study-admission": {
      "id": "00562d55-4fc6-538d-b842-54352189c8f0",
      "naziv": {
        "sr": "Potvrda o upisu ili odgovarajući dokaz o prijemu"
      },
      "kratek_opis": {
        "sr": "Od ustanove traži potrdilo o vpisu ili drugi dokaz o prijemu koji odgovara tvom programu."
      },
      "podroben_opis": {
        "sr": "Za redovne studije obrati se studentskoj službi ustanove. Za razmenu ili obuku traži dokaz od ustanove ili organizacije koja vodi program. U odgovarajućim slučajevima potvrdu može izdati nadležni državni organ ili davalac stipendije.",
        "_meta": {
          "slug": "study-admission",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Obrazovna ustanova ili drugi nadležni izdavalac za tvoj program"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 4
    },
    "eu-residence-registration-card": {
      "id": "9aae1455-c989-5371-ae40-8197545f4902",
      "naziv": {
        "sr": "Potrdilo o prijavi prebivanja – kartica"
      },
      "kratek_opis": {
        "sr": "Preuzmi karticu nakon odobrenja zahteva."
      },
      "podroben_opis": {
        "sr": "Karticu preuzimaš u upravnoj enoti koja ju je izdala. Proveri lične podatke i datum isteka.",
        "_meta": {
          "slug": "eu-residence-registration-card",
          "type": "licni_dokument"
        }
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota koja izdaje potvrdu"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 5
    },
    "study-permit-card": {
      "id": "337229cf-e2a3-5c38-917f-ca54b152cde5",
      "naziv": {
        "sr": "Kartica dozvole za privremeni boravak radi studiranja"
      },
      "kratek_opis": {
        "sr": "Karticu preuzimaš lično nakon odobrenja zahteva."
      },
      "podroben_opis": {
        "sr": "Na kartici je kao osnov boravka navedeno študent. Pri preuzimanju proveri lične podatke i datum isteka.",
        "_meta": {
          "slug": "study-permit-card",
          "type": "licni_dokument"
        }
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota koja izdaje dozvolu"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 6
    },
    "renewed-study-permit-card": {
      "id": "5ad404dd-50fb-542e-865f-6f659cef35be",
      "naziv": {
        "sr": "Nova kartica studentske boravišne dozvole"
      },
      "kratek_opis": {
        "sr": "Preuzmi novu karticu na način označen u polju 20."
      },
      "podroben_opis": {
        "sr": "Karticu uručuje organ ili pošta, prema izboru iz zahteva za produženje. Proveri lične podatke i datum isteka.",
        "_meta": {
          "slug": "renewed-study-permit-card",
          "type": "licni_dokument"
        }
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota koja izdaje dozvolu"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 7
    },
    "temporary-address-registration-certificate": {
      "id": "3cce36db-31f0-5bd6-8c5e-84aadb0f54ce",
      "naziv": {
        "sr": "Potvrda o prijavi ili odjavi privremenog prebivališta"
      },
      "kratek_opis": {
        "sr": "Pripremi potvrdu koja dokazuje prijavu ili odjavu privremene adrese."
      },
      "podroben_opis": {
        "sr": "Potvrdu zatraži od organa koji je evidentirao prijavu ili odjavu privremenog prebivališta.",
        "_meta": {
          "slug": "temporary-address-registration-certificate",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Organ nadležan za evidenciju privremenog prebivališta"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 8
    },
    "foreign-address-proof": {
      "id": "1f646cd7-f5d1-5e60-96b4-bacef52d6594",
      "naziv": {
        "sr": "Zvanični dokaz o adresi u inostranstvu"
      },
      "kratek_opis": {
        "sr": "Pripremi kopiju zvaničnog dokumenta koji potvrđuje tvoju adresu van Slovenije."
      },
      "podroben_opis": {
        "sr": "Zatraži dokaz od službe koja vodi evidenciju adresa u zemlji u kojoj živiš. U OTP poslovalnici proveri koji dokument banka prihvata za tvoju zemlju.",
        "_meta": {
          "slug": "foreign-address-proof",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Nadležni organ u zemlji u kojoj živiš"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 9
    },
    "otp-personal-account-agreement": {
      "id": "ce7d8529-6974-538a-9253-d5169e1f2182",
      "naziv": {
        "sr": "Ugovor o ličnom računu u OTP banci"
      },
      "kratek_opis": {
        "sr": "Sačuvaj ugovor i podatke o računu."
      },
      "podroben_opis": {
        "sr": "Preuzmi primerak ugovora i proveri podatke o računu, uključujući svoj IBAN.",
        "_meta": {
          "slug": "otp-personal-account-agreement",
          "type": "ostalo"
        }
      },
      "pristojna_ustanova": {
        "sr": "OTP banka"
      },
      "obrazec_url": null
    }
  },
  "naziv": {
    "sr": "Otvori račun u OTP banci"
  },
  "opis": {
    "sr": "Proveri uslove za Paket Vizija, pripremi dokumente i podnesi zahtev u OTP poslovalnici.",
    "_meta": {
      "target": "ALL",
      "status": "published"
    }
  },
  "vrstni_red": 7,
  "steps": [
    {
      "id": "246abd65-8c40-50e4-bb68-7599db5485ca",
      "vrstni_red": 1,
      "naziv": {
        "sr": "Proveri da li ti odgovara Paket Vizija"
      },
      "opis": {
        "sr": "## Ko može da otvori Paket Vizija?\n\n- Možeš da otvoriš paket od navršenih 18 godina do 27. rođendana ako imaš status redovnog studenta i nisi u redovnom radnom odnosu.\n- OTP može ponovo da traži potvrdu o studentskom statusu dok koristiš paket.\n\n## Šta ako ne ispunjavaš uslove?\n\n- Pitaj u OTP poslovalnici koji drugi račun možeš da otvoriš i koliko se naplaćuje njegovo vođenje.",
        "_meta": {
          "slug": "check-otp-account-options",
          "summary": {
            "sr": "Proveri uslove za Paket Vizija i pitaj za drugi račun ako ti paket ne odgovara."
          },
          "required": true,
          "sources": [
            {
              "title": "OTP banka – Paket Vizija",
              "url": "https://www.otpbanka.si/paket-vizija"
            },
            {
              "title": "OTP banka – Splošni pogoji poslovanja s potrošniki",
              "url": "https://www.otpbanka.si/downloadfile.ashx?fileid=318333#page=13"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Ko može da otvori Paket Vizija?",
                "markdown": "- Možeš da otvoriš paket od navršenih 18 godina do 27. rođendana ako imaš status redovnog studenta i nisi u redovnom radnom odnosu.\n- OTP može ponovo da traži potvrdu o studentskom statusu dok koristiš paket.",
                "type": "eligibility",
                "items": [
                  "Možeš da otvoriš paket od navršenih 18 godina do 27. rođendana ako imaš status redovnog studenta i nisi u redovnom radnom odnosu.",
                  "OTP može ponovo da traži potvrdu o studentskom statusu dok koristiš paket."
                ]
              },
              {
                "title": "Šta ako ne ispunjavaš uslove?",
                "markdown": "- Pitaj u OTP poslovalnici koji drugi račun možeš da otvoriš i koliko se naplaćuje njegovo vođenje.",
                "type": "actions",
                "items": [
                  "Pitaj u OTP poslovalnici koji drugi račun možeš da otvoriš i koliko se naplaćuje njegovo vođenje."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "f55c2ef0-48a0-5394-9919-92a5f0174270",
      "vrstni_red": 2,
      "naziv": {
        "sr": "Pripremi dokumente za OTP"
      },
      "opis": {
        "sr": "## Šta treba da poneseš?\n\n- Ako si državljanin zemlje van EU, ponesi važeći pasoš. Ako si državljanin EU, možeš poneti važeći pasoš ili važeću ličnu kartu države članice EU.\n- Ponesi FURS-ovu potvrdu o dodeljenom slovenačkom poreskom broju. Ako ga još nemaš, prvo ga zatraži od FURS-a.\n- Od studentske službe zatraži važeću potvrdu o upisu (potrdilo o vpisu). OTP za strane studente traži original ili kopiju potvrde o školovanju, pa ponesi potvrdu i ako već imaš studentsku karticu.\n\n## Koji dokaz o boravku i adresi ti treba?\n\n- Ako živiš u Sloveniji, ponesi važeću dozvolu za boravak ako je to tvoj dokument o boravku. Ako si državljanin EU, EGP-a ili Švajcarske, ponesi odgovarajuće potrdilo o prijavi prebivanja za privremeni ili stalni boravak.\n- Ako živiš u Sloveniji, pripremi i kopiju dokaza o prijavljenoj privremenoj ili stalnoj adresi koji izdaje upravna enota. Kao dokaz adrese OTP prihvata i kopiju identifikacione kartice na kojoj se vidi adresa u Sloveniji, ako ju je izdao organ u EU, EGP-u, Švajcarskoj, Kanadi, Ujedinjenom Kraljevstvu ili SAD.\n- Ako živiš van Slovenije i studiraš u Sloveniji, ponesi kopiju zvaničnog dokaza o adresi u inostranstvu i potvrdu o upisu. U poslovalnici obavezno proveri koji dokaz adrese prihvataju za tvoju zemlju.",
        "_meta": {
          "slug": "prepare-otp-documents",
          "summary": {
            "sr": "Ako si državljanin zemlje van EU, ponesi važeći pasoš. Kao državljanin EU možeš poneti pasoš ili važeću ličnu kartu države članice EU. Pripremi i potvrde o poreskom broju i upisu, kao i dokumente prema mestu boravka."
          },
          "required": true,
          "sources": [
            {
              "title": "OTP banka – Pridružite se OTP banki",
              "url": "https://www.otpbanka.si/pridruzite-se-otp-banki"
            },
            {
              "title": "OTP banka – Paket Vizija",
              "url": "https://www.otpbanka.si/paket-vizija"
            },
            {
              "title": "FURS – Pridobitev davčne številke za tujca",
              "url": "https://www.fu.gov.si/zivljenjski_dogodki_prebivalci/pridobitev_davcne_stevilke_za_tujca/"
            }
          ],
          "documents": [
            {
              "slug": "passport",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ponesi važeći pasoš ako si državljanin zemlje van EU ili ako ga kao državljanin EU koristiš umesto lične karte."
              }
            },
            {
              "slug": "national-identity-card",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ponesi važeću ličnu kartu države članice EU ako si državljanin EU i koristiš je umesto pasoša."
              }
            },
            {
              "slug": "slovenian-tax-number-certificate",
              "roles": [
                "potreban"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "study-admission",
              "roles": [
                "potreban"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "eu-residence-registration-card",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ponesi ako si državljanin EU, EGP-a ili Švajcarske i imaš privremeni boravak u Sloveniji. Za stalni boravak ponesi odgovarajuću potvrdu o prijavi stalnog boravka."
              }
            },
            {
              "slug": "study-permit-card",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ponesi ako živiš u Sloveniji i ovo je tvoja važeća dozvola za boravak."
              }
            },
            {
              "slug": "renewed-study-permit-card",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ponesi ako živiš u Sloveniji i ova kartica ti je trenutno važeća dozvola za boravak."
              }
            },
            {
              "slug": "temporary-address-registration-certificate",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ako živiš u Sloveniji i dokazuješ privremenu adresu potvrdom upravne enote, ponesi kopiju potvrde o prijavi. Za stalnu adresu pripremi odgovarajući dokaz."
              }
            },
            {
              "slug": "foreign-address-proof",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ponesi kopiju ako živiš van Slovenije i studiraš u Sloveniji."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Šta treba da poneseš?",
                "markdown": "- Ako si državljanin zemlje van EU, ponesi važeći pasoš. Ako si državljanin EU, možeš poneti važeći pasoš ili važeću ličnu kartu države članice EU.\n- Ponesi FURS-ovu potvrdu o dodeljenom slovenačkom poreskom broju. Ako ga još nemaš, prvo ga zatraži od FURS-a.\n- Od studentske službe zatraži važeću potvrdu o upisu (potrdilo o vpisu). OTP za strane studente traži original ili kopiju potvrde o školovanju, pa ponesi potvrdu i ako već imaš studentsku karticu.",
                "type": "actions",
                "items": [
                  "Ako si državljanin zemlje van EU, ponesi važeći pasoš. Ako si državljanin EU, možeš poneti važeći pasoš ili važeću ličnu kartu države članice EU.",
                  "Ponesi FURS-ovu potvrdu o dodeljenom slovenačkom poreskom broju. Ako ga još nemaš, prvo ga zatraži od FURS-a.",
                  "Od studentske službe zatraži važeću potvrdu o upisu (potrdilo o vpisu). OTP za strane studente traži original ili kopiju potvrde o školovanju, pa ponesi potvrdu i ako već imaš studentsku karticu."
                ]
              },
              {
                "title": "Koji dokaz o boravku i adresi ti treba?",
                "markdown": "- Ako živiš u Sloveniji, ponesi važeću dozvolu za boravak ako je to tvoj dokument o boravku. Ako si državljanin EU, EGP-a ili Švajcarske, ponesi odgovarajuće potrdilo o prijavi prebivanja za privremeni ili stalni boravak.\n- Ako živiš u Sloveniji, pripremi i kopiju dokaza o prijavljenoj privremenoj ili stalnoj adresi koji izdaje upravna enota. Kao dokaz adrese OTP prihvata i kopiju identifikacione kartice na kojoj se vidi adresa u Sloveniji, ako ju je izdao organ u EU, EGP-u, Švajcarskoj, Kanadi, Ujedinjenom Kraljevstvu ili SAD.\n- Ako živiš van Slovenije i studiraš u Sloveniji, ponesi kopiju zvaničnog dokaza o adresi u inostranstvu i potvrdu o upisu. U poslovalnici obavezno proveri koji dokaz adrese prihvataju za tvoju zemlju.",
                "type": "actions",
                "items": [
                  "Ako živiš u Sloveniji, ponesi važeću dozvolu za boravak ako je to tvoj dokument o boravku. Ako si državljanin EU, EGP-a ili Švajcarske, ponesi odgovarajuće potrdilo o prijavi prebivanja za privremeni ili stalni boravak.",
                  "Ako živiš u Sloveniji, pripremi i kopiju dokaza o prijavljenoj privremenoj ili stalnoj adresi koji izdaje upravna enota. Kao dokaz adrese OTP prihvata i kopiju identifikacione kartice na kojoj se vidi adresa u Sloveniji, ako ju je izdao organ u EU, EGP-u, Švajcarskoj, Kanadi, Ujedinjenom Kraljevstvu ili SAD.",
                  "Ako živiš van Slovenije i studiraš u Sloveniji, ponesi kopiju zvaničnog dokaza o adresi u inostranstvu i potvrdu o upisu. U poslovalnici obavezno proveri koji dokaz adrese prihvataju za tvoju zemlju."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "fd921a7e-e347-5067-b0b9-5b72b91eb83a",
      "vrstni_red": 3,
      "naziv": {
        "sr": "Podnesi zahtev i proveri naknade"
      },
      "opis": {
        "sr": "## Gde podnosiš zahtev?\n\n- Idi u OTP poslovalnicu i zatraži otvaranje računa sa paketom Vizija. Možeš reći „Dober dan, sem tuji študent in bi želel odpreti osebni račun s paketom Vizija.“\n- OTP za digitalno otvaranje novog računa kroz mBank@Net traži slovenačko državljanstvo i poresku rezidentnost samo u Sloveniji. Ako nemaš slovenačko državljanstvo, idi u poslovalnicu.\n\n## Šta popunjavaš u banci?\n\n- Predaj dokumente i proveri da li su podaci o adresi u zahtevu tačni.\n- OTP od novih klijenata prikuplja podatke o poreskoj rezidentnosti na obrascu koji zove samopotrdilo. U poslovalnici obavezno zatraži aktuelni obrazac i proveri šta treba da upišeš. Pripremi podatke o državama u kojima si poreski rezident i poreske brojeve koje tamo imaš.\n\n## Koje naknade da proveriš?\n\n- Prema cenovniku od 1. oktobra 2026, otvaranje prvog računa i vođenje Paketa za mlade su bez naknade. U istom cenovniku banka posebno navodi 5,10 EUR mesečno za račun za nerezidente.\n- Pre potpisa obavezno proveri koju vrstu računa će ti banka otvoriti i koje jednokratne i mesečne naknade važe za tvoj status.",
        "_meta": {
          "slug": "submit-otp-application",
          "summary": {
            "sr": "Predaj dokumente u OTP poslovalnici. Tamo proveri koju izjavu banka traži i koliko će koštati tvoj račun."
          },
          "required": true,
          "sources": [
            {
              "title": "OTP banka – Pridružite se OTP banki",
              "url": "https://www.otpbanka.si/pridruzite-se-otp-banki"
            },
            {
              "title": "OTP banka – Splošni pogoji poslovanja s potrošniki",
              "url": "https://www.otpbanka.si/downloadfile.ashx?fileid=318333#page=9"
            },
            {
              "title": "OTP banka – FATCA in CRS",
              "url": "https://www.otpbanka.si/fatca-in-crs"
            },
            {
              "title": "OTP banka – Cenik nadomestil za posle s potrošniki",
              "url": "https://www.otpbanka.si/downloadfile.ashx?fileid=319447"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Gde podnosiš zahtev?",
                "markdown": "- Idi u OTP poslovalnicu i zatraži otvaranje računa sa paketom Vizija. Možeš reći „Dober dan, sem tuji študent in bi želel odpreti osebni račun s paketom Vizija.“\n- OTP za digitalno otvaranje novog računa kroz mBank@Net traži slovenačko državljanstvo i poresku rezidentnost samo u Sloveniji. Ako nemaš slovenačko državljanstvo, idi u poslovalnicu.",
                "type": "location",
                "items": [
                  "Idi u OTP poslovalnicu i zatraži otvaranje računa sa paketom Vizija. Možeš reći „Dober dan, sem tuji študent in bi želel odpreti osebni račun s paketom Vizija.“",
                  "OTP za digitalno otvaranje novog računa kroz mBank@Net traži slovenačko državljanstvo i poresku rezidentnost samo u Sloveniji. Ako nemaš slovenačko državljanstvo, idi u poslovalnicu."
                ]
              },
              {
                "title": "Šta popunjavaš u banci?",
                "markdown": "- Predaj dokumente i proveri da li su podaci o adresi u zahtevu tačni.\n- OTP od novih klijenata prikuplja podatke o poreskoj rezidentnosti na obrascu koji zove samopotrdilo. U poslovalnici obavezno zatraži aktuelni obrazac i proveri šta treba da upišeš. Pripremi podatke o državama u kojima si poreski rezident i poreske brojeve koje tamo imaš.",
                "type": "actions",
                "items": [
                  "Predaj dokumente i proveri da li su podaci o adresi u zahtevu tačni.",
                  "OTP od novih klijenata prikuplja podatke o poreskoj rezidentnosti na obrascu koji zove samopotrdilo. U poslovalnici obavezno zatraži aktuelni obrazac i proveri šta treba da upišeš. Pripremi podatke o državama u kojima si poreski rezident i poreske brojeve koje tamo imaš."
                ]
              },
              {
                "title": "Koje naknade da proveriš?",
                "markdown": "- Prema cenovniku od 1. oktobra 2026, otvaranje prvog računa i vođenje Paketa za mlade su bez naknade. U istom cenovniku banka posebno navodi 5,10 EUR mesečno za račun za nerezidente.\n- Pre potpisa obavezno proveri koju vrstu računa će ti banka otvoriti i koje jednokratne i mesečne naknade važe za tvoj status.",
                "type": "fees",
                "items": [
                  "Prema cenovniku od 1. oktobra 2026, otvaranje prvog računa i vođenje Paketa za mlade su bez naknade. U istom cenovniku banka posebno navodi 5,10 EUR mesečno za račun za nerezidente.",
                  "Pre potpisa obavezno proveri koju vrstu računa će ti banka otvoriti i koje jednokratne i mesečne naknade važe za tvoj status."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "005d86f8-fdf4-527d-a223-37bd307f2231",
      "vrstni_red": 4,
      "naziv": {
        "sr": "Potpiši ugovor i preuzmi podatke o računu"
      },
      "opis": {
        "sr": "## Šta dobijaš?\n\n- Kada banka odobri zahtev, pročitaj i potpiši ugovor. Sačuvaj svoj primerak i proveri IBAN.\n- Pitaj kako ćeš dobiti debitnu Visa karticu i PIN i kako da aktiviraš karticu.\n- Ako želiš digitalno bankarstvo, traži uputstvo za aktivaciju mobilne aplikacije mBank@Net i pristup veb bankarstvu Bank@Net.",
        "_meta": {
          "slug": "receive-otp-account",
          "summary": {
            "sr": "Sačuvaj ugovor i proveri IBAN, preuzimanje kartice i pristup digitalnom bankarstvu."
          },
          "required": true,
          "sources": [
            {
              "title": "OTP banka – Paket Vizija",
              "url": "https://www.otpbanka.si/paket-vizija"
            },
            {
              "title": "OTP banka – Pridružite se OTP banki",
              "url": "https://www.otpbanka.si/pridruzite-se-otp-banki"
            }
          ],
          "documents": [
            {
              "slug": "otp-personal-account-agreement",
              "roles": [
                "dobijate"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Dobijaš nakon odobrenja zahteva i potpisa ugovora."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Šta dobijaš?",
                "markdown": "- Kada banka odobri zahtev, pročitaj i potpiši ugovor. Sačuvaj svoj primerak i proveri IBAN.\n- Pitaj kako ćeš dobiti debitnu Visa karticu i PIN i kako da aktiviraš karticu.\n- Ako želiš digitalno bankarstvo, traži uputstvo za aktivaciju mobilne aplikacije mBank@Net i pristup veb bankarstvu Bank@Net.",
                "type": "result",
                "items": [
                  "Kada banka odobri zahtev, pročitaj i potpiši ugovor. Sačuvaj svoj primerak i proveri IBAN.",
                  "Pitaj kako ćeš dobiti debitnu Visa karticu i PIN i kako da aktiviraš karticu.",
                  "Ako želiš digitalno bankarstvo, traži uputstvo za aktivaciju mobilne aplikacije mBank@Net i pristup veb bankarstvu Bank@Net."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "ALL"
    }
  ]
}'::jsonb;
    process_id uuid;
    step record;
    doc record;
    doc_id uuid;
    link jsonb;
    document_ids jsonb := '{}';
begin
    insert into public.postopki as p (koda, naziv, opis, vrstni_red, ciljna_skupina, drzava_koda, aktiven)
    values (content->>'koda', content->'naziv', content->'opis', (content->>'vrstni_red')::integer,
            content->>'ciljna_skupina', content->>'drzava_koda', true)
    on conflict (koda) do update
        set naziv = p.naziv || excluded.naziv, opis = p.opis || excluded.opis,
            vrstni_red = excluded.vrstni_red, ciljna_skupina = excluded.ciljna_skupina,
            drzava_koda = excluded.drzava_koda, aktiven = true
    returning id into process_id;

    -- Never mix an unrelated demo or a renamed step with an existing user's guide.
    if exists (
        select 1 from public.koraki k where k.postopek_id = process_id
        and not exists (select 1 from jsonb_array_elements(content->'steps') s
                        where (s->>'id')::uuid = k.id)
    ) then
        raise exception 'Unmanaged steps in %. Review existing data before importing.', content->>'koda';
    end if;

    -- Resolve old step-scoped UUIDs by slug. New documents have a shared, step-independent UUID.
    for doc in select key, value from jsonb_each(content->'documents')
    loop
        doc_id := coalesce(
            (select d.id from public.dokumenti d where d.podroben_opis#>>'{_meta,slug}' = doc.key),
            (doc.value->>'id')::uuid
        );
        document_ids := document_ids || jsonb_build_object(doc.key, doc_id);
    end loop;
    if exists (
        select 1 from public.postopek_dokumenti pd
        where pd.postopek_id = process_id
          and not exists (select 1 from jsonb_each_text(document_ids) item where item.value::uuid = pd.dokument_id)
    ) then
        raise exception 'Unmanaged documents in %. Review existing links before importing.', content->>'koda';
    end if;

    -- Clear positions first so checklist items can swap places without a uniqueness conflict.
    update public.postopek_dokumenti set polozaj_na_seznamu = null where postopek_id = process_id;
    for doc in select key, value from jsonb_each(content->'documents')
    loop
        doc_id := (document_ids->>doc.key)::uuid;
        insert into public.dokumenti as d
            (id, naziv, kratek_opis, podroben_opis, pristojna_ustanova, obrazec_url)
        values (doc_id, doc.value->'naziv', doc.value->'kratek_opis', doc.value->'podroben_opis',
                doc.value->'pristojna_ustanova', doc.value->>'obrazec_url')
        on conflict (id) do update
            set naziv = d.naziv || excluded.naziv, kratek_opis = d.kratek_opis || excluded.kratek_opis,
                podroben_opis = d.podroben_opis || excluded.podroben_opis,
                pristojna_ustanova = d.pristojna_ustanova || excluded.pristojna_ustanova,
                obrazec_url = excluded.obrazec_url
            where d.podroben_opis#>>'{_meta,slug}' = doc.key;
        if not found then
            raise exception 'Conflicting document ID for %', doc.key;
        end if;
        insert into public.postopek_dokumenti (postopek_id, dokument_id, polozaj_na_seznamu)
        values (process_id, doc_id, (doc.value->>'polozaj_na_seznamu')::smallint)
        on conflict (postopek_id, dokument_id) do update
            set polozaj_na_seznamu = excluded.polozaj_na_seznamu;
    end loop;

    for step in select * from jsonb_to_recordset(content->'steps')
        as data(id uuid, naziv jsonb, opis jsonb, vrstni_red integer, ciljna_skupina text)
    loop
        -- The validated opis contains localized Markdown and one metadata object.
        insert into public.koraki as k (id, postopek_id, naziv, opis, podroben_opis, vrstni_red, ciljna_skupina)
        values (step.id, process_id, step.naziv, step.opis, step.opis - '_meta', step.vrstni_red, step.ciljna_skupina)
        on conflict (id) do update
            set naziv = k.naziv || excluded.naziv,
                -- A shallow merge would lose summaries and sections in languages omitted by this import.
                opis = k.opis || excluded.opis || jsonb_build_object('_meta',
                    coalesce(k.opis->'_meta', '{}') || (excluded.opis->'_meta') || jsonb_build_object(
                        'summary', coalesce(k.opis#>'{_meta,summary}', '{}') || (excluded.opis#>'{_meta,summary}'),
                        'sections', coalesce(k.opis#>'{_meta,sections}', '{}') || (excluded.opis#>'{_meta,sections}')
                    )),
                podroben_opis = k.podroben_opis || excluded.podroben_opis,
                vrstni_red = excluded.vrstni_red, ciljna_skupina = excluded.ciljna_skupina
            where k.postopek_id = process_id;
        if not found then
            raise exception 'Step % belongs to another process', step.id;
        end if;

        -- Replace only this step's role links, including placeholder roles from the catalog migration.
        delete from public.korak_dokumenti where postopek_id = process_id and korak_id = step.id;
        for link in select value from jsonb_array_elements(step.opis#>'{_meta,documents}')
        loop
            insert into public.korak_dokumenti (postopek_id, korak_id, dokument_id, vloga, obvezen)
            select process_id, step.id, (document_ids->>(link->>'slug'))::uuid, role, link->>'requirement' = 'required'
            from jsonb_array_elements_text(link->'roles') as roles(role);
        end loop;
    end loop;
end
$import$;

-- Guide: eu_residence_registration
-- Imports one validated guide atomically. Generated seed data comes from process.json and Markdown.
-- Used by the AuslenderSI Python importer and local Supabase initialization.
do $import$
declare
    content jsonb := '{
  "koda": "eu_residence_registration",
  "ciljna_skupina": "EU",
  "drzava_koda": null,
  "documents": {
    "eu-residence-application-form": {
      "id": "4be8ee07-5603-5aaa-b7a6-9635770fef22",
      "naziv": {
        "sr": "PPPEU-1 – zahtev za potvrdu o prijavi boravka"
      },
      "kratek_opis": {
        "sr": "Preuzmi, popuni i potpiši zahtev za Potrdilo o prijavi prebivanja."
      },
      "podroben_opis": {
        "sr": "Obrazac preuzmi sa GOV.SI. Označi Potrdilo o prijavi prebivanja i u rubriku Namen prebivanja upiši študij.",
        "_meta": {
          "slug": "eu-residence-application-form",
          "type": "obrazac"
        }
      },
      "pristojna_ustanova": {
        "sr": "Ministrstvo za notranje zadeve (GOV.SI)"
      },
      "obrazec_url": "https://www.gov.si/assets/ministrstva/MNZJU/Dokumenti/DM/obrazci-EU-CH-okt2023/Prosnja-za-izdajo-potrdila-o-prijavi-prebivanja-potrdila-o-prijavi-stalnega-prebivanja-za-drzavljana-EU.pdf",
      "polozaj_na_seznamu": 1
    },
    "eu-residence-signature-form": {
      "id": "5cfcf494-fae5-5e5e-8f8c-88d81afb5720",
      "naziv": {
        "sr": "PPPEU-6 – prilog za potpis"
      },
      "kratek_opis": {
        "sr": "Popuni i potpiši prilog uz glavni zahtev."
      },
      "podroben_opis": {
        "sr": "Preuzmi prilog sa GOV.SI, upiši prezime, ime, datum rođenja i državljanstvo. Potpiši se unutar označenog pravougaonika bez dodirivanja ivica.",
        "_meta": {
          "slug": "eu-residence-signature-form",
          "type": "obrazac"
        }
      },
      "pristojna_ustanova": {
        "sr": "Ministrstvo za notranje zadeve (GOV.SI)"
      },
      "obrazec_url": "https://www.gov.si/assets/ministrstva/MNZJU/Dokumenti/DM/obrazci-drzavljani-EU/Priloga-k-prosnji.pdf",
      "polozaj_na_seznamu": 2
    },
    "identity-photo": {
      "id": "1bf4bb8f-d80a-52b4-a31b-baf60483b65f",
      "naziv": {
        "sr": "Lična fotografija ili elektronski referentni broj"
      },
      "kratek_opis": {
        "sr": "Priloži fotografiju za dokument ili navedi referentni broj iz elektronskog repozitorijuma fotografija."
      },
      "podroben_opis": {
        "sr": "Kod fotografa traži fotografiju za slovenačku boravišnu karticu. Ako dobiješ referentni broj iz elektronskog repozitorijuma, koristi ga u polju Ref. št.",
        "_meta": {
          "slug": "identity-photo",
          "type": "ostalo"
        }
      },
      "pristojna_ustanova": {
        "sr": "Fotograf"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 3
    },
    "national-identity-card": {
      "id": "4971891d-f595-50ea-b39c-5dace08e7a63",
      "naziv": {
        "sr": "Lična karta"
      },
      "kratek_opis": {
        "sr": "Ličnom kartom možeš da dokažeš identitet."
      },
      "podroben_opis": {
        "sr": "Ličnu kartu izdaje nadležni organ države koja ti izdaje dokument.",
        "_meta": {
          "slug": "national-identity-card",
          "type": "licni_dokument"
        }
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje lične karte"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 4
    },
    "passport": {
      "id": "3a80059b-4c17-5be4-b9e4-cfdba6774d6d",
      "naziv": {
        "sr": "Važeći pasoš"
      },
      "kratek_opis": {
        "sr": "Pripremi važeći pasoš."
      },
      "podroben_opis": {
        "sr": "Ako ti treba novi pasoš, obrati se nadležnom organu svoje države. Način predaje i posebne uslove važenja proveri u uputstvu za korak.",
        "_meta": {
          "slug": "passport",
          "type": "licni_dokument"
        }
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje pasoša"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 5
    },
    "study-admission": {
      "id": "00562d55-4fc6-538d-b842-54352189c8f0",
      "naziv": {
        "sr": "Potvrda o upisu ili odgovarajući dokaz o prijemu"
      },
      "kratek_opis": {
        "sr": "Od ustanove traži potrdilo o vpisu ili drugi dokaz o prijemu koji odgovara tvom programu."
      },
      "podroben_opis": {
        "sr": "Za redovne studije obrati se studentskoj službi ustanove. Za razmenu ili obuku traži dokaz od ustanove ili organizacije koja vodi program. U odgovarajućim slučajevima potvrdu može izdati nadležni državni organ ili davalac stipendije.",
        "_meta": {
          "slug": "study-admission",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Obrazovna ustanova ili drugi nadležni izdavalac za tvoj program"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 6
    },
    "health-insurance": {
      "id": "00121247-4be7-5ea1-b301-91c8358063e0",
      "naziv": {
        "sr": "Dokaz o zdravstvenom osiguranju"
      },
      "kratek_opis": {
        "sr": "Traži dokaz da osiguranje pokriva bar hitne zdravstvene usluge u Sloveniji."
      },
      "podroben_opis": {
        "sr": "Dokaz izdaje tvoj osiguravač. Ako si obavezno osiguran u Sloveniji, navedi to u obrascu. Upravna enota podatak pribavlja službenim putem.",
        "_meta": {
          "slug": "health-insurance",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Tvoj osiguravač ili slovenačka evidencija obaveznog osiguranja"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 7
    },
    "eu-student-financial-declaration": {
      "id": "4faee336-2ed9-540c-90d8-132f2912d16b",
      "naziv": {
        "sr": "Izjava studenta o sredstvima za izdržavanje"
      },
      "kratek_opis": {
        "sr": "Pripremi izjavu o dovoljnim sredstvima za izdržavanje."
      },
      "podroben_opis": {
        "sr": "Izjavu pripremaš sam. Član 122 ZTuj-2 predviđa da je izjava studenta dovoljna kao dokaz o sredstvima.",
        "_meta": {
          "slug": "eu-student-financial-declaration",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Student"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 8
    },
    "eu-residence-application-receipt": {
      "id": "f2733e6b-098a-5dd8-9cda-90bec57d0ae0",
      "naziv": {
        "sr": "Potvrda o podnetom zahtevu"
      },
      "kratek_opis": {
        "sr": "Sačuvaj potvrdu koju izdaje upravna enota."
      },
      "podroben_opis": {
        "sr": "Upravna enota izdaje potvrdu kada podneseš zahtev za Potrdilo o prijavi prebivanja.",
        "_meta": {
          "slug": "eu-residence-application-receipt",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota"
      },
      "obrazec_url": null
    },
    "eu-residence-registration-card": {
      "id": "9aae1455-c989-5371-ae40-8197545f4902",
      "naziv": {
        "sr": "Potrdilo o prijavi prebivanja – kartica"
      },
      "kratek_opis": {
        "sr": "Preuzmi karticu nakon odobrenja zahteva."
      },
      "podroben_opis": {
        "sr": "Karticu preuzimaš u upravnoj enoti koja ju je izdala. Proveri lične podatke i datum isteka.",
        "_meta": {
          "slug": "eu-residence-registration-card",
          "type": "licni_dokument"
        }
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota koja izdaje potvrdu"
      },
      "obrazec_url": null
    }
  },
  "naziv": {
    "sr": "Potvrda o prijavi boravka za studente iz EU"
  },
  "opis": {
    "sr": "Podnesi zahtev za Potrdilo o prijavi prebivanja ako studiraš u Sloveniji i planiraš da ostaneš duže od 90 dana.",
    "_meta": {
      "target": "EU",
      "status": "published"
    }
  },
  "vrstni_red": 5,
  "steps": [
    {
      "id": "eae47d28-cfb8-52b3-87e9-dcbd0a0a969c",
      "vrstni_red": 1,
      "naziv": {
        "sr": "Popuni zahtev i pripremi priloge"
      },
      "opis": {
        "sr": "## Kome je namenjen zahtev?\n\n- Ako si državljanin EU i planiraš da studiraš u Sloveniji duže od 90 dana, podnesi zahtev za Potrdilo o prijavi prebivanja.\n- U obrascu PPPEU-1 označi Potrdilo o prijavi prebivanja. Isti obrazac služi i za stalni boravak, koji ima posebne uslove.\n\n## Pripremi priloge\n\n- Pripremi jednu važeću ispravu, ličnu kartu ili pasoš.\n- Zatraži dokaz o prijemu ili upisu od obrazovne ustanove. Za poseban program prihvata se i potvrda nadležnog državnog organa ili ovlašćene organizacije koja vodi program.\n- Priloži dokaz o osiguranju koje pokriva bar hitne zdravstvene usluge u Sloveniji. Možeš koristiti važeću evropsku karticu zdravstvenog osiguranja.\n- Ako si obavezno osiguran u Sloveniji, navedi to u zahtevu. Upravna enota podatak pribavlja službenim putem.\n- Pripremi izjavu o dovoljnim sredstvima za izdržavanje. Prema članu 122 ZTuj-2, izjava studenta dovoljna je kao dokaz.\n- Pripremi fotografiju ili referentni broj iz elektronskog repozitorijuma fotografija. Obrazac ima prostor za fotografiju ili njen referentni broj.\n\n## Popuni lične podatke u obrascu PPPEU-1\n\n- 1. EMŠO, če je določena — upiši slovenački matični broj ako ti je već dodeljen.\n- 2. Priimek in ime — upiši prezime i ime kao na važećoj ispravi.\n- 3. Priimek pred sklenitvijo zakonske zveze — upiši prezime pre braka ako se rubrika odnosi na tebe.\n- 4. Spol — upiši pol prema podacima na ispravi.\n- 5. Državljanstvo — navedi državljanstvo koje dokazuješ priloženom ispravom.\n- 6. Rojstni datum — upiši dan, mesec i godinu rođenja.\n- 7. Rojstni kraj — upiši mesto i državu rođenja.\n- 8. Zakonski stan — navedi bračno stanje.\n- 9. Datum vstopa v Republiko Slovenijo — upiši datum ulaska u Sloveniju.\n\n## Upiši adrese, osnov boravka i podatke o ispravi\n\n- 10. Zadnje stalno oziroma začasno prebivališče — upiši prethodnu adresu, uključujući državu, mesto, ulicu i kućni broj.\n- 11. Naslov prebivanja oziroma sedanje začasno prebivališče — upiši adresu na kojoj sada boraviš u Sloveniji.\n- 12. Naslov, na katerega naj se vlagatelju vročajo pošiljke — upiši adresu na kojoj možeš da primiš službenu poštu.\n- 13. Namen prebivanja v Republiki Sloveniji — upiši študij.\n- 14. Poklic — navedi svoje zanimanje.\n- 15. Način zagotovitve sredstev za preživljanje — opiši kako obezbeđuješ sredstva. Podatak uskladi sa izjavom koju prilažeš.\n- 16. Podatek o zdravstvenem zavarovanju — navedi osiguranje na osnovu priloženog dokaza ili upiši da si obavezno osiguran u Sloveniji.\n- 17. Vrsta in številka potnega lista ali druge listine — sa isprave prepiši vrstu, broj, datum i mesto izdavanja i datum isteka.\n\n## Završi i potpiši zahtev\n\n- Polja 18–21 namenjena su spajanju porodice. Ostavi ih prazna za zahtev po osnovu studiranja.\n- 22. Način osebne vročitve potrdila o prijavi prebivanja — ostavi prazno prema fusnoti 2 za ovu vrstu zahteva.\n- 23. Datum vložitve prošnje — upiši datum podnošenja zahteva.\n- 24. Podpis vlagatelja — potpiši glavni zahtev.\n- Deo IZPOLNI URADNA OSEBA ostavi službenom licu.\n\n## Popuni prilog za potpis PPPEU-6\n\n- Upiši prezime i ime u polje priimek in ime.\n- Upiši dan, mesec i godinu rođenja u polje rojen/a.\n- Upiši državljanstvo u polje državljan/ka.\n- Potpiši se unutar pravougaonika tako da potpis ne dodiruje njegove ivice.",
        "_meta": {
          "slug": "prepare-eu-application",
          "summary": {
            "sr": "Popuni PPPEU-1, potpiši prilog PPPEU-6 i pripremi dokaze sa checkliste."
          },
          "required": true,
          "sources": [
            {
              "title": "GOV.SI – Pridobitev potrdila o prijavi prebivanja za državljana EU",
              "url": "https://www.gov.si/zbirke/storitve/pridobitev-potrdila-o-prijavi-prebivanja-za-drzavljana-eu/"
            },
            {
              "title": "Infotujci – Potrdilo o prijavi prebivanja za državljana EU",
              "url": "https://infotujci.si/vsebina/drzavljani-eu/prijava-prebivanja/potrdilo-o-prijavi-prebivanja-za-drzavljana-eu/"
            },
            {
              "title": "GOV.SI – Prošnja za izdajo potrdila o prijavi prebivanja za državljana EU (PPPEU-1)",
              "url": "https://www.gov.si/assets/ministrstva/MNZJU/Dokumenti/DM/obrazci-EU-CH-okt2023/Prosnja-za-izdajo-potrdila-o-prijavi-prebivanja-potrdila-o-prijavi-stalnega-prebivanja-za-drzavljana-EU.pdf"
            },
            {
              "title": "GOV.SI – Priloga k prošnji – obrazec za zajem podpisa (PPPEU-6)",
              "url": "https://www.gov.si/assets/ministrstva/MNZJU/Dokumenti/DM/obrazci-drzavljani-EU/Priloga-k-prosnji.pdf"
            },
            {
              "title": "PISRS – Zakon o tujcih (ZTuj-2), čl. 119, 122 i 137",
              "url": "https://pisrs.si/api/uradni-list/objava/u2025046.pdf#page=61"
            }
          ],
          "documents": [
            {
              "slug": "eu-residence-application-form",
              "roles": [
                "potreban",
                "za_preuzimanje"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "eu-residence-signature-form",
              "roles": [
                "potreban",
                "za_preuzimanje"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "identity-photo",
              "roles": [
                "potreban"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "national-identity-card",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako za ovaj zahtev koristiš ličnu kartu. Dovoljna je jedna važeća isprava, lična karta ili pasoš."
              }
            },
            {
              "slug": "passport",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako za ovaj zahtev koristiš pasoš. Dovoljna je jedna važeća isprava, pasoš ili lična karta."
              }
            },
            {
              "slug": "study-admission",
              "roles": [
                "potreban"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "health-insurance",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži dokaz ako nisi obavezno osiguran u Sloveniji. Možeš koristiti važeću evropsku karticu zdravstvenog osiguranja. Slovenačko obavezno osiguranje navedi u zahtevu da ga upravna enota proveri službenim putem."
              }
            },
            {
              "slug": "eu-student-financial-declaration",
              "roles": [
                "potreban"
              ],
              "requirement": "required",
              "condition": null
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Kome je namenjen zahtev?",
                "markdown": "- Ako si državljanin EU i planiraš da studiraš u Sloveniji duže od 90 dana, podnesi zahtev za Potrdilo o prijavi prebivanja.\n- U obrascu PPPEU-1 označi Potrdilo o prijavi prebivanja. Isti obrazac služi i za stalni boravak, koji ima posebne uslove.",
                "type": "eligibility",
                "items": [
                  "Ako si državljanin EU i planiraš da studiraš u Sloveniji duže od 90 dana, podnesi zahtev za Potrdilo o prijavi prebivanja.",
                  "U obrascu PPPEU-1 označi Potrdilo o prijavi prebivanja. Isti obrazac služi i za stalni boravak, koji ima posebne uslove."
                ]
              },
              {
                "title": "Pripremi priloge",
                "markdown": "- Pripremi jednu važeću ispravu, ličnu kartu ili pasoš.\n- Zatraži dokaz o prijemu ili upisu od obrazovne ustanove. Za poseban program prihvata se i potvrda nadležnog državnog organa ili ovlašćene organizacije koja vodi program.\n- Priloži dokaz o osiguranju koje pokriva bar hitne zdravstvene usluge u Sloveniji. Možeš koristiti važeću evropsku karticu zdravstvenog osiguranja.\n- Ako si obavezno osiguran u Sloveniji, navedi to u zahtevu. Upravna enota podatak pribavlja službenim putem.\n- Pripremi izjavu o dovoljnim sredstvima za izdržavanje. Prema članu 122 ZTuj-2, izjava studenta dovoljna je kao dokaz.\n- Pripremi fotografiju ili referentni broj iz elektronskog repozitorijuma fotografija. Obrazac ima prostor za fotografiju ili njen referentni broj.",
                "type": "actions",
                "items": [
                  "Pripremi jednu važeću ispravu, ličnu kartu ili pasoš.",
                  "Zatraži dokaz o prijemu ili upisu od obrazovne ustanove. Za poseban program prihvata se i potvrda nadležnog državnog organa ili ovlašćene organizacije koja vodi program.",
                  "Priloži dokaz o osiguranju koje pokriva bar hitne zdravstvene usluge u Sloveniji. Možeš koristiti važeću evropsku karticu zdravstvenog osiguranja.",
                  "Ako si obavezno osiguran u Sloveniji, navedi to u zahtevu. Upravna enota podatak pribavlja službenim putem.",
                  "Pripremi izjavu o dovoljnim sredstvima za izdržavanje. Prema članu 122 ZTuj-2, izjava studenta dovoljna je kao dokaz.",
                  "Pripremi fotografiju ili referentni broj iz elektronskog repozitorijuma fotografija. Obrazac ima prostor za fotografiju ili njen referentni broj."
                ]
              },
              {
                "title": "Popuni lične podatke u obrascu PPPEU-1",
                "markdown": "- 1. EMŠO, če je določena — upiši slovenački matični broj ako ti je već dodeljen.\n- 2. Priimek in ime — upiši prezime i ime kao na važećoj ispravi.\n- 3. Priimek pred sklenitvijo zakonske zveze — upiši prezime pre braka ako se rubrika odnosi na tebe.\n- 4. Spol — upiši pol prema podacima na ispravi.\n- 5. Državljanstvo — navedi državljanstvo koje dokazuješ priloženom ispravom.\n- 6. Rojstni datum — upiši dan, mesec i godinu rođenja.\n- 7. Rojstni kraj — upiši mesto i državu rođenja.\n- 8. Zakonski stan — navedi bračno stanje.\n- 9. Datum vstopa v Republiko Slovenijo — upiši datum ulaska u Sloveniju.",
                "type": "actions",
                "items": [
                  "1. EMŠO, če je določena — upiši slovenački matični broj ako ti je već dodeljen.",
                  "2. Priimek in ime — upiši prezime i ime kao na važećoj ispravi.",
                  "3. Priimek pred sklenitvijo zakonske zveze — upiši prezime pre braka ako se rubrika odnosi na tebe.",
                  "4. Spol — upiši pol prema podacima na ispravi.",
                  "5. Državljanstvo — navedi državljanstvo koje dokazuješ priloženom ispravom.",
                  "6. Rojstni datum — upiši dan, mesec i godinu rođenja.",
                  "7. Rojstni kraj — upiši mesto i državu rođenja.",
                  "8. Zakonski stan — navedi bračno stanje.",
                  "9. Datum vstopa v Republiko Slovenijo — upiši datum ulaska u Sloveniju."
                ]
              },
              {
                "title": "Upiši adrese, osnov boravka i podatke o ispravi",
                "markdown": "- 10. Zadnje stalno oziroma začasno prebivališče — upiši prethodnu adresu, uključujući državu, mesto, ulicu i kućni broj.\n- 11. Naslov prebivanja oziroma sedanje začasno prebivališče — upiši adresu na kojoj sada boraviš u Sloveniji.\n- 12. Naslov, na katerega naj se vlagatelju vročajo pošiljke — upiši adresu na kojoj možeš da primiš službenu poštu.\n- 13. Namen prebivanja v Republiki Sloveniji — upiši študij.\n- 14. Poklic — navedi svoje zanimanje.\n- 15. Način zagotovitve sredstev za preživljanje — opiši kako obezbeđuješ sredstva. Podatak uskladi sa izjavom koju prilažeš.\n- 16. Podatek o zdravstvenem zavarovanju — navedi osiguranje na osnovu priloženog dokaza ili upiši da si obavezno osiguran u Sloveniji.\n- 17. Vrsta in številka potnega lista ali druge listine — sa isprave prepiši vrstu, broj, datum i mesto izdavanja i datum isteka.",
                "type": "actions",
                "items": [
                  "10. Zadnje stalno oziroma začasno prebivališče — upiši prethodnu adresu, uključujući državu, mesto, ulicu i kućni broj.",
                  "11. Naslov prebivanja oziroma sedanje začasno prebivališče — upiši adresu na kojoj sada boraviš u Sloveniji.",
                  "12. Naslov, na katerega naj se vlagatelju vročajo pošiljke — upiši adresu na kojoj možeš da primiš službenu poštu.",
                  "13. Namen prebivanja v Republiki Sloveniji — upiši študij.",
                  "14. Poklic — navedi svoje zanimanje.",
                  "15. Način zagotovitve sredstev za preživljanje — opiši kako obezbeđuješ sredstva. Podatak uskladi sa izjavom koju prilažeš.",
                  "16. Podatek o zdravstvenem zavarovanju — navedi osiguranje na osnovu priloženog dokaza ili upiši da si obavezno osiguran u Sloveniji.",
                  "17. Vrsta in številka potnega lista ali druge listine — sa isprave prepiši vrstu, broj, datum i mesto izdavanja i datum isteka."
                ]
              },
              {
                "title": "Završi i potpiši zahtev",
                "markdown": "- Polja 18–21 namenjena su spajanju porodice. Ostavi ih prazna za zahtev po osnovu studiranja.\n- 22. Način osebne vročitve potrdila o prijavi prebivanja — ostavi prazno prema fusnoti 2 za ovu vrstu zahteva.\n- 23. Datum vložitve prošnje — upiši datum podnošenja zahteva.\n- 24. Podpis vlagatelja — potpiši glavni zahtev.\n- Deo IZPOLNI URADNA OSEBA ostavi službenom licu.",
                "type": "actions",
                "items": [
                  "Polja 18–21 namenjena su spajanju porodice. Ostavi ih prazna za zahtev po osnovu studiranja.",
                  "22. Način osebne vročitve potrdila o prijavi prebivanja — ostavi prazno prema fusnoti 2 za ovu vrstu zahteva.",
                  "23. Datum vložitve prošnje — upiši datum podnošenja zahteva.",
                  "24. Podpis vlagatelja — potpiši glavni zahtev.",
                  "Deo IZPOLNI URADNA OSEBA ostavi službenom licu."
                ]
              },
              {
                "title": "Popuni prilog za potpis PPPEU-6",
                "markdown": "- Upiši prezime i ime u polje priimek in ime.\n- Upiši dan, mesec i godinu rođenja u polje rojen/a.\n- Upiši državljanstvo u polje državljan/ka.\n- Potpiši se unutar pravougaonika tako da potpis ne dodiruje njegove ivice.",
                "type": "actions",
                "items": [
                  "Upiši prezime i ime u polje priimek in ime.",
                  "Upiši dan, mesec i godinu rođenja u polje rojen/a.",
                  "Upiši državljanstvo u polje državljan/ka.",
                  "Potpiši se unutar pravougaonika tako da potpis ne dodiruje njegove ivice."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "EU"
    },
    {
      "id": "603de984-1928-5663-a5cb-e6aed8f90f11",
      "vrstni_red": 2,
      "naziv": {
        "sr": "Predaj zahtev u upravnoj enoti"
      },
      "opis": {
        "sr": "## Gde i kako predaješ zahtev?\n\n- Predaj potpisan PPPEU-1, prilog za potpis i dokumente sa checkliste u bilo kojoj upravnoj enoti u Sloveniji.\n- Zahtev možeš predati lično, preporučenom poštom ili e-poštom. Za predaju na daljinu proveri uputstva i adresu izabrane upravne enote.\n\n## Kada podnosiš zahtev?\n\n- Ako planiraš boravak duži od 90 dana, zahtev možeš predati odmah po ulasku u Sloveniju.\n- Predaj ga pre isteka 90 dana od dana ulaska u Sloveniju.\n\n## Šta dobijaš posle predaje?\n\n- Sačuvaj potvrdu o podnetom zahtevu koju izdaje upravna enota.",
        "_meta": {
          "slug": "submit-eu-application",
          "summary": {
            "sr": "Predaj zahtev i priloge pre isteka 90 dana od ulaska u Sloveniju."
          },
          "required": true,
          "sources": [
            {
              "title": "GOV.SI – Pridobitev potrdila o prijavi prebivanja za državljana EU",
              "url": "https://www.gov.si/zbirke/storitve/pridobitev-potrdila-o-prijavi-prebivanja-za-drzavljana-eu/"
            },
            {
              "title": "Infotujci – Potrdilo o prijavi prebivanja za državljana EU",
              "url": "https://infotujci.si/vsebina/drzavljani-eu/prijava-prebivanja/potrdilo-o-prijavi-prebivanja-za-drzavljana-eu/"
            },
            {
              "title": "PISRS – Zakon o tujcih (ZTuj-2), čl. 119",
              "url": "https://pisrs.si/api/uradni-list/objava/u2025046.pdf#page=61"
            },
            {
              "title": "GOV.SI – Upravne enote",
              "url": "https://www.gov.si/drzavna-uprava/upravne-enote/"
            }
          ],
          "documents": [
            {
              "slug": "eu-residence-application-receipt",
              "roles": [
                "dobijate"
              ],
              "requirement": "required",
              "condition": null
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Gde i kako predaješ zahtev?",
                "markdown": "- Predaj potpisan PPPEU-1, prilog za potpis i dokumente sa checkliste u bilo kojoj upravnoj enoti u Sloveniji.\n- Zahtev možeš predati lično, preporučenom poštom ili e-poštom. Za predaju na daljinu proveri uputstva i adresu izabrane upravne enote.",
                "type": "location",
                "items": [
                  "Predaj potpisan PPPEU-1, prilog za potpis i dokumente sa checkliste u bilo kojoj upravnoj enoti u Sloveniji.",
                  "Zahtev možeš predati lično, preporučenom poštom ili e-poštom. Za predaju na daljinu proveri uputstva i adresu izabrane upravne enote."
                ]
              },
              {
                "title": "Kada podnosiš zahtev?",
                "markdown": "- Ako planiraš boravak duži od 90 dana, zahtev možeš predati odmah po ulasku u Sloveniju.\n- Predaj ga pre isteka 90 dana od dana ulaska u Sloveniju.",
                "type": "deadline",
                "items": [
                  "Ako planiraš boravak duži od 90 dana, zahtev možeš predati odmah po ulasku u Sloveniju.",
                  "Predaj ga pre isteka 90 dana od dana ulaska u Sloveniju."
                ]
              },
              {
                "title": "Šta dobijaš posle predaje?",
                "markdown": "- Sačuvaj potvrdu o podnetom zahtevu koju izdaje upravna enota.",
                "type": "result",
                "items": [
                  "Sačuvaj potvrdu o podnetom zahtevu koju izdaje upravna enota."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "EU"
    },
    {
      "id": "4d5c172c-5d04-54ae-8052-0682317f6c1e",
      "vrstni_red": 3,
      "naziv": {
        "sr": "Plati administrativne takse"
      },
      "opis": {
        "sr": "## Koliko košta postupak?\n\n- Prema Infotujci, taksa za zahtev iznosi 0,50 EUR, a taksa za izdavanje potvrde 9,10 EUR.\n- Izrada kartice za lično uručenje iznosi 12,32 EUR. Sa obe takse ukupno je 21,92 EUR.\n\n## Kako plaćaš?\n\n- Prilikom predaje proveri uputstvo upravne enote za plaćanje, naročito ako zahtev šalješ poštom ili e-poštom.",
        "_meta": {
          "slug": "pay-administrative-fees",
          "summary": {
            "sr": "Plati taksu za zahtev, izdavanje potvrde i izradu kartice prema uputstvu upravne enote."
          },
          "required": true,
          "sources": [
            {
              "title": "Infotujci – Potrdilo o prijavi prebivanja za državljana EU",
              "url": "https://infotujci.si/vsebina/drzavljani-eu/prijava-prebivanja/potrdilo-o-prijavi-prebivanja-za-drzavljana-eu/"
            },
            {
              "title": "Uradni list RS – Pravilnik o potrdilu o prijavi prebivanja, cena izkaznice",
              "url": "https://www.uradni-list.si/glasilo-uradni-list-rs/vsebina/2023-01-3890"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Koliko košta postupak?",
                "markdown": "- Prema Infotujci, taksa za zahtev iznosi 0,50 EUR, a taksa za izdavanje potvrde 9,10 EUR.\n- Izrada kartice za lično uručenje iznosi 12,32 EUR. Sa obe takse ukupno je 21,92 EUR.",
                "type": "fees",
                "items": [
                  "Prema Infotujci, taksa za zahtev iznosi 0,50 EUR, a taksa za izdavanje potvrde 9,10 EUR.",
                  "Izrada kartice za lično uručenje iznosi 12,32 EUR. Sa obe takse ukupno je 21,92 EUR."
                ]
              },
              {
                "title": "Kako plaćaš?",
                "markdown": "- Prilikom predaje proveri uputstvo upravne enote za plaćanje, naročito ako zahtev šalješ poštom ili e-poštom.",
                "type": "actions",
                "items": [
                  "Prilikom predaje proveri uputstvo upravne enote za plaćanje, naročito ako zahtev šalješ poštom ili e-poštom."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "EU"
    },
    {
      "id": "a3191d76-e64e-5f21-95bc-ed6da8fb28f2",
      "vrstni_red": 4,
      "naziv": {
        "sr": "Prati obradu zahteva"
      },
      "opis": {
        "sr": "## Šta treba da uradiš?\n\n- Prati obaveštenja dok upravna enota proverava zahtev.\n- Ako traže dopunu, dostavi navedeni dokaz u roku i na način iz poziva.",
        "_meta": {
          "slug": "application-review",
          "summary": {
            "sr": "Prati obaveštenja i po potrebi dopuni zahtev u roku koji odredi upravna enota."
          },
          "required": true,
          "sources": [
            {
              "title": "Infotujci – Potrdilo o prijavi prebivanja za državljana EU",
              "url": "https://infotujci.si/vsebina/drzavljani-eu/prijava-prebivanja/potrdilo-o-prijavi-prebivanja-za-drzavljana-eu/"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Šta treba da uradiš?",
                "markdown": "- Prati obaveštenja dok upravna enota proverava zahtev.\n- Ako traže dopunu, dostavi navedeni dokaz u roku i na način iz poziva.",
                "type": "actions",
                "items": [
                  "Prati obaveštenja dok upravna enota proverava zahtev.",
                  "Ako traže dopunu, dostavi navedeni dokaz u roku i na način iz poziva."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "EU"
    },
    {
      "id": "30b77762-9266-587e-9c1d-2e8df135f91e",
      "vrstni_red": 5,
      "naziv": {
        "sr": "Preuzmi potvrdu o prijavi boravka"
      },
      "opis": {
        "sr": "## Kako preuzimaš karticu?\n\n- Kada dobiješ obaveštenje da je potvrda spremna, preuzmi je lično u upravnoj enoti koja ju je izdala.\n- Proveri lične podatke i datum isteka na kartici. Ako uočiš grešku, prijavi je službeniku.\n\n## Koliko važi potvrda?\n\n- Potrdilo o prijavi prebivanja izdaje se na pet godina ili na kraće vreme ako je planirani boravak kraći.",
        "_meta": {
          "slug": "collect-registration-certificate",
          "summary": {
            "sr": "Lično preuzmi karticu i proveri podatke i datum isteka."
          },
          "required": true,
          "sources": [
            {
              "title": "GOV.SI – Pridobitev potrdila o prijavi prebivanja za državljana EU",
              "url": "https://www.gov.si/zbirke/storitve/pridobitev-potrdila-o-prijavi-prebivanja-za-drzavljana-eu/"
            },
            {
              "title": "GOV.SI – Prošnja za izdajo potrdila o prijavi prebivanja za državljana EU (PPPEU-1)",
              "url": "https://www.gov.si/assets/ministrstva/MNZJU/Dokumenti/DM/obrazci-EU-CH-okt2023/Prosnja-za-izdajo-potrdila-o-prijavi-prebivanja-potrdila-o-prijavi-stalnega-prebivanja-za-drzavljana-EU.pdf"
            },
            {
              "title": "PISRS – Zakon o tujcih (ZTuj-2), čl. 137 i 138",
              "url": "https://pisrs.si/api/uradni-list/objava/u2025046.pdf#page=66"
            }
          ],
          "documents": [
            {
              "slug": "eu-residence-registration-card",
              "roles": [
                "dobijate"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Dobijaš je kada upravna enota odobri zahtev."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Kako preuzimaš karticu?",
                "markdown": "- Kada dobiješ obaveštenje da je potvrda spremna, preuzmi je lično u upravnoj enoti koja ju je izdala.\n- Proveri lične podatke i datum isteka na kartici. Ako uočiš grešku, prijavi je službeniku.",
                "type": "actions",
                "items": [
                  "Kada dobiješ obaveštenje da je potvrda spremna, preuzmi je lično u upravnoj enoti koja ju je izdala.",
                  "Proveri lične podatke i datum isteka na kartici. Ako uočiš grešku, prijavi je službeniku."
                ]
              },
              {
                "title": "Koliko važi potvrda?",
                "markdown": "- Potrdilo o prijavi prebivanja izdaje se na pet godina ili na kraće vreme ako je planirani boravak kraći.",
                "type": "result",
                "items": [
                  "Potrdilo o prijavi prebivanja izdaje se na pet godina ili na kraće vreme ako je planirani boravak kraći."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "EU"
    },
    {
      "id": "de1085b5-2ff5-589e-a499-850cdeca2528",
      "vrstni_red": 6,
      "naziv": {
        "sr": "Prijavi privremenu adresu u Sloveniji"
      },
      "opis": {
        "sr": "## Kako prijavljuješ adresu?\n\n- Proveri ko prijavljuje adresu na kojoj stvarno boraviš. Ako si u studentskom domu, pitaj upravu doma da li podnosi prijavu za tebe.\n- Ako prijavljuješ samostalno, prati vodič Prijava začasnega prebivališča. Prijavu možeš podneti u upravnoj enoti ili preko eUprave uz elektronsku identifikaciju.\n- Pripremi dokaz o pravu stanovanja ako je potreban za tvoj slučaj.\n\n## Od kada teče rok?\n\n- Ako već stanuješ na adresi, prijavi je najkasnije osam dana od uručenja potvrde o boravku.\n- Ako se useljavaš nakon što dobiješ potvrdu, rok je osam dana od useljenja.",
        "_meta": {
          "slug": "register-temporary-address",
          "summary": {
            "sr": "Proveri ko prijavljuje adresu i od kada teče rok za prijavu."
          },
          "required": true,
          "sources": [
            {
              "title": "GOV.SI – Prebivališče",
              "url": "https://www.gov.si/teme/prebivalisce/"
            },
            {
              "title": "eUprava – Prijava začasnega prebivališča",
              "url": "https://e-uprava.gov.si/si/podrocja/vloge/vloga.html?id=6985&lang=si"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Kako prijavljuješ adresu?",
                "markdown": "- Proveri ko prijavljuje adresu na kojoj stvarno boraviš. Ako si u studentskom domu, pitaj upravu doma da li podnosi prijavu za tebe.\n- Ako prijavljuješ samostalno, prati vodič Prijava začasnega prebivališča. Prijavu možeš podneti u upravnoj enoti ili preko eUprave uz elektronsku identifikaciju.\n- Pripremi dokaz o pravu stanovanja ako je potreban za tvoj slučaj.",
                "type": "actions",
                "items": [
                  "Proveri ko prijavljuje adresu na kojoj stvarno boraviš. Ako si u studentskom domu, pitaj upravu doma da li podnosi prijavu za tebe.",
                  "Ako prijavljuješ samostalno, prati vodič Prijava začasnega prebivališča. Prijavu možeš podneti u upravnoj enoti ili preko eUprave uz elektronsku identifikaciju.",
                  "Pripremi dokaz o pravu stanovanja ako je potreban za tvoj slučaj."
                ]
              },
              {
                "title": "Od kada teče rok?",
                "markdown": "- Ako već stanuješ na adresi, prijavi je najkasnije osam dana od uručenja potvrde o boravku.\n- Ako se useljavaš nakon što dobiješ potvrdu, rok je osam dana od useljenja.",
                "type": "deadline",
                "items": [
                  "Ako već stanuješ na adresi, prijavi je najkasnije osam dana od uručenja potvrde o boravku.",
                  "Ako se useljavaš nakon što dobiješ potvrdu, rok je osam dana od useljenja."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "EU"
    }
  ]
}'::jsonb;
    process_id uuid;
    step record;
    doc record;
    doc_id uuid;
    link jsonb;
    document_ids jsonb := '{}';
begin
    insert into public.postopki as p (koda, naziv, opis, vrstni_red, ciljna_skupina, drzava_koda, aktiven)
    values (content->>'koda', content->'naziv', content->'opis', (content->>'vrstni_red')::integer,
            content->>'ciljna_skupina', content->>'drzava_koda', true)
    on conflict (koda) do update
        set naziv = p.naziv || excluded.naziv, opis = p.opis || excluded.opis,
            vrstni_red = excluded.vrstni_red, ciljna_skupina = excluded.ciljna_skupina,
            drzava_koda = excluded.drzava_koda, aktiven = true
    returning id into process_id;

    -- Never mix an unrelated demo or a renamed step with an existing user's guide.
    if exists (
        select 1 from public.koraki k where k.postopek_id = process_id
        and not exists (select 1 from jsonb_array_elements(content->'steps') s
                        where (s->>'id')::uuid = k.id)
    ) then
        raise exception 'Unmanaged steps in %. Review existing data before importing.', content->>'koda';
    end if;

    -- Resolve old step-scoped UUIDs by slug. New documents have a shared, step-independent UUID.
    for doc in select key, value from jsonb_each(content->'documents')
    loop
        doc_id := coalesce(
            (select d.id from public.dokumenti d where d.podroben_opis#>>'{_meta,slug}' = doc.key),
            (doc.value->>'id')::uuid
        );
        document_ids := document_ids || jsonb_build_object(doc.key, doc_id);
    end loop;
    if exists (
        select 1 from public.postopek_dokumenti pd
        where pd.postopek_id = process_id
          and not exists (select 1 from jsonb_each_text(document_ids) item where item.value::uuid = pd.dokument_id)
    ) then
        raise exception 'Unmanaged documents in %. Review existing links before importing.', content->>'koda';
    end if;

    -- Clear positions first so checklist items can swap places without a uniqueness conflict.
    update public.postopek_dokumenti set polozaj_na_seznamu = null where postopek_id = process_id;
    for doc in select key, value from jsonb_each(content->'documents')
    loop
        doc_id := (document_ids->>doc.key)::uuid;
        insert into public.dokumenti as d
            (id, naziv, kratek_opis, podroben_opis, pristojna_ustanova, obrazec_url)
        values (doc_id, doc.value->'naziv', doc.value->'kratek_opis', doc.value->'podroben_opis',
                doc.value->'pristojna_ustanova', doc.value->>'obrazec_url')
        on conflict (id) do update
            set naziv = d.naziv || excluded.naziv, kratek_opis = d.kratek_opis || excluded.kratek_opis,
                podroben_opis = d.podroben_opis || excluded.podroben_opis,
                pristojna_ustanova = d.pristojna_ustanova || excluded.pristojna_ustanova,
                obrazec_url = excluded.obrazec_url
            where d.podroben_opis#>>'{_meta,slug}' = doc.key;
        if not found then
            raise exception 'Conflicting document ID for %', doc.key;
        end if;
        insert into public.postopek_dokumenti (postopek_id, dokument_id, polozaj_na_seznamu)
        values (process_id, doc_id, (doc.value->>'polozaj_na_seznamu')::smallint)
        on conflict (postopek_id, dokument_id) do update
            set polozaj_na_seznamu = excluded.polozaj_na_seznamu;
    end loop;

    for step in select * from jsonb_to_recordset(content->'steps')
        as data(id uuid, naziv jsonb, opis jsonb, vrstni_red integer, ciljna_skupina text)
    loop
        -- The validated opis contains localized Markdown and one metadata object.
        insert into public.koraki as k (id, postopek_id, naziv, opis, podroben_opis, vrstni_red, ciljna_skupina)
        values (step.id, process_id, step.naziv, step.opis, step.opis - '_meta', step.vrstni_red, step.ciljna_skupina)
        on conflict (id) do update
            set naziv = k.naziv || excluded.naziv,
                -- A shallow merge would lose summaries and sections in languages omitted by this import.
                opis = k.opis || excluded.opis || jsonb_build_object('_meta',
                    coalesce(k.opis->'_meta', '{}') || (excluded.opis->'_meta') || jsonb_build_object(
                        'summary', coalesce(k.opis#>'{_meta,summary}', '{}') || (excluded.opis#>'{_meta,summary}'),
                        'sections', coalesce(k.opis#>'{_meta,sections}', '{}') || (excluded.opis#>'{_meta,sections}')
                    )),
                podroben_opis = k.podroben_opis || excluded.podroben_opis,
                vrstni_red = excluded.vrstni_red, ciljna_skupina = excluded.ciljna_skupina
            where k.postopek_id = process_id;
        if not found then
            raise exception 'Step % belongs to another process', step.id;
        end if;

        -- Replace only this step's role links, including placeholder roles from the catalog migration.
        delete from public.korak_dokumenti where postopek_id = process_id and korak_id = step.id;
        for link in select value from jsonb_array_elements(step.opis#>'{_meta,documents}')
        loop
            insert into public.korak_dokumenti (postopek_id, korak_id, dokument_id, vloga, obvezen)
            select process_id, step.id, (document_ids->>(link->>'slug'))::uuid, role, link->>'requirement' = 'required'
            from jsonb_array_elements_text(link->'roles') as roles(role);
        end loop;
    end loop;
end
$import$;

-- Guide: prvo_dovoljenje
-- Imports one validated guide atomically. Generated seed data comes from process.json and Markdown.
-- Used by the AuslenderSI Python importer and local Supabase initialization.
do $import$
declare
    content jsonb := '{
  "koda": "prvo_dovoljenje",
  "ciljna_skupina": "NON_EU",
  "drzava_koda": null,
  "documents": {
    "study-permit-form-11-1": {
      "id": "dc54fb97-c36b-5c6b-b7eb-42abe8eed1e9",
      "naziv": {
        "sr": "Obrazac 11/1 – zahtev za boravak radi studiranja"
      },
      "kratek_opis": {
        "sr": "Preuzmi slovenački obrazac za izdavanje ili produženje dozvole."
      },
      "podroben_opis": {
        "sr": "Na obrascu označi IZDAJO za prvi zahtev ili PODALJŠANJE za produženje, pa popuni rubrike za izabrani postupak.",
        "_meta": {
          "slug": "study-permit-form-11-1",
          "type": "obrazac"
        }
      },
      "pristojna_ustanova": {
        "sr": "Ministrstvo za notranje zadeve (Infotujci)"
      },
      "obrazec_url": "https://infotujci.si/wp-content/uploads/2026/06/11d3d-Dovoljenje-za-zacasno-prebivanje-zaradi-studija-44.-clen.pdf",
      "polozaj_na_seznamu": 1
    },
    "identity-photo": {
      "id": "1bf4bb8f-d80a-52b4-a31b-baf60483b65f",
      "naziv": {
        "sr": "Lična fotografija ili elektronski referentni broj"
      },
      "kratek_opis": {
        "sr": "Priloži fotografiju za dokument ili navedi referentni broj iz elektronskog repozitorijuma fotografija."
      },
      "podroben_opis": {
        "sr": "Kod fotografa traži fotografiju za slovenačku boravišnu karticu. Ako dobiješ referentni broj iz elektronskog repozitorijuma, koristi ga u polju Ref. št.",
        "_meta": {
          "slug": "identity-photo",
          "type": "ostalo"
        }
      },
      "pristojna_ustanova": {
        "sr": "Fotograf"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 2
    },
    "passport": {
      "id": "3a80059b-4c17-5be4-b9e4-cfdba6774d6d",
      "naziv": {
        "sr": "Važeći pasoš"
      },
      "kratek_opis": {
        "sr": "Pripremi važeći pasoš."
      },
      "podroben_opis": {
        "sr": "Ako ti treba novi pasoš, obrati se nadležnom organu svoje države. Način predaje i posebne uslove važenja proveri u uputstvu za korak.",
        "_meta": {
          "slug": "passport",
          "type": "licni_dokument"
        }
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje pasoša"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 3
    },
    "health-insurance": {
      "id": "00121247-4be7-5ea1-b301-91c8358063e0",
      "naziv": {
        "sr": "Dokaz o zdravstvenom osiguranju"
      },
      "kratek_opis": {
        "sr": "Traži dokaz da osiguranje pokriva bar hitne zdravstvene usluge u Sloveniji."
      },
      "podroben_opis": {
        "sr": "Dokaz izdaje tvoj osiguravač. Ako si obavezno osiguran u Sloveniji, navedi to u obrascu. Upravna enota podatak pribavlja službenim putem.",
        "_meta": {
          "slug": "health-insurance",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Tvoj osiguravač ili slovenačka evidencija obaveznog osiguranja"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 4
    },
    "means-of-support": {
      "id": "455ffd4d-0af8-5a14-9ca1-90cdab8583de",
      "naziv": {
        "sr": "Dokaz o dovoljnim sredstvima za izdržavanje"
      },
      "kratek_opis": {
        "sr": "Dokaži izvor sredstava za vreme boravka."
      },
      "podroben_opis": {
        "sr": "U zavisnosti od izvora, traži izvod od banke ili potvrdu od davaoca stipendije. Zakon vezuje mesečni minimum za slovenački osnovni iznos minimalnog dohotka (osnovni znesek minimalnega dohodka). Ako su roditelji po pravu tvoje države dužni da te izdržavaju, Infotujci navodi overenu i prevedenu izjavu roditelja kao prihvatljiv dokaz.",
        "_meta": {
          "slug": "means-of-support",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Banka, davalac stipendije ili drugi izdavalac, prema izvoru sredstava"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 5
    },
    "criminal-record": {
      "id": "068dc163-d881-5c93-82e5-48ac80a1bdd7",
      "naziv": {
        "sr": "Potvrda iz kaznene evidencije matične države"
      },
      "kratek_opis": {
        "sr": "Priloži potvrdu za prvi zahtev ili pri produženju ako je organ zatraži."
      },
      "podroben_opis": {
        "sr": "Zatraži potvrdu kod organa koji vodi kaznenu evidenciju u tvojoj matičnoj državi. Kod slovenačkog organa koji prima zahtev proveri da li za tu ispravu traži prevod ili overu.",
        "_meta": {
          "slug": "criminal-record",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Organ matične države nadležan za kaznenu evidenciju"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 6
    },
    "study-admission": {
      "id": "00562d55-4fc6-538d-b842-54352189c8f0",
      "naziv": {
        "sr": "Potvrda o upisu ili odgovarajući dokaz o prijemu"
      },
      "kratek_opis": {
        "sr": "Od ustanove traži potrdilo o vpisu ili drugi dokaz o prijemu koji odgovara tvom programu."
      },
      "podroben_opis": {
        "sr": "Za redovne studije obrati se studentskoj službi ustanove. Za razmenu ili obuku traži dokaz od ustanove ili organizacije koja vodi program. U odgovarajućim slučajevima potvrdu može izdati nadležni državni organ ili davalac stipendije.",
        "_meta": {
          "slug": "study-admission",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Obrazovna ustanova ili drugi nadležni izdavalac za tvoj program"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 7
    },
    "additional-evidence": {
      "id": "fb8f1bcd-5eb5-5ed1-a171-a30d998cce6a",
      "naziv": {
        "sr": "Dodatni dokazi po zahtevu upravne jedinice"
      },
      "kratek_opis": {
        "sr": "Priloži dodatne isprave koje upravna jedinica traži za tvoj slučaj."
      },
      "podroben_opis": {
        "sr": "U pozivu za dopunu proveri koji dokaz treba da dostaviš, kako da ga predaš i u kom roku.",
        "_meta": {
          "slug": "additional-evidence",
          "type": "ostalo"
        }
      },
      "pristojna_ustanova": {
        "sr": "Izdavalac zavisi od traženog dokaza"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 8
    },
    "study-permit-card": {
      "id": "337229cf-e2a3-5c38-917f-ca54b152cde5",
      "naziv": {
        "sr": "Kartica dozvole za privremeni boravak radi studiranja"
      },
      "kratek_opis": {
        "sr": "Karticu preuzimaš lično nakon odobrenja zahteva."
      },
      "podroben_opis": {
        "sr": "Na kartici je kao osnov boravka navedeno študent. Pri preuzimanju proveri lične podatke i datum isteka.",
        "_meta": {
          "slug": "study-permit-card",
          "type": "licni_dokument"
        }
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota koja izdaje dozvolu"
      },
      "obrazec_url": null
    },
    "right-to-reside-at-address": {
      "id": "8c533c0a-1f50-5038-8599-cc9d06316000",
      "naziv": {
        "sr": "Dokaz o pravu stanovanja na adresi"
      },
      "kratek_opis": {
        "sr": "Pripremi dokaz da imaš pravo da boraviš na adresi koju prijavljuješ."
      },
      "podroben_opis": {
        "sr": "Primeri su ugovor o zakupu ili podzakupu i saglasnost vlasnika. U zavisnosti od smeštaja, traži odgovarajući dokaz od vlasnika ili pružaoca smeštaja.",
        "_meta": {
          "slug": "right-to-reside-at-address",
          "type": "ostalo"
        }
      },
      "pristojna_ustanova": {
        "sr": "Vlasnik ili pružalac smeštaja, prema vrsti dokaza"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 9
    }
  },
  "naziv": {
    "sl": "Prvo dovoljenje za začasno prebivanje zaradi študija",
    "en": "First temporary residence permit for studies",
    "sr": "Prva dozvola za privremeni boravak radi studiranja"
  },
  "opis": {
    "sl": "Postopek za državljane tretjih držav, ki študirajo v Sloveniji, od oddaje prošnje do prijave začasnega prebivališča.",
    "en": "For third-country nationals studying in Slovenia, from filing a first application to registering a temporary address.",
    "sr": "Za državljane trećih zemalja koji studiraju u Sloveniji, od predaje prvog zahteva do prijave privremene adrese.",
    "_meta": {
      "target": "NON_EU",
      "status": "published"
    }
  },
  "vrstni_red": 1,
  "steps": [
    {
      "id": "4856f691-721b-5bac-aaed-614ca238c36b",
      "vrstni_red": 1,
      "naziv": {
        "sr": "Predaj zahtev i dokumentaciju"
      },
      "opis": {
        "sr": "## Šta treba da uradiš?\n\n- Popuni obrazac 11/1, označi IZDAJO i potpiši ga.\n- Pripremi priloge iz checkliste, uključujući dokaz o studiranju.\n\n## Kome je namenjeno?\n\n- Studentima izvan EU i EGP za prvi zahtev po članu 44 ZTuj-2.\n- Ako si iz Švajcarske ili imaš studentsku dozvolu druge članice EU, proveri poseban režim.\n\n## Gde predaješ zahtev?\n\n- Ako zakonito boraviš u Sloveniji, predaj zahtev u upravnoj jedinici.\n- Iz inostranstva se obrati nadležnoj slovenačkoj ambasadi ili konzulatu.\n- Pitaj obrazovnu ustanovu da li može predati zahtev u tvoje ime.\n\n## Na koji rok da paziš?\n\n- Ako podnosiš zahtev u Sloveniji po članu 44 stav 6, predaj ga pre isteka dozvoljenog boravka.\n\n## Koliko košta?\n\n- Proveri ukupan iznos i način plaćanja kod organa koji prima zahtev.",
        "_meta": {
          "slug": "submit-study-permit-application",
          "summary": {
            "sr": "Pripremi obrazac 11/1 i priloge, pa predaj zahtev nadležnom organu."
          },
          "required": true,
          "sources": [
            {
              "title": "Infotujci – Dovoljenje za začasno prebivanje zaradi študija",
              "url": "https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/"
            },
            {
              "title": "PISRS – Zakon o tujcih (ZTuj-2), čl. 33, 34 i 44",
              "url": "https://pisrs.si/Pis.web/pregledPredpisa?id=ZAKO5761"
            },
            {
              "title": "GOV.SI – Upravne enote",
              "url": "https://www.gov.si/drzavna-uprava/upravne-enote/"
            },
            {
              "title": "GOV.SI – Predstavništva Slovenije v tujini",
              "url": "https://www.gov.si/predstavnistva/"
            },
            {
              "title": "GOV.SI – Taksna tarifa, tarifne stavke 15 i 61",
              "url": "https://www.gov.si/assets/ministrstva/MNZJU/MJU/ZUP/Taksna-tarifa-priloga-Zakona-o-upravnih-taksah-v2.pdf"
            }
          ],
          "documents": [
            {
              "slug": "study-permit-form-11-1",
              "roles": [
                "potreban",
                "za_preuzimanje"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "identity-photo",
              "roles": [
                "potreban"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "passport",
              "roles": [
                "potreban"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "health-insurance",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Dokaz prilažeš ako nemaš obavezno zdravstveno osiguranje u Sloveniji. Odgovarajuće osiguranje jeste uslov za dozvolu."
              }
            },
            {
              "slug": "means-of-support",
              "roles": [
                "potreban"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "criminal-record",
              "roles": [
                "potreban"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "study-admission",
              "roles": [
                "potreban"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "additional-evidence",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Prilažeš samo ako upravna jedinica zatraži konkretan dokaz."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Šta treba da uradiš?",
                "markdown": "- Popuni obrazac 11/1, označi IZDAJO i potpiši ga.\n- Pripremi priloge iz checkliste, uključujući dokaz o studiranju.",
                "type": "actions",
                "items": [
                  "Popuni obrazac 11/1, označi IZDAJO i potpiši ga.",
                  "Pripremi priloge iz checkliste, uključujući dokaz o studiranju."
                ]
              },
              {
                "title": "Kome je namenjeno?",
                "markdown": "- Studentima izvan EU i EGP za prvi zahtev po članu 44 ZTuj-2.\n- Ako si iz Švajcarske ili imaš studentsku dozvolu druge članice EU, proveri poseban režim.",
                "type": "eligibility",
                "items": [
                  "Studentima izvan EU i EGP za prvi zahtev po članu 44 ZTuj-2.",
                  "Ako si iz Švajcarske ili imaš studentsku dozvolu druge članice EU, proveri poseban režim."
                ]
              },
              {
                "title": "Gde predaješ zahtev?",
                "markdown": "- Ako zakonito boraviš u Sloveniji, predaj zahtev u upravnoj jedinici.\n- Iz inostranstva se obrati nadležnoj slovenačkoj ambasadi ili konzulatu.\n- Pitaj obrazovnu ustanovu da li može predati zahtev u tvoje ime.",
                "type": "location",
                "items": [
                  "Ako zakonito boraviš u Sloveniji, predaj zahtev u upravnoj jedinici.",
                  "Iz inostranstva se obrati nadležnoj slovenačkoj ambasadi ili konzulatu.",
                  "Pitaj obrazovnu ustanovu da li može predati zahtev u tvoje ime."
                ]
              },
              {
                "title": "Na koji rok da paziš?",
                "markdown": "- Ako podnosiš zahtev u Sloveniji po članu 44 stav 6, predaj ga pre isteka dozvoljenog boravka.",
                "type": "deadline",
                "items": [
                  "Ako podnosiš zahtev u Sloveniji po članu 44 stav 6, predaj ga pre isteka dozvoljenog boravka."
                ]
              },
              {
                "title": "Koliko košta?",
                "markdown": "- Proveri ukupan iznos i način plaćanja kod organa koji prima zahtev.",
                "type": "fees",
                "items": [
                  "Proveri ukupan iznos i način plaćanja kod organa koji prima zahtev."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "495340ae-fb78-54de-89d4-678b5bdedef4",
      "vrstni_red": 2,
      "naziv": {
        "sr": "Daj biometrijske podatke"
      },
      "opis": {
        "sr": "## Šta treba da uradiš?\n\n- Daj otiske prstiju prema uputstvu organa, obično pri predaji zahteva.\n- Fotografiju ili njen referentni broj pripremi uz dokumentaciju iz prvog koraka.\n\n## Gde daješ otiske?\n\n- Na upravnoj jedinici ili u slovenačkoj ambasadi ili konzulatu, prema uputstvu organa.\n- Ako zahtev predaje obrazovna ustanova, proveri kada i gde dolaziš lično.",
        "_meta": {
          "slug": "provide-biometrics",
          "summary": {
            "sr": "Daj otiske prstiju i prati uputstvo organa za fotografiju."
          },
          "required": true,
          "sources": [
            {
              "title": "Infotujci – Gde se daju biometrijski podaci",
              "url": "https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/"
            },
            {
              "title": "PISRS – Zakon o tujcih (ZTuj-2), čl. 34 i 58",
              "url": "https://pisrs.si/Pis.web/pregledPredpisa?id=ZAKO5761"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Šta treba da uradiš?",
                "markdown": "- Daj otiske prstiju prema uputstvu organa, obično pri predaji zahteva.\n- Fotografiju ili njen referentni broj pripremi uz dokumentaciju iz prvog koraka.",
                "type": "actions",
                "items": [
                  "Daj otiske prstiju prema uputstvu organa, obično pri predaji zahteva.",
                  "Fotografiju ili njen referentni broj pripremi uz dokumentaciju iz prvog koraka."
                ]
              },
              {
                "title": "Gde daješ otiske?",
                "markdown": "- Na upravnoj jedinici ili u slovenačkoj ambasadi ili konzulatu, prema uputstvu organa.\n- Ako zahtev predaje obrazovna ustanova, proveri kada i gde dolaziš lično.",
                "type": "location",
                "items": [
                  "Na upravnoj jedinici ili u slovenačkoj ambasadi ili konzulatu, prema uputstvu organa.",
                  "Ako zahtev predaje obrazovna ustanova, proveri kada i gde dolaziš lično."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "0b088eea-6601-55ce-ab43-1aa1b88b6dfa",
      "vrstni_red": 3,
      "naziv": {
        "sr": "Obrada zahteva u upravnoj jedinici"
      },
      "opis": {
        "sr": "## Šta treba da uradiš?\n\n- Prati obaveštenja dok upravna jedinica proverava zahtev.\n- Ako traže dopunu, dostavi navedeni dokaz u roku i na način iz poziva.",
        "_meta": {
          "slug": "application-review",
          "summary": {
            "sr": "Prati obaveštenja dok upravna jedinica proverava zahtev i priloge."
          },
          "required": true,
          "sources": [
            {
              "title": "PISRS – Zakon o tujcih (ZTuj-2), čl. 44 i 54",
              "url": "https://pisrs.si/Pis.web/pregledPredpisa?id=ZAKO5761"
            },
            {
              "title": "Infotujci – Obrazac 11/1, prilozi i službene evidencije",
              "url": "https://infotujci.si/wp-content/uploads/2026/06/11d3d-Dovoljenje-za-zacasno-prebivanje-zaradi-studija-44.-clen.pdf"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Šta treba da uradiš?",
                "markdown": "- Prati obaveštenja dok upravna jedinica proverava zahtev.\n- Ako traže dopunu, dostavi navedeni dokaz u roku i na način iz poziva.",
                "type": "actions",
                "items": [
                  "Prati obaveštenja dok upravna jedinica proverava zahtev.",
                  "Ako traže dopunu, dostavi navedeni dokaz u roku i na način iz poziva."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "c3c98206-bf9a-5035-a845-681b7be09ebc",
      "vrstni_red": 4,
      "naziv": {
        "sr": "Odluka o izdavanju dozvole"
      },
      "opis": {
        "sr": "## Šta treba da uradiš?\n\n- Prati obaveštenja o odluci.\n- Ako je zahtev odobren, prati uputstvo za lično preuzimanje.\n- Ako je zahtev odbijen, pročitaj obrazloženje i pouku o pravnom sredstvu.",
        "_meta": {
          "slug": "permit-decision",
          "summary": {
            "sr": "Prati obaveštenje o ishodu zahteva."
          },
          "required": true,
          "sources": [
            {
              "title": "Infotujci – Odluka o izdavanju dozvole",
              "url": "https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/"
            },
            {
              "title": "PISRS – Zakon o tujcih (ZTuj-2), čl. 34 i 44",
              "url": "https://pisrs.si/Pis.web/pregledPredpisa?id=ZAKO5761"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Šta treba da uradiš?",
                "markdown": "- Prati obaveštenja o odluci.\n- Ako je zahtev odobren, prati uputstvo za lično preuzimanje.\n- Ako je zahtev odbijen, pročitaj obrazloženje i pouku o pravnom sredstvu.",
                "type": "actions",
                "items": [
                  "Prati obaveštenja o odluci.",
                  "Ako je zahtev odobren, prati uputstvo za lično preuzimanje.",
                  "Ako je zahtev odbijen, pročitaj obrazloženje i pouku o pravnom sredstvu."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "ba2f9301-faee-5348-a226-f67cd282378f",
      "vrstni_red": 5,
      "naziv": {
        "sr": "Lično preuzmi boravišnu karticu"
      },
      "opis": {
        "sr": "## Šta treba da uradiš?\n\n- Ako je zahtev odobren, preuzmi karticu lično kod organa navedenog u obaveštenju.\n- Proveri da li ti treba termin.\n\n## Šta dobijaš?\n\n- Dobijaš boravišnu karticu. Proveri lične podatke i datum isteka.",
        "_meta": {
          "slug": "collect-permit-card",
          "summary": {
            "sr": "Ako je zahtev odobren, preuzmi karticu kod organa navedenog u pozivu."
          },
          "required": true,
          "sources": [
            {
              "title": "Infotujci – Lično preuzimanje kartice",
              "url": "https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/"
            },
            {
              "title": "PISRS – Zakon o tujcih (ZTuj-2), čl. 34 i 44",
              "url": "https://pisrs.si/Pis.web/pregledPredpisa?id=ZAKO5761"
            }
          ],
          "documents": [
            {
              "slug": "study-permit-card",
              "roles": [
                "dobijate"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Dobijaš je kada organ odobri zahtev."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Šta treba da uradiš?",
                "markdown": "- Ako je zahtev odobren, preuzmi karticu lično kod organa navedenog u obaveštenju.\n- Proveri da li ti treba termin.",
                "type": "actions",
                "items": [
                  "Ako je zahtev odobren, preuzmi karticu lično kod organa navedenog u obaveštenju.",
                  "Proveri da li ti treba termin."
                ]
              },
              {
                "title": "Šta dobijaš?",
                "markdown": "- Dobijaš boravišnu karticu. Proveri lične podatke i datum isteka.",
                "type": "result",
                "items": [
                  "Dobijaš boravišnu karticu. Proveri lične podatke i datum isteka."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "fa6bd742-7ef8-5b15-9a9e-40e81ee1cc04",
      "vrstni_red": 6,
      "naziv": {
        "sr": "Prijavi privremenu adresu u Sloveniji"
      },
      "opis": {
        "sr": "## Šta treba da uradiš?\n\n- Prijavi adresu na kojoj stvarno boraviš ili proveri da li prijavu obavlja tvoj smeštaj.\n- Ako prijavljuješ samostalno, koristi upravnu jedinicu ili eUpravu uz elektronsku identifikaciju.\n- Pripremi dokaz o pravu stanovanja ako je potreban za tvoj slučaj.\n\n## Koji je rok?\n\n- Ako već stanuješ na adresi, prijava je u roku od 8 dana od uručenja dozvole.\n- Ako se useljavaš nakon dobijanja dozvole, rok je 8 dana od useljenja.\n- Ako te smeštaj vodi kao gosta, obavesti ga o uručenju dozvole u roku od 3 dana.",
        "_meta": {
          "slug": "register-temporary-address",
          "summary": {
            "sr": "Nakon preuzimanja kartice proveri da li ti je privremena adresa prijavljena i po potrebi je prijavi."
          },
          "required": true,
          "sources": [
            {
              "title": "GOV.SI – Prijava začasnega prebivališča",
              "url": "https://www.gov.si/teme/prebivalisce/"
            },
            {
              "title": "eUprava – Prijava in odjava začasnega prebivališča",
              "url": "https://e-uprava.gov.si/si/podrocja/osebni-dokumenti-potrdila-selitev/selitev-prijava-odjava-prebivalisca/prijava-odjava-zacasnega-prebivalisca-zacasnega-naslova-v-tujini.html"
            }
          ],
          "documents": [
            {
              "slug": "right-to-reside-at-address",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Prilažeš kada samostalno prijavljuješ adresu i za tebe ne važi zakonski izuzetak."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Šta treba da uradiš?",
                "markdown": "- Prijavi adresu na kojoj stvarno boraviš ili proveri da li prijavu obavlja tvoj smeštaj.\n- Ako prijavljuješ samostalno, koristi upravnu jedinicu ili eUpravu uz elektronsku identifikaciju.\n- Pripremi dokaz o pravu stanovanja ako je potreban za tvoj slučaj.",
                "type": "actions",
                "items": [
                  "Prijavi adresu na kojoj stvarno boraviš ili proveri da li prijavu obavlja tvoj smeštaj.",
                  "Ako prijavljuješ samostalno, koristi upravnu jedinicu ili eUpravu uz elektronsku identifikaciju.",
                  "Pripremi dokaz o pravu stanovanja ako je potreban za tvoj slučaj."
                ]
              },
              {
                "title": "Koji je rok?",
                "markdown": "- Ako već stanuješ na adresi, prijava je u roku od 8 dana od uručenja dozvole.\n- Ako se useljavaš nakon dobijanja dozvole, rok je 8 dana od useljenja.\n- Ako te smeštaj vodi kao gosta, obavesti ga o uručenju dozvole u roku od 3 dana.",
                "type": "deadline",
                "items": [
                  "Ako već stanuješ na adresi, prijava je u roku od 8 dana od uručenja dozvole.",
                  "Ako se useljavaš nakon dobijanja dozvole, rok je 8 dana od useljenja.",
                  "Ako te smeštaj vodi kao gosta, obavesti ga o uručenju dozvole u roku od 3 dana."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "NON_EU"
    }
  ]
}'::jsonb;
    process_id uuid;
    step record;
    doc record;
    doc_id uuid;
    link jsonb;
    document_ids jsonb := '{}';
begin
    insert into public.postopki as p (koda, naziv, opis, vrstni_red, ciljna_skupina, drzava_koda, aktiven)
    values (content->>'koda', content->'naziv', content->'opis', (content->>'vrstni_red')::integer,
            content->>'ciljna_skupina', content->>'drzava_koda', true)
    on conflict (koda) do update
        set naziv = p.naziv || excluded.naziv, opis = p.opis || excluded.opis,
            vrstni_red = excluded.vrstni_red, ciljna_skupina = excluded.ciljna_skupina,
            drzava_koda = excluded.drzava_koda, aktiven = true
    returning id into process_id;

    -- Never mix an unrelated demo or a renamed step with an existing user's guide.
    if exists (
        select 1 from public.koraki k where k.postopek_id = process_id
        and not exists (select 1 from jsonb_array_elements(content->'steps') s
                        where (s->>'id')::uuid = k.id)
    ) then
        raise exception 'Unmanaged steps in %. Review existing data before importing.', content->>'koda';
    end if;

    -- Resolve old step-scoped UUIDs by slug. New documents have a shared, step-independent UUID.
    for doc in select key, value from jsonb_each(content->'documents')
    loop
        doc_id := coalesce(
            (select d.id from public.dokumenti d where d.podroben_opis#>>'{_meta,slug}' = doc.key),
            (doc.value->>'id')::uuid
        );
        document_ids := document_ids || jsonb_build_object(doc.key, doc_id);
    end loop;
    if exists (
        select 1 from public.postopek_dokumenti pd
        where pd.postopek_id = process_id
          and not exists (select 1 from jsonb_each_text(document_ids) item where item.value::uuid = pd.dokument_id)
    ) then
        raise exception 'Unmanaged documents in %. Review existing links before importing.', content->>'koda';
    end if;

    -- Clear positions first so checklist items can swap places without a uniqueness conflict.
    update public.postopek_dokumenti set polozaj_na_seznamu = null where postopek_id = process_id;
    for doc in select key, value from jsonb_each(content->'documents')
    loop
        doc_id := (document_ids->>doc.key)::uuid;
        insert into public.dokumenti as d
            (id, naziv, kratek_opis, podroben_opis, pristojna_ustanova, obrazec_url)
        values (doc_id, doc.value->'naziv', doc.value->'kratek_opis', doc.value->'podroben_opis',
                doc.value->'pristojna_ustanova', doc.value->>'obrazec_url')
        on conflict (id) do update
            set naziv = d.naziv || excluded.naziv, kratek_opis = d.kratek_opis || excluded.kratek_opis,
                podroben_opis = d.podroben_opis || excluded.podroben_opis,
                pristojna_ustanova = d.pristojna_ustanova || excluded.pristojna_ustanova,
                obrazec_url = excluded.obrazec_url
            where d.podroben_opis#>>'{_meta,slug}' = doc.key;
        if not found then
            raise exception 'Conflicting document ID for %', doc.key;
        end if;
        insert into public.postopek_dokumenti (postopek_id, dokument_id, polozaj_na_seznamu)
        values (process_id, doc_id, (doc.value->>'polozaj_na_seznamu')::smallint)
        on conflict (postopek_id, dokument_id) do update
            set polozaj_na_seznamu = excluded.polozaj_na_seznamu;
    end loop;

    for step in select * from jsonb_to_recordset(content->'steps')
        as data(id uuid, naziv jsonb, opis jsonb, vrstni_red integer, ciljna_skupina text)
    loop
        -- The validated opis contains localized Markdown and one metadata object.
        insert into public.koraki as k (id, postopek_id, naziv, opis, podroben_opis, vrstni_red, ciljna_skupina)
        values (step.id, process_id, step.naziv, step.opis, step.opis - '_meta', step.vrstni_red, step.ciljna_skupina)
        on conflict (id) do update
            set naziv = k.naziv || excluded.naziv,
                -- A shallow merge would lose summaries and sections in languages omitted by this import.
                opis = k.opis || excluded.opis || jsonb_build_object('_meta',
                    coalesce(k.opis->'_meta', '{}') || (excluded.opis->'_meta') || jsonb_build_object(
                        'summary', coalesce(k.opis#>'{_meta,summary}', '{}') || (excluded.opis#>'{_meta,summary}'),
                        'sections', coalesce(k.opis#>'{_meta,sections}', '{}') || (excluded.opis#>'{_meta,sections}')
                    )),
                podroben_opis = k.podroben_opis || excluded.podroben_opis,
                vrstni_red = excluded.vrstni_red, ciljna_skupina = excluded.ciljna_skupina
            where k.postopek_id = process_id;
        if not found then
            raise exception 'Step % belongs to another process', step.id;
        end if;

        -- Replace only this step's role links, including placeholder roles from the catalog migration.
        delete from public.korak_dokumenti where postopek_id = process_id and korak_id = step.id;
        for link in select value from jsonb_array_elements(step.opis#>'{_meta,documents}')
        loop
            insert into public.korak_dokumenti (postopek_id, korak_id, dokument_id, vloga, obvezen)
            select process_id, step.id, (document_ids->>(link->>'slug'))::uuid, role, link->>'requirement' = 'required'
            from jsonb_array_elements_text(link->'roles') as roles(role);
        end loop;
    end loop;
end
$import$;

-- Guide: podaljsanje_dovoljenja
-- Imports one validated guide atomically. Generated seed data comes from process.json and Markdown.
-- Used by the AuslenderSI Python importer and local Supabase initialization.
do $import$
declare
    content jsonb := '{
  "koda": "podaljsanje_dovoljenja",
  "ciljna_skupina": "NON_EU",
  "drzava_koda": null,
  "documents": {
    "study-permit-form-11-1": {
      "id": "dc54fb97-c36b-5c6b-b7eb-42abe8eed1e9",
      "naziv": {
        "sr": "Obrazac 11/1 – zahtev za boravak radi studiranja"
      },
      "kratek_opis": {
        "sr": "Preuzmi slovenački obrazac za izdavanje ili produženje dozvole."
      },
      "podroben_opis": {
        "sr": "Na obrascu označi IZDAJO za prvi zahtev ili PODALJŠANJE za produženje, pa popuni rubrike za izabrani postupak.",
        "_meta": {
          "slug": "study-permit-form-11-1",
          "type": "obrazac"
        }
      },
      "pristojna_ustanova": {
        "sr": "Ministrstvo za notranje zadeve (Infotujci)"
      },
      "obrazec_url": "https://infotujci.si/wp-content/uploads/2026/06/11d3d-Dovoljenje-za-zacasno-prebivanje-zaradi-studija-44.-clen.pdf",
      "polozaj_na_seznamu": 1
    },
    "identity-photo": {
      "id": "1bf4bb8f-d80a-52b4-a31b-baf60483b65f",
      "naziv": {
        "sr": "Lična fotografija ili elektronski referentni broj"
      },
      "kratek_opis": {
        "sr": "Priloži fotografiju za dokument ili navedi referentni broj iz elektronskog repozitorijuma fotografija."
      },
      "podroben_opis": {
        "sr": "Kod fotografa traži fotografiju za slovenačku boravišnu karticu. Ako dobiješ referentni broj iz elektronskog repozitorijuma, koristi ga u polju Ref. št.",
        "_meta": {
          "slug": "identity-photo",
          "type": "ostalo"
        }
      },
      "pristojna_ustanova": {
        "sr": "Fotograf"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 2
    },
    "passport": {
      "id": "3a80059b-4c17-5be4-b9e4-cfdba6774d6d",
      "naziv": {
        "sr": "Važeći pasoš"
      },
      "kratek_opis": {
        "sr": "Pripremi važeći pasoš."
      },
      "podroben_opis": {
        "sr": "Ako ti treba novi pasoš, obrati se nadležnom organu svoje države. Način predaje i posebne uslove važenja proveri u uputstvu za korak.",
        "_meta": {
          "slug": "passport",
          "type": "licni_dokument"
        }
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje pasoša"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 3
    },
    "health-insurance": {
      "id": "00121247-4be7-5ea1-b301-91c8358063e0",
      "naziv": {
        "sr": "Dokaz o zdravstvenom osiguranju"
      },
      "kratek_opis": {
        "sr": "Traži dokaz da osiguranje pokriva bar hitne zdravstvene usluge u Sloveniji."
      },
      "podroben_opis": {
        "sr": "Dokaz izdaje tvoj osiguravač. Ako si obavezno osiguran u Sloveniji, navedi to u obrascu. Upravna enota podatak pribavlja službenim putem.",
        "_meta": {
          "slug": "health-insurance",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Tvoj osiguravač ili slovenačka evidencija obaveznog osiguranja"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 4
    },
    "means-of-support": {
      "id": "455ffd4d-0af8-5a14-9ca1-90cdab8583de",
      "naziv": {
        "sr": "Dokaz o dovoljnim sredstvima za izdržavanje"
      },
      "kratek_opis": {
        "sr": "Dokaži izvor sredstava za vreme boravka."
      },
      "podroben_opis": {
        "sr": "U zavisnosti od izvora, traži izvod od banke ili potvrdu od davaoca stipendije. Zakon vezuje mesečni minimum za slovenački osnovni iznos minimalnog dohotka (osnovni znesek minimalnega dohodka). Ako su roditelji po pravu tvoje države dužni da te izdržavaju, Infotujci navodi overenu i prevedenu izjavu roditelja kao prihvatljiv dokaz.",
        "_meta": {
          "slug": "means-of-support",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Banka, davalac stipendije ili drugi izdavalac, prema izvoru sredstava"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 5
    },
    "study-admission": {
      "id": "00562d55-4fc6-538d-b842-54352189c8f0",
      "naziv": {
        "sr": "Potvrda o upisu ili odgovarajući dokaz o prijemu"
      },
      "kratek_opis": {
        "sr": "Od ustanove traži potrdilo o vpisu ili drugi dokaz o prijemu koji odgovara tvom programu."
      },
      "podroben_opis": {
        "sr": "Za redovne studije obrati se studentskoj službi ustanove. Za razmenu ili obuku traži dokaz od ustanove ili organizacije koja vodi program. U odgovarajućim slučajevima potvrdu može izdati nadležni državni organ ili davalac stipendije.",
        "_meta": {
          "slug": "study-admission",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Obrazovna ustanova ili drugi nadležni izdavalac za tvoj program"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 6
    },
    "criminal-record": {
      "id": "068dc163-d881-5c93-82e5-48ac80a1bdd7",
      "naziv": {
        "sr": "Potvrda iz kaznene evidencije matične države"
      },
      "kratek_opis": {
        "sr": "Priloži potvrdu za prvi zahtev ili pri produženju ako je organ zatraži."
      },
      "podroben_opis": {
        "sr": "Zatraži potvrdu kod organa koji vodi kaznenu evidenciju u tvojoj matičnoj državi. Kod slovenačkog organa koji prima zahtev proveri da li za tu ispravu traži prevod ili overu.",
        "_meta": {
          "slug": "criminal-record",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Organ matične države nadležan za kaznenu evidenciju"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 7
    },
    "additional-evidence": {
      "id": "fb8f1bcd-5eb5-5ed1-a171-a30d998cce6a",
      "naziv": {
        "sr": "Dodatni dokazi po zahtevu upravne jedinice"
      },
      "kratek_opis": {
        "sr": "Priloži dodatne isprave koje upravna jedinica traži za tvoj slučaj."
      },
      "podroben_opis": {
        "sr": "U pozivu za dopunu proveri koji dokaz treba da dostaviš, kako da ga predaš i u kom roku.",
        "_meta": {
          "slug": "additional-evidence",
          "type": "ostalo"
        }
      },
      "pristojna_ustanova": {
        "sr": "Izdavalac zavisi od traženog dokaza"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 8
    },
    "study-permit-renewal-filing-certificate": {
      "id": "4ae1bbfe-6cfc-55aa-973b-ddecacddc302",
      "naziv": {
        "sr": "Potvrda o blagovremeno podnetom zahtevu za produženje"
      },
      "kratek_opis": {
        "sr": "Sačuvaj potvrdu koju dobijaš nakon blagovremene predaje."
      },
      "podroben_opis": {
        "sr": "Po isteku prethodne dozvole potvrda omogućava boravak u Sloveniji do konačne odluke o zahtevu za produženje studentske dozvole.",
        "_meta": {
          "slug": "study-permit-renewal-filing-certificate",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota koja prima zahtev"
      },
      "obrazec_url": null
    },
    "renewed-study-permit-card": {
      "id": "5ad404dd-50fb-542e-865f-6f659cef35be",
      "naziv": {
        "sr": "Nova kartica studentske boravišne dozvole"
      },
      "kratek_opis": {
        "sr": "Preuzmi novu karticu na način označen u polju 20."
      },
      "podroben_opis": {
        "sr": "Karticu uručuje organ ili pošta, prema izboru iz zahteva za produženje. Proveri lične podatke i datum isteka.",
        "_meta": {
          "slug": "renewed-study-permit-card",
          "type": "licni_dokument"
        }
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota koja izdaje dozvolu"
      },
      "obrazec_url": null
    },
    "right-to-reside-at-address": {
      "id": "8c533c0a-1f50-5038-8599-cc9d06316000",
      "naziv": {
        "sr": "Dokaz o pravu stanovanja na adresi"
      },
      "kratek_opis": {
        "sr": "Pripremi dokaz da imaš pravo da boraviš na adresi koju prijavljuješ."
      },
      "podroben_opis": {
        "sr": "Primeri su ugovor o zakupu ili podzakupu i saglasnost vlasnika. U zavisnosti od smeštaja, traži odgovarajući dokaz od vlasnika ili pružaoca smeštaja.",
        "_meta": {
          "slug": "right-to-reside-at-address",
          "type": "ostalo"
        }
      },
      "pristojna_ustanova": {
        "sr": "Vlasnik ili pružalac smeštaja, prema vrsti dokaza"
      },
      "obrazec_url": null
    }
  },
  "naziv": {
    "sr": "Produženje dozvole za privremeni boravak radi studiranja",
    "sl": "Podaljšanje dovoljenja za začasno prebivanje zaradi študija",
    "en": "Renewing a temporary residence permit for studies"
  },
  "opis": {
    "sr": "Produži važeću studentsku dozvolu pre isteka i proveri prijavu adrese nakon uručenja nove kartice.",
    "sl": "Pred iztekom podaljšaj dovoljenje zaradi študija in po vročitvi nove izkaznice preveri prijavo naslova.",
    "en": "Renew your study permit before it expires and check your address registration after receiving the new card.",
    "_meta": {
      "target": "NON_EU",
      "status": "published"
    }
  },
  "vrstni_red": 4,
  "steps": [
    {
      "id": "fa14f72b-0eb6-50b7-bd1d-9779047b1aef",
      "vrstni_red": 1,
      "naziv": {
        "sr": "Proveri uslove i rok"
      },
      "opis": {
        "sr": "## Kome je namenjeno?\n\n- Studentima iz trećih zemalja koji već imaju slovenačku dozvolu za boravak radi studiranja i nastavljaju isti osnov boravka.\n- Zatraži potvrdu o upisu za naredni period ili odgovarajući dokaz za svoj program.\n\n## Kada podnosiš zahtev?\n\n- Predaj zahtev pre isteka važeće dozvole. Proveri prijem i termine na vreme.\n- Ako je dozvola već istekla, odmah se obrati upravnoj jedinici za uputstvo.",
        "_meta": {
          "slug": "check-renewal-conditions",
          "summary": {
            "sr": "Pogledaj datum isteka na kartici i pripremi dokaz da nastavljaš studije."
          },
          "required": true,
          "sources": [
            {
              "title": "Infotujci – Dovoljenje za začasno prebivanje zaradi študija",
              "url": "https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/"
            },
            {
              "title": "Uradni list RS – ZTuj-2, član 36",
              "url": "https://pisrs.si/api/uradni-list/objava/u2025046.pdf#page=12"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Kome je namenjeno?",
                "markdown": "- Studentima iz trećih zemalja koji već imaju slovenačku dozvolu za boravak radi studiranja i nastavljaju isti osnov boravka.\n- Zatraži potvrdu o upisu za naredni period ili odgovarajući dokaz za svoj program.",
                "type": "eligibility",
                "items": [
                  "Studentima iz trećih zemalja koji već imaju slovenačku dozvolu za boravak radi studiranja i nastavljaju isti osnov boravka.",
                  "Zatraži potvrdu o upisu za naredni period ili odgovarajući dokaz za svoj program."
                ]
              },
              {
                "title": "Kada podnosiš zahtev?",
                "markdown": "- Predaj zahtev pre isteka važeće dozvole. Proveri prijem i termine na vreme.\n- Ako je dozvola već istekla, odmah se obrati upravnoj jedinici za uputstvo.",
                "type": "deadline",
                "items": [
                  "Predaj zahtev pre isteka važeće dozvole. Proveri prijem i termine na vreme.",
                  "Ako je dozvola već istekla, odmah se obrati upravnoj jedinici za uputstvo."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "d24894a5-d4f4-5d83-a017-4275a5f71798",
      "vrstni_red": 2,
      "naziv": {
        "sr": "Pripremi obrazac i priloge"
      },
      "opis": {
        "sr": "## Kako popunjavaš obrazac 11/1?\n\n- Označi PODALJŠANJE. Preskoči polje 11 i u polje 12 upiši adresu za dostavu pismena.\n- U polju 20 izaberi lično uručenje kod organa ili lično uručenje poštom. Za poštu upiši adresu.\n- Navedi datum predaje u polju 21 i potpiši se u polju 22.\n\n## Koji prilozi zavise od slučaja?\n\n- Pripremi važeći pasoš ili overenu kopiju i fotografiju ili elektronski referentni broj.\n- Ako si obavezno osiguran u Sloveniji, navedi to u obrascu. Organ proverava podatak službeno.\n- Potvrdu iz kaznene evidencije priloži samo ako je upravna jedinica zatraži.",
        "_meta": {
          "slug": "prepare-renewal-documents",
          "summary": {
            "sr": "U obrascu 11/1 označi PODALJŠANJE i prati checklistu za produženje."
          },
          "required": true,
          "sources": [
            {
              "title": "Infotujci – Obrazac 11/1 za izdavanje ili produženje",
              "url": "https://infotujci.si/wp-content/uploads/2026/06/11d3d-Dovoljenje-za-zacasno-prebivanje-zaradi-studija-44.-clen.pdf"
            }
          ],
          "documents": [
            {
              "slug": "study-permit-form-11-1",
              "roles": [
                "potreban",
                "za_preuzimanje"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "identity-photo",
              "roles": [
                "potreban"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "passport",
              "roles": [
                "potreban"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "health-insurance",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Dokaz prilažeš ako nemaš obavezno zdravstveno osiguranje u Sloveniji. Odgovarajuće osiguranje jeste uslov za dozvolu."
              }
            },
            {
              "slug": "means-of-support",
              "roles": [
                "potreban"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "study-admission",
              "roles": [
                "potreban"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "criminal-record",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Za produženje priloži samo ako nadležni organ zatraži potvrdu."
              }
            },
            {
              "slug": "additional-evidence",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Prilažeš samo ako upravna jedinica zatraži konkretan dokaz."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Kako popunjavaš obrazac 11/1?",
                "markdown": "- Označi PODALJŠANJE. Preskoči polje 11 i u polje 12 upiši adresu za dostavu pismena.\n- U polju 20 izaberi lično uručenje kod organa ili lično uručenje poštom. Za poštu upiši adresu.\n- Navedi datum predaje u polju 21 i potpiši se u polju 22.",
                "type": "actions",
                "items": [
                  "Označi PODALJŠANJE. Preskoči polje 11 i u polje 12 upiši adresu za dostavu pismena.",
                  "U polju 20 izaberi lično uručenje kod organa ili lično uručenje poštom. Za poštu upiši adresu.",
                  "Navedi datum predaje u polju 21 i potpiši se u polju 22."
                ]
              },
              {
                "title": "Koji prilozi zavise od slučaja?",
                "markdown": "- Pripremi važeći pasoš ili overenu kopiju i fotografiju ili elektronski referentni broj.\n- Ako si obavezno osiguran u Sloveniji, navedi to u obrascu. Organ proverava podatak službeno.\n- Potvrdu iz kaznene evidencije priloži samo ako je upravna jedinica zatraži.",
                "type": "warning",
                "items": [
                  "Pripremi važeći pasoš ili overenu kopiju i fotografiju ili elektronski referentni broj.",
                  "Ako si obavezno osiguran u Sloveniji, navedi to u obrascu. Organ proverava podatak službeno.",
                  "Potvrdu iz kaznene evidencije priloži samo ako je upravna jedinica zatraži."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "6eae4bfb-d5e2-5485-801c-693ba96de7e1",
      "vrstni_red": 3,
      "naziv": {
        "sr": "Predaj zahtev za produženje"
      },
      "opis": {
        "sr": "## Gde predaješ zahtev?\n\n- Predaj zahtev nadležnoj upravnoj jedinici (upravna enota) u Sloveniji. Proveri gde se predaje i da li treba termin.\n- Obrazovna ustanova može da podnese zahtev u tvoje ime ako to organizuje.\n\n## Koliko košta?\n\n- Taksa za zahtev je 4,50 EUR, a za produženje dozvole 50,00 EUR.\n- Kartica košta 15,47 EUR za uručenje kod organa ili 26,51 EUR za lično uručenje poštom.\n\n## Šta dobijaš nakon predaje?\n\n- Sačuvaj potvrdu o blagovremeno podnetom zahtevu. Po isteku stare dozvole ona pokriva boravak u Sloveniji do konačne odluke o zahtevu.",
        "_meta": {
          "slug": "submit-renewal",
          "summary": {
            "sr": "Predaj zahtev u Sloveniji pre isteka dozvole i sačuvaj potvrdu o blagovremenoj predaji."
          },
          "required": true,
          "sources": [
            {
              "title": "Uradni list RS – ZTuj-2, član 36",
              "url": "https://pisrs.si/api/uradni-list/objava/u2025046.pdf#page=12"
            },
            {
              "title": "Uradni list RS – ZTuj-2, član 60",
              "url": "https://pisrs.si/api/uradni-list/objava/u2025046.pdf#page=41"
            },
            {
              "title": "Uradni list RS – ZTuj-2, član 44, stav 4",
              "url": "https://pisrs.si/api/uradni-list/objava/u2025046.pdf#page=21"
            },
            {
              "title": "GOV.SI – Upravne enote",
              "url": "https://www.gov.si/drzavna-uprava/upravne-enote/"
            },
            {
              "title": "Univerza v Ljubljani – Temporary residence permit for studies",
              "url": "https://www.uni-lj.si/en/study/international-students/temporary-residence-permit/non-eu-citizens/temporary-residence-permit-for-studies"
            },
            {
              "title": "GOV.SI – Taksna tarifa, stavke 1 i 15",
              "url": "https://www.gov.si/assets/ministrstva/MNZJU/MJU/ZUP/Taksna-tarifa-priloga-Zakona-o-upravnih-taksah-v2.pdf"
            },
            {
              "title": "Uradni list RS – Cena izkaznice dovoljenja za prebivanje",
              "url": "https://www.uradni-list.si/glasilo-uradni-list-rs/vsebina/2023-01-4225"
            }
          ],
          "documents": [
            {
              "slug": "study-permit-renewal-filing-certificate",
              "roles": [
                "dobijate"
              ],
              "requirement": "required",
              "condition": null
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Gde predaješ zahtev?",
                "markdown": "- Predaj zahtev nadležnoj upravnoj jedinici (upravna enota) u Sloveniji. Proveri gde se predaje i da li treba termin.\n- Obrazovna ustanova može da podnese zahtev u tvoje ime ako to organizuje.",
                "type": "location",
                "items": [
                  "Predaj zahtev nadležnoj upravnoj jedinici (upravna enota) u Sloveniji. Proveri gde se predaje i da li treba termin.",
                  "Obrazovna ustanova može da podnese zahtev u tvoje ime ako to organizuje."
                ]
              },
              {
                "title": "Koliko košta?",
                "markdown": "- Taksa za zahtev je 4,50 EUR, a za produženje dozvole 50,00 EUR.\n- Kartica košta 15,47 EUR za uručenje kod organa ili 26,51 EUR za lično uručenje poštom.",
                "type": "fees",
                "items": [
                  "Taksa za zahtev je 4,50 EUR, a za produženje dozvole 50,00 EUR.",
                  "Kartica košta 15,47 EUR za uručenje kod organa ili 26,51 EUR za lično uručenje poštom."
                ]
              },
              {
                "title": "Šta dobijaš nakon predaje?",
                "markdown": "- Sačuvaj potvrdu o blagovremeno podnetom zahtevu. Po isteku stare dozvole ona pokriva boravak u Sloveniji do konačne odluke o zahtevu.",
                "type": "result",
                "items": [
                  "Sačuvaj potvrdu o blagovremeno podnetom zahtevu. Po isteku stare dozvole ona pokriva boravak u Sloveniji do konačne odluke o zahtevu."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "930f449f-7892-52a2-9cbf-bc1a64686aa8",
      "vrstni_red": 4,
      "naziv": {
        "sr": "Daj otiske ako ih organ zatraži"
      },
      "opis": {
        "sr": "## Kada daješ otiske?\n\n- Ako su otisci već u evidenciji privremenih dozvola, upravna jedinica može da ih koristi.\n- Ako se otisci ne čuvaju u evidenciji, prati uputstvo za davanje otisaka.\n- Fotografija ili njen elektronski referentni broj i dalje su deo prijave.",
        "_meta": {
          "slug": "provide-biometrics",
          "summary": {
            "sr": "Proveri da li upravna jedinica može da upotrebi ranije date otiske."
          },
          "required": false,
          "sources": [
            {
              "title": "Uradni list RS – ZTuj-2, član 111, stav 12",
              "url": "https://pisrs.si/api/uradni-list/objava/u2025046.pdf#page=56"
            },
            {
              "title": "Infotujci – Obrazac 11/1 za izdavanje ili produženje",
              "url": "https://infotujci.si/wp-content/uploads/2026/06/11d3d-Dovoljenje-za-zacasno-prebivanje-zaradi-studija-44.-clen.pdf"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Kada daješ otiske?",
                "markdown": "- Ako su otisci već u evidenciji privremenih dozvola, upravna jedinica može da ih koristi.\n- Ako se otisci ne čuvaju u evidenciji, prati uputstvo za davanje otisaka.\n- Fotografija ili njen elektronski referentni broj i dalje su deo prijave.",
                "type": "actions",
                "items": [
                  "Ako su otisci već u evidenciji privremenih dozvola, upravna jedinica može da ih koristi.",
                  "Ako se otisci ne čuvaju u evidenciji, prati uputstvo za davanje otisaka.",
                  "Fotografija ili njen elektronski referentni broj i dalje su deo prijave."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "3da245d5-2460-5e6f-9718-ef4e8b06a012",
      "vrstni_red": 5,
      "naziv": {
        "sr": "Prati obradu zahteva"
      },
      "opis": {
        "sr": "## Ako organ traži dopunu\n\n- Dostavi tačno ono što piše u pozivu, u navedenom roku i na traženi način.",
        "_meta": {
          "slug": "application-review",
          "summary": {
            "sr": "Redovno proveravaj obaveštenja upravne jedinice."
          },
          "required": true,
          "sources": [
            {
              "title": "Infotujci – Obrazac 11/1 za izdavanje ili produženje",
              "url": "https://infotujci.si/wp-content/uploads/2026/06/11d3d-Dovoljenje-za-zacasno-prebivanje-zaradi-studija-44.-clen.pdf"
            },
            {
              "title": "Infotujci – Dovoljenje za začasno prebivanje zaradi študija",
              "url": "https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Ako organ traži dopunu",
                "markdown": "- Dostavi tačno ono što piše u pozivu, u navedenom roku i na traženi način.",
                "type": "actions",
                "items": [
                  "Dostavi tačno ono što piše u pozivu, u navedenom roku i na traženi način."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "f15d6818-a265-59ed-a4b1-b5bd0a6e7a35",
      "vrstni_red": 6,
      "naziv": {
        "sr": "Proveri odluku o produženju"
      },
      "opis": {
        "sr": "## Kako postupaš po odluci?\n\n- Ako je zahtev odobren, prati uputstvo za uručenje nove kartice.\n- Ako je zahtev odbijen, odbačen ili obustavljen, proveri pouku o pravnom sredstvu. Rok za žalbu po članu 36 je 15 dana od uručenja odluke ili rešenja.",
        "_meta": {
          "slug": "renewal-decision",
          "summary": {
            "sr": "Postupi prema obaveštenju ili odluci upravne jedinice."
          },
          "required": true,
          "sources": [
            {
              "title": "Uradni list RS – ZTuj-2, član 36",
              "url": "https://pisrs.si/api/uradni-list/objava/u2025046.pdf#page=12"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Kako postupaš po odluci?",
                "markdown": "- Ako je zahtev odobren, prati uputstvo za uručenje nove kartice.\n- Ako je zahtev odbijen, odbačen ili obustavljen, proveri pouku o pravnom sredstvu. Rok za žalbu po članu 36 je 15 dana od uručenja odluke ili rešenja.",
                "type": "actions",
                "items": [
                  "Ako je zahtev odobren, prati uputstvo za uručenje nove kartice.",
                  "Ako je zahtev odbijen, odbačen ili obustavljen, proveri pouku o pravnom sredstvu. Rok za žalbu po članu 36 je 15 dana od uručenja odluke ili rešenja."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "1cfdcea7-3522-5b42-b7d1-3751548a03f9",
      "vrstni_red": 7,
      "naziv": {
        "sr": "Preuzmi novu boravišnu karticu"
      },
      "opis": {
        "sr": "## Kako dobijaš karticu?\n\n- Preuzmi je lično kod organa koji ju je izdao ili lično poštom, prema načinu koji si izabrao.\n- Ako je poslata poštom, preuzmi je u roku od 15 dana od prijema obaveštenja. Posle tog roka vraća se organu.\n- Na novoj kartici proveri ime i datum isteka.",
        "_meta": {
          "slug": "receive-renewed-permit",
          "summary": {
            "sr": "Kartica se uručuje na način koji si izabrao u polju 20."
          },
          "required": true,
          "sources": [
            {
              "title": "Infotujci – Obrazac 11/1 za izdavanje ili produženje",
              "url": "https://infotujci.si/wp-content/uploads/2026/06/11d3d-Dovoljenje-za-zacasno-prebivanje-zaradi-studija-44.-clen.pdf"
            },
            {
              "title": "Uradni list RS – ZTuj-2, član 36",
              "url": "https://pisrs.si/api/uradni-list/objava/u2025046.pdf#page=12"
            }
          ],
          "documents": [
            {
              "slug": "renewed-study-permit-card",
              "roles": [
                "dobijate"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Dobijaš je ako je zahtev za produženje odobren."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Kako dobijaš karticu?",
                "markdown": "- Preuzmi je lično kod organa koji ju je izdao ili lično poštom, prema načinu koji si izabrao.\n- Ako je poslata poštom, preuzmi je u roku od 15 dana od prijema obaveštenja. Posle tog roka vraća se organu.\n- Na novoj kartici proveri ime i datum isteka.",
                "type": "actions",
                "items": [
                  "Preuzmi je lično kod organa koji ju je izdao ili lično poštom, prema načinu koji si izabrao.",
                  "Ako je poslata poštom, preuzmi je u roku od 15 dana od prijema obaveštenja. Posle tog roka vraća se organu.",
                  "Na novoj kartici proveri ime i datum isteka."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "5a7b7c84-f00f-5b5d-b787-1ba38bdbf555",
      "vrstni_red": 8,
      "naziv": {
        "sr": "Proveri prijavu privremenog prebivališta"
      },
      "opis": {
        "sr": "## Šta proveravaš nakon uručenja?\n\n- Ako te prijavljuje studentski dom ili drugi pružalac smeštaja, proveri s njima ko obnavlja prijavu.\n- Za samostalnu prijavu prati postupak Prijava začasnega prebivališča.\n\n## Na koji rok obrati pažnju?\n\n- Ako je prijava važila na osnovu blagovremeno podnetog zahteva za produženje, ponovo prijavi adresu u roku od 8 dana od uručenja nove dozvole.",
        "_meta": {
          "slug": "check-temporary-address",
          "summary": {
            "sr": "Posle uručenja nove kartice proveri da li treba ponovo da prijaviš adresu."
          },
          "required": false,
          "sources": [
            {
              "title": "GOV.SI – Važenje i ponovna prijava privremenog prebivališta",
              "url": "https://www.gov.si/teme/prebivalisce/"
            },
            {
              "title": "eUprava – Vloga za prijavo začasnega prebivališča",
              "url": "https://e-uprava.gov.si/si/podrocja/vloge/vloga.html?id=6985&lang=si"
            }
          ],
          "documents": [
            {
              "slug": "right-to-reside-at-address",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Prilažeš kada samostalno prijavljuješ adresu i za tebe ne važi zakonski izuzetak."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Šta proveravaš nakon uručenja?",
                "markdown": "- Ako te prijavljuje studentski dom ili drugi pružalac smeštaja, proveri s njima ko obnavlja prijavu.\n- Za samostalnu prijavu prati postupak Prijava začasnega prebivališča.",
                "type": "actions",
                "items": [
                  "Ako te prijavljuje studentski dom ili drugi pružalac smeštaja, proveri s njima ko obnavlja prijavu.",
                  "Za samostalnu prijavu prati postupak Prijava začasnega prebivališča."
                ]
              },
              {
                "title": "Na koji rok obrati pažnju?",
                "markdown": "- Ako je prijava važila na osnovu blagovremeno podnetog zahteva za produženje, ponovo prijavi adresu u roku od 8 dana od uručenja nove dozvole.",
                "type": "deadline",
                "items": [
                  "Ako je prijava važila na osnovu blagovremeno podnetog zahteva za produženje, ponovo prijavi adresu u roku od 8 dana od uručenja nove dozvole."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "NON_EU"
    }
  ]
}'::jsonb;
    process_id uuid;
    step record;
    doc record;
    doc_id uuid;
    link jsonb;
    document_ids jsonb := '{}';
begin
    insert into public.postopki as p (koda, naziv, opis, vrstni_red, ciljna_skupina, drzava_koda, aktiven)
    values (content->>'koda', content->'naziv', content->'opis', (content->>'vrstni_red')::integer,
            content->>'ciljna_skupina', content->>'drzava_koda', true)
    on conflict (koda) do update
        set naziv = p.naziv || excluded.naziv, opis = p.opis || excluded.opis,
            vrstni_red = excluded.vrstni_red, ciljna_skupina = excluded.ciljna_skupina,
            drzava_koda = excluded.drzava_koda, aktiven = true
    returning id into process_id;

    -- Never mix an unrelated demo or a renamed step with an existing user's guide.
    if exists (
        select 1 from public.koraki k where k.postopek_id = process_id
        and not exists (select 1 from jsonb_array_elements(content->'steps') s
                        where (s->>'id')::uuid = k.id)
    ) then
        raise exception 'Unmanaged steps in %. Review existing data before importing.', content->>'koda';
    end if;

    -- Resolve old step-scoped UUIDs by slug. New documents have a shared, step-independent UUID.
    for doc in select key, value from jsonb_each(content->'documents')
    loop
        doc_id := coalesce(
            (select d.id from public.dokumenti d where d.podroben_opis#>>'{_meta,slug}' = doc.key),
            (doc.value->>'id')::uuid
        );
        document_ids := document_ids || jsonb_build_object(doc.key, doc_id);
    end loop;
    if exists (
        select 1 from public.postopek_dokumenti pd
        where pd.postopek_id = process_id
          and not exists (select 1 from jsonb_each_text(document_ids) item where item.value::uuid = pd.dokument_id)
    ) then
        raise exception 'Unmanaged documents in %. Review existing links before importing.', content->>'koda';
    end if;

    -- Clear positions first so checklist items can swap places without a uniqueness conflict.
    update public.postopek_dokumenti set polozaj_na_seznamu = null where postopek_id = process_id;
    for doc in select key, value from jsonb_each(content->'documents')
    loop
        doc_id := (document_ids->>doc.key)::uuid;
        insert into public.dokumenti as d
            (id, naziv, kratek_opis, podroben_opis, pristojna_ustanova, obrazec_url)
        values (doc_id, doc.value->'naziv', doc.value->'kratek_opis', doc.value->'podroben_opis',
                doc.value->'pristojna_ustanova', doc.value->>'obrazec_url')
        on conflict (id) do update
            set naziv = d.naziv || excluded.naziv, kratek_opis = d.kratek_opis || excluded.kratek_opis,
                podroben_opis = d.podroben_opis || excluded.podroben_opis,
                pristojna_ustanova = d.pristojna_ustanova || excluded.pristojna_ustanova,
                obrazec_url = excluded.obrazec_url
            where d.podroben_opis#>>'{_meta,slug}' = doc.key;
        if not found then
            raise exception 'Conflicting document ID for %', doc.key;
        end if;
        insert into public.postopek_dokumenti (postopek_id, dokument_id, polozaj_na_seznamu)
        values (process_id, doc_id, (doc.value->>'polozaj_na_seznamu')::smallint)
        on conflict (postopek_id, dokument_id) do update
            set polozaj_na_seznamu = excluded.polozaj_na_seznamu;
    end loop;

    for step in select * from jsonb_to_recordset(content->'steps')
        as data(id uuid, naziv jsonb, opis jsonb, vrstni_red integer, ciljna_skupina text)
    loop
        -- The validated opis contains localized Markdown and one metadata object.
        insert into public.koraki as k (id, postopek_id, naziv, opis, podroben_opis, vrstni_red, ciljna_skupina)
        values (step.id, process_id, step.naziv, step.opis, step.opis - '_meta', step.vrstni_red, step.ciljna_skupina)
        on conflict (id) do update
            set naziv = k.naziv || excluded.naziv,
                -- A shallow merge would lose summaries and sections in languages omitted by this import.
                opis = k.opis || excluded.opis || jsonb_build_object('_meta',
                    coalesce(k.opis->'_meta', '{}') || (excluded.opis->'_meta') || jsonb_build_object(
                        'summary', coalesce(k.opis#>'{_meta,summary}', '{}') || (excluded.opis#>'{_meta,summary}'),
                        'sections', coalesce(k.opis#>'{_meta,sections}', '{}') || (excluded.opis#>'{_meta,sections}')
                    )),
                podroben_opis = k.podroben_opis || excluded.podroben_opis,
                vrstni_red = excluded.vrstni_red, ciljna_skupina = excluded.ciljna_skupina
            where k.postopek_id = process_id;
        if not found then
            raise exception 'Step % belongs to another process', step.id;
        end if;

        -- Replace only this step's role links, including placeholder roles from the catalog migration.
        delete from public.korak_dokumenti where postopek_id = process_id and korak_id = step.id;
        for link in select value from jsonb_array_elements(step.opis#>'{_meta,documents}')
        loop
            insert into public.korak_dokumenti (postopek_id, korak_id, dokument_id, vloga, obvezen)
            select process_id, step.id, (document_ids->>(link->>'slug'))::uuid, role, link->>'requirement' = 'required'
            from jsonb_array_elements_text(link->'roles') as roles(role);
        end loop;
    end loop;
end
$import$;

-- Guide: davcna_stevilka
-- Imports one validated guide atomically. Generated seed data comes from process.json and Markdown.
-- Used by the AuslenderSI Python importer and local Supabase initialization.
do $import$
declare
    content jsonb := '{
  "koda": "davcna_stevilka",
  "ciljna_skupina": "ALL",
  "drzava_koda": null,
  "documents": {
    "tax-number-form-dr-02": {
      "id": "3a32ecba-ff9b-5775-a304-a7cb3fea5722",
      "naziv": {
        "sr": "Obrazac DR-02 – prijava za upis u poreski registar"
      },
      "kratek_opis": {
        "sr": "Preuzmi zvanični obrazac DR-02, popuni ga i potpiši."
      },
      "podroben_opis": {
        "sr": "Obrazac možeš preuzeti preko eDavki ili dobiti u finansijskoj ispostavi. Pri prvom upisu polje Davčna številka popunjava FURS.",
        "_meta": {
          "slug": "tax-number-form-dr-02",
          "type": "obrazac"
        }
      },
      "pristojna_ustanova": {
        "sr": "Finančna uprava Republike Slovenije (FURS)"
      },
      "obrazec_url": "https://edavki.durs.si/OpenPortal/Dokumenti/dr_02.i.sl.pdf",
      "polozaj_na_seznamu": 1
    },
    "passport": {
      "id": "3a80059b-4c17-5be4-b9e4-cfdba6774d6d",
      "naziv": {
        "sr": "Važeći pasoš"
      },
      "kratek_opis": {
        "sr": "Pripremi važeći pasoš."
      },
      "podroben_opis": {
        "sr": "Ako ti treba novi pasoš, obrati se nadležnom organu svoje države. Način predaje i posebne uslove važenja proveri u uputstvu za korak.",
        "_meta": {
          "slug": "passport",
          "type": "licni_dokument"
        }
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje pasoša"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 2
    },
    "national-identity-card": {
      "id": "4971891d-f595-50ea-b39c-5dace08e7a63",
      "naziv": {
        "sr": "Lična karta"
      },
      "kratek_opis": {
        "sr": "Ličnom kartom možeš da dokažeš identitet."
      },
      "podroben_opis": {
        "sr": "Ličnu kartu izdaje nadležni organ države koja ti izdaje dokument.",
        "_meta": {
          "slug": "national-identity-card",
          "type": "licni_dokument"
        }
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje lične karte"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 3
    },
    "tax-number-power-of-attorney": {
      "id": "786fe38d-73f5-5a5a-a7af-5ca9873cec14",
      "naziv": {
        "sr": "Punomoćje za podnošenje DR-02"
      },
      "kratek_opis": {
        "sr": "Ovlasti osobu koja predaje prijavu u tvoje ime."
      },
      "podroben_opis": {
        "sr": "U punomoćju navedi koga ovlašćuješ i da ovlašćenje obuhvata podnošenje prijave za dodelu poreskog broja.",
        "_meta": {
          "slug": "tax-number-power-of-attorney",
          "type": "ostalo"
        }
      },
      "pristojna_ustanova": {
        "sr": "Podnosilac prijave"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 4
    },
    "study-admission": {
      "id": "00562d55-4fc6-538d-b842-54352189c8f0",
      "naziv": {
        "sr": "Potvrda o upisu ili odgovarajući dokaz o prijemu"
      },
      "kratek_opis": {
        "sr": "Od ustanove traži potrdilo o vpisu ili drugi dokaz o prijemu koji odgovara tvom programu."
      },
      "podroben_opis": {
        "sr": "Za redovne studije obrati se studentskoj službi ustanove. Za razmenu ili obuku traži dokaz od ustanove ili organizacije koja vodi program. U odgovarajućim slučajevima potvrdu može izdati nadležni državni organ ili davalac stipendije.",
        "_meta": {
          "slug": "study-admission",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Obrazovna ustanova ili drugi nadležni izdavalac za tvoj program"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 5
    },
    "foreign-tax-residency-certificate": {
      "id": "49348889-493a-5b67-bc74-b518a73a67be",
      "naziv": {
        "sr": "Potvrda o stranoj poreskoj rezidentnosti"
      },
      "kratek_opis": {
        "sr": "Zatraži potvrdu države u kojoj si poreski rezident."
      },
      "podroben_opis": {
        "sr": "Obrati se nadležnom organu države poreske rezidentnosti za potvrdu o svom statusu.",
        "_meta": {
          "slug": "foreign-tax-residency-certificate",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Nadležni organ države poreske rezidentnosti"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 6
    },
    "foreign-tax-id-evidence": {
      "id": "e0ade16c-7ed4-5662-856e-6a51d5730560",
      "naziv": {
        "sr": "Dokaz o poreskom broju u državi rezidentnosti"
      },
      "kratek_opis": {
        "sr": "Pripremi ispravu na kojoj je vidljiv tvoj poreski identifikacioni broj."
      },
      "podroben_opis": {
        "sr": "Koristi dokument na kojem je naveden identifikacioni broj koji koristiš za poreske svrhe. Ako nemaš dokument, obrati se nadležnom organu u državi poreske rezidentnosti.",
        "_meta": {
          "slug": "foreign-tax-id-evidence",
          "type": "ostalo"
        }
      },
      "pristojna_ustanova": {
        "sr": "Nadležni organ države poreske rezidentnosti"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 7
    },
    "temporary-address-registration-certificate": {
      "id": "3cce36db-31f0-5bd6-8c5e-84aadb0f54ce",
      "naziv": {
        "sr": "Potvrda o prijavi ili odjavi privremenog prebivališta"
      },
      "kratek_opis": {
        "sr": "Pripremi potvrdu koja dokazuje prijavu ili odjavu privremene adrese."
      },
      "podroben_opis": {
        "sr": "Potvrdu zatraži od organa koji je evidentirao prijavu ili odjavu privremenog prebivališta.",
        "_meta": {
          "slug": "temporary-address-registration-certificate",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Organ nadležan za evidenciju privremenog prebivališta"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 8
    },
    "slovenian-tax-number-certificate": {
      "id": "be1abfd7-4194-5d40-8932-b1041d1b4f8c",
      "naziv": {
        "sr": "Potrdilo o dodeljeni davčni številki"
      },
      "kratek_opis": {
        "sr": "Potvrda FURS-a na kojoj se nalazi dodeljeni slovenački poreski broj."
      },
      "podroben_opis": {
        "sr": "Potvrda se po pravilu dostavlja poštom. Proveri lične podatke i sačuvaj potvrdu.",
        "_meta": {
          "slug": "slovenian-tax-number-certificate",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Finančna uprava Republike Slovenije (FURS)"
      },
      "obrazec_url": null
    }
  },
  "naziv": {
    "sr": "Dobijanje slovenačkog poreskog broja"
  },
  "opis": {
    "sr": "Proveri da li ti je davčna številka već dodeljena i saznaj kako da podneseš DR-02 za prvi upis u poreski registar.",
    "_meta": {
      "target": "ALL",
      "status": "published"
    }
  },
  "vrstni_red": 2,
  "steps": [
    {
      "id": "8146d9b8-760b-564b-b931-34e1a0f1492d",
      "vrstni_red": 1,
      "naziv": {
        "sr": "Proveri da li ti treba prvi upis"
      },
      "opis": {
        "sr": "## Šta prvo proveravaš?\n\n- Ako već imaš slovenačku davčnu številku, koristi isti broj. Ako ga ne znaš, obrati se FURS-u.\n- Ako imaš prijavljeno prebivalište u Sloveniji, FURS vrši upis po službenoj dužnosti.\n- Bez prijavljenog prebivališta, predaj DR-02 ako ti treba prvi upis. Navedi stvarni razlog.\n\n## Na koji rok da paziš?\n\n- Ako nemaš prijavljeno prebivalište, prijavi se pre prve isplate oporezivog prihoda ili pre prvog sticanja oporezive imovine.\n- Ako FURS traži dopunu za službeni upis, dostavi je u roku od 8 dana od prijema poziva.",
        "_meta": {
          "slug": "check-tax-registration",
          "summary": {
            "sr": "Proveri imaš li slovenački poreski broj i da li treba da predaš DR-02."
          },
          "required": true,
          "sources": [
            {
              "title": "FURS – Pridobitev davčne številke za tujca",
              "url": "https://www.fu.gov.si/zivljenjski_dogodki_prebivalci/pridobitev_davcne_stevilke_za_tujca/"
            },
            {
              "title": "FURS – Sem tuj študent in opravljam študentsko delo v Sloveniji",
              "url": "https://www.fu.gov.si/zivljenjski_dogodki_prebivalci/sem_tuj_student_in_opravljam_studentsko_delo_v_sloveniji/"
            },
            {
              "title": "PISRS – Zakon o finančni upravi (ZFU), čl. 51",
              "url": "https://pisrs.si/api/datoteke/integracije/416573011#page=25"
            },
            {
              "title": "eDavki – Navodilo za izpolnjevanje obrazca DR-02",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/dr_02.n.sl.pdf"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Šta prvo proveravaš?",
                "markdown": "- Ako već imaš slovenačku davčnu številku, koristi isti broj. Ako ga ne znaš, obrati se FURS-u.\n- Ako imaš prijavljeno prebivalište u Sloveniji, FURS vrši upis po službenoj dužnosti.\n- Bez prijavljenog prebivališta, predaj DR-02 ako ti treba prvi upis. Navedi stvarni razlog.",
                "type": "actions",
                "items": [
                  "Ako već imaš slovenačku davčnu številku, koristi isti broj. Ako ga ne znaš, obrati se FURS-u.",
                  "Ako imaš prijavljeno prebivalište u Sloveniji, FURS vrši upis po službenoj dužnosti.",
                  "Bez prijavljenog prebivališta, predaj DR-02 ako ti treba prvi upis. Navedi stvarni razlog."
                ]
              },
              {
                "title": "Na koji rok da paziš?",
                "markdown": "- Ako nemaš prijavljeno prebivalište, prijavi se pre prve isplate oporezivog prihoda ili pre prvog sticanja oporezive imovine.\n- Ako FURS traži dopunu za službeni upis, dostavi je u roku od 8 dana od prijema poziva.",
                "type": "deadline",
                "items": [
                  "Ako nemaš prijavljeno prebivalište, prijavi se pre prve isplate oporezivog prihoda ili pre prvog sticanja oporezive imovine.",
                  "Ako FURS traži dopunu za službeni upis, dostavi je u roku od 8 dana od prijema poziva."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "a348c599-bd16-5b51-98c6-e476bf2fed8d",
      "vrstni_red": 2,
      "naziv": {
        "sr": "Popuni DR-02 i pripremi priloge"
      },
      "opis": {
        "sr": "## Šta treba da uradiš?\n\n- Preuzmi DR-02 iz checkliste i popuni ga čitljivo, velikim štampanim slovima.\n- Upiši lične podatke, stalnu adresu i podatke o poreskoj rezidentnosti.\n- Ako nemaš prijavljeno prebivalište u Sloveniji, navedi razlog u rubrici Razlog vpisa.\n- Potpiši obrazac i pripremi jednu važeću identifikacionu ispravu i dokaze za podatke koje prijavljuješ.\n- Ako si državljanin EU, možeš da pripremiš ličnu kartu ili pasoš. Ako si iz zemlje van EU, pripremi pasoš ili prethodno proveri kod FURS-a da li prihvata ličnu kartu koju imaš.\n\n## Na šta da obratiš pažnju?\n\n- Pri prvom upisu ostavi polje Davčna številka prazno.\n- Ako zahtev predaje punomoćnik, pripremi i punomoćje.",
        "_meta": {
          "slug": "prepare-dr-02",
          "summary": {
            "sr": "Popuni prijavu i pripremi jednu identifikacionu ispravu i dokaze za podatke koje prijavljuješ."
          },
          "required": true,
          "sources": [
            {
              "title": "eDavki – Obrazec DR-02",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/dr_02.i.sl.pdf"
            },
            {
              "title": "eDavki – Navodilo za izpolnjevanje obrazca DR-02",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/dr_02.n.sl.pdf"
            },
            {
              "title": "FURS – Pridobitev davčne številke za tujca",
              "url": "https://www.fu.gov.si/zivljenjski_dogodki_prebivalci/pridobitev_davcne_stevilke_za_tujca/"
            }
          ],
          "documents": [
            {
              "slug": "tax-number-form-dr-02",
              "roles": [
                "potreban",
                "za_preuzimanje"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "passport",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ako za identifikaciju koristiš pasoš, dovoljan je pasoš. Ponesi original za ličnu predaju ili pripremi kopiju za poštu ili punomoćnika."
              }
            },
            {
              "slug": "national-identity-card",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ako si državljanin EU, možeš koristiti važeću ličnu kartu. Ako si iz zemlje van EU, proveri kod FURS-a da li prihvata tvoju ličnu kartu. Ponesi original za ličnu predaju ili pripremi kopiju za poštu ili punomoćnika."
              }
            },
            {
              "slug": "tax-number-power-of-attorney",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako punomoćnik podnosi prijavu u tvoje ime."
              }
            },
            {
              "slug": "study-admission",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ako prijavljuješ status studenta ili učenika i FURS ne može službeno da pribavi podatak, priloži potvrdu koja dokazuje taj status."
              }
            },
            {
              "slug": "foreign-tax-residency-certificate",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako prijavljuješ stranu poresku rezidentnost koju FURS ne može službeno da utvrdi."
              }
            },
            {
              "slug": "foreign-tax-id-evidence",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako prijavljuješ broj iz države poreske rezidentnosti i FURS ne može službeno da pribavi podatak."
              }
            },
            {
              "slug": "temporary-address-registration-certificate",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako prijavljuješ podatak o privremenom prebivalištu koji FURS ne može da pribavi službeno."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Šta treba da uradiš?",
                "markdown": "- Preuzmi DR-02 iz checkliste i popuni ga čitljivo, velikim štampanim slovima.\n- Upiši lične podatke, stalnu adresu i podatke o poreskoj rezidentnosti.\n- Ako nemaš prijavljeno prebivalište u Sloveniji, navedi razlog u rubrici Razlog vpisa.\n- Potpiši obrazac i pripremi jednu važeću identifikacionu ispravu i dokaze za podatke koje prijavljuješ.\n- Ako si državljanin EU, možeš da pripremiš ličnu kartu ili pasoš. Ako si iz zemlje van EU, pripremi pasoš ili prethodno proveri kod FURS-a da li prihvata ličnu kartu koju imaš.",
                "type": "actions",
                "items": [
                  "Preuzmi DR-02 iz checkliste i popuni ga čitljivo, velikim štampanim slovima.",
                  "Upiši lične podatke, stalnu adresu i podatke o poreskoj rezidentnosti.",
                  "Ako nemaš prijavljeno prebivalište u Sloveniji, navedi razlog u rubrici Razlog vpisa.",
                  "Potpiši obrazac i pripremi jednu važeću identifikacionu ispravu i dokaze za podatke koje prijavljuješ.",
                  "Ako si državljanin EU, možeš da pripremiš ličnu kartu ili pasoš. Ako si iz zemlje van EU, pripremi pasoš ili prethodno proveri kod FURS-a da li prihvata ličnu kartu koju imaš."
                ]
              },
              {
                "title": "Na šta da obratiš pažnju?",
                "markdown": "- Pri prvom upisu ostavi polje Davčna številka prazno.\n- Ako zahtev predaje punomoćnik, pripremi i punomoćje.",
                "type": "warning",
                "items": [
                  "Pri prvom upisu ostavi polje Davčna številka prazno.",
                  "Ako zahtev predaje punomoćnik, pripremi i punomoćje."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "bd423ee2-fd2c-5933-a300-f4438f6e42ef",
      "vrstni_red": 3,
      "naziv": {
        "sr": "Predaj prijavu FURS-u"
      },
      "opis": {
        "sr": "## Kako predaješ DR-02?\n\n- Lično: ponesi potpisan DR-02, original identifikacione isprave koju si pripremio u prethodnom koraku i priloge.\n- Poštom: pošalji potpisan DR-02, kopiju identifikacione isprave i priloge.\n- Preko punomoćnika: daj mu DR-02, punomoćje, kopiju svoje isprave i priloge.\n\n## Gde predaješ zahtev?\n\n- Izaberi finansijsku ispostavu FURS-a, osim Generalni finančni urad i Posebni finančni urad.\n\n## Koliko košta?\n\n- Za prijavu se ne plaća upravna taksa.",
        "_meta": {
          "slug": "submit-dr-02",
          "summary": {
            "sr": "Predaj DR-02 i priloge lično, poštom ili preko punomoćnika."
          },
          "required": true,
          "sources": [
            {
              "title": "FURS – Pridobitev davčne številke za tujca",
              "url": "https://www.fu.gov.si/zivljenjski_dogodki_prebivalci/pridobitev_davcne_stevilke_za_tujca/"
            },
            {
              "title": "FURS – Finančni uradi",
              "url": "https://www.fu.gov.si/kontakti/kontaktni_center_furs/#c6535"
            },
            {
              "title": "eDavki – Načini predaje i taksa za DR-02",
              "url": "https://edavki.durs.si/EdavkiPortal/OpenPortal/CommonPages/Opdynp/PageD.aspx?category=davcni_register_fo"
            },
            {
              "title": "eDavki – Navodilo za izpolnjevanje obrazca DR-02",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/dr_02.n.sl.pdf"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Kako predaješ DR-02?",
                "markdown": "- Lično: ponesi potpisan DR-02, original identifikacione isprave koju si pripremio u prethodnom koraku i priloge.\n- Poštom: pošalji potpisan DR-02, kopiju identifikacione isprave i priloge.\n- Preko punomoćnika: daj mu DR-02, punomoćje, kopiju svoje isprave i priloge.",
                "type": "actions",
                "items": [
                  "Lično: ponesi potpisan DR-02, original identifikacione isprave koju si pripremio u prethodnom koraku i priloge.",
                  "Poštom: pošalji potpisan DR-02, kopiju identifikacione isprave i priloge.",
                  "Preko punomoćnika: daj mu DR-02, punomoćje, kopiju svoje isprave i priloge."
                ]
              },
              {
                "title": "Gde predaješ zahtev?",
                "markdown": "- Izaberi finansijsku ispostavu FURS-a, osim Generalni finančni urad i Posebni finančni urad.",
                "type": "location",
                "items": [
                  "Izaberi finansijsku ispostavu FURS-a, osim Generalni finančni urad i Posebni finančni urad."
                ]
              },
              {
                "title": "Koliko košta?",
                "markdown": "- Za prijavu se ne plaća upravna taksa.",
                "type": "fees",
                "items": [
                  "Za prijavu se ne plaća upravna taksa."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "f83211e3-bd72-5909-a3c0-6930e609f082",
      "vrstni_red": 4,
      "naziv": {
        "sr": "Primi potvrdu o poreskom broju"
      },
      "opis": {
        "sr": "## Šta treba da uradiš?\n\n- Prati poštu. Ako FURS zatraži dopunu, odgovori prema uputstvu iz poziva.\n- Proveri podatke na potvrdi Potrdilo o dodeljeni davčni številki i sačuvaj je.\n\n## Kada stiže potvrda?\n\n- U roku od 8 dana od prijema potpune prijave, po pravilu poštom.\n- Promene koje FURS ne pribavlja službeno prijavi u roku od 8 dana od nastanka.",
        "_meta": {
          "slug": "receive-tax-number",
          "summary": {
            "sr": "Prati poštu i sačuvaj potvrdu FURS-a sa dodeljenim brojem."
          },
          "required": true,
          "sources": [
            {
              "title": "FURS – Pridobitev davčne številke za tujca",
              "url": "https://www.fu.gov.si/zivljenjski_dogodki_prebivalci/pridobitev_davcne_stevilke_za_tujca/"
            },
            {
              "title": "PISRS – Pravilnik o vodenju in vzdrževanju davčnega registra, čl. 12 i 13",
              "url": "https://pisrs.si/api/datoteke/integracije/351887951#page=4"
            },
            {
              "title": "eDavki – Prijava promena u poreskom registru",
              "url": "https://edavki.durs.si/EdavkiPortal/OpenPortal/CommonPages/Opdynp/PageD.aspx?category=davcni_register_fo"
            }
          ],
          "documents": [
            {
              "slug": "slovenian-tax-number-certificate",
              "roles": [
                "dobijate"
              ],
              "requirement": "required",
              "condition": null
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Šta treba da uradiš?",
                "markdown": "- Prati poštu. Ako FURS zatraži dopunu, odgovori prema uputstvu iz poziva.\n- Proveri podatke na potvrdi Potrdilo o dodeljeni davčni številki i sačuvaj je.",
                "type": "actions",
                "items": [
                  "Prati poštu. Ako FURS zatraži dopunu, odgovori prema uputstvu iz poziva.",
                  "Proveri podatke na potvrdi Potrdilo o dodeljeni davčni številki i sačuvaj je."
                ]
              },
              {
                "title": "Kada stiže potvrda?",
                "markdown": "- U roku od 8 dana od prijema potpune prijave, po pravilu poštom.\n- Promene koje FURS ne pribavlja službeno prijavi u roku od 8 dana od nastanka.",
                "type": "deadline",
                "items": [
                  "U roku od 8 dana od prijema potpune prijave, po pravilu poštom.",
                  "Promene koje FURS ne pribavlja službeno prijavi u roku od 8 dana od nastanka."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "ALL"
    }
  ]
}'::jsonb;
    process_id uuid;
    step record;
    doc record;
    doc_id uuid;
    link jsonb;
    document_ids jsonb := '{}';
begin
    insert into public.postopki as p (koda, naziv, opis, vrstni_red, ciljna_skupina, drzava_koda, aktiven)
    values (content->>'koda', content->'naziv', content->'opis', (content->>'vrstni_red')::integer,
            content->>'ciljna_skupina', content->>'drzava_koda', true)
    on conflict (koda) do update
        set naziv = p.naziv || excluded.naziv, opis = p.opis || excluded.opis,
            vrstni_red = excluded.vrstni_red, ciljna_skupina = excluded.ciljna_skupina,
            drzava_koda = excluded.drzava_koda, aktiven = true
    returning id into process_id;

    -- Never mix an unrelated demo or a renamed step with an existing user's guide.
    if exists (
        select 1 from public.koraki k where k.postopek_id = process_id
        and not exists (select 1 from jsonb_array_elements(content->'steps') s
                        where (s->>'id')::uuid = k.id)
    ) then
        raise exception 'Unmanaged steps in %. Review existing data before importing.', content->>'koda';
    end if;

    -- Resolve old step-scoped UUIDs by slug. New documents have a shared, step-independent UUID.
    for doc in select key, value from jsonb_each(content->'documents')
    loop
        doc_id := coalesce(
            (select d.id from public.dokumenti d where d.podroben_opis#>>'{_meta,slug}' = doc.key),
            (doc.value->>'id')::uuid
        );
        document_ids := document_ids || jsonb_build_object(doc.key, doc_id);
    end loop;
    if exists (
        select 1 from public.postopek_dokumenti pd
        where pd.postopek_id = process_id
          and not exists (select 1 from jsonb_each_text(document_ids) item where item.value::uuid = pd.dokument_id)
    ) then
        raise exception 'Unmanaged documents in %. Review existing links before importing.', content->>'koda';
    end if;

    -- Clear positions first so checklist items can swap places without a uniqueness conflict.
    update public.postopek_dokumenti set polozaj_na_seznamu = null where postopek_id = process_id;
    for doc in select key, value from jsonb_each(content->'documents')
    loop
        doc_id := (document_ids->>doc.key)::uuid;
        insert into public.dokumenti as d
            (id, naziv, kratek_opis, podroben_opis, pristojna_ustanova, obrazec_url)
        values (doc_id, doc.value->'naziv', doc.value->'kratek_opis', doc.value->'podroben_opis',
                doc.value->'pristojna_ustanova', doc.value->>'obrazec_url')
        on conflict (id) do update
            set naziv = d.naziv || excluded.naziv, kratek_opis = d.kratek_opis || excluded.kratek_opis,
                podroben_opis = d.podroben_opis || excluded.podroben_opis,
                pristojna_ustanova = d.pristojna_ustanova || excluded.pristojna_ustanova,
                obrazec_url = excluded.obrazec_url
            where d.podroben_opis#>>'{_meta,slug}' = doc.key;
        if not found then
            raise exception 'Conflicting document ID for %', doc.key;
        end if;
        insert into public.postopek_dokumenti (postopek_id, dokument_id, polozaj_na_seznamu)
        values (process_id, doc_id, (doc.value->>'polozaj_na_seznamu')::smallint)
        on conflict (postopek_id, dokument_id) do update
            set polozaj_na_seznamu = excluded.polozaj_na_seznamu;
    end loop;

    for step in select * from jsonb_to_recordset(content->'steps')
        as data(id uuid, naziv jsonb, opis jsonb, vrstni_red integer, ciljna_skupina text)
    loop
        -- The validated opis contains localized Markdown and one metadata object.
        insert into public.koraki as k (id, postopek_id, naziv, opis, podroben_opis, vrstni_red, ciljna_skupina)
        values (step.id, process_id, step.naziv, step.opis, step.opis - '_meta', step.vrstni_red, step.ciljna_skupina)
        on conflict (id) do update
            set naziv = k.naziv || excluded.naziv,
                -- A shallow merge would lose summaries and sections in languages omitted by this import.
                opis = k.opis || excluded.opis || jsonb_build_object('_meta',
                    coalesce(k.opis->'_meta', '{}') || (excluded.opis->'_meta') || jsonb_build_object(
                        'summary', coalesce(k.opis#>'{_meta,summary}', '{}') || (excluded.opis#>'{_meta,summary}'),
                        'sections', coalesce(k.opis#>'{_meta,sections}', '{}') || (excluded.opis#>'{_meta,sections}')
                    )),
                podroben_opis = k.podroben_opis || excluded.podroben_opis,
                vrstni_red = excluded.vrstni_red, ciljna_skupina = excluded.ciljna_skupina
            where k.postopek_id = process_id;
        if not found then
            raise exception 'Step % belongs to another process', step.id;
        end if;

        -- Replace only this step's role links, including placeholder roles from the catalog migration.
        delete from public.korak_dokumenti where postopek_id = process_id and korak_id = step.id;
        for link in select value from jsonb_array_elements(step.opis#>'{_meta,documents}')
        loop
            insert into public.korak_dokumenti (postopek_id, korak_id, dokument_id, vloga, obvezen)
            select process_id, step.id, (document_ids->>(link->>'slug'))::uuid, role, link->>'requirement' = 'required'
            from jsonb_array_elements_text(link->'roles') as roles(role);
        end loop;
    end loop;
end
$import$;

-- Guide: prijava_zacasnega_prebivalisca
-- Imports one validated guide atomically. Generated seed data comes from process.json and Markdown.
-- Used by the AuslenderSI Python importer and local Supabase initialization.
do $import$
declare
    content jsonb := '{
  "koda": "prijava_zacasnega_prebivalisca",
  "ciljna_skupina": "ALL",
  "drzava_koda": null,
  "documents": {
    "right-to-reside-at-address": {
      "id": "8c533c0a-1f50-5038-8599-cc9d06316000",
      "naziv": {
        "sr": "Dokaz o pravu stanovanja na adresi"
      },
      "kratek_opis": {
        "sr": "Pripremi dokaz da imaš pravo da boraviš na adresi koju prijavljuješ."
      },
      "podroben_opis": {
        "sr": "Primeri su ugovor o zakupu ili podzakupu i saglasnost vlasnika. U zavisnosti od smeštaja, traži odgovarajući dokaz od vlasnika ili pružaoca smeštaja.",
        "_meta": {
          "slug": "right-to-reside-at-address",
          "type": "ostalo"
        }
      },
      "pristojna_ustanova": {
        "sr": "Vlasnik ili pružalac smeštaja, prema vrsti dokaza"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 1
    },
    "passport": {
      "id": "3a80059b-4c17-5be4-b9e4-cfdba6774d6d",
      "naziv": {
        "sr": "Važeći pasoš"
      },
      "kratek_opis": {
        "sr": "Pripremi važeći pasoš."
      },
      "podroben_opis": {
        "sr": "Ako ti treba novi pasoš, obrati se nadležnom organu svoje države. Način predaje i posebne uslove važenja proveri u uputstvu za korak.",
        "_meta": {
          "slug": "passport",
          "type": "licni_dokument"
        }
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje pasoša"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 2
    },
    "national-identity-card": {
      "id": "4971891d-f595-50ea-b39c-5dace08e7a63",
      "naziv": {
        "sr": "Lična karta"
      },
      "kratek_opis": {
        "sr": "Ličnom kartom možeš da dokažeš identitet."
      },
      "podroben_opis": {
        "sr": "Ličnu kartu izdaje nadležni organ države koja ti izdaje dokument.",
        "_meta": {
          "slug": "national-identity-card",
          "type": "licni_dokument"
        }
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje lične karte"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 3
    },
    "temporary-address-power-of-attorney": {
      "id": "63ccb865-aad8-57db-9a94-1d545ab00013",
      "naziv": {
        "sr": "Pisano punomoćje za prijavu adrese"
      },
      "kratek_opis": {
        "sr": "Potrebno ako ovlastiš drugu osobu da prijavi tvoju adresu."
      },
      "podroben_opis": {
        "sr": "Daj potpisano punomoćje osobi koja podnosi prijavu u tvoje ime. Ona ga prilaže uz prijavu.",
        "_meta": {
          "slug": "temporary-address-power-of-attorney",
          "type": "ostalo"
        }
      },
      "pristojna_ustanova": {
        "sr": "Osoba koja daje punomoćje"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 4
    },
    "temporary-address-registration-form": {
      "id": "957d8419-76e7-5d13-ba66-9e810cbc6a24",
      "naziv": {
        "sr": "Vloga za prijavo začasnega prebivališča (DOCX)"
      },
      "kratek_opis": {
        "sr": "Opcioni obrazac za prijavu privremene adrese."
      },
      "podroben_opis": {
        "sr": "U delu NASLOV PRIJAVE upiši opštinu (Občina), naselje, ulicu, kućni broj (Hišna številka) i broj stana (Številka stanovanja) ako postoji. U Kontaktni podatki navedi kontakt za dopunu. Odeljak 1.A služi za prijavu druge osobe ili maloletnog deteta.",
        "_meta": {
          "slug": "temporary-address-registration-form",
          "type": "obrazac"
        }
      },
      "pristojna_ustanova": {
        "sr": "eUprava"
      },
      "obrazec_url": "https://e-uprava.gov.si/.download/vloge/datoteka?file=22114"
    },
    "temporary-address-registration-certificate": {
      "id": "3cce36db-31f0-5bd6-8c5e-84aadb0f54ce",
      "naziv": {
        "sr": "Potvrda o prijavi ili odjavi privremenog prebivališta"
      },
      "kratek_opis": {
        "sr": "Pripremi potvrdu koja dokazuje prijavu ili odjavu privremene adrese."
      },
      "podroben_opis": {
        "sr": "Potvrdu zatraži od organa koji je evidentirao prijavu ili odjavu privremenog prebivališta.",
        "_meta": {
          "slug": "temporary-address-registration-certificate",
          "type": "potvrda"
        }
      },
      "pristojna_ustanova": {
        "sr": "Organ nadležan za evidenciju privremenog prebivališta"
      },
      "obrazec_url": null
    }
  },
  "naziv": {
    "sr": "Prijava privremenog prebivališta u Sloveniji",
    "sl": "Prijava začasnega prebivališča",
    "en": "Registering a temporary address in Slovenia"
  },
  "opis": {
    "sr": "Proveri ko prijavljuje tvoju adresu, koje dokaze pripremaš i kada ističe rok za prijavu.",
    "_meta": {
      "target": "ALL",
      "status": "published"
    }
  },
  "vrstni_red": 3,
  "steps": [
    {
      "id": "31c6063f-b648-5d8e-982d-b519dd1ba4ac",
      "vrstni_red": 1,
      "naziv": {
        "sr": "Proveri ko prijavljuje adresu"
      },
      "opis": {
        "sr": "## Ko podnosi prijavu?\n\n- Ovaj vodič je za studente sa dozvolom za privremeni boravak, potvrdom o prijavi boravka ili dugoročnom vizom.\n- Ako u studentskom domu boraviš duže od 7 dana, proveri sa upravom doma da li je podnela prijavu.\n- U privatnom stanu obično prijavljuješ adresu sam, osim ako je za to zadužen registrovani pružalac smeštaja.\n\n## Od kada teče rok?\n\n- Ako već imaš dokument o boravku, rok je 8 dana od useljenja.\n- Ako već živiš na adresi, rok je 8 dana od uručenja dokumenta.\n- Ako te smeštaj vodi kao gosta, obavesti ga o uručenju dokumenta u roku od 3 dana.",
        "_meta": {
          "slug": "check-registration-duty",
          "summary": {
            "sr": "Rok zavisi od datuma useljenja i od toga kada ti je uručen dokument o boravku."
          },
          "required": true,
          "sources": [
            {
              "title": "GOV.SI – Prebivališče",
              "url": "https://www.gov.si/teme/prebivalisce/"
            },
            {
              "title": "eUprava – Prijava, odjava začasnega prebivališča",
              "url": "https://e-uprava.gov.si/si/podrocja/osebni-dokumenti-potrdila-selitev/selitev-prijava-odjava-prebivalisca/prijava-odjava-zacasnega-prebivalisca-zacasnega-naslova-v-tujini.html?lang=si"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Ko podnosi prijavu?",
                "markdown": "- Ovaj vodič je za studente sa dozvolom za privremeni boravak, potvrdom o prijavi boravka ili dugoročnom vizom.\n- Ako u studentskom domu boraviš duže od 7 dana, proveri sa upravom doma da li je podnela prijavu.\n- U privatnom stanu obično prijavljuješ adresu sam, osim ako je za to zadužen registrovani pružalac smeštaja.",
                "type": "eligibility",
                "items": [
                  "Ovaj vodič je za studente sa dozvolom za privremeni boravak, potvrdom o prijavi boravka ili dugoročnom vizom.",
                  "Ako u studentskom domu boraviš duže od 7 dana, proveri sa upravom doma da li je podnela prijavu.",
                  "U privatnom stanu obično prijavljuješ adresu sam, osim ako je za to zadužen registrovani pružalac smeštaja."
                ]
              },
              {
                "title": "Od kada teče rok?",
                "markdown": "- Ako već imaš dokument o boravku, rok je 8 dana od useljenja.\n- Ako već živiš na adresi, rok je 8 dana od uručenja dokumenta.\n- Ako te smeštaj vodi kao gosta, obavesti ga o uručenju dokumenta u roku od 3 dana.",
                "type": "deadline",
                "items": [
                  "Ako već imaš dokument o boravku, rok je 8 dana od useljenja.",
                  "Ako već živiš na adresi, rok je 8 dana od uručenja dokumenta.",
                  "Ako te smeštaj vodi kao gosta, obavesti ga o uručenju dokumenta u roku od 3 dana."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "83bdf46f-99ff-5c86-a512-c118c0317b9e",
      "vrstni_red": 2,
      "naziv": {
        "sr": "Pripremi dokaz o pravu stanovanja"
      },
      "opis": {
        "sr": "## Ako prijavljuješ adresu sam\n\n- Pripremi jedan dokaz, na primer ugovor o zakupu ili podzakupu, ili saglasnost vlasnika ili jednog suvlasnika.\n- Ako te roditelji i nakon punoletstva moraju izdržavati i prijavljuješ se na njihovoj adresi, ovaj dokaz se ne traži.\n- Ako druga osoba prijavljuje adresu u tvoje ime, daj joj pisano punomoćje.\n\n## Ako te prijavljuje dom\n\n- Pokaži jednu važeću identifikacionu ispravu.\n- Ako si državljanin EU, možeš pokazati ličnu kartu. Ako si iz zemlje van EU, pripremi pasoš ili proveri s domom koju drugu važeću ispravu možeš da pokažeš.\n- Daj domu ime, prezime, državljanstvo, EMŠO i podatak o važenju dokumenta o boravku.",
        "_meta": {
          "slug": "prepare-address-proof",
          "summary": {
            "sr": "Izaberi dokumentaciju prema tome ko podnosi prijavu."
          },
          "required": true,
          "sources": [
            {
              "title": "GOV.SI – Prebivališče",
              "url": "https://www.gov.si/teme/prebivalisce/"
            },
            {
              "title": "eUprava – Prijava ali odjava začasnega prebivališča",
              "url": "https://e-uprava.gov.si/si/podrocja/vloge/vloga.html?id=6985&lang=si"
            },
            {
              "title": "Vloga za prijavo začasnega prebivališča (DOCX)",
              "url": "https://e-uprava.gov.si/.download/vloge/datoteka?file=22114"
            }
          ],
          "documents": [
            {
              "slug": "right-to-reside-at-address",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Prilažeš kada samostalno prijavljuješ adresu i za tebe ne važi zakonski izuzetak."
              }
            },
            {
              "slug": "passport",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ako te prijavljuje dom i za identifikaciju koristiš pasoš, pokaži ga na uvid."
              }
            },
            {
              "slug": "national-identity-card",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ako te prijavljuje dom, kao državljanin EU možeš pokazati važeću ličnu kartu. Ako si iz zemlje van EU, proveri sa domom da li prihvata tvoju ličnu kartu kao identifikacionu ispravu."
              }
            },
            {
              "slug": "temporary-address-power-of-attorney",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Kada tvoj zahtev podnosi punomoćnik."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Ako prijavljuješ adresu sam",
                "markdown": "- Pripremi jedan dokaz, na primer ugovor o zakupu ili podzakupu, ili saglasnost vlasnika ili jednog suvlasnika.\n- Ako te roditelji i nakon punoletstva moraju izdržavati i prijavljuješ se na njihovoj adresi, ovaj dokaz se ne traži.\n- Ako druga osoba prijavljuje adresu u tvoje ime, daj joj pisano punomoćje.",
                "type": "actions",
                "items": [
                  "Pripremi jedan dokaz, na primer ugovor o zakupu ili podzakupu, ili saglasnost vlasnika ili jednog suvlasnika.",
                  "Ako te roditelji i nakon punoletstva moraju izdržavati i prijavljuješ se na njihovoj adresi, ovaj dokaz se ne traži.",
                  "Ako druga osoba prijavljuje adresu u tvoje ime, daj joj pisano punomoćje."
                ]
              },
              {
                "title": "Ako te prijavljuje dom",
                "markdown": "- Pokaži jednu važeću identifikacionu ispravu.\n- Ako si državljanin EU, možeš pokazati ličnu kartu. Ako si iz zemlje van EU, pripremi pasoš ili proveri s domom koju drugu važeću ispravu možeš da pokažeš.\n- Daj domu ime, prezime, državljanstvo, EMŠO i podatak o važenju dokumenta o boravku.",
                "type": "actions",
                "items": [
                  "Pokaži jednu važeću identifikacionu ispravu.",
                  "Ako si državljanin EU, možeš pokazati ličnu kartu. Ako si iz zemlje van EU, pripremi pasoš ili proveri s domom koju drugu važeću ispravu možeš da pokažeš.",
                  "Daj domu ime, prezime, državljanstvo, EMŠO i podatak o važenju dokumenta o boravku."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "3ffde704-397f-595c-a983-a299d7274254",
      "vrstni_red": 3,
      "naziv": {
        "sr": "Podnesi prijavu ili proveri predaju preko doma"
      },
      "opis": {
        "sr": "## Kako popunjavaš prijavu?\n\n- Obrazac je opcionalan. Za sebe upiši Ime, Priimek i EMŠO ali dat. roj. (EMŠO ili datum rođenja). Odeljak 1.A preskoči.\n- Prepiši adresu iz ugovora ili saglasnosti, uključujući broj stana ako postoji.\n- Naslov za vročanje v RS može biti samo prijavljena stalna ili privremena adresa u Sloveniji.\n\n## Kako predaješ prijavu?\n\n- Lično u bilo kojoj upravnoj jedinici (upravna enota) ili preko eUprave uz elektronsku prijavu i potpis.\n- Za poštu upiši mesto i datum, potpiši prijavu i pošalji je s prilozima. Sken možeš poslati i mejlom izabranoj upravnoj jedinici.\n\n## Troškovi\n\n- Prijava je besplatna.",
        "_meta": {
          "slug": "submit-address-registration",
          "summary": {
            "sr": "Ako te dom već prijavljuje, proveri predaju kod uprave doma i pređi na poslednji korak."
          },
          "required": true,
          "sources": [
            {
              "title": "eUprava – Prijava ali odjava začasnega prebivališča",
              "url": "https://e-uprava.gov.si/si/podrocja/vloge/vloga.html?id=6985&lang=si"
            },
            {
              "title": "Vloga za prijavo začasnega prebivališča (DOCX)",
              "url": "https://e-uprava.gov.si/.download/vloge/datoteka?file=22114"
            },
            {
              "title": "eUprava – Prijava, odjava začasnega prebivališča",
              "url": "https://e-uprava.gov.si/si/podrocja/osebni-dokumenti-potrdila-selitev/selitev-prijava-odjava-prebivalisca/prijava-odjava-zacasnega-prebivalisca-zacasnega-naslova-v-tujini.html?lang=si"
            }
          ],
          "documents": [
            {
              "slug": "temporary-address-registration-form",
              "roles": [
                "za_preuzimanje"
              ],
              "requirement": "optional",
              "condition": null
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Kako popunjavaš prijavu?",
                "markdown": "- Obrazac je opcionalan. Za sebe upiši Ime, Priimek i EMŠO ali dat. roj. (EMŠO ili datum rođenja). Odeljak 1.A preskoči.\n- Prepiši adresu iz ugovora ili saglasnosti, uključujući broj stana ako postoji.\n- Naslov za vročanje v RS može biti samo prijavljena stalna ili privremena adresa u Sloveniji.",
                "type": "actions",
                "items": [
                  "Obrazac je opcionalan. Za sebe upiši Ime, Priimek i EMŠO ali dat. roj. (EMŠO ili datum rođenja). Odeljak 1.A preskoči.",
                  "Prepiši adresu iz ugovora ili saglasnosti, uključujući broj stana ako postoji.",
                  "Naslov za vročanje v RS može biti samo prijavljena stalna ili privremena adresa u Sloveniji."
                ]
              },
              {
                "title": "Kako predaješ prijavu?",
                "markdown": "- Lično u bilo kojoj upravnoj jedinici (upravna enota) ili preko eUprave uz elektronsku prijavu i potpis.\n- Za poštu upiši mesto i datum, potpiši prijavu i pošalji je s prilozima. Sken možeš poslati i mejlom izabranoj upravnoj jedinici.",
                "type": "location",
                "items": [
                  "Lično u bilo kojoj upravnoj jedinici (upravna enota) ili preko eUprave uz elektronsku prijavu i potpis.",
                  "Za poštu upiši mesto i datum, potpiši prijavu i pošalji je s prilozima. Sken možeš poslati i mejlom izabranoj upravnoj jedinici."
                ]
              },
              {
                "title": "Troškovi",
                "markdown": "- Prijava je besplatna.",
                "type": "fees",
                "items": [
                  "Prijava je besplatna."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "92d4c24c-36a5-51a4-9a7b-3630f0da10b9",
      "vrstni_red": 4,
      "naziv": {
        "sr": "Proveri prijavu i po potrebi zatraži potvrdu"
      },
      "opis": {
        "sr": "## Kako proveravaš prijavu?\n\n- Ako te prijavio dom, proveri sa upravom doma da li je prijava završena.\n- Ako ti treba dokaz, zatraži Potrdilo o prebivališčih preko eUprave ili lično u upravnoj jedinici.\n\n## Koliko važi prijava?\n\n- Prijava važi do 2 godine, odnosno kraće ako ti dokument o boravku ranije ističe.",
        "_meta": {
          "slug": "confirm-address-registration",
          "summary": {
            "sr": "Proveri da li je upisana adresa na kojoj stvarno stanuješ."
          },
          "required": true,
          "sources": [
            {
              "title": "GOV.SI – Prebivališče",
              "url": "https://www.gov.si/teme/prebivalisce/"
            },
            {
              "title": "eUprava – Potrdilo o prebivališčih",
              "url": "https://e-uprava.gov.si/si/podrocja/osebni-dokumenti-potrdila-selitev/potrdila-izpiski/potrdilo-o-prebivaliscu.html?lang=si"
            }
          ],
          "documents": [
            {
              "slug": "temporary-address-registration-certificate",
              "roles": [
                "dobijate"
              ],
              "requirement": "optional",
              "condition": null
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Kako proveravaš prijavu?",
                "markdown": "- Ako te prijavio dom, proveri sa upravom doma da li je prijava završena.\n- Ako ti treba dokaz, zatraži Potrdilo o prebivališčih preko eUprave ili lično u upravnoj jedinici.",
                "type": "actions",
                "items": [
                  "Ako te prijavio dom, proveri sa upravom doma da li je prijava završena.",
                  "Ako ti treba dokaz, zatraži Potrdilo o prebivališčih preko eUprave ili lično u upravnoj jedinici."
                ]
              },
              {
                "title": "Koliko važi prijava?",
                "markdown": "- Prijava važi do 2 godine, odnosno kraće ako ti dokument o boravku ranije ističe.",
                "type": "result",
                "items": [
                  "Prijava važi do 2 godine, odnosno kraće ako ti dokument o boravku ranije ističe."
                ]
              }
            ]
          }
        }
      },
      "ciljna_skupina": "ALL"
    }
  ]
}'::jsonb;
    process_id uuid;
    step record;
    doc record;
    doc_id uuid;
    link jsonb;
    document_ids jsonb := '{}';
begin
    insert into public.postopki as p (koda, naziv, opis, vrstni_red, ciljna_skupina, drzava_koda, aktiven)
    values (content->>'koda', content->'naziv', content->'opis', (content->>'vrstni_red')::integer,
            content->>'ciljna_skupina', content->>'drzava_koda', true)
    on conflict (koda) do update
        set naziv = p.naziv || excluded.naziv, opis = p.opis || excluded.opis,
            vrstni_red = excluded.vrstni_red, ciljna_skupina = excluded.ciljna_skupina,
            drzava_koda = excluded.drzava_koda, aktiven = true
    returning id into process_id;

    -- Never mix an unrelated demo or a renamed step with an existing user's guide.
    if exists (
        select 1 from public.koraki k where k.postopek_id = process_id
        and not exists (select 1 from jsonb_array_elements(content->'steps') s
                        where (s->>'id')::uuid = k.id)
    ) then
        raise exception 'Unmanaged steps in %. Review existing data before importing.', content->>'koda';
    end if;

    -- Resolve old step-scoped UUIDs by slug. New documents have a shared, step-independent UUID.
    for doc in select key, value from jsonb_each(content->'documents')
    loop
        doc_id := coalesce(
            (select d.id from public.dokumenti d where d.podroben_opis#>>'{_meta,slug}' = doc.key),
            (doc.value->>'id')::uuid
        );
        document_ids := document_ids || jsonb_build_object(doc.key, doc_id);
    end loop;
    if exists (
        select 1 from public.postopek_dokumenti pd
        where pd.postopek_id = process_id
          and not exists (select 1 from jsonb_each_text(document_ids) item where item.value::uuid = pd.dokument_id)
    ) then
        raise exception 'Unmanaged documents in %. Review existing links before importing.', content->>'koda';
    end if;

    -- Clear positions first so checklist items can swap places without a uniqueness conflict.
    update public.postopek_dokumenti set polozaj_na_seznamu = null where postopek_id = process_id;
    for doc in select key, value from jsonb_each(content->'documents')
    loop
        doc_id := (document_ids->>doc.key)::uuid;
        insert into public.dokumenti as d
            (id, naziv, kratek_opis, podroben_opis, pristojna_ustanova, obrazec_url)
        values (doc_id, doc.value->'naziv', doc.value->'kratek_opis', doc.value->'podroben_opis',
                doc.value->'pristojna_ustanova', doc.value->>'obrazec_url')
        on conflict (id) do update
            set naziv = d.naziv || excluded.naziv, kratek_opis = d.kratek_opis || excluded.kratek_opis,
                podroben_opis = d.podroben_opis || excluded.podroben_opis,
                pristojna_ustanova = d.pristojna_ustanova || excluded.pristojna_ustanova,
                obrazec_url = excluded.obrazec_url
            where d.podroben_opis#>>'{_meta,slug}' = doc.key;
        if not found then
            raise exception 'Conflicting document ID for %', doc.key;
        end if;
        insert into public.postopek_dokumenti (postopek_id, dokument_id, polozaj_na_seznamu)
        values (process_id, doc_id, (doc.value->>'polozaj_na_seznamu')::smallint)
        on conflict (postopek_id, dokument_id) do update
            set polozaj_na_seznamu = excluded.polozaj_na_seznamu;
    end loop;

    for step in select * from jsonb_to_recordset(content->'steps')
        as data(id uuid, naziv jsonb, opis jsonb, vrstni_red integer, ciljna_skupina text)
    loop
        -- The validated opis contains localized Markdown and one metadata object.
        insert into public.koraki as k (id, postopek_id, naziv, opis, podroben_opis, vrstni_red, ciljna_skupina)
        values (step.id, process_id, step.naziv, step.opis, step.opis - '_meta', step.vrstni_red, step.ciljna_skupina)
        on conflict (id) do update
            set naziv = k.naziv || excluded.naziv,
                -- A shallow merge would lose summaries and sections in languages omitted by this import.
                opis = k.opis || excluded.opis || jsonb_build_object('_meta',
                    coalesce(k.opis->'_meta', '{}') || (excluded.opis->'_meta') || jsonb_build_object(
                        'summary', coalesce(k.opis#>'{_meta,summary}', '{}') || (excluded.opis#>'{_meta,summary}'),
                        'sections', coalesce(k.opis#>'{_meta,sections}', '{}') || (excluded.opis#>'{_meta,sections}')
                    )),
                podroben_opis = k.podroben_opis || excluded.podroben_opis,
                vrstni_red = excluded.vrstni_red, ciljna_skupina = excluded.ciljna_skupina
            where k.postopek_id = process_id;
        if not found then
            raise exception 'Step % belongs to another process', step.id;
        end if;

        -- Replace only this step's role links, including placeholder roles from the catalog migration.
        delete from public.korak_dokumenti where postopek_id = process_id and korak_id = step.id;
        for link in select value from jsonb_array_elements(step.opis#>'{_meta,documents}')
        loop
            insert into public.korak_dokumenti (postopek_id, korak_id, dokument_id, vloga, obvezen)
            select process_id, step.id, (document_ids->>(link->>'slug'))::uuid, role, link->>'requirement' = 'required'
            from jsonb_array_elements_text(link->'roles') as roles(role);
        end loop;
    end loop;
end
$import$;
