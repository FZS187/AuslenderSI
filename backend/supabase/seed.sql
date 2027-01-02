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
        "sr": "Lična karta",
        "en": "Identity card",
        "sl": "Osebna izkaznica"
      },
      "kratek_opis": {
        "sr": "Ličnom kartom možeš da dokažeš identitet.",
        "en": "You can use an identity card to prove your identity.",
        "sl": "Z osebno izkaznico lahko dokažeš istovetnost."
      },
      "podroben_opis": {
        "sr": "Ličnu kartu izdaje nadležni organ države koja ti izdaje dokument.",
        "_meta": {
          "slug": "national-identity-card",
          "type": "licni_dokument"
        },
        "en": "The competent authority of the country issuing your identity card is responsible for issuing it.",
        "sl": "Osebno izkaznico izda pristojni organ države, ki ti izdaja dokument."
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje lične karte",
        "en": "The authority in your country responsible for issuing identity cards",
        "sl": "Organ tvoje države, pristojen za izdajo osebnih izkaznic"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 1
    },
    "passport": {
      "id": "3a80059b-4c17-5be4-b9e4-cfdba6774d6d",
      "naziv": {
        "sr": "Važeći pasoš",
        "en": "Valid passport",
        "sl": "Veljaven potni list"
      },
      "kratek_opis": {
        "sr": "Pripremi važeći pasoš.",
        "en": "Prepare a valid passport.",
        "sl": "Pripravi veljaven potni list."
      },
      "podroben_opis": {
        "sr": "Ako ti treba novi pasoš, obrati se nadležnom organu svoje države. Način predaje i posebne uslove važenja proveri u uputstvu za korak.",
        "_meta": {
          "slug": "passport",
          "type": "licni_dokument"
        },
        "en": "If you need a new passport, contact the competent authority in your country. Check the instructions for this step for submission details and any special validity requirements.",
        "sl": "Če potrebuješ nov potni list, se obrni na pristojni organ svoje države. Način oddaje in posebne pogoje veljavnosti preveri v navodilih za korak."
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje pasoša",
        "en": "The authority in your country responsible for issuing passports",
        "sl": "Organ tvoje države, pristojen za izdajo potnih listov"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 2
    },
    "slovenian-tax-number-certificate": {
      "id": "be1abfd7-4194-5d40-8932-b1041d1b4f8c",
      "naziv": {
        "sr": "Potrdilo o dodeljeni davčni številki",
        "en": "Potrdilo o dodeljeni davčni številki — Tax number certificate",
        "sl": "Potrdilo o dodeljeni davčni številki"
      },
      "kratek_opis": {
        "sr": "Potvrda FURS-a na kojoj se nalazi dodeljeni slovenački poreski broj.",
        "en": "A FURS certificate showing your assigned Slovenian tax number.",
        "sl": "Potrdilo FURS z dodeljeno slovensko davčno številko."
      },
      "podroben_opis": {
        "sr": "Potvrda se po pravilu dostavlja poštom. Proveri lične podatke i sačuvaj potvrdu.",
        "_meta": {
          "slug": "slovenian-tax-number-certificate",
          "type": "potvrda"
        },
        "en": "The certificate usually arrives by post. Check your personal details and keep the certificate.",
        "sl": "Potrdilo se praviloma pošlje po pošti. Preveri osebne podatke in ga shrani."
      },
      "pristojna_ustanova": {
        "sr": "Finančna uprava Republike Slovenije (FURS)",
        "en": "Finančna uprava Republike Slovenije (FURS)",
        "sl": "Finančna uprava Republike Slovenije (FURS)"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 3
    },
    "nlb-tax-residency-self-certification": {
      "id": "f704c762-0b41-5e7b-b196-5ec4f783c970",
      "naziv": {
        "sr": "Samopotrdilo o davčnem rezidentstvu posameznika",
        "en": "Samopotrdilo o davčnem rezidentstvu posameznika",
        "sl": "Samopotrdilo o davčnem rezidentstvu posameznika"
      },
      "kratek_opis": {
        "sr": "Popuni izjavu o poreskoj rezidentnosti pre zaključenja ugovora.",
        "en": "Complete the tax residency declaration before signing the contract.",
        "sl": "Pred sklenitvijo pogodbe izpolnite izjavo o davčnem rezidentstvu."
      },
      "podroben_opis": {
        "sr": "Preuzmi obrazac sa sajta NLB-a ili ga uzmi u poslovalnici. Navedi sve države u kojima si poreski rezident i odgovarajuće poreske brojeve.",
        "_meta": {
          "slug": "nlb-tax-residency-self-certification",
          "type": "obrazac"
        },
        "en": "Download the form from the NLB website or collect it from a branch. Specify all the countries in which you are a tax resident and the corresponding tax identification numbers.",
        "sl": "Obrazec si prenesite s spletne strani NLB ali ga prevzemite v poslovalnici. Navedite vse države, v katerih ste davčni rezident, ter ustrezne davčne številke."
      },
      "pristojna_ustanova": {
        "sr": "Nova Ljubljanska banka (NLB)",
        "en": "Nova Ljubljanska banka (NLB)",
        "sl": "Nova Ljubljanska banka (NLB)"
      },
      "obrazec_url": "https://www.nlb.si/content/dam/nlb/pdf-files/o-banki/samopotrdilo_slo.pdf",
      "polozaj_na_seznamu": 4
    },
    "nlb-personal-account-agreement": {
      "id": "a2a47285-34b8-546c-ab03-7cb4fa28222d",
      "naziv": {
        "sr": "Pogodba o ustanovitvi in vodenju osebnega računa",
        "en": "Personal account agreement",
        "sl": "Pogodba o ustanovitvi in vodenju osebnega računa"
      },
      "kratek_opis": {
        "sr": "Sačuvaj primerak ugovora i podatke o računu.",
        "en": "Keep a copy of the contract and the account details.",
        "sl": "Shranite kopijo pogodbe in podatke o računu."
      },
      "podroben_opis": {
        "sr": "NLB zaključuje ugovor nakon provere zahteva i dokumentacije. Traži primerak ugovora i proveri podatke o računu.",
        "_meta": {
          "slug": "nlb-personal-account-agreement",
          "type": "ostalo"
        },
        "en": "NLB concludes the agreement after checking your application and documents. Ask for your own copy and check your account details.",
        "sl": "NLB sklene pogodbo po pregledu vloge in dokumentacije. Zahtevajte svoj izvod pogodbe in preverite podatke o računu."
      },
      "pristojna_ustanova": {
        "sr": "Nova Ljubljanska banka (NLB)",
        "en": "Nova Ljubljanska banka (NLB)",
        "sl": "Nova Ljubljanska banka (NLB)"
      },
      "obrazec_url": null
    }
  },
  "naziv": {
    "sr": "Otvori račun u NLB-u",
    "en": "Open an account at NLB",
    "sl": "Odprite račun pri NLB"
  },
  "opis": {
    "sr": "Proveri uslove NLB Paketa Moj svet, pripremi dokumente i podnesi zahtev u poslovalnici.",
    "_meta": {
      "target": "ALL",
      "status": "published"
    },
    "en": "Check the terms for NLB Paket Moj svet, prepare your documents and apply at a branch.",
    "sl": "Preverite pogoje za NLB Paket Moj svet, pripravite dokumente in oddajte vlogo v poslovalnici."
  },
  "vrstni_red": 6,
  "steps": [
    {
      "id": "34db8cec-4434-518c-95f0-a140f392d342",
      "vrstni_red": 1,
      "naziv": {
        "sr": "Proveri koji NLB račun možeš da otvoriš",
        "en": "Check which NLB account you can open",
        "sl": "Preverite, kateri račun pri NLB lahko odprete"
      },
      "opis": {
        "sr": "## Za koga je Paket Moj svet?\n\n- Ako imaš najmanje 18 godina, još nisi napunio 27 i imaš punu poslovnu sposobnost, proveri uslove za NLB Paket Moj svet.\n- Opšti uslovi NLB-a predviđaju ovaj paket i za strane državljane i nerezidente. U poslovalnici proveri koje dokaze banka traži za tvoj status.\n- Ako imaš 27 ili više godina ili ne ispunjavaš uslove za Paket Moj svet, pitaj koje su ti druge vrste računa dostupne.\n\n## Kada da pitaš za osnovni platni račun?\n\n- Ako zakonito boraviš u EU i nemaš odgovarajući platni račun u Sloveniji ili se postojeći zatvara, raspitaj se za NLB Osnovni plačilni račun.\n- U poslovalnici ga zatraži izričito. Zahtev za redovni račun ne podnosi automatski i zahtev za osnovni platni račun.",
        "_meta": {
          "slug": "check-nlb-account-options",
          "summary": {
            "sr": "Proveri da li ispunjavaš uslove za Paket Moj svet ili pitaj za drugu vrstu računa.",
            "en": "Check whether you qualify for Paket Moj svet or ask about another type of account.",
            "sl": "Preverite, ali izpolnjujete pogoje za Paket Moj svet, ali se pozanimajte o drugi vrsti računa."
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
            ],
            "en": [
              {
                "title": "Who is Paket Moj svet for?",
                "markdown": "- If you are at least 18, have not yet turned 27 and have full legal capacity, check the terms for NLB Paket Moj svet.\n- NLB’s general terms also cover foreign nationals and non-residents for this package. Ask the branch which documents the bank requires for your status.\n- If you are 27 or older or do not qualify for Paket Moj svet, ask which other accounts are available to you.",
                "type": "eligibility",
                "items": [
                  "If you are at least 18, have not yet turned 27 and have full legal capacity, check the terms for NLB Paket Moj svet.",
                  "NLB’s general terms also cover foreign nationals and non-residents for this package. Ask the branch which documents the bank requires for your status.",
                  "If you are 27 or older or do not qualify for Paket Moj svet, ask which other accounts are available to you."
                ]
              },
              {
                "title": "When should you ask for a basic payment account?",
                "markdown": "- If you are lawfully resident in the EU and do not have a suitable payment account in Slovenia, or your existing account is being closed, ask about the NLB Osnovni plačilni račun (basic payment account).\n- Ask explicitly for a basic payment account at the branch. Applying for a regular account does not automatically include an application for a basic payment account.",
                "type": "actions",
                "items": [
                  "If you are lawfully resident in the EU and do not have a suitable payment account in Slovenia, or your existing account is being closed, ask about the NLB Osnovni plačilni račun (basic payment account).",
                  "Ask explicitly for a basic payment account at the branch. Applying for a regular account does not automatically include an application for a basic payment account."
                ]
              }
            ],
            "sl": [
              {
                "title": "Komu je namenjen Paket Moj svet?",
                "markdown": "- Če ste stari najmanj 18 let, še niste dopolnili 27 let in ste popolnoma poslovno sposobni, preverite pogoje za NLB Paket Moj svet.\n- Splošni pogoji NLB predvidevajo ta paket tudi za tuje državljane in nerezidente. V poslovalnici preverite, katera dokazila banka zahteva za vaš status.\n- Če ste stari 27 let ali več ali ne izpolnjujete pogojev za Paket Moj svet, vprašajte, katere druge vrste računov so vam na voljo.",
                "type": "eligibility",
                "items": [
                  "Če ste stari najmanj 18 let, še niste dopolnili 27 let in ste popolnoma poslovno sposobni, preverite pogoje za NLB Paket Moj svet.",
                  "Splošni pogoji NLB predvidevajo ta paket tudi za tuje državljane in nerezidente. V poslovalnici preverite, katera dokazila banka zahteva za vaš status.",
                  "Če ste stari 27 let ali več ali ne izpolnjujete pogojev za Paket Moj svet, vprašajte, katere druge vrste računov so vam na voljo."
                ]
              },
              {
                "title": "Kdaj vprašati za osnovni plačilni račun?",
                "markdown": "- Če zakonito prebivate v EU in v Sloveniji nimate ustreznega plačilnega računa ali pa se vaš obstoječi račun zapira, se pozanimajte o NLB Osnovnem plačilnem računu.\n- V poslovalnici izrecno zaprosite za osnovni plačilni račun. Vloga za običajni račun ne vključuje samodejno tudi vloge za osnovni plačilni račun.",
                "type": "actions",
                "items": [
                  "Če zakonito prebivate v EU in v Sloveniji nimate ustreznega plačilnega računa ali pa se vaš obstoječi račun zapira, se pozanimajte o NLB Osnovnem plačilnem računu.",
                  "V poslovalnici izrecno zaprosite za osnovni plačilni račun. Vloga za običajni račun ne vključuje samodejno tudi vloge za osnovni plačilni račun."
                ]
              }
            ]
          }
        },
        "en": "## Who is Paket Moj svet for?\n\n- If you are at least 18, have not yet turned 27 and have full legal capacity, check the terms for NLB Paket Moj svet.\n- NLB’s general terms also cover foreign nationals and non-residents for this package. Ask the branch which documents the bank requires for your status.\n- If you are 27 or older or do not qualify for Paket Moj svet, ask which other accounts are available to you.\n\n## When should you ask for a basic payment account?\n\n- If you are lawfully resident in the EU and do not have a suitable payment account in Slovenia, or your existing account is being closed, ask about the NLB Osnovni plačilni račun (basic payment account).\n- Ask explicitly for a basic payment account at the branch. Applying for a regular account does not automatically include an application for a basic payment account.",
        "sl": "## Komu je namenjen Paket Moj svet?\n\n- Če ste stari najmanj 18 let, še niste dopolnili 27 let in ste popolnoma poslovno sposobni, preverite pogoje za NLB Paket Moj svet.\n- Splošni pogoji NLB predvidevajo ta paket tudi za tuje državljane in nerezidente. V poslovalnici preverite, katera dokazila banka zahteva za vaš status.\n- Če ste stari 27 let ali več ali ne izpolnjujete pogojev za Paket Moj svet, vprašajte, katere druge vrste računov so vam na voljo.\n\n## Kdaj vprašati za osnovni plačilni račun?\n\n- Če zakonito prebivate v EU in v Sloveniji nimate ustreznega plačilnega računa ali pa se vaš obstoječi račun zapira, se pozanimajte o NLB Osnovnem plačilnem računu.\n- V poslovalnici izrecno zaprosite za osnovni plačilni račun. Vloga za običajni račun ne vključuje samodejno tudi vloge za osnovni plačilni račun."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "3799f197-d083-51da-bd8b-d14c1aed5231",
      "vrstni_red": 2,
      "naziv": {
        "sr": "Pripremi dokumente za NLB",
        "en": "Prepare your documents for NLB",
        "sl": "Pripravite dokumente za NLB"
      },
      "opis": {
        "sr": "## Šta da poneseš?\n\n- Ako si državljanin EU, ponesi važeću ličnu kartu ili pasoš.\n- Ako si državljanin zemlje van EU, ponesi važeći pasoš.\n- Pripremi poreski broj koji NLB traži za otvaranje. Ako ti treba slovenački poreski broj, pogledaj vodič za dobijanje davčne številke. Ako imaš potvrdu FURS-a, možeš je poneti kao dokaz o broju.\n- Kontaktiraj izabranu poslovalnicu i pitaj da li za tvoj status traži dodatne priloge, kao što su dokaz o boravku ili adresi.\n- Preuzmi Samopotrdilo o davčnem rezidentstvu posameznika ili ga popuni u poslovalnici.\n\n## Kako popunjavaš podatke o sebi?\n\n- U polja Ime i Priimek upiši ime i prezime kao na važećoj ispravi.\n- U Stalni naslov upiši stalnu adresu, poštanski broj, mesto i državu. U Začasni naslov upiši privremenu adresu ako je imaš.\n- Popuni Datum rojstva, Kraj/mesto rojstva i Država rojstva prema podacima sa isprave.\n- U E-naslov i Telefonska številka upiši adresu e-pošte i broj telefona na kojima si dostupan.\n\n## Kako popunjavaš poreske podatke i potpis?\n\n- U Država rezidentstva za davčne namene navedi svaku državu u kojoj si poreski rezident. Ako nisi siguran u svoj status, proveri ga kod FURS-a ili nadležnog poreskog organa.\n- U Davčna številka države rezidentstva upiši poreski broj koji odgovara svakoj navedenoj državi.\n- Ako nemaš strani poreski broj jer ga država ne izdaje svojim rezidentima, u polju 12 označi razlog A.\n- Ako strani poreski broj ili odgovarajuću oznaku ne možeš da dobiješ, u polju 12 označi razlog B i upiši obrazloženje.\n- Pročitaj izjavu, upiši ime i prezime štampanim slovima, mesto i datum, pa potpiši obrazac u Podpis imetnika.\n- Polje Osnova za podpis koristi samo zastupnik. Ako potpisuje po ovlašćenju, prilaže kopiju ovlašćenja. Odeljak Izpolni banka ostavljaš banci.",
        "_meta": {
          "slug": "prepare-nlb-documents",
          "summary": {
            "sr": "Pripremi važeći pasoš ili, ako si državljanin EU, ličnu kartu. Pripremi i poreski broj i izjavu o poreskoj rezidentnosti.",
            "en": "Prepare a valid passport or, if you are an EU citizen, a national identity card. Also prepare your tax number and a declaration of tax residency.",
            "sl": "Pripravite veljaven potni list ali, če ste državljan EU, veljavno osebno izkaznico. Pripravite tudi davčno številko in izjavo o davčnem rezidentstvu."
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
                "sr": "Ponesi važeću ličnu kartu ako si državljanin EU i koristiš je umesto pasoša.",
                "en": "Bring a valid identity card if you are an EU citizen and use it instead of a passport.",
                "sl": "Prinesite veljavno osebno izkaznico, če ste državljan EU in jo uporabljate namesto potnega lista."
              }
            },
            {
              "slug": "passport",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ponesi važeći pasoš ako si državljanin zemlje van EU ili ako ga kao državljanin EU koristiš umesto lične karte.",
                "en": "Bring a valid passport if you are a citizen of a country outside the EU, or if you are an EU citizen and use it instead of a national identity card.",
                "sl": "S seboj prinesite veljaven potni list, če ste državljan države zunaj EU ali če ste državljan EU in ga uporabljate namesto nacionalne osebne izkaznice."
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
            ],
            "en": [
              {
                "title": "What should you bring?",
                "markdown": "- If you are an EU citizen, bring a valid identity card or passport.\n- If you are a citizen of a country outside the EU, bring a valid passport.\n- Prepare the tax number NLB requires to open the account. If you need a Slovenian tax number, see the guide to getting a davčna številka. If you have the FURS certificate, you can bring it as proof of the number.\n- Contact your chosen branch and ask if they require any additional documents for your status, such as proof of residence or address.\n- Download the form “Samopotrdilo o davčnem rezidentstvu posameznika” or fill it in at a branch.",
                "type": "actions",
                "items": [
                  "If you are an EU citizen, bring a valid identity card or passport.",
                  "If you are a citizen of a country outside the EU, bring a valid passport.",
                  "Prepare the tax number NLB requires to open the account. If you need a Slovenian tax number, see the guide to getting a davčna številka. If you have the FURS certificate, you can bring it as proof of the number.",
                  "Contact your chosen branch and ask if they require any additional documents for your status, such as proof of residence or address.",
                  "Download the form “Samopotrdilo o davčnem rezidentstvu posameznika” or fill it in at a branch."
                ]
              },
              {
                "title": "How do you fill in your details?",
                "markdown": "- In “Ime” and “Priimek”, enter your first name and surname as shown on your valid identity document.\n- In “Stalni naslov”, enter your permanent address, postcode, town and country. In “Začasni naslov”, enter your temporary address if you have one.\n- Fill in “Datum rojstva”, “Kraj/mesto rojstva” and “Država rojstva” using the details on your identity document.\n- In “E-naslov” and “Telefonska številka”, enter an email address and phone number where you can be reached.",
                "type": "actions",
                "items": [
                  "In “Ime” and “Priimek”, enter your first name and surname as shown on your valid identity document.",
                  "In “Stalni naslov”, enter your permanent address, postcode, town and country. In “Začasni naslov”, enter your temporary address if you have one.",
                  "Fill in “Datum rojstva”, “Kraj/mesto rojstva” and “Država rojstva” using the details on your identity document.",
                  "In “E-naslov” and “Telefonska številka”, enter an email address and phone number where you can be reached."
                ]
              },
              {
                "title": "How do you fill in the tax details and sign?",
                "markdown": "- In “Država rezidentstva za davčne namene”, list every country where you are tax resident. If you are unsure of your status, check with FURS or the relevant tax authority.\n- In “Davčna številka države rezidentstva”, enter the tax number for each country you listed.\n- If you do not have a foreign tax number because the country does not issue one to its residents, mark reason A in field 12.\n- If you cannot obtain the foreign tax number or the appropriate identifier, tick reason B in box 12 and enter an explanation.\n- Read the declaration. Enter your name in block capitals in “Tiskano ime in priimek”, enter the place and date in “Kraj in datum”, and sign in “Podpis imetnika”.\n- Only a representative fills in “Osnova za podpis”. If signing under a power of attorney, attach a copy. Leave “Izpolni banka” for the bank.",
                "type": "actions",
                "items": [
                  "In “Država rezidentstva za davčne namene”, list every country where you are tax resident. If you are unsure of your status, check with FURS or the relevant tax authority.",
                  "In “Davčna številka države rezidentstva”, enter the tax number for each country you listed.",
                  "If you do not have a foreign tax number because the country does not issue one to its residents, mark reason A in field 12.",
                  "If you cannot obtain the foreign tax number or the appropriate identifier, tick reason B in box 12 and enter an explanation.",
                  "Read the declaration. Enter your name in block capitals in “Tiskano ime in priimek”, enter the place and date in “Kraj in datum”, and sign in “Podpis imetnika”.",
                  "Only a representative fills in “Osnova za podpis”. If signing under a power of attorney, attach a copy. Leave “Izpolni banka” for the bank."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kaj morate prinesti?",
                "markdown": "- Če ste državljan EU, s seboj prinesite veljavno osebno izkaznico ali potni list.\n- Če ste državljan države zunaj EU, s seboj prinesite veljaven potni list.\n- Pripravite davčno številko, ki jo banka NLB zahteva za odprtje računa. Če potrebujete slovensko davčno številko, si oglejte navodila o tem, kako pridobiti davčno številko. Če imate potrdilo FURS, ga lahko prinesete kot dokazilo o svoji davčni številki.\n- Obrnite se na izbrano poslovalnico in preverite, ali za vaš status potrebujejo dodatna dokazila, na primer dokazilo o prebivanju ali naslovu.\n- Prenesite obrazec »Samopotrdilo o davčnem rezidentstvu posameznika« ali ga izpolnite v poslovalnici.",
                "type": "actions",
                "items": [
                  "Če ste državljan EU, s seboj prinesite veljavno osebno izkaznico ali potni list.",
                  "Če ste državljan države zunaj EU, s seboj prinesite veljaven potni list.",
                  "Pripravite davčno številko, ki jo banka NLB zahteva za odprtje računa. Če potrebujete slovensko davčno številko, si oglejte navodila o tem, kako pridobiti davčno številko. Če imate potrdilo FURS, ga lahko prinesete kot dokazilo o svoji davčni številki.",
                  "Obrnite se na izbrano poslovalnico in preverite, ali za vaš status potrebujejo dodatna dokazila, na primer dokazilo o prebivanju ali naslovu.",
                  "Prenesite obrazec »Samopotrdilo o davčnem rezidentstvu posameznika« ali ga izpolnite v poslovalnici."
                ]
              },
              {
                "title": "Kako vnesete svoje podatke?",
                "markdown": "- V polji »Ime« in »Priimek« vpišite ime in priimek, kot sta navedena na veljavni listini.\n- V polje »Stalni naslov« vnesite svoj stalni naslov, poštno številko, kraj in državo. V polje »Začasni naslov« vnesite svoj začasni naslov, če ga imate.\n- Polja »Datum rojstva«, »Kraj/mesto rojstva« in »Država rojstva« izpolnite v skladu s podatki na listini.\n- V polji »E-naslov« in »Telefonska številka« vpišite e-poštni naslov in telefonsko številko, na katerih ste dosegljivi.",
                "type": "actions",
                "items": [
                  "V polji »Ime« in »Priimek« vpišite ime in priimek, kot sta navedena na veljavni listini.",
                  "V polje »Stalni naslov« vnesite svoj stalni naslov, poštno številko, kraj in državo. V polje »Začasni naslov« vnesite svoj začasni naslov, če ga imate.",
                  "Polja »Datum rojstva«, »Kraj/mesto rojstva« in »Država rojstva« izpolnite v skladu s podatki na listini.",
                  "V polji »E-naslov« in »Telefonska številka« vpišite e-poštni naslov in telefonsko številko, na katerih ste dosegljivi."
                ]
              },
              {
                "title": "Kako vpišete davčne podatke in podpišete obrazec?",
                "markdown": "- V polju »Država rezidentstva za davčne namene« navedite vsako državo, v kateri ste davčni rezident. Če niste prepričani o svojem statusu, ga preverite pri FURS-u ali pristojnem davčnem organu.\n- V polje »Davčna številka države rezidentstva« vpišite davčno številko za vsako navedeno državo.\n- Če nimate tuje davčne številke, ker je država svojim rezidentom ne izdaja, v polju 12 označite razlog A.\n- Če ne morete pridobiti tuje davčne številke ali ustreznega identifikatorja, v polju 12 označite razlog B in vpišite obrazložitev.\n- Preberite izjavo. Ime in priimek z velikimi tiskanimi črkami vpišite v »Tiskano ime in priimek«, kraj in datum v »Kraj in datum« ter se podpišite v »Podpis imetnika«.\n- Polje »Osnova za podpis« izpolni samo zastopnik. Če podpisuje na podlagi pooblastila, priloži njegovo kopijo. Razdelek »Izpolni banka« prepustite banki.",
                "type": "actions",
                "items": [
                  "V polju »Država rezidentstva za davčne namene« navedite vsako državo, v kateri ste davčni rezident. Če niste prepričani o svojem statusu, ga preverite pri FURS-u ali pristojnem davčnem organu.",
                  "V polje »Davčna številka države rezidentstva« vpišite davčno številko za vsako navedeno državo.",
                  "Če nimate tuje davčne številke, ker je država svojim rezidentom ne izdaja, v polju 12 označite razlog A.",
                  "Če ne morete pridobiti tuje davčne številke ali ustreznega identifikatorja, v polju 12 označite razlog B in vpišite obrazložitev.",
                  "Preberite izjavo. Ime in priimek z velikimi tiskanimi črkami vpišite v »Tiskano ime in priimek«, kraj in datum v »Kraj in datum« ter se podpišite v »Podpis imetnika«.",
                  "Polje »Osnova za podpis« izpolni samo zastopnik. Če podpisuje na podlagi pooblastila, priloži njegovo kopijo. Razdelek »Izpolni banka« prepustite banki."
                ]
              }
            ]
          }
        },
        "en": "## What should you bring?\n\n- If you are an EU citizen, bring a valid identity card or passport.\n- If you are a citizen of a country outside the EU, bring a valid passport.\n- Prepare the tax number NLB requires to open the account. If you need a Slovenian tax number, see the guide to getting a davčna številka. If you have the FURS certificate, you can bring it as proof of the number.\n- Contact your chosen branch and ask if they require any additional documents for your status, such as proof of residence or address.\n- Download the form “Samopotrdilo o davčnem rezidentstvu posameznika” or fill it in at a branch.\n\n## How do you fill in your details?\n\n- In “Ime” and “Priimek”, enter your first name and surname as shown on your valid identity document.\n- In “Stalni naslov”, enter your permanent address, postcode, town and country. In “Začasni naslov”, enter your temporary address if you have one.\n- Fill in “Datum rojstva”, “Kraj/mesto rojstva” and “Država rojstva” using the details on your identity document.\n- In “E-naslov” and “Telefonska številka”, enter an email address and phone number where you can be reached.\n\n## How do you fill in the tax details and sign?\n\n- In “Država rezidentstva za davčne namene”, list every country where you are tax resident. If you are unsure of your status, check with FURS or the relevant tax authority.\n- In “Davčna številka države rezidentstva”, enter the tax number for each country you listed.\n- If you do not have a foreign tax number because the country does not issue one to its residents, mark reason A in field 12.\n- If you cannot obtain the foreign tax number or the appropriate identifier, tick reason B in box 12 and enter an explanation.\n- Read the declaration. Enter your name in block capitals in “Tiskano ime in priimek”, enter the place and date in “Kraj in datum”, and sign in “Podpis imetnika”.\n- Only a representative fills in “Osnova za podpis”. If signing under a power of attorney, attach a copy. Leave “Izpolni banka” for the bank.",
        "sl": "## Kaj morate prinesti?\n\n- Če ste državljan EU, s seboj prinesite veljavno osebno izkaznico ali potni list.\n- Če ste državljan države zunaj EU, s seboj prinesite veljaven potni list.\n- Pripravite davčno številko, ki jo banka NLB zahteva za odprtje računa. Če potrebujete slovensko davčno številko, si oglejte navodila o tem, kako pridobiti davčno številko. Če imate potrdilo FURS, ga lahko prinesete kot dokazilo o svoji davčni številki.\n- Obrnite se na izbrano poslovalnico in preverite, ali za vaš status potrebujejo dodatna dokazila, na primer dokazilo o prebivanju ali naslovu.\n- Prenesite obrazec »Samopotrdilo o davčnem rezidentstvu posameznika« ali ga izpolnite v poslovalnici.\n\n## Kako vnesete svoje podatke?\n\n- V polji »Ime« in »Priimek« vpišite ime in priimek, kot sta navedena na veljavni listini.\n- V polje »Stalni naslov« vnesite svoj stalni naslov, poštno številko, kraj in državo. V polje »Začasni naslov« vnesite svoj začasni naslov, če ga imate.\n- Polja »Datum rojstva«, »Kraj/mesto rojstva« in »Država rojstva« izpolnite v skladu s podatki na listini.\n- V polji »E-naslov« in »Telefonska številka« vpišite e-poštni naslov in telefonsko številko, na katerih ste dosegljivi.\n\n## Kako vpišete davčne podatke in podpišete obrazec?\n\n- V polju »Država rezidentstva za davčne namene« navedite vsako državo, v kateri ste davčni rezident. Če niste prepričani o svojem statusu, ga preverite pri FURS-u ali pristojnem davčnem organu.\n- V polje »Davčna številka države rezidentstva« vpišite davčno številko za vsako navedeno državo.\n- Če nimate tuje davčne številke, ker je država svojim rezidentom ne izdaja, v polju 12 označite razlog A.\n- Če ne morete pridobiti tuje davčne številke ali ustreznega identifikatorja, v polju 12 označite razlog B in vpišite obrazložitev.\n- Preberite izjavo. Ime in priimek z velikimi tiskanimi črkami vpišite v »Tiskano ime in priimek«, kraj in datum v »Kraj in datum« ter se podpišite v »Podpis imetnika«.\n- Polje »Osnova za podpis« izpolni samo zastopnik. Če podpisuje na podlagi pooblastila, priloži njegovo kopijo. Razdelek »Izpolni banka« prepustite banki."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "81ae65b7-1636-5b02-98b0-d7b07dbca74e",
      "vrstni_red": 3,
      "naziv": {
        "sr": "Podnesi zahtev i proveri naknade",
        "en": "Submit your application and check fees",
        "sl": "Oddajte vlogo in preverite nadomestila"
      },
      "opis": {
        "sr": "## Gde podnosiš zahtev?\n\n- Idi u izabranu NLB poslovalnicu sa važećom ispravom i pripremljenim podacima.\n- Zatraži račun ili paket koji si izabrao. Banka proverava identitet i može zatražiti dodatnu dokumentaciju za tvoj status.\n- Zatraži pregled ugovora i primenljivih naknada pre potpisa.\n\n## Koje naknade da proveriš?\n\n- NLB za Paket Moj svet navodi osnovnu mesečnu cenu paketa od 0 EUR.\n- Tarifa navodi 20 EUR za pripremu dokumentacije i identifikaciju pri otvaranju računa ili paketa stranom državljaninu ili nerezidentu.\n- Tarifa navodi i 2 EUR mesečno za upravljanje računom stranca ili nerezidenta. Proveri koje stavke banka primenjuje na tvoj račun.\n- Za NLB Osnovni plačilni račun tarifa predviđa izuzetke od te dve naknade i posebno navodi cenu vođenja računa.",
        "_meta": {
          "slug": "submit-nlb-application",
          "summary": {
            "sr": "Predaj zahtev u NLB poslovalnici i proveri cenu otvaranja i vođenja računa.",
            "en": "Submit your application at an NLB branch and check the cost of opening and maintaining an account.",
            "sl": "Vlogo oddajte v poslovalnici NLB in preverite stroške odprtja in vodenja računa."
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
            ],
            "en": [
              {
                "title": "Where do you submit the application?",
                "markdown": "- Go to the chosen NLB branch with a valid ID and the required information prepared.\n- Request the account or package you have selected. The bank will verify your identity and may request additional documentation for your status.\n- Ask to review the contract and applicable fees before signing.",
                "type": "location",
                "items": [
                  "Go to the chosen NLB branch with a valid ID and the required information prepared.",
                  "Request the account or package you have selected. The bank will verify your identity and may request additional documentation for your status.",
                  "Ask to review the contract and applicable fees before signing."
                ]
              },
              {
                "title": "Which fees should you check?",
                "markdown": "- NLB lists a standard monthly fee of EUR 0 for Paket Moj svet.\n- The tariff lists a fee of EUR 20 for preparing documents and verifying identity when opening an account or package for a foreign national or non-resident.\n- The tariff also lists EUR 2 per month for maintaining a foreign national’s or non-resident’s account. Check which charges apply to your account.\n- For the NLB Osnovni plačilni račun, the tariff lists exceptions to those two fees and gives a separate account maintenance fee.",
                "type": "fees",
                "items": [
                  "NLB lists a standard monthly fee of EUR 0 for Paket Moj svet.",
                  "The tariff lists a fee of EUR 20 for preparing documents and verifying identity when opening an account or package for a foreign national or non-resident.",
                  "The tariff also lists EUR 2 per month for maintaining a foreign national’s or non-resident’s account. Check which charges apply to your account.",
                  "For the NLB Osnovni plačilni račun, the tariff lists exceptions to those two fees and gives a separate account maintenance fee."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kje se vloži vloga?",
                "markdown": "- Obiščite izbrano poslovalnico NLB z veljavnim osebnim dokumentom in pripravljenimi potrebnimi podatki.\n- Zahtevajte izbrani račun ali paket. Banka bo preverila vašo identiteto in lahko zahteva dodatno dokumentacijo v zvezi z vašim statusom.\n- Pred podpisom prosite za pregled pogodbe in veljavnih nadomestil.",
                "type": "location",
                "items": [
                  "Obiščite izbrano poslovalnico NLB z veljavnim osebnim dokumentom in pripravljenimi potrebnimi podatki.",
                  "Zahtevajte izbrani račun ali paket. Banka bo preverila vašo identiteto in lahko zahteva dodatno dokumentacijo v zvezi z vašim statusom.",
                  "Pred podpisom prosite za pregled pogodbe in veljavnih nadomestil."
                ]
              },
              {
                "title": "Katera nadomestila preverite?",
                "markdown": "- NLB za Paket Moj svet navaja osnovno mesečno ceno paketa 0 EUR.\n- Cenik določa 20 EUR za pripravo dokumentacije in identifikacijo ob odprtju računa ali paketa za tujega državljana ali nerezidenta.\n- Cenik določa tudi 2 EUR na mesec za vodenje računa tujega državljana ali nerezidenta. Preverite, katere postavke veljajo za vaš račun.\n- Za NLB Osnovni plačilni račun cenik določa izjeme od teh dveh nadomestil in posebej navaja ceno vodenja računa.",
                "type": "fees",
                "items": [
                  "NLB za Paket Moj svet navaja osnovno mesečno ceno paketa 0 EUR.",
                  "Cenik določa 20 EUR za pripravo dokumentacije in identifikacijo ob odprtju računa ali paketa za tujega državljana ali nerezidenta.",
                  "Cenik določa tudi 2 EUR na mesec za vodenje računa tujega državljana ali nerezidenta. Preverite, katere postavke veljajo za vaš račun.",
                  "Za NLB Osnovni plačilni račun cenik določa izjeme od teh dveh nadomestil in posebej navaja ceno vodenja računa."
                ]
              }
            ]
          }
        },
        "en": "## Where do you submit the application?\n\n- Go to the chosen NLB branch with a valid ID and the required information prepared.\n- Request the account or package you have selected. The bank will verify your identity and may request additional documentation for your status.\n- Ask to review the contract and applicable fees before signing.\n\n## Which fees should you check?\n\n- NLB lists a standard monthly fee of EUR 0 for Paket Moj svet.\n- The tariff lists a fee of EUR 20 for preparing documents and verifying identity when opening an account or package for a foreign national or non-resident.\n- The tariff also lists EUR 2 per month for maintaining a foreign national’s or non-resident’s account. Check which charges apply to your account.\n- For the NLB Osnovni plačilni račun, the tariff lists exceptions to those two fees and gives a separate account maintenance fee.",
        "sl": "## Kje se vloži vloga?\n\n- Obiščite izbrano poslovalnico NLB z veljavnim osebnim dokumentom in pripravljenimi potrebnimi podatki.\n- Zahtevajte izbrani račun ali paket. Banka bo preverila vašo identiteto in lahko zahteva dodatno dokumentacijo v zvezi z vašim statusom.\n- Pred podpisom prosite za pregled pogodbe in veljavnih nadomestil.\n\n## Katera nadomestila preverite?\n\n- NLB za Paket Moj svet navaja osnovno mesečno ceno paketa 0 EUR.\n- Cenik določa 20 EUR za pripravo dokumentacije in identifikacijo ob odprtju računa ali paketa za tujega državljana ali nerezidenta.\n- Cenik določa tudi 2 EUR na mesec za vodenje računa tujega državljana ali nerezidenta. Preverite, katere postavke veljajo za vaš račun.\n- Za NLB Osnovni plačilni račun cenik določa izjeme od teh dveh nadomestil in posebej navaja ceno vodenja računa."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "d3cede27-b9d5-5484-a565-526a38b27f50",
      "vrstni_red": 4,
      "naziv": {
        "sr": "Potpiši ugovor i preuzmi podatke o računu",
        "en": "Sign the contract and get your account details",
        "sl": "Podpišite pogodbo in prevzemite podatke o računu"
      },
      "opis": {
        "sr": "## Šta proveravaš u ugovoru?\n\n- Proveri ime, adresu i naziv računa ili paketa pre potpisa.\n- Zatraži svoj primerak ugovora i proveri IBAN računa.\n- Pitaj kako dobijaš karticu i kako aktiviraš NLB Klik ako je dostupan za tvoj račun.\n\n## Kada možeš koristiti račun?\n\n- Prema opštim uslovima NLB-a, račun možeš da koristiš najkasnije narednog radnog dana od zaključenja ugovora.\n- Kad ti studentski servis ili davalac stipendije traži podatke za uplatu, dostavi ime i IBAN koje si dobio od banke.",
        "_meta": {
          "slug": "receive-nlb-account",
          "summary": {
            "sr": "Sačuvaj ugovor i proveri IBAN, karticu i pristup NLB Kliku.",
            "en": "Keep the contract and check the IBAN, card and access to NLB Klik.",
            "sl": "Pogodbo shranite in preverite IBAN, kartico ter dostop do storitve NLB Klik."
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
                "sr": "Dobijaš nakon odobrenja zahteva i potpisa ugovora.",
                "en": "You receive the agreement after the application is approved and the contract is signed.",
                "sl": "Pogodbo prejmete po odobritvi vloge in podpisu pogodbe."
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
            ],
            "en": [
              {
                "title": "What do you check in the contract?",
                "markdown": "- Check the name, address and the name of the account or package before signing.\n- Request your copy of the contract and check the IBAN.\n- Ask how to get a card and how to activate NLB Klik if it is available for your account.",
                "type": "actions",
                "items": [
                  "Check the name, address and the name of the account or package before signing.",
                  "Request your copy of the contract and check the IBAN.",
                  "Ask how to get a card and how to activate NLB Klik if it is available for your account."
                ]
              },
              {
                "title": "When can you use the account?",
                "markdown": "- According to the general terms and conditions of NLB, you can use the account no later than the next working day after the contract is concluded.\n- When your student employment agency or scholarship provider asks for payment details, give them the name and IBAN you received from the bank.",
                "type": "result",
                "items": [
                  "According to the general terms and conditions of NLB, you can use the account no later than the next working day after the contract is concluded.",
                  "When your student employment agency or scholarship provider asks for payment details, give them the name and IBAN you received from the bank."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kaj preverite v pogodbi?",
                "markdown": "- Preden podpišete, preverite ime, naslov ter ime računa ali paketa.\n- Zahtevajte svoj izvod pogodbe in preverite IBAN računa.\n- Vprašajte, kako boste prejeli kartico in kako aktivirate NLB Klik, če je na voljo za vaš račun.",
                "type": "actions",
                "items": [
                  "Preden podpišete, preverite ime, naslov ter ime računa ali paketa.",
                  "Zahtevajte svoj izvod pogodbe in preverite IBAN računa.",
                  "Vprašajte, kako boste prejeli kartico in kako aktivirate NLB Klik, če je na voljo za vaš račun."
                ]
              },
              {
                "title": "Kdaj lahko uporabljate račun?",
                "markdown": "- V skladu s splošnimi pogoji poslovanja banke NLB lahko račun začnete uporabljati najpozneje naslednji delovni dan po sklenitvi pogodbe.\n- Ko vas študentski servis ali štipenditor prosi za podatke za nakazilo, navedite ime in IBAN, ki ste ju prejeli od banke.",
                "type": "result",
                "items": [
                  "V skladu s splošnimi pogoji poslovanja banke NLB lahko račun začnete uporabljati najpozneje naslednji delovni dan po sklenitvi pogodbe.",
                  "Ko vas študentski servis ali štipenditor prosi za podatke za nakazilo, navedite ime in IBAN, ki ste ju prejeli od banke."
                ]
              }
            ]
          }
        },
        "en": "## What do you check in the contract?\n\n- Check the name, address and the name of the account or package before signing.\n- Request your copy of the contract and check the IBAN.\n- Ask how to get a card and how to activate NLB Klik if it is available for your account.\n\n## When can you use the account?\n\n- According to the general terms and conditions of NLB, you can use the account no later than the next working day after the contract is concluded.\n- When your student employment agency or scholarship provider asks for payment details, give them the name and IBAN you received from the bank.",
        "sl": "## Kaj preverite v pogodbi?\n\n- Preden podpišete, preverite ime, naslov ter ime računa ali paketa.\n- Zahtevajte svoj izvod pogodbe in preverite IBAN računa.\n- Vprašajte, kako boste prejeli kartico in kako aktivirate NLB Klik, če je na voljo za vaš račun.\n\n## Kdaj lahko uporabljate račun?\n\n- V skladu s splošnimi pogoji poslovanja banke NLB lahko račun začnete uporabljati najpozneje naslednji delovni dan po sklenitvi pogodbe.\n- Ko vas študentski servis ali štipenditor prosi za podatke za nakazilo, navedite ime in IBAN, ki ste ju prejeli od banke."
      },
      "ciljna_skupina": "ALL"
    }
  ],
  "institutions": [
    "banka"
  ]
}'::jsonb;
    process_id uuid;
    step record;
    doc record;
    doc_id uuid;
    link jsonb;
    document_ids jsonb := '{}';
    institution_ids jsonb;
    missing_institution text;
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

    -- An explicit list manages links only for this guide. Legacy manifests leave them as they are.
    if content ? 'institutions' then
        select coalesce(jsonb_object_agg(i.koda, i.id), '{}'::jsonb)
        into institution_ids
        from public.ustanove i
        where (content->'institutions') ? i.koda;

        select code into missing_institution
        from jsonb_array_elements_text(content->'institutions') as institutions(code)
        where not (institution_ids ? code)
        limit 1;
        if found then
            raise exception 'Unknown institution % in %. Use a code from public.ustanove.',
                missing_institution, content->>'koda';
        end if;

        delete from public.postopek_ustanove
        where postopek_id = process_id
          and not exists (
              select 1 from jsonb_each_text(institution_ids) as i(code, id)
              where i.id::uuid = ustanova_id
          );
        insert into public.postopek_ustanove (postopek_id, ustanova_id, vrstni_red)
        select process_id, (institution_ids->>code)::uuid, position::smallint
        from jsonb_array_elements_text(content->'institutions') with ordinality as institutions(code, position)
        on conflict (postopek_id, ustanova_id) do update set vrstni_red = excluded.vrstni_red;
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
        "sr": "Važeći pasoš",
        "en": "Valid passport",
        "sl": "Veljaven potni list"
      },
      "kratek_opis": {
        "sr": "Pripremi važeći pasoš.",
        "en": "Prepare a valid passport.",
        "sl": "Pripravi veljaven potni list."
      },
      "podroben_opis": {
        "sr": "Ako ti treba novi pasoš, obrati se nadležnom organu svoje države. Način predaje i posebne uslove važenja proveri u uputstvu za korak.",
        "_meta": {
          "slug": "passport",
          "type": "licni_dokument"
        },
        "en": "If you need a new passport, contact the competent authority in your country. Check the instructions for this step for submission details and any special validity requirements.",
        "sl": "Če potrebuješ nov potni list, se obrni na pristojni organ svoje države. Način oddaje in posebne pogoje veljavnosti preveri v navodilih za korak."
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje pasoša",
        "en": "The authority in your country responsible for issuing passports",
        "sl": "Organ tvoje države, pristojen za izdajo potnih listov"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 1
    },
    "national-identity-card": {
      "id": "4971891d-f595-50ea-b39c-5dace08e7a63",
      "naziv": {
        "sr": "Lična karta",
        "en": "Identity card",
        "sl": "Osebna izkaznica"
      },
      "kratek_opis": {
        "sr": "Ličnom kartom možeš da dokažeš identitet.",
        "en": "You can use an identity card to prove your identity.",
        "sl": "Z osebno izkaznico lahko dokažeš istovetnost."
      },
      "podroben_opis": {
        "sr": "Ličnu kartu izdaje nadležni organ države koja ti izdaje dokument.",
        "_meta": {
          "slug": "national-identity-card",
          "type": "licni_dokument"
        },
        "en": "The competent authority of the country issuing your identity card is responsible for issuing it.",
        "sl": "Osebno izkaznico izda pristojni organ države, ki ti izdaja dokument."
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje lične karte",
        "en": "The authority in your country responsible for issuing identity cards",
        "sl": "Organ tvoje države, pristojen za izdajo osebnih izkaznic"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 2
    },
    "slovenian-tax-number-certificate": {
      "id": "be1abfd7-4194-5d40-8932-b1041d1b4f8c",
      "naziv": {
        "sr": "Potrdilo o dodeljeni davčni številki",
        "en": "Potrdilo o dodeljeni davčni številki — Tax number certificate",
        "sl": "Potrdilo o dodeljeni davčni številki"
      },
      "kratek_opis": {
        "sr": "Potvrda FURS-a na kojoj se nalazi dodeljeni slovenački poreski broj.",
        "en": "A FURS certificate showing your assigned Slovenian tax number.",
        "sl": "Potrdilo FURS z dodeljeno slovensko davčno številko."
      },
      "podroben_opis": {
        "sr": "Potvrda se po pravilu dostavlja poštom. Proveri lične podatke i sačuvaj potvrdu.",
        "_meta": {
          "slug": "slovenian-tax-number-certificate",
          "type": "potvrda"
        },
        "en": "The certificate usually arrives by post. Check your personal details and keep the certificate.",
        "sl": "Potrdilo se praviloma pošlje po pošti. Preveri osebne podatke in ga shrani."
      },
      "pristojna_ustanova": {
        "sr": "Finančna uprava Republike Slovenije (FURS)",
        "en": "Finančna uprava Republike Slovenije (FURS)",
        "sl": "Finančna uprava Republike Slovenije (FURS)"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 3
    },
    "study-admission": {
      "id": "00562d55-4fc6-538d-b842-54352189c8f0",
      "naziv": {
        "sr": "Potvrda o upisu ili odgovarajući dokaz o prijemu",
        "en": "Certificate of enrolment or other suitable proof of admission",
        "sl": "Potrdilo o vpisu ali ustrezno dokazilo o sprejemu"
      },
      "kratek_opis": {
        "sr": "Od ustanove traži potrdilo o vpisu ili drugi dokaz o prijemu koji odgovara tvom programu.",
        "en": "Ask the institution for a potrdilo o vpisu or other proof of admission that fits your programme.",
        "sl": "Pri ustanovi zaprosi za potrdilo o vpisu ali drugo dokazilo o sprejemu, ki ustreza tvojemu programu."
      },
      "podroben_opis": {
        "sr": "Za redovne studije obrati se studentskoj službi ustanove. Za razmenu ili obuku traži dokaz od ustanove ili organizacije koja vodi program. U odgovarajućim slučajevima potvrdu može izdati nadležni državni organ ili davalac stipendije.",
        "_meta": {
          "slug": "study-admission",
          "type": "potvrda"
        },
        "en": "For regular studies, contact the institution’s student services. For an exchange or training programme, ask the institution or organisation that runs it. Where applicable, the relevant public authority or scholarship provider can issue the certificate.",
        "sl": "Pri rednem študiju se obrni na študentski referat ustanove. Za izmenjavo ali usposabljanje zaprosi za dokazilo pri ustanovi ali organizaciji, ki izvaja program. Kjer je ustrezno, lahko potrdilo izda pristojni državni organ ali štipenditor."
      },
      "pristojna_ustanova": {
        "sr": "Obrazovna ustanova ili drugi nadležni izdavalac za tvoj program",
        "en": "The educational institution or another competent issuer for your programme",
        "sl": "Izobraževalna ustanova ali drug pristojni izdajatelj za tvoj program"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 4
    },
    "eu-residence-registration-card": {
      "id": "9aae1455-c989-5371-ae40-8197545f4902",
      "naziv": {
        "sr": "Potrdilo o prijavi prebivanja – kartica",
        "en": "Residence registration certificate (card)",
        "sl": "Potrdilo o prijavi prebivanja – kartica"
      },
      "kratek_opis": {
        "sr": "Preuzmi karticu nakon odobrenja zahteva.",
        "en": "Collect the card after the application is approved.",
        "sl": "Kartico prevzemite po odobritvi vloge."
      },
      "podroben_opis": {
        "sr": "Karticu preuzimaš u upravnoj enoti koja ju je izdala. Proveri lične podatke i datum isteka.",
        "_meta": {
          "slug": "eu-residence-registration-card",
          "type": "licni_dokument"
        },
        "en": "You collect the card from the administrative unit that issued it. Check your personal details and the expiry date.",
        "sl": "Kartico prevzamete v upravni enoti, ki jo je izdala. Preverite svoje osebne podatke in datum veljavnosti."
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota koja izdaje potvrdu",
        "en": "The administrative unit that issues the certificate",
        "sl": "Upravna enota, ki izda potrdilo"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 5
    },
    "study-permit-card": {
      "id": "337229cf-e2a3-5c38-917f-ca54b152cde5",
      "naziv": {
        "sr": "Kartica dozvole za privremeni boravak radi studiranja",
        "en": "Temporary residence permit card for studies",
        "sl": "Kartica dovoljenja za začasno prebivanje zaradi študija"
      },
      "kratek_opis": {
        "sr": "Karticu preuzimaš lično nakon odobrenja zahteva.",
        "en": "Collect the card in person after your application is approved.",
        "sl": "Kartico prevzamete osebno po odobritvi vloge."
      },
      "podroben_opis": {
        "sr": "Na kartici je kao osnov boravka navedeno študent. Pri preuzimanju proveri lične podatke i datum isteka.",
        "_meta": {
          "slug": "study-permit-card",
          "type": "licni_dokument"
        },
        "en": "The card lists študent (student) as the basis for residence. Check your personal details and the expiry date when you collect it.",
        "sl": "Na kartici je kot podlaga za prebivanje navedeno »študent«. Ob prevzemu preverite osebne podatke in datum veljavnosti."
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota koja izdaje dozvolu",
        "en": "The administrative unit that issues the permit",
        "sl": "Upravna enota, ki izda dovoljenje"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 6
    },
    "renewed-study-permit-card": {
      "id": "5ad404dd-50fb-542e-865f-6f659cef35be",
      "naziv": {
        "sr": "Nova kartica studentske boravišne dozvole",
        "en": "New student residence permit card",
        "sl": "Nova kartica dovoljenja za prebivanje za študente"
      },
      "kratek_opis": {
        "sr": "Preuzmi novu karticu na način označen u polju 20.",
        "en": "Retrieve the new card in the manner indicated in field 20.",
        "sl": "Novo kartico prevzemite na način, ki je naveden v polju 20."
      },
      "podroben_opis": {
        "sr": "Karticu uručuje organ ili pošta, prema izboru iz zahteva za produženje. Proveri lične podatke i datum isteka.",
        "_meta": {
          "slug": "renewed-study-permit-card",
          "type": "licni_dokument"
        },
        "en": "The card is served at the authority or by post, according to the option selected in your renewal application. Check your personal details and the expiry date.",
        "sl": "Kartica se vroči pri organu ali po pošti, kot ste izbrali v vlogi za podaljšanje. Preverite osebne podatke in datum veljavnosti."
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota koja izdaje dozvolu",
        "en": "The administrative unit that issues the permit",
        "sl": "Upravna enota, ki izda dovoljenje"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 7
    },
    "temporary-address-registration-certificate": {
      "id": "3cce36db-31f0-5bd6-8c5e-84aadb0f54ce",
      "naziv": {
        "sr": "Potvrda o prijavi ili odjavi privremenog prebivališta",
        "en": "Certificate of registration or deregistration of temporary residence",
        "sl": "Potrdilo o prijavi ali odjavi začasnega prebivališča"
      },
      "kratek_opis": {
        "sr": "Pripremi potvrdu koja dokazuje prijavu ili odjavu privremene adrese.",
        "en": "Prepare a certificate showing that your temporary address was registered or deregistered.",
        "sl": "Pripravi potrdilo o prijavi ali odjavi začasnega naslova."
      },
      "podroben_opis": {
        "sr": "Potvrdu zatraži od organa koji je evidentirao prijavu ili odjavu privremenog prebivališta.",
        "_meta": {
          "slug": "temporary-address-registration-certificate",
          "type": "potvrda"
        },
        "en": "Request the certificate from the authority that recorded the registration or deregistration of your temporary residence.",
        "sl": "Za potrdilo zaprosi pri organu, ki je evidentiral prijavo ali odjavo začasnega prebivališča."
      },
      "pristojna_ustanova": {
        "sr": "Organ nadležan za evidenciju privremenog prebivališta",
        "en": "The authority responsible for temporary residence records",
        "sl": "Organ, pristojen za evidenco začasnega prebivališča"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 8
    },
    "foreign-address-proof": {
      "id": "1f646cd7-f5d1-5e60-96b4-bacef52d6594",
      "naziv": {
        "sr": "Zvanični dokaz o adresi u inostranstvu",
        "en": "Official proof of overseas address",
        "sl": "Uradno potrdilo o naslovu v tujini"
      },
      "kratek_opis": {
        "sr": "Pripremi kopiju zvaničnog dokumenta koji potvrđuje tvoju adresu van Slovenije.",
        "en": "Prepare a copy of an official document that confirms your address outside Slovenia.",
        "sl": "Pripravite kopijo uradnega dokumenta, ki potrjuje vaš naslov zunaj Slovenije."
      },
      "podroben_opis": {
        "sr": "Zatraži dokaz od službe koja vodi evidenciju adresa u zemlji u kojoj živiš. U OTP poslovalnici proveri koji dokument banka prihvata za tvoju zemlju.",
        "_meta": {
          "slug": "foreign-address-proof",
          "type": "potvrda"
        },
        "en": "Request proof from the address registration office in the country where you live. At an OTP branch, check which document the bank accepts for your country.",
        "sl": "Zahtevajte potrdilo pri uradu za registracijo naslovov v državi, v kateri živite. V poslovalnici OTP preverite, kateri dokument banka sprejema za vašo državo."
      },
      "pristojna_ustanova": {
        "sr": "Nadležni organ u zemlji u kojoj živiš",
        "en": "The competent authority in the country where you live",
        "sl": "Pristojni organ v državi, v kateri živite"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 9
    },
    "otp-personal-account-agreement": {
      "id": "ce7d8529-6974-538a-9253-d5169e1f2182",
      "naziv": {
        "sr": "Ugovor o ličnom računu u OTP banci",
        "en": "Personal account agreement at OTP Bank",
        "sl": "Pogodba o osebnem računu pri OTP Banki"
      },
      "kratek_opis": {
        "sr": "Sačuvaj ugovor i podatke o računu.",
        "en": "Save the contract and account details.",
        "sl": "Shranite pogodbo in podatke o računu."
      },
      "podroben_opis": {
        "sr": "Preuzmi primerak ugovora i proveri podatke o računu, uključujući svoj IBAN.",
        "_meta": {
          "slug": "otp-personal-account-agreement",
          "type": "ostalo"
        },
        "en": "Get a copy of the agreement and check your account details, including your IBAN.",
        "sl": "Prevzemite svoj izvod pogodbe in preverite podatke o računu, vključno z IBAN-om."
      },
      "pristojna_ustanova": {
        "sr": "OTP banka",
        "en": "OTP Bank",
        "sl": "OTP banka"
      },
      "obrazec_url": null
    }
  },
  "naziv": {
    "sr": "Otvori račun u OTP banci",
    "en": "Open an account at OTP Bank",
    "sl": "Odprite račun pri OTP Banki"
  },
  "opis": {
    "sr": "Proveri uslove za Paket Vizija, pripremi dokumente i podnesi zahtev u OTP poslovalnici.",
    "_meta": {
      "target": "ALL",
      "status": "published"
    },
    "en": "Check the terms for Paket Vizija, prepare your documents and apply at an OTP Bank branch.",
    "sl": "Preverite pogoje za Paket Vizija, pripravite dokumente in oddajte vlogo v poslovalnici OTP banke."
  },
  "vrstni_red": 7,
  "steps": [
    {
      "id": "246abd65-8c40-50e4-bb68-7599db5485ca",
      "vrstni_red": 1,
      "naziv": {
        "sr": "Proveri da li ti odgovara Paket Vizija",
        "en": "Check if the Vizija Package is right for you",
        "sl": "Preverite, ali je paket Vizija pravi za vas."
      },
      "opis": {
        "sr": "## Ko može da otvori Paket Vizija?\n\n- Možeš da otvoriš paket od navršenih 18 godina do 27. rođendana ako imaš status redovnog studenta i nisi u redovnom radnom odnosu.\n- OTP može ponovo da traži potvrdu o studentskom statusu dok koristiš paket.\n\n## Šta ako ne ispunjavaš uslove?\n\n- Pitaj u OTP poslovalnici koji drugi račun možeš da otvoriš i koliko se naplaćuje njegovo vođenje.",
        "_meta": {
          "slug": "check-otp-account-options",
          "summary": {
            "sr": "Proveri uslove za Paket Vizija i pitaj za drugi račun ako ti paket ne odgovara.",
            "en": "Check whether you qualify for Paket Vizija and ask about another type of account if it is unsuitable.",
            "sl": "Preverite pogoje za Paket Vizija in se pozanimajte o drugem računu, če vam paket ne ustreza."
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
            ],
            "en": [
              {
                "title": "Who can open an account with Paket Vizija?",
                "markdown": "- You can open an account with the package if you are at least 18 and under 27, have full-time student status and are not in regular employment.\n- OTP may request proof of student status again while you are using the package.",
                "type": "eligibility",
                "items": [
                  "You can open an account with the package if you are at least 18 and under 27, have full-time student status and are not in regular employment.",
                  "OTP may request proof of student status again while you are using the package."
                ]
              },
              {
                "title": "What if you don''t meet the requirements?",
                "markdown": "- Ask at the OTP branch which other account you can open and how much it costs to maintain.",
                "type": "actions",
                "items": [
                  "Ask at the OTP branch which other account you can open and how much it costs to maintain."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kdo lahko odpre Paket Vizija?",
                "markdown": "- Paket lahko odprete, če ste dopolnili 18 let, še niste dopolnili 27 let, ste redni študent in niste v rednem delovnem razmerju.\n- OTP lahko med uporabo paketa ponovno zahteva dokazilo o statusu študenta.",
                "type": "eligibility",
                "items": [
                  "Paket lahko odprete, če ste dopolnili 18 let, še niste dopolnili 27 let, ste redni študent in niste v rednem delovnem razmerju.",
                  "OTP lahko med uporabo paketa ponovno zahteva dokazilo o statusu študenta."
                ]
              },
              {
                "title": "Kaj pa, če ne izpolnjujete pogojev?",
                "markdown": "- V poslovalnici OTP banke vprašajte, kateri drug račun lahko odprete in koliko stane njegovo vodenje.",
                "type": "actions",
                "items": [
                  "V poslovalnici OTP banke vprašajte, kateri drug račun lahko odprete in koliko stane njegovo vodenje."
                ]
              }
            ]
          }
        },
        "en": "## Who can open an account with Paket Vizija?\n\n- You can open an account with the package if you are at least 18 and under 27, have full-time student status and are not in regular employment.\n- OTP may request proof of student status again while you are using the package.\n\n## What if you don''t meet the requirements?\n\n- Ask at the OTP branch which other account you can open and how much it costs to maintain.",
        "sl": "## Kdo lahko odpre Paket Vizija?\n\n- Paket lahko odprete, če ste dopolnili 18 let, še niste dopolnili 27 let, ste redni študent in niste v rednem delovnem razmerju.\n- OTP lahko med uporabo paketa ponovno zahteva dokazilo o statusu študenta.\n\n## Kaj pa, če ne izpolnjujete pogojev?\n\n- V poslovalnici OTP banke vprašajte, kateri drug račun lahko odprete in koliko stane njegovo vodenje."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "f55c2ef0-48a0-5394-9919-92a5f0174270",
      "vrstni_red": 2,
      "naziv": {
        "sr": "Pripremi dokumente za OTP",
        "en": "Prepare your documents for OTP Bank",
        "sl": "Pripravite dokumente za OTP"
      },
      "opis": {
        "sr": "## Šta treba da poneseš?\n\n- Ako si državljanin zemlje van EU, ponesi važeći pasoš. Ako si državljanin EU, možeš poneti važeći pasoš ili važeću ličnu kartu države članice EU.\n- Ponesi FURS-ovu potvrdu o dodeljenom slovenačkom poreskom broju. Ako ga još nemaš, prvo ga zatraži od FURS-a.\n- Od studentske službe zatraži važeću potvrdu o upisu (potrdilo o vpisu). OTP za strane studente traži original ili kopiju potvrde o školovanju, pa ponesi potvrdu i ako već imaš studentsku karticu.\n\n## Koji dokaz o boravku i adresi ti treba?\n\n- Ako živiš u Sloveniji, ponesi važeću dozvolu za boravak ako je to tvoj dokument o boravku. Ako si državljanin EU, EGP-a ili Švajcarske, ponesi odgovarajuće potrdilo o prijavi prebivanja za privremeni ili stalni boravak.\n- Ako živiš u Sloveniji, pripremi i kopiju dokaza o prijavljenoj privremenoj ili stalnoj adresi koji izdaje upravna enota. Kao dokaz adrese OTP prihvata i kopiju identifikacione kartice na kojoj se vidi adresa u Sloveniji, ako ju je izdao organ u EU, EGP-u, Švajcarskoj, Kanadi, Ujedinjenom Kraljevstvu ili SAD.\n- Ako živiš van Slovenije i studiraš u Sloveniji, ponesi kopiju zvaničnog dokaza o adresi u inostranstvu i potvrdu o upisu. U poslovalnici obavezno proveri koji dokaz adrese prihvataju za tvoju zemlju.",
        "_meta": {
          "slug": "prepare-otp-documents",
          "summary": {
            "sr": "Ako si državljanin zemlje van EU, ponesi važeći pasoš. Kao državljanin EU možeš poneti pasoš ili važeću ličnu kartu države članice EU. Pripremi i potvrde o poreskom broju i upisu, kao i dokumente prema mestu boravka.",
            "en": "If you are a citizen of a country outside the EU, bring a valid passport. If you are an EU citizen, you can bring a passport or a valid identity card issued by an EU member state. Also prepare proof of your tax number and enrolment, and the documents that apply to where you live.",
            "sl": "Če ste državljan države zunaj EU, prinesite veljaven potni list. Če ste državljan EU, lahko prinesete potni list ali veljavno osebno izkaznico države članice EU. Pripravite tudi potrdili o davčni številki in vpisu ter dokumente glede na kraj prebivanja."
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
                "sr": "Ponesi važeći pasoš ako si državljanin zemlje van EU ili ako ga kao državljanin EU koristiš umesto lične karte.",
                "en": "Bring a valid passport if you are a citizen of a country outside the EU, or if you are an EU citizen and use it instead of a national identity card.",
                "sl": "S seboj prinesite veljaven potni list, če ste državljan države zunaj EU ali če ste državljan EU in ga uporabljate namesto nacionalne osebne izkaznice."
              }
            },
            {
              "slug": "national-identity-card",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ponesi važeću ličnu kartu države članice EU ako si državljanin EU i koristiš je umesto pasoša.",
                "en": "Bring a valid identity card from an EU member state if you are an EU citizen and use it instead of a passport.",
                "sl": "Prinesite veljavno osebno izkaznico države članice EU, če ste državljan EU in jo uporabljate namesto potnega lista."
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
                "sr": "Ponesi ako si državljanin EU, EGP-a ili Švajcarske i imaš privremeni boravak u Sloveniji. Za stalni boravak ponesi odgovarajuću potvrdu o prijavi stalnog boravka.",
                "en": "Bring this if you are a citizen of the EU, the EEA or Switzerland and have temporary residence in Slovenia. For permanent residence, bring the relevant certificate of permanent residence registration.",
                "sl": "Dokazilo prinesite, če ste državljan EU, EGP ali Švice in imate v Sloveniji začasno prebivanje. Za stalno prebivanje prinesite ustrezno potrdilo o prijavi stalnega prebivanja."
              }
            },
            {
              "slug": "study-permit-card",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ponesi ako živiš u Sloveniji i ovo je tvoja važeća dozvola za boravak.",
                "en": "Carry this if you live in Slovenia and this is your valid residence permit.",
                "sl": "To imejte pri sebi, če živite v Sloveniji in je to vaše veljavno dovoljenje za prebivanje."
              }
            },
            {
              "slug": "renewed-study-permit-card",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ponesi ako živiš u Sloveniji i ova kartica ti je trenutno važeća dozvola za boravak.",
                "en": "Carry this if you live in Slovenia and this card is your currently valid residence permit.",
                "sl": "To imejte pri sebi, če živite v Sloveniji in je ta kartica vaše trenutno veljavno dovoljenje za prebivanje."
              }
            },
            {
              "slug": "temporary-address-registration-certificate",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ako živiš u Sloveniji i dokazuješ privremenu adresu potvrdom upravne enote, ponesi kopiju potvrde o prijavi. Za stalnu adresu pripremi odgovarajući dokaz.",
                "en": "If you live in Slovenia and use a certificate from the administrative unit to prove your temporary address, bring a copy of the address registration certificate. Prepare the appropriate proof for a permanent address.",
                "sl": "Če živite v Sloveniji in začasni naslov dokazujete s potrdilom upravne enote, prinesite kopijo potrdila o prijavi. Za stalni naslov pripravite ustrezno dokazilo."
              }
            },
            {
              "slug": "foreign-address-proof",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ponesi kopiju ako živiš van Slovenije i studiraš u Sloveniji.",
                "en": "Bring a copy if you live outside Slovenia and study in Slovenia.",
                "sl": "Če živite zunaj Slovenije in študirate v Sloveniji, prinesite kopijo."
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
            ],
            "en": [
              {
                "title": "What should you bring?",
                "markdown": "- If you are a national of a country outside the EU, bring a valid passport. If you are an EU national, you may bring a valid passport or a valid national identity card of an EU member state.\n- Bring the FURS certificate of your assigned Slovenian tax number. If you do not have it yet, request it from FURS first.\n- Ask your student services office for a valid certificate of enrolment (potrdilo o vpisu). OTP Bank requires an original or a copy of proof of studies from international students. Bring the certificate even if you already have a student card.",
                "type": "actions",
                "items": [
                  "If you are a national of a country outside the EU, bring a valid passport. If you are an EU national, you may bring a valid passport or a valid national identity card of an EU member state.",
                  "Bring the FURS certificate of your assigned Slovenian tax number. If you do not have it yet, request it from FURS first.",
                  "Ask your student services office for a valid certificate of enrolment (potrdilo o vpisu). OTP Bank requires an original or a copy of proof of studies from international students. Bring the certificate even if you already have a student card."
                ]
              },
              {
                "title": "What proof of residence and address do you need?",
                "markdown": "- If you live in Slovenia, bring a valid residence permit if that is your residence document. If you are an EU, EEA or Swiss citizen, bring the relevant residence registration certificate (potrdilo o prijavi prebivanja) or permanent residence registration certificate (potrdilo o prijavi stalnega prebivanja).\n- If you live in Slovenia, also prepare a copy of the proof of your registered temporary or permanent address issued by the administrative unit. For proof of address, OTP Bank also accepts a copy of an identification card showing an address in Slovenia if it was issued by an authority in the EU, EEA, Switzerland, Canada, the United Kingdom or the United States.\n- If you live outside Slovenia and study in Slovenia, bring a copy of your official proof of address abroad and your enrolment certificate. At the branch office, be sure to check which proof of address they accept for your country.",
                "type": "actions",
                "items": [
                  "If you live in Slovenia, bring a valid residence permit if that is your residence document. If you are an EU, EEA or Swiss citizen, bring the relevant residence registration certificate (potrdilo o prijavi prebivanja) or permanent residence registration certificate (potrdilo o prijavi stalnega prebivanja).",
                  "If you live in Slovenia, also prepare a copy of the proof of your registered temporary or permanent address issued by the administrative unit. For proof of address, OTP Bank also accepts a copy of an identification card showing an address in Slovenia if it was issued by an authority in the EU, EEA, Switzerland, Canada, the United Kingdom or the United States.",
                  "If you live outside Slovenia and study in Slovenia, bring a copy of your official proof of address abroad and your enrolment certificate. At the branch office, be sure to check which proof of address they accept for your country."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kaj morate prinesti?",
                "markdown": "- Če ste državljan države zunaj EU, s seboj prinesite veljaven potni list. Če ste državljan EU, lahko s seboj prinesete veljaven potni list ali veljavno osebno izkaznico države članice EU.\n- Prinesite potrdilo FURS o dodeljeni slovenski davčni številki. Če ga še nimate, ga najprej zahtevajte pri FURS.\n- Pri študentskem referatu zaprosite za veljavno potrdilo o vpisu. OTP banka od tujih študentov zahteva izvirnik ali kopijo potrdila o šolanju. Prinesite ga, tudi če že imate študentsko izkaznico.",
                "type": "actions",
                "items": [
                  "Če ste državljan države zunaj EU, s seboj prinesite veljaven potni list. Če ste državljan EU, lahko s seboj prinesete veljaven potni list ali veljavno osebno izkaznico države članice EU.",
                  "Prinesite potrdilo FURS o dodeljeni slovenski davčni številki. Če ga še nimate, ga najprej zahtevajte pri FURS.",
                  "Pri študentskem referatu zaprosite za veljavno potrdilo o vpisu. OTP banka od tujih študentov zahteva izvirnik ali kopijo potrdila o šolanju. Prinesite ga, tudi če že imate študentsko izkaznico."
                ]
              },
              {
                "title": "Katero dokazilo o prebivanju in naslovu potrebujete?",
                "markdown": "- Če živite v Sloveniji, prinesite veljavno dovoljenje za prebivanje, če je to vaša listina o prebivanju. Če ste državljan EU, EGP ali Švice, prinesite ustrezno potrdilo o prijavi prebivanja oziroma potrdilo o prijavi stalnega prebivanja.\n- Če živite v Sloveniji, pripravite tudi kopijo dokazila o prijavljenem začasnem ali stalnem naslovu, ki ga izda upravna enota. Kot dokazilo o naslovu OTP banka sprejme tudi kopijo identifikacijske kartice s slovenskim naslovom, če jo je izdal organ v EU, EGP, Švici, Kanadi, Združenem kraljestvu ali ZDA.\n- Če živite zunaj Slovenije in študirate v Sloveniji, prinesite kopijo uradnega dokazila o naslovu v tujini in potrdilo o vpisu. V poslovalnici preverite, katero dokazilo o naslovu sprejemajo za vašo državo.",
                "type": "actions",
                "items": [
                  "Če živite v Sloveniji, prinesite veljavno dovoljenje za prebivanje, če je to vaša listina o prebivanju. Če ste državljan EU, EGP ali Švice, prinesite ustrezno potrdilo o prijavi prebivanja oziroma potrdilo o prijavi stalnega prebivanja.",
                  "Če živite v Sloveniji, pripravite tudi kopijo dokazila o prijavljenem začasnem ali stalnem naslovu, ki ga izda upravna enota. Kot dokazilo o naslovu OTP banka sprejme tudi kopijo identifikacijske kartice s slovenskim naslovom, če jo je izdal organ v EU, EGP, Švici, Kanadi, Združenem kraljestvu ali ZDA.",
                  "Če živite zunaj Slovenije in študirate v Sloveniji, prinesite kopijo uradnega dokazila o naslovu v tujini in potrdilo o vpisu. V poslovalnici preverite, katero dokazilo o naslovu sprejemajo za vašo državo."
                ]
              }
            ]
          }
        },
        "en": "## What should you bring?\n\n- If you are a national of a country outside the EU, bring a valid passport. If you are an EU national, you may bring a valid passport or a valid national identity card of an EU member state.\n- Bring the FURS certificate of your assigned Slovenian tax number. If you do not have it yet, request it from FURS first.\n- Ask your student services office for a valid certificate of enrolment (potrdilo o vpisu). OTP Bank requires an original or a copy of proof of studies from international students. Bring the certificate even if you already have a student card.\n\n## What proof of residence and address do you need?\n\n- If you live in Slovenia, bring a valid residence permit if that is your residence document. If you are an EU, EEA or Swiss citizen, bring the relevant residence registration certificate (potrdilo o prijavi prebivanja) or permanent residence registration certificate (potrdilo o prijavi stalnega prebivanja).\n- If you live in Slovenia, also prepare a copy of the proof of your registered temporary or permanent address issued by the administrative unit. For proof of address, OTP Bank also accepts a copy of an identification card showing an address in Slovenia if it was issued by an authority in the EU, EEA, Switzerland, Canada, the United Kingdom or the United States.\n- If you live outside Slovenia and study in Slovenia, bring a copy of your official proof of address abroad and your enrolment certificate. At the branch office, be sure to check which proof of address they accept for your country.",
        "sl": "## Kaj morate prinesti?\n\n- Če ste državljan države zunaj EU, s seboj prinesite veljaven potni list. Če ste državljan EU, lahko s seboj prinesete veljaven potni list ali veljavno osebno izkaznico države članice EU.\n- Prinesite potrdilo FURS o dodeljeni slovenski davčni številki. Če ga še nimate, ga najprej zahtevajte pri FURS.\n- Pri študentskem referatu zaprosite za veljavno potrdilo o vpisu. OTP banka od tujih študentov zahteva izvirnik ali kopijo potrdila o šolanju. Prinesite ga, tudi če že imate študentsko izkaznico.\n\n## Katero dokazilo o prebivanju in naslovu potrebujete?\n\n- Če živite v Sloveniji, prinesite veljavno dovoljenje za prebivanje, če je to vaša listina o prebivanju. Če ste državljan EU, EGP ali Švice, prinesite ustrezno potrdilo o prijavi prebivanja oziroma potrdilo o prijavi stalnega prebivanja.\n- Če živite v Sloveniji, pripravite tudi kopijo dokazila o prijavljenem začasnem ali stalnem naslovu, ki ga izda upravna enota. Kot dokazilo o naslovu OTP banka sprejme tudi kopijo identifikacijske kartice s slovenskim naslovom, če jo je izdal organ v EU, EGP, Švici, Kanadi, Združenem kraljestvu ali ZDA.\n- Če živite zunaj Slovenije in študirate v Sloveniji, prinesite kopijo uradnega dokazila o naslovu v tujini in potrdilo o vpisu. V poslovalnici preverite, katero dokazilo o naslovu sprejemajo za vašo državo."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "fd921a7e-e347-5067-b0b9-5b72b91eb83a",
      "vrstni_red": 3,
      "naziv": {
        "sr": "Podnesi zahtev i proveri naknade",
        "en": "Submit your application and check fees",
        "sl": "Oddajte vlogo in preverite nadomestila"
      },
      "opis": {
        "sr": "## Gde podnosiš zahtev?\n\n- Idi u OTP poslovalnicu i zatraži otvaranje računa sa paketom Vizija. Možeš reći „Dober dan, sem tuji študent in bi želel odpreti osebni račun s paketom Vizija.“\n- OTP za digitalno otvaranje novog računa kroz mBank@Net traži slovenačko državljanstvo i poresku rezidentnost samo u Sloveniji. Ako nemaš slovenačko državljanstvo, idi u poslovalnicu.\n\n## Šta popunjavaš u banci?\n\n- Predaj dokumente i proveri da li su podaci o adresi u zahtevu tačni.\n- OTP od novih klijenata prikuplja podatke o poreskoj rezidentnosti na obrascu koji zove samopotrdilo. U poslovalnici obavezno zatraži aktuelni obrazac i proveri šta treba da upišeš. Pripremi podatke o državama u kojima si poreski rezident i poreske brojeve koje tamo imaš.\n\n## Koje naknade da proveriš?\n\n- Prema cenovniku od 1. oktobra 2026, otvaranje prvog računa i vođenje Paketa za mlade su bez naknade. U istom cenovniku banka posebno navodi 5,10 EUR mesečno za račun za nerezidente.\n- Pre potpisa obavezno proveri koju vrstu računa će ti banka otvoriti i koje jednokratne i mesečne naknade važe za tvoj status.",
        "_meta": {
          "slug": "submit-otp-application",
          "summary": {
            "sr": "Predaj dokumente u OTP poslovalnici. Tamo proveri koju izjavu banka traži i koliko će koštati tvoj račun.",
            "en": "Submit your documents at an OTP Bank branch. Check which declaration the bank requires and what your account will cost.",
            "sl": "Dokumente oddajte v poslovalnici OTP banke. Tam preverite, katero izjavo banka zahteva in koliko bo stalo vodenje vašega računa."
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
            ],
            "en": [
              {
                "title": "Where do you submit the application?",
                "markdown": "- Go to an OTP Bank branch and ask to open an account with Paket Vizija. You can say: “Dober dan, sem tuji študent in bi želel odpreti osebni račun s paketom Vizija.”\n- To open a new account digitally through mBank@Net, OTP Bank requires Slovenian citizenship and tax residency in Slovenia only. If you do not have Slovenian citizenship, visit a branch.",
                "type": "location",
                "items": [
                  "Go to an OTP Bank branch and ask to open an account with Paket Vizija. You can say: “Dober dan, sem tuji študent in bi želel odpreti osebni račun s paketom Vizija.”",
                  "To open a new account digitally through mBank@Net, OTP Bank requires Slovenian citizenship and tax residency in Slovenia only. If you do not have Slovenian citizenship, visit a branch."
                ]
              },
              {
                "title": "What do you fill in at the bank?",
                "markdown": "- Submit the documents and check that the address details in the application are correct.\n- OTP Bank collects tax residency information from new customers using a form called samopotrdilo (self-certification). Ask the branch for the current form and check what you need to enter. Prepare the countries where you are tax resident and the tax numbers you hold there.",
                "type": "actions",
                "items": [
                  "Submit the documents and check that the address details in the application are correct.",
                  "OTP Bank collects tax residency information from new customers using a form called samopotrdilo (self-certification). Ask the branch for the current form and check what you need to enter. Prepare the countries where you are tax resident and the tax numbers you hold there."
                ]
              },
              {
                "title": "Which fees should you check?",
                "markdown": "- The tariff dated 1 October 2026 lists no fee for opening a first account or maintaining Paket za mlade. It separately lists EUR 5.10 per month for a non-resident account.\n- Before signing, be sure to check what type of account the bank will open for you and which one-off and monthly fees apply to your status.",
                "type": "fees",
                "items": [
                  "The tariff dated 1 October 2026 lists no fee for opening a first account or maintaining Paket za mlade. It separately lists EUR 5.10 per month for a non-resident account.",
                  "Before signing, be sure to check what type of account the bank will open for you and which one-off and monthly fees apply to your status."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kje se vloži vloga?",
                "markdown": "- Obiščite poslovalnico OTP banke in zaprosite za odprtje računa s paketom Vizija. Lahko rečete: »Dober dan, sem tuji študent in bi želel odpreti osebni račun s paketom Vizija.«\n- Za digitalno odprtje novega računa prek mBank@Net OTP banka zahteva slovensko državljanstvo in davčno rezidentstvo izključno v Sloveniji. Če nimate slovenskega državljanstva, obiščite poslovalnico.",
                "type": "location",
                "items": [
                  "Obiščite poslovalnico OTP banke in zaprosite za odprtje računa s paketom Vizija. Lahko rečete: »Dober dan, sem tuji študent in bi želel odpreti osebni račun s paketom Vizija.«",
                  "Za digitalno odprtje novega računa prek mBank@Net OTP banka zahteva slovensko državljanstvo in davčno rezidentstvo izključno v Sloveniji. Če nimate slovenskega državljanstva, obiščite poslovalnico."
                ]
              },
              {
                "title": "Kaj izpolnite v banki?",
                "markdown": "- Predložite dokumente in preverite, ali so podatki o naslovu v vlogi pravilni.\n- OTP banka od novih strank zbira podatke o davčnem rezidentstvu z obrazcem, ki ga imenuje samopotrdilo. V poslovalnici obvezno zahtevajte veljavni obrazec in preverite, kaj morate vpisati. Pripravite podatke o državah, v katerih ste davčni rezident, in davčne številke, ki jih imate v teh državah.",
                "type": "actions",
                "items": [
                  "Predložite dokumente in preverite, ali so podatki o naslovu v vlogi pravilni.",
                  "OTP banka od novih strank zbira podatke o davčnem rezidentstvu z obrazcem, ki ga imenuje samopotrdilo. V poslovalnici obvezno zahtevajte veljavni obrazec in preverite, kaj morate vpisati. Pripravite podatke o državah, v katerih ste davčni rezident, in davčne številke, ki jih imate v teh državah."
                ]
              },
              {
                "title": "Katera nadomestila preverite?",
                "markdown": "- Po ceniku z dne 1. oktobra 2026 sta odprtje prvega računa in vodenje Paketa za mlade brez nadomestila. V istem ceniku banka posebej navaja 5,10 EUR mesečno za račun nerezidenta.\n- Pred podpisom se prepričajte, kakšno vrsto računa vam bo banka odprla in katere enkratne ter mesečne provizije veljajo za vaš status.",
                "type": "fees",
                "items": [
                  "Po ceniku z dne 1. oktobra 2026 sta odprtje prvega računa in vodenje Paketa za mlade brez nadomestila. V istem ceniku banka posebej navaja 5,10 EUR mesečno za račun nerezidenta.",
                  "Pred podpisom se prepričajte, kakšno vrsto računa vam bo banka odprla in katere enkratne ter mesečne provizije veljajo za vaš status."
                ]
              }
            ]
          }
        },
        "en": "## Where do you submit the application?\n\n- Go to an OTP Bank branch and ask to open an account with Paket Vizija. You can say: “Dober dan, sem tuji študent in bi želel odpreti osebni račun s paketom Vizija.”\n- To open a new account digitally through mBank@Net, OTP Bank requires Slovenian citizenship and tax residency in Slovenia only. If you do not have Slovenian citizenship, visit a branch.\n\n## What do you fill in at the bank?\n\n- Submit the documents and check that the address details in the application are correct.\n- OTP Bank collects tax residency information from new customers using a form called samopotrdilo (self-certification). Ask the branch for the current form and check what you need to enter. Prepare the countries where you are tax resident and the tax numbers you hold there.\n\n## Which fees should you check?\n\n- The tariff dated 1 October 2026 lists no fee for opening a first account or maintaining Paket za mlade. It separately lists EUR 5.10 per month for a non-resident account.\n- Before signing, be sure to check what type of account the bank will open for you and which one-off and monthly fees apply to your status.",
        "sl": "## Kje se vloži vloga?\n\n- Obiščite poslovalnico OTP banke in zaprosite za odprtje računa s paketom Vizija. Lahko rečete: »Dober dan, sem tuji študent in bi želel odpreti osebni račun s paketom Vizija.«\n- Za digitalno odprtje novega računa prek mBank@Net OTP banka zahteva slovensko državljanstvo in davčno rezidentstvo izključno v Sloveniji. Če nimate slovenskega državljanstva, obiščite poslovalnico.\n\n## Kaj izpolnite v banki?\n\n- Predložite dokumente in preverite, ali so podatki o naslovu v vlogi pravilni.\n- OTP banka od novih strank zbira podatke o davčnem rezidentstvu z obrazcem, ki ga imenuje samopotrdilo. V poslovalnici obvezno zahtevajte veljavni obrazec in preverite, kaj morate vpisati. Pripravite podatke o državah, v katerih ste davčni rezident, in davčne številke, ki jih imate v teh državah.\n\n## Katera nadomestila preverite?\n\n- Po ceniku z dne 1. oktobra 2026 sta odprtje prvega računa in vodenje Paketa za mlade brez nadomestila. V istem ceniku banka posebej navaja 5,10 EUR mesečno za račun nerezidenta.\n- Pred podpisom se prepričajte, kakšno vrsto računa vam bo banka odprla in katere enkratne ter mesečne provizije veljajo za vaš status."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "005d86f8-fdf4-527d-a223-37bd307f2231",
      "vrstni_red": 4,
      "naziv": {
        "sr": "Potpiši ugovor i preuzmi podatke o računu",
        "en": "Sign the contract and get your account details",
        "sl": "Podpišite pogodbo in prevzemite podatke o računu"
      },
      "opis": {
        "sr": "## Šta dobijaš?\n\n- Kada banka odobri zahtev, pročitaj i potpiši ugovor. Sačuvaj svoj primerak i proveri IBAN.\n- Pitaj kako ćeš dobiti debitnu Visa karticu i PIN i kako da aktiviraš karticu.\n- Ako želiš digitalno bankarstvo, traži uputstvo za aktivaciju mobilne aplikacije mBank@Net i pristup veb bankarstvu Bank@Net.",
        "_meta": {
          "slug": "receive-otp-account",
          "summary": {
            "sr": "Sačuvaj ugovor i proveri IBAN, preuzimanje kartice i pristup digitalnom bankarstvu.",
            "en": "Save the contract and verify the IBAN, card collection and access to digital banking.",
            "sl": "Shranite pogodbo ter preverite IBAN, način prevzema kartice in dostop do digitalnega bančništva."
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
                "sr": "Dobijaš nakon odobrenja zahteva i potpisa ugovora.",
                "en": "You receive the agreement after the application is approved and the contract is signed.",
                "sl": "Pogodbo prejmete po odobritvi vloge in podpisu pogodbe."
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
            ],
            "en": [
              {
                "title": "What do you get?",
                "markdown": "- When the bank approves the request, read and sign the contract. Keep your copy and check the IBAN.\n- Ask how to get a Visa debit card and a PIN, and how to activate the card.\n- If you want to use digital banking, ask how to activate the mBank@Net mobile app and access Bank@Net online banking.",
                "type": "result",
                "items": [
                  "When the bank approves the request, read and sign the contract. Keep your copy and check the IBAN.",
                  "Ask how to get a Visa debit card and a PIN, and how to activate the card.",
                  "If you want to use digital banking, ask how to activate the mBank@Net mobile app and access Bank@Net online banking."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kaj prejmete?",
                "markdown": "- Ko banka odobri zahtevek, preberite in podpišite pogodbo. Shranite svoj izvod in preverite IBAN.\n- Vprašajte, kako pridobiti debetno kartico Visa in PIN ter kako kartico aktivirati.\n- Če želite uporabljati digitalno bančništvo, prosite za navodila za aktivacijo mobilne aplikacije mBank@Net in dostop do spletne banke Bank@Net.",
                "type": "result",
                "items": [
                  "Ko banka odobri zahtevek, preberite in podpišite pogodbo. Shranite svoj izvod in preverite IBAN.",
                  "Vprašajte, kako pridobiti debetno kartico Visa in PIN ter kako kartico aktivirati.",
                  "Če želite uporabljati digitalno bančništvo, prosite za navodila za aktivacijo mobilne aplikacije mBank@Net in dostop do spletne banke Bank@Net."
                ]
              }
            ]
          }
        },
        "en": "## What do you get?\n\n- When the bank approves the request, read and sign the contract. Keep your copy and check the IBAN.\n- Ask how to get a Visa debit card and a PIN, and how to activate the card.\n- If you want to use digital banking, ask how to activate the mBank@Net mobile app and access Bank@Net online banking.",
        "sl": "## Kaj prejmete?\n\n- Ko banka odobri zahtevek, preberite in podpišite pogodbo. Shranite svoj izvod in preverite IBAN.\n- Vprašajte, kako pridobiti debetno kartico Visa in PIN ter kako kartico aktivirati.\n- Če želite uporabljati digitalno bančništvo, prosite za navodila za aktivacijo mobilne aplikacije mBank@Net in dostop do spletne banke Bank@Net."
      },
      "ciljna_skupina": "ALL"
    }
  ],
  "institutions": [
    "banka"
  ]
}'::jsonb;
    process_id uuid;
    step record;
    doc record;
    doc_id uuid;
    link jsonb;
    document_ids jsonb := '{}';
    institution_ids jsonb;
    missing_institution text;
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

    -- An explicit list manages links only for this guide. Legacy manifests leave them as they are.
    if content ? 'institutions' then
        select coalesce(jsonb_object_agg(i.koda, i.id), '{}'::jsonb)
        into institution_ids
        from public.ustanove i
        where (content->'institutions') ? i.koda;

        select code into missing_institution
        from jsonb_array_elements_text(content->'institutions') as institutions(code)
        where not (institution_ids ? code)
        limit 1;
        if found then
            raise exception 'Unknown institution % in %. Use a code from public.ustanove.',
                missing_institution, content->>'koda';
        end if;

        delete from public.postopek_ustanove
        where postopek_id = process_id
          and not exists (
              select 1 from jsonb_each_text(institution_ids) as i(code, id)
              where i.id::uuid = ustanova_id
          );
        insert into public.postopek_ustanove (postopek_id, ustanova_id, vrstni_red)
        select process_id, (institution_ids->>code)::uuid, position::smallint
        from jsonb_array_elements_text(content->'institutions') with ordinality as institutions(code, position)
        on conflict (postopek_id, ustanova_id) do update set vrstni_red = excluded.vrstni_red;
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

-- Guide: zamenjava_tujega_vozniskega_dovoljenja
-- Imports one validated guide atomically. Generated seed data comes from process.json and Markdown.
-- Used by the AuslenderSI Python importer and local Supabase initialization.
do $import$
declare
    content jsonb := '{
  "koda": "zamenjava_tujega_vozniskega_dovoljenja",
  "ciljna_skupina": "ALL",
  "drzava_koda": null,
  "documents": {
    "foreign-driving-licence": {
      "id": "b71554a1-53e4-53cb-95cd-b021a3530200",
      "naziv": {
        "sr": "Važeća strana vozačka dozvola",
        "en": "Valid foreign driving licence",
        "sl": "Veljavno tuje vozniško dovoljenje"
      },
      "kratek_opis": {
        "sr": "Ponesi original dozvole koju menjaš.",
        "en": "Bring the original licence you are exchanging.",
        "sl": "Prinesi izvirnik dovoljenja, ki ga želiš zamenjati."
      },
      "podroben_opis": {
        "sr": "Pripremi karticu čije kategorije želiš da preneseš. Sa upravnom enotom dogovori kada predaješ original.",
        "_meta": {
          "slug": "foreign-driving-licence",
          "type": "licni_dokument"
        },
        "en": "Prepare the card showing the categories you want to transfer. Agree with the administrative unit when to surrender the original.",
        "sl": "Pripravi kartico s kategorijami, ki jih želiš prenesti. Z upravno enoto se dogovori, kdaj oddaš izvirnik."
      },
      "pristojna_ustanova": {
        "sr": "Organ koji je izdao stranu vozačku dozvolu",
        "en": "Authority that issued the foreign licence",
        "sl": "Organ, ki je izdal tuje vozniško dovoljenje"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 1
    },
    "passport": {
      "id": "3a80059b-4c17-5be4-b9e4-cfdba6774d6d",
      "naziv": {
        "sr": "Važeći pasoš",
        "en": "Valid passport",
        "sl": "Veljaven potni list"
      },
      "kratek_opis": {
        "sr": "Pripremi važeći pasoš.",
        "en": "Prepare a valid passport.",
        "sl": "Pripravi veljaven potni list."
      },
      "podroben_opis": {
        "sr": "Ako ti treba novi pasoš, obrati se nadležnom organu svoje države. Način predaje i posebne uslove važenja proveri u uputstvu za korak.",
        "_meta": {
          "slug": "passport",
          "type": "licni_dokument"
        },
        "en": "If you need a new passport, contact the competent authority in your country. Check the instructions for this step for submission details and any special validity requirements.",
        "sl": "Če potrebuješ nov potni list, se obrni na pristojni organ svoje države. Način oddaje in posebne pogoje veljavnosti preveri v navodilih za korak."
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje pasoša",
        "en": "The authority in your country responsible for issuing passports",
        "sl": "Organ tvoje države, pristojen za izdajo potnih listov"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 2
    },
    "national-identity-card": {
      "id": "4971891d-f595-50ea-b39c-5dace08e7a63",
      "naziv": {
        "sr": "Lična karta",
        "en": "Identity card",
        "sl": "Osebna izkaznica"
      },
      "kratek_opis": {
        "sr": "Ličnom kartom možeš da dokažeš identitet.",
        "en": "You can use an identity card to prove your identity.",
        "sl": "Z osebno izkaznico lahko dokažeš istovetnost."
      },
      "podroben_opis": {
        "sr": "Ličnu kartu izdaje nadležni organ države koja ti izdaje dokument.",
        "_meta": {
          "slug": "national-identity-card",
          "type": "licni_dokument"
        },
        "en": "The competent authority of the country issuing your identity card is responsible for issuing it.",
        "sl": "Osebno izkaznico izda pristojni organ države, ki ti izdaja dokument."
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje lične karte",
        "en": "The authority in your country responsible for issuing identity cards",
        "sl": "Organ tvoje države, pristojen za izdajo osebnih izkaznic"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 3
    },
    "driving-licence-photo": {
      "id": "d3a021c2-12ad-591f-bdfe-704ef65e13d5",
      "naziv": {
        "sr": "Fotografija ili broj e-fotografije za vozačku dozvolu",
        "en": "Driving licence photo or electronic photo reference",
        "sl": "Fotografija ali referenca e-fotografije za vozniško dovoljenje"
      },
      "kratek_opis": {
        "sr": "Pripremi fotografiju 35 × 45 mm ili broj e-fotografije ovlašćenog fotografa.",
        "en": "Prepare a 35 × 45 mm photo or an electronic photo reference from an authorised photographer.",
        "sl": "Pripravi fotografijo 35 × 45 mm ali referenčno številko e-fotografije pooblaščenega fotografa."
      },
      "podroben_opis": {
        "sr": "Fotografu reci da ti treba fotografija za slovenačku vozačku dozvolu.",
        "_meta": {
          "slug": "driving-licence-photo",
          "type": "ostalo"
        },
        "en": "Tell the photographer the photo is for a Slovenian driving licence.",
        "sl": "Fotografu povej, da potrebuješ fotografijo za slovensko vozniško dovoljenje."
      },
      "pristojna_ustanova": {
        "sr": "Fotograf",
        "en": "Photographer",
        "sl": "Fotograf"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 4
    },
    "issuing-country-residence-proof": {
      "id": "4e904496-188d-5101-aaf9-8b412266e578",
      "naziv": {
        "sr": "Dokaz o boravku u državi izdavanja",
        "en": "Proof of residence in the issuing country",
        "sl": "Dokazilo o prebivanju v državi izdaje"
      },
      "kratek_opis": {
        "sr": "Pripremi dokaz za najmanje šest meseci boravka pri sticanju dozvole.",
        "en": "Prepare evidence that you met the minimum six-month residence requirement when you obtained the licence.",
        "sl": "Pripravi dokazilo o najmanj šestmesečnem prebivanju ob pridobitvi dovoljenja."
      },
      "podroben_opis": {
        "sr": "Dokaz treba da obuhvati relevantni period. Pitaj enotu da li možeš koristiti potvrdu o prebivalištu, školske isprave ili druge dokaze koje imaš.",
        "_meta": {
          "slug": "issuing-country-residence-proof",
          "type": "ostalo"
        },
        "en": "The evidence should cover the relevant period. Ask whether the unit will accept a residence certificate, school records or other evidence you have.",
        "sl": "Dokazilo naj zajema ustrezno obdobje. Upravni enoti povej, če imaš potrdilo o prebivališču, šolske listine ali druga dokazila, in preveri, ali jih sprejme."
      },
      "pristojna_ustanova": {
        "sr": "Nadležni organ ili drugi izdavalac dokaza",
        "en": "Competent authority or other issuer of the evidence",
        "sl": "Pristojni organ ali drugi izdajatelj dokazila"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 5
    },
    "foreign-licence-verification": {
      "id": "f69bf668-2eeb-5b1c-8589-8cf30197b519",
      "naziv": {
        "sr": "Potvrda o verifikaciji vozačke dozvole",
        "en": "Foreign licence verification certificate",
        "sl": "Potrdilo za preverjanje vozniškega dovoljenja"
      },
      "kratek_opis": {
        "sr": "Pitaj upravnu enotu koju potvrdu treba da tražiš od izdavaoca dozvole.",
        "en": "Ask the administrative unit what confirmation it needs from the issuing authority.",
        "sl": "Vprašaj upravno enoto, katero potrdilo potrebuješ od izdajatelja dovoljenja."
      },
      "podroben_opis": {
        "sr": "Ako potvrdu moraš sam da pribaviš, pošalji izdavaocu tačan zahtev upravne enote kako bi potvrdio tražene podatke.",
        "_meta": {
          "slug": "foreign-licence-verification",
          "type": "potvrda"
        },
        "en": "If you need to obtain the certificate, give the issuing authority the administrative unit’s exact request so it can confirm the requested details.",
        "sl": "Če moraš potrdilo pridobiti sam, izdajatelju posreduj natančno zahtevo upravne enote, da lahko potrdi zahtevane podatke."
      },
      "pristojna_ustanova": {
        "sr": "Organ koji je izdao stranu vozačku dozvolu",
        "en": "Authority that issued the foreign licence",
        "sl": "Organ, ki je izdal tuje vozniško dovoljenje"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 6
    },
    "foreign-licence-category-proof": {
      "id": "3ec3651e-f785-568f-9adc-f3f22aeaa9ca",
      "naziv": {
        "sr": "Overeni prevod ili drugi dokaz o kategorijama i važenju",
        "en": "Certified translation or other evidence of categories and validity",
        "sl": "Overjen prevod ali drugo dokazilo o kategorijah in veljavnosti"
      },
      "kratek_opis": {
        "sr": "Pitaj koji dokaz upravna enota prihvata pre plaćanja prevoda.",
        "en": "Check which evidence the administrative unit accepts before paying for a translation.",
        "sl": "Pred plačilom prevoda vprašaj, katero dokazilo sprejme upravna enota."
      },
      "podroben_opis": {
        "sr": "Ovaj dokaz razjašnjava koje kategorije smeš da voziš ili da li ti dozvola još važi.",
        "_meta": {
          "slug": "foreign-licence-category-proof",
          "type": "ostalo"
        },
        "en": "This evidence clarifies which categories you can drive or whether your licence is still valid.",
        "sl": "To dokazilo pojasni, katere kategorije lahko voziš oziroma ali dovoljenje še velja."
      },
      "pristojna_ustanova": {
        "sr": "Sudski prevodilac ili nadležni izdavalac potvrde",
        "en": "Certified translator or competent certificate issuer",
        "sl": "Sodni tolmač ali pristojni izdajatelj potrdila"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 7
    },
    "driving-medical-certificate": {
      "id": "a41a7c61-5368-5020-af00-a8d9fa9241ef",
      "naziv": {
        "sr": "Lekarsko uverenje za vozače",
        "en": "Medical fitness certificate for driving",
        "sl": "Zdravniško spričevalo za voznike"
      },
      "kratek_opis": {
        "sr": "Zakaži pregled kod ovlašćenog pružaoca za kategorije koje menjaš.",
        "en": "Book an examination with an authorised provider for the categories you are exchanging.",
        "sl": "Pri pooblaščenem izvajalcu se naroči na pregled za kategorije, ki jih menjaš."
      },
      "podroben_opis": {
        "sr": "Pri zakazivanju reci da menjaš stranu dozvolu. Proveri da uverenje obuhvata odgovarajuće kategorije.",
        "_meta": {
          "slug": "driving-medical-certificate",
          "type": "potvrda"
        },
        "en": "When booking, explain that you are exchanging a foreign licence. Check that the certificate covers the relevant categories.",
        "sl": "Ob naročanju povej, da menjaš tuje dovoljenje. Preveri, ali spričevalo obsega ustrezne kategorije."
      },
      "pristojna_ustanova": {
        "sr": "Ovlašćeni pružalac medicine rada, saobraćaja i sporta",
        "en": "Authorised occupational, traffic and sports medicine provider",
        "sl": "Pooblaščeni izvajalec medicine dela, prometa in športa"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 8
    },
    "driving-licence-application-form": {
      "id": "6a09f487-13b4-5e18-bcd9-7c693bde84f6",
      "naziv": {
        "sr": "Zahtev za izdavanje vozačke dozvole (Priloga 1)",
        "en": "Driving licence application form (Priloga 1)",
        "sl": "Vloga za izdajo vozniškega dovoljenja (Priloga 1)"
      },
      "kratek_opis": {
        "sr": "Pregledaj zvanični obrazac unapred. Na šalteru proveri podatke i potpiši zahtev.",
        "en": "Review the official form in advance. Check the details and sign the application at the counter.",
        "sl": "Vnaprej si oglej uradni obrazec. Na okencu preveri podatke in podpiši vlogo."
      },
      "podroben_opis": {
        "sr": "PDF je primer obrasca za pripremu. Podatke proveravaš i potpisuješ u prisustvu službenog lica.",
        "_meta": {
          "slug": "driving-licence-application-form",
          "type": "obrazac"
        },
        "en": "Use the PDF as a reference. Check your details and sign in front of the official.",
        "sl": "PDF je vzorec obrazca za pripravo. Podatke preveriš in vlogo podpišeš pred uradno osebo."
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota",
        "en": "Administrative unit",
        "sl": "Upravna enota"
      },
      "obrazec_url": "https://pisrs.si/api/datoteke/integracije/351512597"
    },
    "driving-licence-payment-proof": {
      "id": "3e47f9e0-b6b4-54fb-a8c9-986c72a07566",
      "naziv": {
        "sr": "Dokaz o plaćanju zamene vozačke dozvole",
        "en": "Proof of payment for the licence exchange",
        "sl": "Dokazilo o plačilu zamenjave vozniškega dovoljenja"
      },
      "kratek_opis": {
        "sr": "Sačuvaj dokaz o plaćanju upravne takse i kartice.",
        "en": "Keep proof of payment for the administrative fee and licence card.",
        "sl": "Shrani dokazilo o plačilu upravne takse in obrazca dovoljenja."
      },
      "podroben_opis": {
        "sr": "Ako plaćaš unapred po uputstvu enote, ponesi potvrdu banke ili drugog pružaoca platnih usluga.",
        "_meta": {
          "slug": "driving-licence-payment-proof",
          "type": "potvrda"
        },
        "en": "If the unit tells you to pay in advance, bring the receipt from your bank or payment service provider.",
        "sl": "Če po navodilih upravne enote plačaš vnaprej, prinesi potrdilo banke ali drugega ponudnika plačilnih storitev."
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota ili pružalac platnih usluga",
        "en": "Administrative unit or payment service provider",
        "sl": "Upravna enota ali ponudnik plačilnih storitev"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 9
    },
    "driving-practical-test-proof": {
      "id": "a7eacf09-8022-57b9-8882-7af3678aa45c",
      "naziv": {
        "sr": "Dokaz o položenom praktičnom ispitu",
        "en": "Proof of passing the practical driving test",
        "sl": "Potrdilo o opravljenem praktičnem izpitu"
      },
      "kratek_opis": {
        "sr": "Ako enota nema podatak u evidenciji, predaj dokaz u roku iz poziva.",
        "en": "If the unit cannot access the result in official records, submit proof by the deadline in your notice.",
        "sl": "Če upravna enota podatka ne more pridobiti iz evidence, predloži dokazilo v roku iz poziva."
      },
      "podroben_opis": {
        "sr": "Pitaj da li je rezultat praktičnog ispita već evidentiran. Sačuvaj dokaz i poziv za dopunu.",
        "_meta": {
          "slug": "driving-practical-test-proof",
          "type": "potvrda"
        },
        "en": "Check whether the practical test result is already on record. Keep your proof and the notice requesting further evidence.",
        "sl": "Vprašaj, ali je rezultat praktičnega izpita že evidentiran. Shrani dokazilo in poziv za dopolnitev."
      },
      "pristojna_ustanova": {
        "sr": "Javna agencija Republike Slovenije za varnost prometa (AVP)",
        "en": "Slovenian Traffic Safety Agency (AVP)",
        "sl": "Javna agencija Republike Slovenije za varnost prometa (AVP)"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 10
    },
    "slovenian-driving-licence": {
      "id": "1f035957-964d-5278-8bca-abfb94678ab4",
      "naziv": {
        "sr": "Slovenačka vozačka dozvola",
        "en": "Slovenian driving licence",
        "sl": "Slovensko vozniško dovoljenje"
      },
      "kratek_opis": {
        "sr": "Po prijemu proveri podatke, kategorije i ograničenja.",
        "en": "Check the details, categories and restrictions when you receive it.",
        "sl": "Ob prejemu preveri podatke, kategorije in omejitve."
      },
      "podroben_opis": {
        "sr": "Ako primetiš grešku, pokaži karticu upravnoj enoti.",
        "_meta": {
          "slug": "slovenian-driving-licence",
          "type": "licni_dokument"
        },
        "en": "If you spot an error, show the card to the administrative unit.",
        "sl": "Če opaziš napako, pokaži kartico upravni enoti."
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota",
        "en": "Administrative unit",
        "sl": "Upravna enota"
      },
      "obrazec_url": null
    }
  },
  "naziv": {
    "sr": "Zamena strane vozačke dozvole za slovenačku",
    "en": "Exchange a foreign driving licence for a Slovenian licence",
    "sl": "Zamenjava tujega vozniškega dovoljenja za slovensko"
  },
  "opis": {
    "sr": "Proveri uslove, rok i potrebu za ispitom prema državi koja je izdala tvoju dozvolu. Zahtev predaj lično u upravnoj enoti.",
    "_meta": {
      "target": "ALL",
      "status": "published"
    },
    "en": "Check the conditions, deadline and test requirement for the country that issued your licence. Apply in person at an administrative unit.",
    "sl": "Glede na državo izdaje preveri pogoje, rok in potrebo po izpitu. Vlogo oddaj osebno na upravni enoti."
  },
  "vrstni_red": 11,
  "steps": [
    {
      "id": "0247067c-724e-5188-80b5-cf44dd3411ee",
      "vrstni_red": 1,
      "naziv": {
        "sr": "Proveri da li možeš da zameniš dozvolu",
        "en": "Check whether you can exchange your licence",
        "sl": "Preveri, ali lahko zamenjaš dovoljenje"
      },
      "opis": {
        "sr": "## Šta prvo proveravaš?\n\n- Za zamenu ti treba važeća strana vozačka dozvola. Ako je istekla, oduzeta ili privremeno oduzeta, ili imaš zabranu vožnje ili izdavanja dozvole, proveri svoj slučaj s upravnom enotom.\n- Uobičajeno prebivalište (običajno prebivališče) je mesto gde zbog ličnih ili poslovnih veza živiš najmanje 185 dana u kalendarskoj godini. Proveri taj uslov odvojeno od datuma prijave adrese.\n- Ako si tek prijavio privremeno prebivalište, Infotujci kao polaznu tačku navodi šest meseci od prve prijave. Proveri s upravnom enotom kada ispunjavaš uslov uobičajenog prebivališta.\n\n## Ako si u Sloveniji zbog studija\n\n- Pohađanje škole ili fakulteta samo po sebi ne prenosi uobičajeno prebivalište. Ako si ovde samo zbog studija, Infotujci navodi da po tom osnovu ne ispunjavaš uslov za zamenu.\n- Ako imaš i druge lične ili poslovne veze sa Slovenijom, pitaj upravnu enotu kako će utvrditi tvoje uobičajeno prebivalište.",
        "_meta": {
          "slug": "check-exchange-eligibility",
          "summary": {
            "sr": "Proveri važenje strane dozvole i uslov uobičajenog prebivališta u Sloveniji.",
            "en": "Check that your foreign licence is valid and that your normal residence is in Slovenia.",
            "sl": "Preveri veljavnost tujega dovoljenja in pogoj običajnega prebivališča v Sloveniji."
          },
          "required": true,
          "sources": [
            {
              "title": "PISRS – Zakon o voznikih (ZVoz-1)",
              "url": "https://pisrs.si/pregledPredpisa?id=ZAKO7164"
            },
            {
              "title": "Infotujci – Zamenjava vozniškega dovoljenja, izdanega v tujini",
              "url": "https://infotujci.si/vsebina/drzavljani-izven-eu/voznisko-dovoljenje-in-vozila/voznisko-dovoljenje/"
            },
            {
              "title": "Ministrstvo za infrastrukturo – Novosti glede zamenjave vozniških dovoljenj",
              "url": "https://www.gov.si/novice/2025-12-18-novosti-glede-zamenjave-vozniskih-dovoljenj-nekaterih-drzav/"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Šta prvo proveravaš?",
                "markdown": "- Za zamenu ti treba važeća strana vozačka dozvola. Ako je istekla, oduzeta ili privremeno oduzeta, ili imaš zabranu vožnje ili izdavanja dozvole, proveri svoj slučaj s upravnom enotom.\n- Uobičajeno prebivalište (običajno prebivališče) je mesto gde zbog ličnih ili poslovnih veza živiš najmanje 185 dana u kalendarskoj godini. Proveri taj uslov odvojeno od datuma prijave adrese.\n- Ako si tek prijavio privremeno prebivalište, Infotujci kao polaznu tačku navodi šest meseci od prve prijave. Proveri s upravnom enotom kada ispunjavaš uslov uobičajenog prebivališta.",
                "type": "eligibility",
                "items": [
                  "Za zamenu ti treba važeća strana vozačka dozvola. Ako je istekla, oduzeta ili privremeno oduzeta, ili imaš zabranu vožnje ili izdavanja dozvole, proveri svoj slučaj s upravnom enotom.",
                  "Uobičajeno prebivalište (običajno prebivališče) je mesto gde zbog ličnih ili poslovnih veza živiš najmanje 185 dana u kalendarskoj godini. Proveri taj uslov odvojeno od datuma prijave adrese.",
                  "Ako si tek prijavio privremeno prebivalište, Infotujci kao polaznu tačku navodi šest meseci od prve prijave. Proveri s upravnom enotom kada ispunjavaš uslov uobičajenog prebivališta."
                ]
              },
              {
                "title": "Ako si u Sloveniji zbog studija",
                "markdown": "- Pohađanje škole ili fakulteta samo po sebi ne prenosi uobičajeno prebivalište. Ako si ovde samo zbog studija, Infotujci navodi da po tom osnovu ne ispunjavaš uslov za zamenu.\n- Ako imaš i druge lične ili poslovne veze sa Slovenijom, pitaj upravnu enotu kako će utvrditi tvoje uobičajeno prebivalište.",
                "type": "warning",
                "items": [
                  "Pohađanje škole ili fakulteta samo po sebi ne prenosi uobičajeno prebivalište. Ako si ovde samo zbog studija, Infotujci navodi da po tom osnovu ne ispunjavaš uslov za zamenu.",
                  "Ako imaš i druge lične ili poslovne veze sa Slovenijom, pitaj upravnu enotu kako će utvrditi tvoje uobičajeno prebivalište."
                ]
              }
            ],
            "en": [
              {
                "title": "What should you check first?",
                "markdown": "- You need a valid foreign driving licence. If it has expired, been withdrawn or temporarily suspended, or you are banned from driving or from obtaining a licence, check your case with an administrative unit.\n- Normal residence (običajno prebivališče) is where you live for at least 185 days in a calendar year because of personal or occupational ties. Check this requirement separately from the date you registered your address.\n- If you recently registered a temporary address, Infotujci gives six months from first registration as a starting point. Ask an administrative unit when you meet the normal residence requirement.",
                "type": "eligibility",
                "items": [
                  "You need a valid foreign driving licence. If it has expired, been withdrawn or temporarily suspended, or you are banned from driving or from obtaining a licence, check your case with an administrative unit.",
                  "Normal residence (običajno prebivališče) is where you live for at least 185 days in a calendar year because of personal or occupational ties. Check this requirement separately from the date you registered your address.",
                  "If you recently registered a temporary address, Infotujci gives six months from first registration as a starting point. Ask an administrative unit when you meet the normal residence requirement."
                ]
              },
              {
                "title": "If you are in Slovenia to study",
                "markdown": "- Attending school or university by itself does not transfer your normal residence. If you are here solely to study, Infotujci says this basis does not meet the residence requirement for exchange.\n- If you also have other personal or occupational ties to Slovenia, ask the administrative unit how it will determine your normal residence.",
                "type": "warning",
                "items": [
                  "Attending school or university by itself does not transfer your normal residence. If you are here solely to study, Infotujci says this basis does not meet the residence requirement for exchange.",
                  "If you also have other personal or occupational ties to Slovenia, ask the administrative unit how it will determine your normal residence."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kaj najprej preveriš?",
                "markdown": "- Za zamenjavo potrebuješ veljavno tuje vozniško dovoljenje. Če je poteklo, je odvzeto ali začasno odvzeto oziroma imaš prepoved vožnje ali izdaje dovoljenja, svoj primer preveri pri upravni enoti.\n- Običajno prebivališče je kraj, kjer zaradi osebnih ali poklicnih vezi živiš najmanj 185 dni v koledarskem letu. Ta pogoj preveri ločeno od datuma prijave naslova.\n- Če si začasno prebivališče prijavil pred kratkim, Infotujci kot izhodišče navaja šest mesecev od prve prijave. Pri upravni enoti preveri, kdaj izpolnjuješ pogoj običajnega prebivališča.",
                "type": "eligibility",
                "items": [
                  "Za zamenjavo potrebuješ veljavno tuje vozniško dovoljenje. Če je poteklo, je odvzeto ali začasno odvzeto oziroma imaš prepoved vožnje ali izdaje dovoljenja, svoj primer preveri pri upravni enoti.",
                  "Običajno prebivališče je kraj, kjer zaradi osebnih ali poklicnih vezi živiš najmanj 185 dni v koledarskem letu. Ta pogoj preveri ločeno od datuma prijave naslova.",
                  "Če si začasno prebivališče prijavil pred kratkim, Infotujci kot izhodišče navaja šest mesecev od prve prijave. Pri upravni enoti preveri, kdaj izpolnjuješ pogoj običajnega prebivališča."
                ]
              },
              {
                "title": "Če si v Sloveniji zaradi študija",
                "markdown": "- Obiskovanje šole ali fakultete samo po sebi ne pomeni prenosa običajnega prebivališča. Če si tukaj samo zaradi študija, Infotujci navaja, da na tej podlagi ne izpolnjuješ pogoja za zamenjavo.\n- Če imaš s Slovenijo tudi druge osebne ali poklicne vezi, vprašaj upravno enoto, kako bo ugotovila tvoje običajno prebivališče.",
                "type": "warning",
                "items": [
                  "Obiskovanje šole ali fakultete samo po sebi ne pomeni prenosa običajnega prebivališča. Če si tukaj samo zaradi študija, Infotujci navaja, da na tej podlagi ne izpolnjuješ pogoja za zamenjavo.",
                  "Če imaš s Slovenijo tudi druge osebne ali poklicne vezi, vprašaj upravno enoto, kako bo ugotovila tvoje običajno prebivališče."
                ]
              }
            ]
          }
        },
        "en": "## What should you check first?\n\n- You need a valid foreign driving licence. If it has expired, been withdrawn or temporarily suspended, or you are banned from driving or from obtaining a licence, check your case with an administrative unit.\n- Normal residence (običajno prebivališče) is where you live for at least 185 days in a calendar year because of personal or occupational ties. Check this requirement separately from the date you registered your address.\n- If you recently registered a temporary address, Infotujci gives six months from first registration as a starting point. Ask an administrative unit when you meet the normal residence requirement.\n\n## If you are in Slovenia to study\n\n- Attending school or university by itself does not transfer your normal residence. If you are here solely to study, Infotujci says this basis does not meet the residence requirement for exchange.\n- If you also have other personal or occupational ties to Slovenia, ask the administrative unit how it will determine your normal residence.",
        "sl": "## Kaj najprej preveriš?\n\n- Za zamenjavo potrebuješ veljavno tuje vozniško dovoljenje. Če je poteklo, je odvzeto ali začasno odvzeto oziroma imaš prepoved vožnje ali izdaje dovoljenja, svoj primer preveri pri upravni enoti.\n- Običajno prebivališče je kraj, kjer zaradi osebnih ali poklicnih vezi živiš najmanj 185 dni v koledarskem letu. Ta pogoj preveri ločeno od datuma prijave naslova.\n- Če si začasno prebivališče prijavil pred kratkim, Infotujci kot izhodišče navaja šest mesecev od prve prijave. Pri upravni enoti preveri, kdaj izpolnjuješ pogoj običajnega prebivališča.\n\n## Če si v Sloveniji zaradi študija\n\n- Obiskovanje šole ali fakultete samo po sebi ne pomeni prenosa običajnega prebivališča. Če si tukaj samo zaradi študija, Infotujci navaja, da na tej podlagi ne izpolnjuješ pogoja za zamenjavo.\n- Če imaš s Slovenijo tudi druge osebne ali poklicne vezi, vprašaj upravno enoto, kako bo ugotovila tvoje običajno prebivališče."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "876addc6-1f0f-5c2b-93da-1ed2f5b0b5dd",
      "vrstni_red": 2,
      "naziv": {
        "sr": "Proveri da li moraš na praktični ispit",
        "en": "Check whether a practical test is required",
        "sl": "Preveri, ali moraš opraviti praktični izpit"
      },
      "opis": {
        "sr": "## Srbija, BiH, Crna Gora, Severna Makedonija i Kosovo\n\n- Za važeću dozvolu iz ovih pet zemalja možeš koristiti zamenu bez praktičnog ispita najkasnije godinu dana od dana prijave prebivališta u Sloveniji, ako ispunjavaš ostale uslove.\n- Ako je prošlo više od godinu dana, primenjuje se redovna zamena po članu 67 i potreban je praktični ispit. Rok se računa od prijave prebivališta, a pravilo važi od 20. decembra 2025.\n- Ako je postupak započet pre 20. decembra 2025, završava se po ranijim pravilima uz praktični ispit.\n- Primer za srpsku dozvolu: ako si prijavio prebivalište 15. februara 2026, jednogodišnji rok ističe 15. februara 2027. Proveri uslove i predaj zahtev dovoljno rano da upravna enota obradi zamenu u roku.\n\n## Kako je za druge zemlje?\n\n- EU, Island, Lihtenštajn i Norveška – zamena važeće dozvole je dobrovoljna i praktični ispit nije potreban.\n- Švajcarska, San Marino, Ujedinjeno Kraljevstvo, Ostrvo Man, Gernzi, Džerzi i Gibraltar – nema praktičnog ispita pri zameni.\n- Japan – izuzetak od praktičnog ispita važi za AM, A1, A2, A, B1 i B. Južna Koreja, UAE i Australija – važi za B1 i B.\n- Za ostale zemlje i kategorije praktični ispit je pravilo. Ako si EU/EEP dozvolu dobio prethodnom zamenom dozvole iz treće države, pitaj upravnu enotu kako će tretirati tvoju dozvolu.\n\n## Ako imaš probnu dozvolu iz Srbije\n\n- Zvanični izvori koje navodimo ne potvrđuju da se srpska probna vozačka dozvola prihvata za zamenu. Pitaj upravnu enotu za svoju vrstu dozvole pre zakazivanja pregleda ili ispita. Posebno proveri da li s njom smeš da voziš u Sloveniji.",
        "_meta": {
          "slug": "check-practical-test",
          "summary": {
            "sr": "Pogledaj državu izdavanja, kategorije i datum prijave prebivališta u Sloveniji.",
            "en": "Check the issuing country, licence categories and date of residence registration in Slovenia.",
            "sl": "Preveri državo izdaje, kategorije in datum prijave prebivališča v Sloveniji."
          },
          "required": true,
          "sources": [
            {
              "title": "Ministrstvo za infrastrukturo – Novosti glede zamenjave vozniških dovoljenj",
              "url": "https://www.gov.si/novice/2025-12-18-novosti-glede-zamenjave-vozniskih-dovoljenj-nekaterih-drzav/"
            },
            {
              "title": "PISRS – ZVoz-1F (68.a člen in prehodna določba)",
              "url": "https://pisrs.si/api/datoteke/integracije/415141920"
            },
            {
              "title": "PISRS – Pravilnik o vozniških dovoljenjih",
              "url": "https://pisrs.si/api/datoteke/integracije/351512624"
            },
            {
              "title": "Infotujci – Zamenjava vozniškega dovoljenja, izdanega v tujini",
              "url": "https://infotujci.si/vsebina/drzavljani-izven-eu/voznisko-dovoljenje-in-vozila/voznisko-dovoljenje/"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Srbija, BiH, Crna Gora, Severna Makedonija i Kosovo",
                "markdown": "- Za važeću dozvolu iz ovih pet zemalja možeš koristiti zamenu bez praktičnog ispita najkasnije godinu dana od dana prijave prebivališta u Sloveniji, ako ispunjavaš ostale uslove.\n- Ako je prošlo više od godinu dana, primenjuje se redovna zamena po članu 67 i potreban je praktični ispit. Rok se računa od prijave prebivališta, a pravilo važi od 20. decembra 2025.\n- Ako je postupak započet pre 20. decembra 2025, završava se po ranijim pravilima uz praktični ispit.\n- Primer za srpsku dozvolu: ako si prijavio prebivalište 15. februara 2026, jednogodišnji rok ističe 15. februara 2027. Proveri uslove i predaj zahtev dovoljno rano da upravna enota obradi zamenu u roku.",
                "type": "deadline",
                "items": [
                  "Za važeću dozvolu iz ovih pet zemalja možeš koristiti zamenu bez praktičnog ispita najkasnije godinu dana od dana prijave prebivališta u Sloveniji, ako ispunjavaš ostale uslove.",
                  "Ako je prošlo više od godinu dana, primenjuje se redovna zamena po članu 67 i potreban je praktični ispit. Rok se računa od prijave prebivališta, a pravilo važi od 20. decembra 2025.",
                  "Ako je postupak započet pre 20. decembra 2025, završava se po ranijim pravilima uz praktični ispit.",
                  "Primer za srpsku dozvolu: ako si prijavio prebivalište 15. februara 2026, jednogodišnji rok ističe 15. februara 2027. Proveri uslove i predaj zahtev dovoljno rano da upravna enota obradi zamenu u roku."
                ]
              },
              {
                "title": "Kako je za druge zemlje?",
                "markdown": "- EU, Island, Lihtenštajn i Norveška – zamena važeće dozvole je dobrovoljna i praktični ispit nije potreban.\n- Švajcarska, San Marino, Ujedinjeno Kraljevstvo, Ostrvo Man, Gernzi, Džerzi i Gibraltar – nema praktičnog ispita pri zameni.\n- Japan – izuzetak od praktičnog ispita važi za AM, A1, A2, A, B1 i B. Južna Koreja, UAE i Australija – važi za B1 i B.\n- Za ostale zemlje i kategorije praktični ispit je pravilo. Ako si EU/EEP dozvolu dobio prethodnom zamenom dozvole iz treće države, pitaj upravnu enotu kako će tretirati tvoju dozvolu.",
                "type": "eligibility",
                "items": [
                  "EU, Island, Lihtenštajn i Norveška – zamena važeće dozvole je dobrovoljna i praktični ispit nije potreban.",
                  "Švajcarska, San Marino, Ujedinjeno Kraljevstvo, Ostrvo Man, Gernzi, Džerzi i Gibraltar – nema praktičnog ispita pri zameni.",
                  "Japan – izuzetak od praktičnog ispita važi za AM, A1, A2, A, B1 i B. Južna Koreja, UAE i Australija – važi za B1 i B.",
                  "Za ostale zemlje i kategorije praktični ispit je pravilo. Ako si EU/EEP dozvolu dobio prethodnom zamenom dozvole iz treće države, pitaj upravnu enotu kako će tretirati tvoju dozvolu."
                ]
              },
              {
                "title": "Ako imaš probnu dozvolu iz Srbije",
                "markdown": "- Zvanični izvori koje navodimo ne potvrđuju da se srpska probna vozačka dozvola prihvata za zamenu. Pitaj upravnu enotu za svoju vrstu dozvole pre zakazivanja pregleda ili ispita. Posebno proveri da li s njom smeš da voziš u Sloveniji.",
                "type": "warning",
                "items": [
                  "Zvanični izvori koje navodimo ne potvrđuju da se srpska probna vozačka dozvola prihvata za zamenu. Pitaj upravnu enotu za svoju vrstu dozvole pre zakazivanja pregleda ili ispita. Posebno proveri da li s njom smeš da voziš u Sloveniji."
                ]
              }
            ],
            "en": [
              {
                "title": "Serbia, Bosnia and Herzegovina, Montenegro, North Macedonia and Kosovo",
                "markdown": "- If you meet the other conditions, you can exchange a valid licence from any of these five countries without taking a practical test no later than one year from the date you registered your residence in Slovenia.\n- After more than one year, the standard exchange under Article 67 applies and requires a practical test. The year runs from residence registration, and the rule took effect on 20 December 2025.\n- Applications started before 20 December 2025 follow the previous rules and require a practical test.\n- For example, if you hold a Serbian licence and registered your residence on 15 February 2026, the one-year period ends on 15 February 2027. Check the conditions and apply early enough for the administrative unit to process the exchange in time.",
                "type": "deadline",
                "items": [
                  "If you meet the other conditions, you can exchange a valid licence from any of these five countries without taking a practical test no later than one year from the date you registered your residence in Slovenia.",
                  "After more than one year, the standard exchange under Article 67 applies and requires a practical test. The year runs from residence registration, and the rule took effect on 20 December 2025.",
                  "Applications started before 20 December 2025 follow the previous rules and require a practical test.",
                  "For example, if you hold a Serbian licence and registered your residence on 15 February 2026, the one-year period ends on 15 February 2027. Check the conditions and apply early enough for the administrative unit to process the exchange in time."
                ]
              },
              {
                "title": "What about other issuing countries?",
                "markdown": "- EU, Iceland, Liechtenstein and Norway – exchanging a valid licence is voluntary and requires no practical test.\n- Switzerland, San Marino, United Kingdom, Isle of Man, Guernsey, Jersey and Gibraltar – no practical test is required for exchange.\n- Japan – the practical test exemption applies to AM, A1, A2, A, B1 and B. South Korea, UAE and Australia – it applies to B1 and B.\n- Other countries and categories generally require a practical test. If your EU/EEA licence was obtained by exchanging a licence from a non-EU/EEA country, ask the administrative unit how it will treat your licence.",
                "type": "eligibility",
                "items": [
                  "EU, Iceland, Liechtenstein and Norway – exchanging a valid licence is voluntary and requires no practical test.",
                  "Switzerland, San Marino, United Kingdom, Isle of Man, Guernsey, Jersey and Gibraltar – no practical test is required for exchange.",
                  "Japan – the practical test exemption applies to AM, A1, A2, A, B1 and B. South Korea, UAE and Australia – it applies to B1 and B.",
                  "Other countries and categories generally require a practical test. If your EU/EEA licence was obtained by exchanging a licence from a non-EU/EEA country, ask the administrative unit how it will treat your licence."
                ]
              },
              {
                "title": "If you hold a Serbian probationary licence",
                "markdown": "- The official sources linked here do not confirm whether a Serbian probationary licence (probna vozačka dozvola) can be exchanged. Ask the administrative unit about your licence type before booking an examination or test. Check separately whether you can drive in Slovenia with that licence.",
                "type": "warning",
                "items": [
                  "The official sources linked here do not confirm whether a Serbian probationary licence (probna vozačka dozvola) can be exchanged. Ask the administrative unit about your licence type before booking an examination or test. Check separately whether you can drive in Slovenia with that licence."
                ]
              }
            ],
            "sl": [
              {
                "title": "Srbija, BiH, Črna gora, Severna Makedonija in Kosovo",
                "markdown": "- Veljavno dovoljenje iz teh petih držav lahko zamenjaš brez praktičnega izpita najpozneje eno leto od dneva prijave prebivališča v Sloveniji, če izpolnjuješ tudi druge pogoje.\n- Po več kot enem letu velja redna zamenjava po 67. členu in potrebuješ praktični izpit. Rok teče od prijave prebivališča, pravilo pa velja od 20. decembra 2025.\n- Postopek, začet pred 20. decembrom 2025, se konča po prejšnjih pravilih s praktičnim izpitom.\n- Primer za srbsko dovoljenje: če si prebivališče prijavil 15. februarja 2026, se enoletni rok izteče 15. februarja 2027. Preveri pogoje in pravočasno oddaj vlogo, da lahko upravna enota zamenjavo opravi v roku.",
                "type": "deadline",
                "items": [
                  "Veljavno dovoljenje iz teh petih držav lahko zamenjaš brez praktičnega izpita najpozneje eno leto od dneva prijave prebivališča v Sloveniji, če izpolnjuješ tudi druge pogoje.",
                  "Po več kot enem letu velja redna zamenjava po 67. členu in potrebuješ praktični izpit. Rok teče od prijave prebivališča, pravilo pa velja od 20. decembra 2025.",
                  "Postopek, začet pred 20. decembrom 2025, se konča po prejšnjih pravilih s praktičnim izpitom.",
                  "Primer za srbsko dovoljenje: če si prebivališče prijavil 15. februarja 2026, se enoletni rok izteče 15. februarja 2027. Preveri pogoje in pravočasno oddaj vlogo, da lahko upravna enota zamenjavo opravi v roku."
                ]
              },
              {
                "title": "Kako je z drugimi državami?",
                "markdown": "- EU, Islandija, Lihtenštajn in Norveška – zamenjava veljavnega dovoljenja je prostovoljna in praktični izpit ni potreben.\n- Švica, San Marino, Združeno kraljestvo, otok Man, Guernsey, Jersey in Gibraltar – pri zamenjavi praktični izpit ni potreben.\n- Japonska – izjema pri praktičnem izpitu velja za AM, A1, A2, A, B1 in B. Južna Koreja, ZAE in Avstralija – izjema velja za B1 in B.\n- Za druge države in kategorije je praktični izpit praviloma potreben. Če si dovoljenje EU/EGP pridobil z zamenjavo dovoljenja tretje države, vprašaj upravno enoto, kako bo obravnavala tvoje dovoljenje.",
                "type": "eligibility",
                "items": [
                  "EU, Islandija, Lihtenštajn in Norveška – zamenjava veljavnega dovoljenja je prostovoljna in praktični izpit ni potreben.",
                  "Švica, San Marino, Združeno kraljestvo, otok Man, Guernsey, Jersey in Gibraltar – pri zamenjavi praktični izpit ni potreben.",
                  "Japonska – izjema pri praktičnem izpitu velja za AM, A1, A2, A, B1 in B. Južna Koreja, ZAE in Avstralija – izjema velja za B1 in B.",
                  "Za druge države in kategorije je praktični izpit praviloma potreben. Če si dovoljenje EU/EGP pridobil z zamenjavo dovoljenja tretje države, vprašaj upravno enoto, kako bo obravnavala tvoje dovoljenje."
                ]
              },
              {
                "title": "Če imaš srbsko dovoljenje vrste probna vozačka dozvola",
                "markdown": "- Navedeni uradni viri ne potrjujejo, da lahko srbsko dovoljenje vrste probna vozačka dozvola zamenjaš. Pred naročanjem na pregled ali izpit pri upravni enoti preveri svojo vrsto dovoljenja. Posebej preveri, ali smeš s tem dovoljenjem voziti v Sloveniji.",
                "type": "warning",
                "items": [
                  "Navedeni uradni viri ne potrjujejo, da lahko srbsko dovoljenje vrste probna vozačka dozvola zamenjaš. Pred naročanjem na pregled ali izpit pri upravni enoti preveri svojo vrsto dovoljenja. Posebej preveri, ali smeš s tem dovoljenjem voziti v Sloveniji."
                ]
              }
            ]
          }
        },
        "en": "## Serbia, Bosnia and Herzegovina, Montenegro, North Macedonia and Kosovo\n\n- If you meet the other conditions, you can exchange a valid licence from any of these five countries without taking a practical test no later than one year from the date you registered your residence in Slovenia.\n- After more than one year, the standard exchange under Article 67 applies and requires a practical test. The year runs from residence registration, and the rule took effect on 20 December 2025.\n- Applications started before 20 December 2025 follow the previous rules and require a practical test.\n- For example, if you hold a Serbian licence and registered your residence on 15 February 2026, the one-year period ends on 15 February 2027. Check the conditions and apply early enough for the administrative unit to process the exchange in time.\n\n## What about other issuing countries?\n\n- EU, Iceland, Liechtenstein and Norway – exchanging a valid licence is voluntary and requires no practical test.\n- Switzerland, San Marino, United Kingdom, Isle of Man, Guernsey, Jersey and Gibraltar – no practical test is required for exchange.\n- Japan – the practical test exemption applies to AM, A1, A2, A, B1 and B. South Korea, UAE and Australia – it applies to B1 and B.\n- Other countries and categories generally require a practical test. If your EU/EEA licence was obtained by exchanging a licence from a non-EU/EEA country, ask the administrative unit how it will treat your licence.\n\n## If you hold a Serbian probationary licence\n\n- The official sources linked here do not confirm whether a Serbian probationary licence (probna vozačka dozvola) can be exchanged. Ask the administrative unit about your licence type before booking an examination or test. Check separately whether you can drive in Slovenia with that licence.",
        "sl": "## Srbija, BiH, Črna gora, Severna Makedonija in Kosovo\n\n- Veljavno dovoljenje iz teh petih držav lahko zamenjaš brez praktičnega izpita najpozneje eno leto od dneva prijave prebivališča v Sloveniji, če izpolnjuješ tudi druge pogoje.\n- Po več kot enem letu velja redna zamenjava po 67. členu in potrebuješ praktični izpit. Rok teče od prijave prebivališča, pravilo pa velja od 20. decembra 2025.\n- Postopek, začet pred 20. decembrom 2025, se konča po prejšnjih pravilih s praktičnim izpitom.\n- Primer za srbsko dovoljenje: če si prebivališče prijavil 15. februarja 2026, se enoletni rok izteče 15. februarja 2027. Preveri pogoje in pravočasno oddaj vlogo, da lahko upravna enota zamenjavo opravi v roku.\n\n## Kako je z drugimi državami?\n\n- EU, Islandija, Lihtenštajn in Norveška – zamenjava veljavnega dovoljenja je prostovoljna in praktični izpit ni potreben.\n- Švica, San Marino, Združeno kraljestvo, otok Man, Guernsey, Jersey in Gibraltar – pri zamenjavi praktični izpit ni potreben.\n- Japonska – izjema pri praktičnem izpitu velja za AM, A1, A2, A, B1 in B. Južna Koreja, ZAE in Avstralija – izjema velja za B1 in B.\n- Za druge države in kategorije je praktični izpit praviloma potreben. Če si dovoljenje EU/EGP pridobil z zamenjavo dovoljenja tretje države, vprašaj upravno enoto, kako bo obravnavala tvoje dovoljenje.\n\n## Če imaš srbsko dovoljenje vrste probna vozačka dozvola\n\n- Navedeni uradni viri ne potrjujejo, da lahko srbsko dovoljenje vrste probna vozačka dozvola zamenjaš. Pred naročanjem na pregled ali izpit pri upravni enoti preveri svojo vrsto dovoljenja. Posebej preveri, ali smeš s tem dovoljenjem voziti v Sloveniji."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "f6a85a1d-24db-5e4b-8147-dfee86338e1f",
      "vrstni_red": 3,
      "naziv": {
        "sr": "Pripremi dokumenta",
        "en": "Gather your documents",
        "sl": "Pripravi dokumente"
      },
      "opis": {
        "sr": "## Šta poneti\n\n- Ponesi original važeće strane vozačke dozvole i fotografiju 35 × 45 mm ili referentni broj e-fotografije ovlašćenog fotografa.\n- Ako nisi državljanin EU, pripremi važeći pasoš. Ako si državljanin EU, pripremi važeću ličnu kartu države EU ili pasoš.\n\n## Kako da dokažeš boravak u državi izdavanja?\n\n- Za dozvole iz Srbije, BiH, Crne Gore, Severne Makedonije i Kosova pripremi dokaz da si pri sticanju dozvole ispunjavao uslov najmanje šest meseci boravka u državi izdavanja. Pravilnik predviđa izuzetak za dozvole iz EU, Islanda, Norveške i Lihtenštajna.\n- Za Srbiju pripremi, na primer, potvrdu o prebivalištu za relevantan period. Školska dokumentacija, ugovor o radu ili zakupu mogu potkrepiti stvarni boravak. Pitaj upravnu enotu koje dokaze prihvata za tvoj slučaj.\n\n## Verifikacija, prevod i dopunska dokumenta\n\n- Upravna enota može neke podatke pribaviti službenim putem. Proveri da li moraš sam da pribaviš potvrdu o autentičnosti, kategorijama ili zabrani vožnje.\n- Za srpsku dozvolu, ako traže potvrdu od izdavaoca, obrati se nadležnoj jedinici MUP-a Srbije koja je izdala dozvolu i prenesi joj šta upravna enota traži. Proveri s konzulatom Srbije u Ljubljani da li može pomoći na daljinu.\n- Ako kategorije ili važenje nisu jasni sa dozvole, upravna enota može tražiti overeni prevod ili drugi prihvatljiv dokaz. Proveri koji dokaz prihvata pre nego što ga platiš.",
        "_meta": {
          "slug": "prepare-licence-documents",
          "summary": {
            "sr": "Pripremi stranu dozvolu i fotografiju. Ako si van EU, ponesi važeći pasoš. Kao državljanin EU možeš koristiti važeću ličnu kartu države EU ili pasoš.",
            "en": "Gather your foreign licence and photo. If you are a non-EU citizen, bring a valid passport. EU citizens can use a valid EU national identity card or passport.",
            "sl": "Pripravi tuje dovoljenje in fotografijo. Če nisi državljan EU, prinesi veljaven potni list. Državljani EU lahko uporabijo veljavno osebno izkaznico države EU ali potni list."
          },
          "required": true,
          "sources": [
            {
              "title": "Ministrstvo za infrastrukturo – Novosti glede zamenjave vozniških dovoljenj",
              "url": "https://www.gov.si/novice/2025-12-18-novosti-glede-zamenjave-vozniskih-dovoljenj-nekaterih-drzav/"
            },
            {
              "title": "PISRS – Pravilnik o vozniških dovoljenjih",
              "url": "https://pisrs.si/api/datoteke/integracije/351512624"
            },
            {
              "title": "Infotujci – Zamenjava vozniškega dovoljenja, izdanega v tujini",
              "url": "https://infotujci.si/vsebina/drzavljani-izven-eu/voznisko-dovoljenje-in-vozila/voznisko-dovoljenje/"
            },
            {
              "title": "Ambasada Republike Srbije u Ljubljani – Kontakt",
              "url": "https://ljubljana.mfa.gov.rs/gradjani/kontakt"
            }
          ],
          "documents": [
            {
              "slug": "foreign-driving-licence",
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
              "requirement": "conditional",
              "condition": {
                "sr": "Ponesi važeći pasoš ako nisi državljanin EU. Ako jesi, pasoš možeš poneti umesto važeće lične karte države EU.",
                "en": "Bring a valid passport if you are a non-EU citizen. EU citizens may bring one in place of a valid EU national identity card.",
                "sl": "Če nisi državljan EU, prinesi veljaven potni list. Če si državljan EU, lahko uporabiš potni list namesto veljavne osebne izkaznice države EU."
              }
            },
            {
              "slug": "national-identity-card",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ponesi kao alternativu pasošu samo ako si državljanin EU i imaš važeću ličnu kartu države EU.",
                "en": "Bring this as an alternative to a passport only if you are an EU citizen with a valid EU national identity card.",
                "sl": "Prinesi kot alternativo potnemu listu le, če si državljan EU in imaš veljavno osebno izkaznico države EU."
              }
            },
            {
              "slug": "driving-licence-photo",
              "roles": [
                "potreban"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "issuing-country-residence-proof",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Pripremi za dozvolu izdatu van EU, Islanda, Norveške i Lihtenštajna. Proveri da li enota već može da pribavi dokaz.",
                "en": "Prepare this for a licence issued outside the EU, Iceland, Norway and Liechtenstein. Check whether the administrative unit can obtain the evidence.",
                "sl": "Pripravi za dovoljenje iz države zunaj EU, Islandije, Norveške in Lihtenštajna. Preveri, ali dokazilo lahko pridobi upravna enota."
              }
            },
            {
              "slug": "foreign-licence-verification",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Pribavi potvrdu samo ako upravna enota traži da je sam dostaviš.",
                "en": "Obtain confirmation if the administrative unit asks you to provide it yourself.",
                "sl": "Potrdilo pridobi, če upravna enota zahteva, da ga predložiš sam."
              }
            },
            {
              "slug": "foreign-licence-category-proof",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako iz strane dozvole nisu jasne kategorije ili važenje i enota traži dokaz.",
                "en": "Provide this if your foreign licence does not clearly show the categories or validity and the unit requests evidence.",
                "sl": "Predloži, če iz tujega dovoljenja niso razvidne kategorije ali veljavnost in upravna enota zahteva dokazilo."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Šta poneti",
                "markdown": "- Ponesi original važeće strane vozačke dozvole i fotografiju 35 × 45 mm ili referentni broj e-fotografije ovlašćenog fotografa.\n- Ako nisi državljanin EU, pripremi važeći pasoš. Ako si državljanin EU, pripremi važeću ličnu kartu države EU ili pasoš.",
                "type": "actions",
                "items": [
                  "Ponesi original važeće strane vozačke dozvole i fotografiju 35 × 45 mm ili referentni broj e-fotografije ovlašćenog fotografa.",
                  "Ako nisi državljanin EU, pripremi važeći pasoš. Ako si državljanin EU, pripremi važeću ličnu kartu države EU ili pasoš."
                ]
              },
              {
                "title": "Kako da dokažeš boravak u državi izdavanja?",
                "markdown": "- Za dozvole iz Srbije, BiH, Crne Gore, Severne Makedonije i Kosova pripremi dokaz da si pri sticanju dozvole ispunjavao uslov najmanje šest meseci boravka u državi izdavanja. Pravilnik predviđa izuzetak za dozvole iz EU, Islanda, Norveške i Lihtenštajna.\n- Za Srbiju pripremi, na primer, potvrdu o prebivalištu za relevantan period. Školska dokumentacija, ugovor o radu ili zakupu mogu potkrepiti stvarni boravak. Pitaj upravnu enotu koje dokaze prihvata za tvoj slučaj.",
                "type": "actions",
                "items": [
                  "Za dozvole iz Srbije, BiH, Crne Gore, Severne Makedonije i Kosova pripremi dokaz da si pri sticanju dozvole ispunjavao uslov najmanje šest meseci boravka u državi izdavanja. Pravilnik predviđa izuzetak za dozvole iz EU, Islanda, Norveške i Lihtenštajna.",
                  "Za Srbiju pripremi, na primer, potvrdu o prebivalištu za relevantan period. Školska dokumentacija, ugovor o radu ili zakupu mogu potkrepiti stvarni boravak. Pitaj upravnu enotu koje dokaze prihvata za tvoj slučaj."
                ]
              },
              {
                "title": "Verifikacija, prevod i dopunska dokumenta",
                "markdown": "- Upravna enota može neke podatke pribaviti službenim putem. Proveri da li moraš sam da pribaviš potvrdu o autentičnosti, kategorijama ili zabrani vožnje.\n- Za srpsku dozvolu, ako traže potvrdu od izdavaoca, obrati se nadležnoj jedinici MUP-a Srbije koja je izdala dozvolu i prenesi joj šta upravna enota traži. Proveri s konzulatom Srbije u Ljubljani da li može pomoći na daljinu.\n- Ako kategorije ili važenje nisu jasni sa dozvole, upravna enota može tražiti overeni prevod ili drugi prihvatljiv dokaz. Proveri koji dokaz prihvata pre nego što ga platiš.",
                "type": "warning",
                "items": [
                  "Upravna enota može neke podatke pribaviti službenim putem. Proveri da li moraš sam da pribaviš potvrdu o autentičnosti, kategorijama ili zabrani vožnje.",
                  "Za srpsku dozvolu, ako traže potvrdu od izdavaoca, obrati se nadležnoj jedinici MUP-a Srbije koja je izdala dozvolu i prenesi joj šta upravna enota traži. Proveri s konzulatom Srbije u Ljubljani da li može pomoći na daljinu.",
                  "Ako kategorije ili važenje nisu jasni sa dozvole, upravna enota može tražiti overeni prevod ili drugi prihvatljiv dokaz. Proveri koji dokaz prihvata pre nego što ga platiš."
                ]
              }
            ],
            "en": [
              {
                "title": "What should you bring?",
                "markdown": "- Bring the original valid foreign driving licence and a 35 × 45 mm photo or an electronic photo reference from an authorised photographer.\n- If you are a non-EU citizen, bring a valid passport. If you are an EU citizen, bring a valid EU national identity card or passport.",
                "type": "actions",
                "items": [
                  "Bring the original valid foreign driving licence and a 35 × 45 mm photo or an electronic photo reference from an authorised photographer.",
                  "If you are a non-EU citizen, bring a valid passport. If you are an EU citizen, bring a valid EU national identity card or passport."
                ]
              },
              {
                "title": "How do you prove residence in the issuing country?",
                "markdown": "- For licences from Serbia, Bosnia and Herzegovina, Montenegro, North Macedonia or Kosovo, prepare proof that you met the minimum six-month residence requirement in the issuing country when you obtained your licence. The regulation exempts licences from the EU, Iceland, Norway and Liechtenstein from this evidence requirement.\n- For Serbia, for example, prepare a residence certificate covering the relevant period. School records, an employment contract or a tenancy agreement can support proof of actual residence. Ask the administrative unit what it accepts for your case.",
                "type": "actions",
                "items": [
                  "For licences from Serbia, Bosnia and Herzegovina, Montenegro, North Macedonia or Kosovo, prepare proof that you met the minimum six-month residence requirement in the issuing country when you obtained your licence. The regulation exempts licences from the EU, Iceland, Norway and Liechtenstein from this evidence requirement.",
                  "For Serbia, for example, prepare a residence certificate covering the relevant period. School records, an employment contract or a tenancy agreement can support proof of actual residence. Ask the administrative unit what it accepts for your case."
                ]
              },
              {
                "title": "Verification, translation and further evidence",
                "markdown": "- The administrative unit can obtain some information through official channels. Check whether you need to obtain confirmation of authenticity, categories or any driving ban yourself.\n- For a Serbian licence, if the unit asks for confirmation from the issuing authority, contact the Serbian Ministry of Interior office that issued your licence and explain the request. Ask the Serbian consulate in Ljubljana whether it can help remotely.\n- If the categories or validity are unclear from the licence, the administrative unit may ask for a certified translation or other acceptable evidence. Check which evidence it accepts before paying for it.",
                "type": "warning",
                "items": [
                  "The administrative unit can obtain some information through official channels. Check whether you need to obtain confirmation of authenticity, categories or any driving ban yourself.",
                  "For a Serbian licence, if the unit asks for confirmation from the issuing authority, contact the Serbian Ministry of Interior office that issued your licence and explain the request. Ask the Serbian consulate in Ljubljana whether it can help remotely.",
                  "If the categories or validity are unclear from the licence, the administrative unit may ask for a certified translation or other acceptable evidence. Check which evidence it accepts before paying for it."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kaj prineseš",
                "markdown": "- Prinesi izvirnik veljavnega tujega vozniškega dovoljenja in fotografijo 35 × 45 mm ali referenčno številko e-fotografije pooblaščenega fotografa.\n- Če nisi državljan EU, pripravi veljaven potni list. Če si državljan EU, pripravi veljavno osebno izkaznico države EU ali potni list.",
                "type": "actions",
                "items": [
                  "Prinesi izvirnik veljavnega tujega vozniškega dovoljenja in fotografijo 35 × 45 mm ali referenčno številko e-fotografije pooblaščenega fotografa.",
                  "Če nisi državljan EU, pripravi veljaven potni list. Če si državljan EU, pripravi veljavno osebno izkaznico države EU ali potni list."
                ]
              },
              {
                "title": "Kako dokažeš prebivanje v državi izdaje?",
                "markdown": "- Za dovoljenje iz Srbije, BiH, Črne gore, Severne Makedonije ali Kosova pripravi dokaz, da si ob pridobitvi dovoljenja izpolnjeval pogoj najmanj šestmesečnega prebivanja v državi izdaje. Pravilnik določa izjemo za dovoljenja iz EU, Islandije, Norveške in Lihtenštajna.\n- Za Srbijo pripravi na primer potrdilo o prebivališču za ustrezno obdobje. Šolske listine, pogodba o zaposlitvi ali najemna pogodba lahko podprejo dokaz o dejanskem prebivanju. Vprašaj upravno enoto, katera dokazila sprejme v tvojem primeru.",
                "type": "actions",
                "items": [
                  "Za dovoljenje iz Srbije, BiH, Črne gore, Severne Makedonije ali Kosova pripravi dokaz, da si ob pridobitvi dovoljenja izpolnjeval pogoj najmanj šestmesečnega prebivanja v državi izdaje. Pravilnik določa izjemo za dovoljenja iz EU, Islandije, Norveške in Lihtenštajna.",
                  "Za Srbijo pripravi na primer potrdilo o prebivališču za ustrezno obdobje. Šolske listine, pogodba o zaposlitvi ali najemna pogodba lahko podprejo dokaz o dejanskem prebivanju. Vprašaj upravno enoto, katera dokazila sprejme v tvojem primeru."
                ]
              },
              {
                "title": "Preverjanje dovoljenja, prevod in dodatna dokazila",
                "markdown": "- Upravna enota lahko nekatere podatke pridobi po uradni dolžnosti. Preveri, ali moraš sam pridobiti potrdilo o pristnosti, kategorijah ali prepovedi vožnje.\n- Če za srbsko dovoljenje zahtevajo potrdilo izdajatelja, se obrni na pristojno enoto srbskega MUP, ki je dovoljenje izdala, in pojasni zahtevo upravne enote. Pri srbskem konzulatu v Ljubljani preveri, ali ti lahko pomaga na daljavo.\n- Če kategorije ali veljavnost iz dovoljenja niso razvidne, lahko upravna enota zahteva overjen prevod ali drugo sprejemljivo dokazilo. Pred plačilom preveri, katero dokazilo sprejme.",
                "type": "warning",
                "items": [
                  "Upravna enota lahko nekatere podatke pridobi po uradni dolžnosti. Preveri, ali moraš sam pridobiti potrdilo o pristnosti, kategorijah ali prepovedi vožnje.",
                  "Če za srbsko dovoljenje zahtevajo potrdilo izdajatelja, se obrni na pristojno enoto srbskega MUP, ki je dovoljenje izdala, in pojasni zahtevo upravne enote. Pri srbskem konzulatu v Ljubljani preveri, ali ti lahko pomaga na daljavo.",
                  "Če kategorije ali veljavnost iz dovoljenja niso razvidne, lahko upravna enota zahteva overjen prevod ali drugo sprejemljivo dokazilo. Pred plačilom preveri, katero dokazilo sprejme."
                ]
              }
            ]
          }
        },
        "en": "## What should you bring?\n\n- Bring the original valid foreign driving licence and a 35 × 45 mm photo or an electronic photo reference from an authorised photographer.\n- If you are a non-EU citizen, bring a valid passport. If you are an EU citizen, bring a valid EU national identity card or passport.\n\n## How do you prove residence in the issuing country?\n\n- For licences from Serbia, Bosnia and Herzegovina, Montenegro, North Macedonia or Kosovo, prepare proof that you met the minimum six-month residence requirement in the issuing country when you obtained your licence. The regulation exempts licences from the EU, Iceland, Norway and Liechtenstein from this evidence requirement.\n- For Serbia, for example, prepare a residence certificate covering the relevant period. School records, an employment contract or a tenancy agreement can support proof of actual residence. Ask the administrative unit what it accepts for your case.\n\n## Verification, translation and further evidence\n\n- The administrative unit can obtain some information through official channels. Check whether you need to obtain confirmation of authenticity, categories or any driving ban yourself.\n- For a Serbian licence, if the unit asks for confirmation from the issuing authority, contact the Serbian Ministry of Interior office that issued your licence and explain the request. Ask the Serbian consulate in Ljubljana whether it can help remotely.\n- If the categories or validity are unclear from the licence, the administrative unit may ask for a certified translation or other acceptable evidence. Check which evidence it accepts before paying for it.",
        "sl": "## Kaj prineseš\n\n- Prinesi izvirnik veljavnega tujega vozniškega dovoljenja in fotografijo 35 × 45 mm ali referenčno številko e-fotografije pooblaščenega fotografa.\n- Če nisi državljan EU, pripravi veljaven potni list. Če si državljan EU, pripravi veljavno osebno izkaznico države EU ali potni list.\n\n## Kako dokažeš prebivanje v državi izdaje?\n\n- Za dovoljenje iz Srbije, BiH, Črne gore, Severne Makedonije ali Kosova pripravi dokaz, da si ob pridobitvi dovoljenja izpolnjeval pogoj najmanj šestmesečnega prebivanja v državi izdaje. Pravilnik določa izjemo za dovoljenja iz EU, Islandije, Norveške in Lihtenštajna.\n- Za Srbijo pripravi na primer potrdilo o prebivališču za ustrezno obdobje. Šolske listine, pogodba o zaposlitvi ali najemna pogodba lahko podprejo dokaz o dejanskem prebivanju. Vprašaj upravno enoto, katera dokazila sprejme v tvojem primeru.\n\n## Preverjanje dovoljenja, prevod in dodatna dokazila\n\n- Upravna enota lahko nekatere podatke pridobi po uradni dolžnosti. Preveri, ali moraš sam pridobiti potrdilo o pristnosti, kategorijah ali prepovedi vožnje.\n- Če za srbsko dovoljenje zahtevajo potrdilo izdajatelja, se obrni na pristojno enoto srbskega MUP, ki je dovoljenje izdala, in pojasni zahtevo upravne enote. Pri srbskem konzulatu v Ljubljani preveri, ali ti lahko pomaga na daljavo.\n- Če kategorije ali veljavnost iz dovoljenja niso razvidne, lahko upravna enota zahteva overjen prevod ali drugo sprejemljivo dokazilo. Pred plačilom preveri, katero dokazilo sprejme."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "86e1752f-bfb6-5d21-b5fe-688ad641da0a",
      "vrstni_red": 4,
      "naziv": {
        "sr": "Obavi lekarski pregled ako je potreban",
        "en": "Get a medical examination if required",
        "sl": "Opravi zdravniški pregled, če je potreben"
      },
      "opis": {
        "sr": "## Kako zakazuješ pregled?\n\n- Za dozvole iz Srbije, BiH, Crne Gore, Severne Makedonije i Kosova pripremi lekarsko uverenje i kad si oslobođen praktičnog ispita.\n- Obrati se ovlašćenom pružaocu medicine rada, saobraćaja i sporta (medicina dela, prometa in športa). Reci da menjaš stranu dozvolu, navedi kategorije i pitaj šta da poneseš.\n- Dobijaš zdravniško spričevalo o telesni in duševni zmožnosti za vožnjo za odgovarajuće kategorije. Infotujci navodi da uverenje važi tri godine. Proveri šta piše na tvom uverenju.\n\n## Kada se preskače?\n\n- Izuzetak pri zameni važi za dozvole iz EU, Islanda, Norveške, Lihtenštajna, Švajcarske, San Marina, Ujedinjenog Kraljevstva, Ostrva Man, Gernzija, Džerzija i Gibraltara.\n\n## Primer cene\n\n- ZD Logatec navodi 60,75 € za pregled kandidata prve grupe, koja uključuje kategoriju B. To je primer iz cenovnika. Traži cenu baš za zamenu strane dozvole i pitaj da li se dodatni pregledi doplaćuju.",
        "_meta": {
          "slug": "get-driving-medical-certificate",
          "summary": {
            "sr": "Zakaži pregled za kategorije koje želiš da zameniš i pripremi uverenje za upravnu enotu.",
            "en": "Book an examination covering the categories you want to exchange and prepare the certificate for the administrative unit.",
            "sl": "Naroči se na pregled za kategorije, ki jih želiš zamenjati, in pripravi spričevalo za upravno enoto."
          },
          "required": false,
          "sources": [
            {
              "title": "Ministrstvo za infrastrukturo – Novosti glede zamenjave vozniških dovoljenj",
              "url": "https://www.gov.si/novice/2025-12-18-novosti-glede-zamenjave-vozniskih-dovoljenj-nekaterih-drzav/"
            },
            {
              "title": "PISRS – Pravilnik o vozniških dovoljenjih",
              "url": "https://pisrs.si/api/datoteke/integracije/351512624"
            },
            {
              "title": "Infotujci – Zamenjava vozniškega dovoljenja, izdanega v tujini",
              "url": "https://infotujci.si/vsebina/drzavljani-izven-eu/voznisko-dovoljenje-in-vozila/voznisko-dovoljenje/"
            },
            {
              "title": "ZD Logatec – Cenik pregledov voznikov",
              "url": "https://zd-logatec.si/samoplacnistvo/medicina-dela-prometa-in-sporta/"
            }
          ],
          "documents": [
            {
              "slug": "driving-medical-certificate",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Obavezno za dozvole iz pet zemalja regiona. Za ostale dozvole proveri izuzetke u koraku za pregled.",
                "en": "Required for licences from the five regional countries. For others, check the exemptions in the medical examination step.",
                "sl": "Obvezno za dovoljenja iz petih držav v regiji. Za druga dovoljenja preveri izjeme v koraku za pregled."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Kako zakazuješ pregled?",
                "markdown": "- Za dozvole iz Srbije, BiH, Crne Gore, Severne Makedonije i Kosova pripremi lekarsko uverenje i kad si oslobođen praktičnog ispita.\n- Obrati se ovlašćenom pružaocu medicine rada, saobraćaja i sporta (medicina dela, prometa in športa). Reci da menjaš stranu dozvolu, navedi kategorije i pitaj šta da poneseš.\n- Dobijaš zdravniško spričevalo o telesni in duševni zmožnosti za vožnjo za odgovarajuće kategorije. Infotujci navodi da uverenje važi tri godine. Proveri šta piše na tvom uverenju.",
                "type": "actions",
                "items": [
                  "Za dozvole iz Srbije, BiH, Crne Gore, Severne Makedonije i Kosova pripremi lekarsko uverenje i kad si oslobođen praktičnog ispita.",
                  "Obrati se ovlašćenom pružaocu medicine rada, saobraćaja i sporta (medicina dela, prometa in športa). Reci da menjaš stranu dozvolu, navedi kategorije i pitaj šta da poneseš.",
                  "Dobijaš zdravniško spričevalo o telesni in duševni zmožnosti za vožnjo za odgovarajuće kategorije. Infotujci navodi da uverenje važi tri godine. Proveri šta piše na tvom uverenju."
                ]
              },
              {
                "title": "Kada se preskače?",
                "markdown": "- Izuzetak pri zameni važi za dozvole iz EU, Islanda, Norveške, Lihtenštajna, Švajcarske, San Marina, Ujedinjenog Kraljevstva, Ostrva Man, Gernzija, Džerzija i Gibraltara.",
                "type": "eligibility",
                "items": [
                  "Izuzetak pri zameni važi za dozvole iz EU, Islanda, Norveške, Lihtenštajna, Švajcarske, San Marina, Ujedinjenog Kraljevstva, Ostrva Man, Gernzija, Džerzija i Gibraltara."
                ]
              },
              {
                "title": "Primer cene",
                "markdown": "- ZD Logatec navodi 60,75 € za pregled kandidata prve grupe, koja uključuje kategoriju B. To je primer iz cenovnika. Traži cenu baš za zamenu strane dozvole i pitaj da li se dodatni pregledi doplaćuju.",
                "type": "fees",
                "items": [
                  "ZD Logatec navodi 60,75 € za pregled kandidata prve grupe, koja uključuje kategoriju B. To je primer iz cenovnika. Traži cenu baš za zamenu strane dozvole i pitaj da li se dodatni pregledi doplaćuju."
                ]
              }
            ],
            "en": [
              {
                "title": "How do you book an examination?",
                "markdown": "- For licences from Serbia, Bosnia and Herzegovina, Montenegro, North Macedonia and Kosovo, prepare a medical certificate even if you are exempt from the practical test.\n- Contact an authorised occupational, traffic and sports medicine provider (medicina dela, prometa in športa). Explain that you are exchanging a foreign licence, name your categories and ask what to bring.\n- You receive a medical fitness certificate (zdravniško spričevalo o telesni in duševni zmožnosti za vožnjo) for the relevant categories. Infotujci gives a validity period of three years. Check what your certificate says.",
                "type": "actions",
                "items": [
                  "For licences from Serbia, Bosnia and Herzegovina, Montenegro, North Macedonia and Kosovo, prepare a medical certificate even if you are exempt from the practical test.",
                  "Contact an authorised occupational, traffic and sports medicine provider (medicina dela, prometa in športa). Explain that you are exchanging a foreign licence, name your categories and ask what to bring.",
                  "You receive a medical fitness certificate (zdravniško spričevalo o telesni in duševni zmožnosti za vožnjo) for the relevant categories. Infotujci gives a validity period of three years. Check what your certificate says."
                ]
              },
              {
                "title": "When can you skip it?",
                "markdown": "- The exchange exemption applies to licences from the EU, Iceland, Norway, Liechtenstein, Switzerland, San Marino, the United Kingdom, Isle of Man, Guernsey, Jersey and Gibraltar.",
                "type": "eligibility",
                "items": [
                  "The exchange exemption applies to licences from the EU, Iceland, Norway, Liechtenstein, Switzerland, San Marino, the United Kingdom, Isle of Man, Guernsey, Jersey and Gibraltar."
                ]
              },
              {
                "title": "Example price",
                "markdown": "- ZD Logatec lists €60.75 for a group-one candidate examination, which includes category B. This is an example from its price list. Ask for a quote for a foreign licence exchange and whether extra tests cost more.",
                "type": "fees",
                "items": [
                  "ZD Logatec lists €60.75 for a group-one candidate examination, which includes category B. This is an example from its price list. Ask for a quote for a foreign licence exchange and whether extra tests cost more."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kako se naročiš na pregled?",
                "markdown": "- Za dovoljenja iz Srbije, BiH, Črne gore, Severne Makedonije in Kosova pripravi zdravniško spričevalo tudi ob oprostitvi praktičnega izpita.\n- Obrni se na pooblaščenega izvajalca medicine dela, prometa in športa. Povej, da menjaš tuje dovoljenje, navedi kategorije in vprašaj, kaj moraš prinesti.\n- Za ustrezne kategorije dobiš zdravniško spričevalo o telesni in duševni zmožnosti za vožnjo. Infotujci navaja triletno veljavnost. Preveri, kaj piše na tvojem spričevalu.",
                "type": "actions",
                "items": [
                  "Za dovoljenja iz Srbije, BiH, Črne gore, Severne Makedonije in Kosova pripravi zdravniško spričevalo tudi ob oprostitvi praktičnega izpita.",
                  "Obrni se na pooblaščenega izvajalca medicine dela, prometa in športa. Povej, da menjaš tuje dovoljenje, navedi kategorije in vprašaj, kaj moraš prinesti.",
                  "Za ustrezne kategorije dobiš zdravniško spričevalo o telesni in duševni zmožnosti za vožnjo. Infotujci navaja triletno veljavnost. Preveri, kaj piše na tvojem spričevalu."
                ]
              },
              {
                "title": "Kdaj ga lahko izpustiš?",
                "markdown": "- Izjema pri zamenjavi velja za dovoljenja iz EU, Islandije, Norveške, Lihtenštajna, Švice, San Marina, Združenega kraljestva, otoka Man, Guernseyja, Jerseyja in Gibraltarja.",
                "type": "eligibility",
                "items": [
                  "Izjema pri zamenjavi velja za dovoljenja iz EU, Islandije, Norveške, Lihtenštajna, Švice, San Marina, Združenega kraljestva, otoka Man, Guernseyja, Jerseyja in Gibraltarja."
                ]
              },
              {
                "title": "Primer cene",
                "markdown": "- ZD Logatec navaja 60,75 € za pregled kandidata prve skupine, kamor spada kategorija B. To je primer iz cenika. Vprašaj po ceni za zamenjavo tujega dovoljenja in doplačilih za morebitne dodatne preglede.",
                "type": "fees",
                "items": [
                  "ZD Logatec navaja 60,75 € za pregled kandidata prve skupine, kamor spada kategorija B. To je primer iz cenika. Vprašaj po ceni za zamenjavo tujega dovoljenja in doplačilih za morebitne dodatne preglede."
                ]
              }
            ]
          }
        },
        "en": "## How do you book an examination?\n\n- For licences from Serbia, Bosnia and Herzegovina, Montenegro, North Macedonia and Kosovo, prepare a medical certificate even if you are exempt from the practical test.\n- Contact an authorised occupational, traffic and sports medicine provider (medicina dela, prometa in športa). Explain that you are exchanging a foreign licence, name your categories and ask what to bring.\n- You receive a medical fitness certificate (zdravniško spričevalo o telesni in duševni zmožnosti za vožnjo) for the relevant categories. Infotujci gives a validity period of three years. Check what your certificate says.\n\n## When can you skip it?\n\n- The exchange exemption applies to licences from the EU, Iceland, Norway, Liechtenstein, Switzerland, San Marino, the United Kingdom, Isle of Man, Guernsey, Jersey and Gibraltar.\n\n## Example price\n\n- ZD Logatec lists €60.75 for a group-one candidate examination, which includes category B. This is an example from its price list. Ask for a quote for a foreign licence exchange and whether extra tests cost more.",
        "sl": "## Kako se naročiš na pregled?\n\n- Za dovoljenja iz Srbije, BiH, Črne gore, Severne Makedonije in Kosova pripravi zdravniško spričevalo tudi ob oprostitvi praktičnega izpita.\n- Obrni se na pooblaščenega izvajalca medicine dela, prometa in športa. Povej, da menjaš tuje dovoljenje, navedi kategorije in vprašaj, kaj moraš prinesti.\n- Za ustrezne kategorije dobiš zdravniško spričevalo o telesni in duševni zmožnosti za vožnjo. Infotujci navaja triletno veljavnost. Preveri, kaj piše na tvojem spričevalu.\n\n## Kdaj ga lahko izpustiš?\n\n- Izjema pri zamenjavi velja za dovoljenja iz EU, Islandije, Norveške, Lihtenštajna, Švice, San Marina, Združenega kraljestva, otoka Man, Guernseyja, Jerseyja in Gibraltarja.\n\n## Primer cene\n\n- ZD Logatec navaja 60,75 € za pregled kandidata prve skupine, kamor spada kategorija B. To je primer iz cenika. Vprašaj po ceni za zamenjavo tujega dovoljenja in doplačilih za morebitne dodatne preglede."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "30f97e53-4ff5-5033-bc85-12633aee602d",
      "vrstni_red": 5,
      "naziv": {
        "sr": "Predaj zahtev lično u upravnoj enoti",
        "en": "Apply in person at an administrative unit",
        "sl": "Vlogo oddaj osebno na upravni enoti"
      },
      "opis": {
        "sr": "## Gde i kako predaješ zahtev?\n\n- Izaberi upravnu enotu u Sloveniji i proveri termin za zamenu dozvole. Idi lično, kako propisuju pravilnik i eUprava.\n- Na šalteru reci da tražiš „zamenjavo tujega vozniškega dovoljenja“. Proveri podatke i potpiši zahtev pred službenim licem. Zvanični PDF Priloga 1 služi da unapred vidiš obrazac.\n\n## Šta proveravaš na obrascu?\n\n- EMŠO – proveri slovenački matični broj. Priimek in ime – proveri prezime i ime prema identifikacionom dokumentu.\n- Naslov prebivališča – proveri svoju adresu. Prosim za – proveri da je označena zamena strane dozvole. Datum vloge – proveri datum predaje.\n- Obrazec vozniškega dovoljenja velja do – proveri rok važenja kartice. Kategorija, Datum izdaje, Velja do i Omejitve (12.) – proveri priznate kategorije, datume i kodove ograničenja, na primer za naočare.\n- Priimek in ime ter podpis zakonitega zastopnika i naredno polje Naslov prebivališča odnose se na zakonskog zastupnika, ako učestvuje u postupku.\n- Podpis prosilca – potpiši se pred službenim licem. Upravna enota i Številka registra su službeni podaci. Način in datum vročitve (PO / UE) beleži način i datum uručenja, a Podpis prejemnika se odnosi na uručenje.\n- Poleđina ima prostor za barkod i fotografiju. Odvojivi deo Potrdilo o prejemu vloge popunjava upravna enota. Pitaj da li ga dobijaš i gde važi ako ti je potreban dok čekaš dozvolu.\n\n## Šta plaćaš?\n\n- Portal SPOT navodi 25,85 € za zamenu dozvole. U upravnoj enoti proveri iznos i način plaćanja i sačuvaj dokaz o uplati.\n- Lekarski pregled, fotografija, eventualni prevod, ispit i usluge auto-škole plaćaju se zasebno kada su potrebni.\n\n## Mejl ako treba da proveriš svoj slučaj\n\n- Prilagodi podatke u uglastim zagradama i pošalji poruku izabranoj upravnoj enoti ako imaš probnu dozvolu ili ti nisu jasni ispit i dodatni dokazi.\n- Zadeva: Zamenjava tujega vozniškega dovoljenja\n- Pozdravljeni, imam vozniško dovoljenje, izdano v [država izdaje], vrste [redno ali probna vozačka dozvola], za kategorijo [kategorija]. Prebivališče v Sloveniji sem prijavil/-a [datum]. Ali lahko to dovoljenje zamenjam za slovensko in ali potrebujem praktični izpit? Prosim, sporočite tudi, ali podatke preverite sami oziroma katero potrdilo izdajatelja ali prevod moram predložiti. Hvala in lep pozdrav, [ime in priimek]",
        "_meta": {
          "slug": "submit-licence-exchange",
          "summary": {
            "sr": "Na šalteru proveri podatke na obrascu, potpiši zahtev i plati troškove izdavanja.",
            "en": "Check the form at the counter, sign the application and pay the issuance charges.",
            "sl": "Na okencu preveri podatke na obrazcu, podpiši vlogo in plačaj stroške izdaje."
          },
          "required": true,
          "sources": [
            {
              "title": "eUprava – Vloga za vozniško dovoljenje",
              "url": "https://e-uprava.gov.si/si/podrocja/vloge/vloga.html?id=2483"
            },
            {
              "title": "PISRS – Pravilnik o vozniških dovoljenjih",
              "url": "https://pisrs.si/api/datoteke/integracije/351512624"
            },
            {
              "title": "PISRS – Priloga 1 (vzorec vloge)",
              "url": "https://pisrs.si/api/datoteke/integracije/351512597"
            },
            {
              "title": "GOV.SI – Upravne enote",
              "url": "https://www.gov.si/drzavni-organi/upravne-enote/"
            },
            {
              "title": "eUprava – eSamonaročanje",
              "url": "https://esamonarocanje.gov.si/"
            },
            {
              "title": "SPOT – Vozniško dovoljenje in stroški postopka",
              "url": "https://spot.gov.si/sl/dejavnosti-in-poklici/dovoljenja/dodaj-dovoljenje-230512155246"
            }
          ],
          "documents": [
            {
              "slug": "driving-licence-application-form",
              "roles": [
                "za_preuzimanje"
              ],
              "requirement": "optional",
              "condition": null
            },
            {
              "slug": "driving-licence-payment-proof",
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
                "title": "Gde i kako predaješ zahtev?",
                "markdown": "- Izaberi upravnu enotu u Sloveniji i proveri termin za zamenu dozvole. Idi lično, kako propisuju pravilnik i eUprava.\n- Na šalteru reci da tražiš „zamenjavo tujega vozniškega dovoljenja“. Proveri podatke i potpiši zahtev pred službenim licem. Zvanični PDF Priloga 1 služi da unapred vidiš obrazac.",
                "type": "location",
                "items": [
                  "Izaberi upravnu enotu u Sloveniji i proveri termin za zamenu dozvole. Idi lično, kako propisuju pravilnik i eUprava.",
                  "Na šalteru reci da tražiš „zamenjavo tujega vozniškega dovoljenja“. Proveri podatke i potpiši zahtev pred službenim licem. Zvanični PDF Priloga 1 služi da unapred vidiš obrazac."
                ]
              },
              {
                "title": "Šta proveravaš na obrascu?",
                "markdown": "- EMŠO – proveri slovenački matični broj. Priimek in ime – proveri prezime i ime prema identifikacionom dokumentu.\n- Naslov prebivališča – proveri svoju adresu. Prosim za – proveri da je označena zamena strane dozvole. Datum vloge – proveri datum predaje.\n- Obrazec vozniškega dovoljenja velja do – proveri rok važenja kartice. Kategorija, Datum izdaje, Velja do i Omejitve (12.) – proveri priznate kategorije, datume i kodove ograničenja, na primer za naočare.\n- Priimek in ime ter podpis zakonitega zastopnika i naredno polje Naslov prebivališča odnose se na zakonskog zastupnika, ako učestvuje u postupku.\n- Podpis prosilca – potpiši se pred službenim licem. Upravna enota i Številka registra su službeni podaci. Način in datum vročitve (PO / UE) beleži način i datum uručenja, a Podpis prejemnika se odnosi na uručenje.\n- Poleđina ima prostor za barkod i fotografiju. Odvojivi deo Potrdilo o prejemu vloge popunjava upravna enota. Pitaj da li ga dobijaš i gde važi ako ti je potreban dok čekaš dozvolu.",
                "type": "actions",
                "items": [
                  "EMŠO – proveri slovenački matični broj. Priimek in ime – proveri prezime i ime prema identifikacionom dokumentu.",
                  "Naslov prebivališča – proveri svoju adresu. Prosim za – proveri da je označena zamena strane dozvole. Datum vloge – proveri datum predaje.",
                  "Obrazec vozniškega dovoljenja velja do – proveri rok važenja kartice. Kategorija, Datum izdaje, Velja do i Omejitve (12.) – proveri priznate kategorije, datume i kodove ograničenja, na primer za naočare.",
                  "Priimek in ime ter podpis zakonitega zastopnika i naredno polje Naslov prebivališča odnose se na zakonskog zastupnika, ako učestvuje u postupku.",
                  "Podpis prosilca – potpiši se pred službenim licem. Upravna enota i Številka registra su službeni podaci. Način in datum vročitve (PO / UE) beleži način i datum uručenja, a Podpis prejemnika se odnosi na uručenje.",
                  "Poleđina ima prostor za barkod i fotografiju. Odvojivi deo Potrdilo o prejemu vloge popunjava upravna enota. Pitaj da li ga dobijaš i gde važi ako ti je potreban dok čekaš dozvolu."
                ]
              },
              {
                "title": "Šta plaćaš?",
                "markdown": "- Portal SPOT navodi 25,85 € za zamenu dozvole. U upravnoj enoti proveri iznos i način plaćanja i sačuvaj dokaz o uplati.\n- Lekarski pregled, fotografija, eventualni prevod, ispit i usluge auto-škole plaćaju se zasebno kada su potrebni.",
                "type": "fees",
                "items": [
                  "Portal SPOT navodi 25,85 € za zamenu dozvole. U upravnoj enoti proveri iznos i način plaćanja i sačuvaj dokaz o uplati.",
                  "Lekarski pregled, fotografija, eventualni prevod, ispit i usluge auto-škole plaćaju se zasebno kada su potrebni."
                ]
              },
              {
                "title": "Mejl ako treba da proveriš svoj slučaj",
                "markdown": "- Prilagodi podatke u uglastim zagradama i pošalji poruku izabranoj upravnoj enoti ako imaš probnu dozvolu ili ti nisu jasni ispit i dodatni dokazi.\n- Zadeva: Zamenjava tujega vozniškega dovoljenja\n- Pozdravljeni, imam vozniško dovoljenje, izdano v [država izdaje], vrste [redno ali probna vozačka dozvola], za kategorijo [kategorija]. Prebivališče v Sloveniji sem prijavil/-a [datum]. Ali lahko to dovoljenje zamenjam za slovensko in ali potrebujem praktični izpit? Prosim, sporočite tudi, ali podatke preverite sami oziroma katero potrdilo izdajatelja ali prevod moram predložiti. Hvala in lep pozdrav, [ime in priimek]",
                "type": "actions",
                "items": [
                  "Prilagodi podatke u uglastim zagradama i pošalji poruku izabranoj upravnoj enoti ako imaš probnu dozvolu ili ti nisu jasni ispit i dodatni dokazi.",
                  "Zadeva: Zamenjava tujega vozniškega dovoljenja",
                  "Pozdravljeni, imam vozniško dovoljenje, izdano v [država izdaje], vrste [redno ali probna vozačka dozvola], za kategorijo [kategorija]. Prebivališče v Sloveniji sem prijavil/-a [datum]. Ali lahko to dovoljenje zamenjam za slovensko in ali potrebujem praktični izpit? Prosim, sporočite tudi, ali podatke preverite sami oziroma katero potrdilo izdajatelja ali prevod moram predložiti. Hvala in lep pozdrav, [ime in priimek]"
                ]
              }
            ],
            "en": [
              {
                "title": "Where and how do you apply?",
                "markdown": "- Choose an administrative unit in Slovenia and check appointment availability for licence exchanges. Apply in person as specified by the regulation and eUprava.\n- At the counter, say you are applying for a foreign driving licence exchange (zamenjavo tujega vozniškega dovoljenja). Check the details and sign before the official. You can review the official Priloga 1 form in advance.",
                "type": "location",
                "items": [
                  "Choose an administrative unit in Slovenia and check appointment availability for licence exchanges. Apply in person as specified by the regulation and eUprava.",
                  "At the counter, say you are applying for a foreign driving licence exchange (zamenjavo tujega vozniškega dovoljenja). Check the details and sign before the official. You can review the official Priloga 1 form in advance."
                ]
              },
              {
                "title": "What do you check on the form?",
                "markdown": "- EMŠO – check your Slovenian personal identification number. Priimek in ime – check your surname and given name against your ID.\n- Naslov prebivališča – check your residential address. Prosim za – check that the application is for a foreign licence exchange. Datum vloge – check the application date.\n- Obrazec vozniškega dovoljenja velja do – check the card expiry date. Kategorija, Datum izdaje, Velja do and Omejitve (12.) – check the recognised categories, dates and restriction codes, such as a requirement to wear glasses.\n- Priimek in ime ter podpis zakonitega zastopnika and the next Naslov prebivališča field refer to a legal representative if one is involved.\n- Podpis prosilca – sign in front of the official. Upravna enota and Številka registra are official details. Način in datum vročitve (PO / UE) records the delivery method and date, and Podpis prejemnika refers to delivery.\n- The back has spaces for a barcode and photograph. The administrative unit completes the detachable Potrdilo o prejemu vloge section. Ask whether you will receive this receipt and where it is valid if you need it while waiting for the licence.",
                "type": "actions",
                "items": [
                  "EMŠO – check your Slovenian personal identification number. Priimek in ime – check your surname and given name against your ID.",
                  "Naslov prebivališča – check your residential address. Prosim za – check that the application is for a foreign licence exchange. Datum vloge – check the application date.",
                  "Obrazec vozniškega dovoljenja velja do – check the card expiry date. Kategorija, Datum izdaje, Velja do and Omejitve (12.) – check the recognised categories, dates and restriction codes, such as a requirement to wear glasses.",
                  "Priimek in ime ter podpis zakonitega zastopnika and the next Naslov prebivališča field refer to a legal representative if one is involved.",
                  "Podpis prosilca – sign in front of the official. Upravna enota and Številka registra are official details. Način in datum vročitve (PO / UE) records the delivery method and date, and Podpis prejemnika refers to delivery.",
                  "The back has spaces for a barcode and photograph. The administrative unit completes the detachable Potrdilo o prejemu vloge section. Ask whether you will receive this receipt and where it is valid if you need it while waiting for the licence."
                ]
              },
              {
                "title": "What do you pay?",
                "markdown": "- The SPOT portal lists €25.85 for a licence exchange. Confirm the amount and payment method with the administrative unit and keep proof of payment.\n- Pay separately for the medical examination, photos, any translation, the test and driving school services when needed.",
                "type": "fees",
                "items": [
                  "The SPOT portal lists €25.85 for a licence exchange. Confirm the amount and payment method with the administrative unit and keep proof of payment.",
                  "Pay separately for the medical examination, photos, any translation, the test and driving school services when needed."
                ]
              },
              {
                "title": "Email to check your case",
                "markdown": "- Adapt the details in square brackets and send the message to your chosen administrative unit if you hold a Serbian probationary licence or need to confirm the test or additional evidence.\n- Zadeva: Zamenjava tujega vozniškega dovoljenja\n- Pozdravljeni, imam vozniško dovoljenje, izdano v [država izdaje], vrste [redno ali probna vozačka dozvola], za kategorijo [kategorija]. Prebivališče v Sloveniji sem prijavil/-a [datum]. Ali lahko to dovoljenje zamenjam za slovensko in ali potrebujem praktični izpit? Prosim, sporočite tudi, ali podatke preverite sami oziroma katero potrdilo izdajatelja ali prevod moram predložiti. Hvala in lep pozdrav, [ime in priimek]",
                "type": "actions",
                "items": [
                  "Adapt the details in square brackets and send the message to your chosen administrative unit if you hold a Serbian probationary licence or need to confirm the test or additional evidence.",
                  "Zadeva: Zamenjava tujega vozniškega dovoljenja",
                  "Pozdravljeni, imam vozniško dovoljenje, izdano v [država izdaje], vrste [redno ali probna vozačka dozvola], za kategorijo [kategorija]. Prebivališče v Sloveniji sem prijavil/-a [datum]. Ali lahko to dovoljenje zamenjam za slovensko in ali potrebujem praktični izpit? Prosim, sporočite tudi, ali podatke preverite sami oziroma katero potrdilo izdajatelja ali prevod moram predložiti. Hvala in lep pozdrav, [ime in priimek]"
                ]
              }
            ],
            "sl": [
              {
                "title": "Kje in kako oddaš vlogo?",
                "markdown": "- Izberi upravno enoto v Sloveniji in preveri termin za zamenjavo dovoljenja. Vlogo oddaj osebno, kot določata pravilnik in eUprava.\n- Na okencu povej, da želiš zamenjavo tujega vozniškega dovoljenja. Preveri podatke in podpiši vlogo pred uradno osebo. V uradnem PDF obrazcu Priloga 1 si lahko obrazec ogledaš vnaprej.",
                "type": "location",
                "items": [
                  "Izberi upravno enoto v Sloveniji in preveri termin za zamenjavo dovoljenja. Vlogo oddaj osebno, kot določata pravilnik in eUprava.",
                  "Na okencu povej, da želiš zamenjavo tujega vozniškega dovoljenja. Preveri podatke in podpiši vlogo pred uradno osebo. V uradnem PDF obrazcu Priloga 1 si lahko obrazec ogledaš vnaprej."
                ]
              },
              {
                "title": "Kaj preveriš na obrazcu?",
                "markdown": "- EMŠO – preveri enotno matično številko občana. Priimek in ime – preveri priimek in ime po osebnem dokumentu.\n- Naslov prebivališča – preveri svoj naslov. Prosim za – preveri, ali je navedena zamenjava tujega dovoljenja. Datum vloge – preveri dan oddaje.\n- Obrazec vozniškega dovoljenja velja do – preveri veljavnost kartice. Kategorija, Datum izdaje, Velja do in Omejitve (12.) – preveri priznane kategorije, datume in kode omejitev, na primer za očala.\n- Priimek in ime ter podpis zakonitega zastopnika in naslednje polje Naslov prebivališča se nanašata na zakonitega zastopnika, če sodeluje v postopku.\n- Podpis prosilca – podpiši se pred uradno osebo. Upravna enota in Številka registra sta uradna podatka. Način in datum vročitve (PO / UE) beleži način in datum vročitve, Podpis prejemnika pa se nanaša na vročitev.\n- Na hrbtni strani je prostor za črtno kodo in fotografijo. Odstranljivi del Potrdilo o prejemu vloge izpolni upravna enota. Če ga potrebuješ med čakanjem na dovoljenje, vprašaj, ali ga prejmeš in kje velja.",
                "type": "actions",
                "items": [
                  "EMŠO – preveri enotno matično številko občana. Priimek in ime – preveri priimek in ime po osebnem dokumentu.",
                  "Naslov prebivališča – preveri svoj naslov. Prosim za – preveri, ali je navedena zamenjava tujega dovoljenja. Datum vloge – preveri dan oddaje.",
                  "Obrazec vozniškega dovoljenja velja do – preveri veljavnost kartice. Kategorija, Datum izdaje, Velja do in Omejitve (12.) – preveri priznane kategorije, datume in kode omejitev, na primer za očala.",
                  "Priimek in ime ter podpis zakonitega zastopnika in naslednje polje Naslov prebivališča se nanašata na zakonitega zastopnika, če sodeluje v postopku.",
                  "Podpis prosilca – podpiši se pred uradno osebo. Upravna enota in Številka registra sta uradna podatka. Način in datum vročitve (PO / UE) beleži način in datum vročitve, Podpis prejemnika pa se nanaša na vročitev.",
                  "Na hrbtni strani je prostor za črtno kodo in fotografijo. Odstranljivi del Potrdilo o prejemu vloge izpolni upravna enota. Če ga potrebuješ med čakanjem na dovoljenje, vprašaj, ali ga prejmeš in kje velja."
                ]
              },
              {
                "title": "Kaj plačaš?",
                "markdown": "- Portal SPOT za zamenjavo dovoljenja navaja 25,85 €. Pri upravni enoti preveri znesek in način plačila ter shrani dokazilo o plačilu.\n- Zdravniški pregled, fotografijo, morebitni prevod, izpit in storitve šole vožnje plačaš posebej, kadar so potrebni.",
                "type": "fees",
                "items": [
                  "Portal SPOT za zamenjavo dovoljenja navaja 25,85 €. Pri upravni enoti preveri znesek in način plačila ter shrani dokazilo o plačilu.",
                  "Zdravniški pregled, fotografijo, morebitni prevod, izpit in storitve šole vožnje plačaš posebej, kadar so potrebni."
                ]
              },
              {
                "title": "E-pošta za preverjanje konkretnega primera",
                "markdown": "- Prilagodi podatke v oglatih oklepajih in pošlji sporočilo izbrani upravni enoti, če imaš srbsko dovoljenje vrste probna vozačka dozvola ali želiš preveriti izpit in dodatna dokazila.\n- Zadeva: Zamenjava tujega vozniškega dovoljenja\n- Pozdravljeni, imam vozniško dovoljenje, izdano v [država izdaje], vrste [redno ali probna vozačka dozvola], za kategorijo [kategorija]. Prebivališče v Sloveniji sem prijavil/-a [datum]. Ali lahko to dovoljenje zamenjam za slovensko in ali potrebujem praktični izpit? Prosim, sporočite tudi, ali podatke preverite sami oziroma katero potrdilo izdajatelja ali prevod moram predložiti. Hvala in lep pozdrav, [ime in priimek]",
                "type": "actions",
                "items": [
                  "Prilagodi podatke v oglatih oklepajih in pošlji sporočilo izbrani upravni enoti, če imaš srbsko dovoljenje vrste probna vozačka dozvola ali želiš preveriti izpit in dodatna dokazila.",
                  "Zadeva: Zamenjava tujega vozniškega dovoljenja",
                  "Pozdravljeni, imam vozniško dovoljenje, izdano v [država izdaje], vrste [redno ali probna vozačka dozvola], za kategorijo [kategorija]. Prebivališče v Sloveniji sem prijavil/-a [datum]. Ali lahko to dovoljenje zamenjam za slovensko in ali potrebujem praktični izpit? Prosim, sporočite tudi, ali podatke preverite sami oziroma katero potrdilo izdajatelja ali prevod moram predložiti. Hvala in lep pozdrav, [ime in priimek]"
                ]
              }
            ]
          }
        },
        "en": "## Where and how do you apply?\n\n- Choose an administrative unit in Slovenia and check appointment availability for licence exchanges. Apply in person as specified by the regulation and eUprava.\n- At the counter, say you are applying for a foreign driving licence exchange (zamenjavo tujega vozniškega dovoljenja). Check the details and sign before the official. You can review the official Priloga 1 form in advance.\n\n## What do you check on the form?\n\n- EMŠO – check your Slovenian personal identification number. Priimek in ime – check your surname and given name against your ID.\n- Naslov prebivališča – check your residential address. Prosim za – check that the application is for a foreign licence exchange. Datum vloge – check the application date.\n- Obrazec vozniškega dovoljenja velja do – check the card expiry date. Kategorija, Datum izdaje, Velja do and Omejitve (12.) – check the recognised categories, dates and restriction codes, such as a requirement to wear glasses.\n- Priimek in ime ter podpis zakonitega zastopnika and the next Naslov prebivališča field refer to a legal representative if one is involved.\n- Podpis prosilca – sign in front of the official. Upravna enota and Številka registra are official details. Način in datum vročitve (PO / UE) records the delivery method and date, and Podpis prejemnika refers to delivery.\n- The back has spaces for a barcode and photograph. The administrative unit completes the detachable Potrdilo o prejemu vloge section. Ask whether you will receive this receipt and where it is valid if you need it while waiting for the licence.\n\n## What do you pay?\n\n- The SPOT portal lists €25.85 for a licence exchange. Confirm the amount and payment method with the administrative unit and keep proof of payment.\n- Pay separately for the medical examination, photos, any translation, the test and driving school services when needed.\n\n## Email to check your case\n\n- Adapt the details in square brackets and send the message to your chosen administrative unit if you hold a Serbian probationary licence or need to confirm the test or additional evidence.\n- Zadeva: Zamenjava tujega vozniškega dovoljenja\n- Pozdravljeni, imam vozniško dovoljenje, izdano v [država izdaje], vrste [redno ali probna vozačka dozvola], za kategorijo [kategorija]. Prebivališče v Sloveniji sem prijavil/-a [datum]. Ali lahko to dovoljenje zamenjam za slovensko in ali potrebujem praktični izpit? Prosim, sporočite tudi, ali podatke preverite sami oziroma katero potrdilo izdajatelja ali prevod moram predložiti. Hvala in lep pozdrav, [ime in priimek]",
        "sl": "## Kje in kako oddaš vlogo?\n\n- Izberi upravno enoto v Sloveniji in preveri termin za zamenjavo dovoljenja. Vlogo oddaj osebno, kot določata pravilnik in eUprava.\n- Na okencu povej, da želiš zamenjavo tujega vozniškega dovoljenja. Preveri podatke in podpiši vlogo pred uradno osebo. V uradnem PDF obrazcu Priloga 1 si lahko obrazec ogledaš vnaprej.\n\n## Kaj preveriš na obrazcu?\n\n- EMŠO – preveri enotno matično številko občana. Priimek in ime – preveri priimek in ime po osebnem dokumentu.\n- Naslov prebivališča – preveri svoj naslov. Prosim za – preveri, ali je navedena zamenjava tujega dovoljenja. Datum vloge – preveri dan oddaje.\n- Obrazec vozniškega dovoljenja velja do – preveri veljavnost kartice. Kategorija, Datum izdaje, Velja do in Omejitve (12.) – preveri priznane kategorije, datume in kode omejitev, na primer za očala.\n- Priimek in ime ter podpis zakonitega zastopnika in naslednje polje Naslov prebivališča se nanašata na zakonitega zastopnika, če sodeluje v postopku.\n- Podpis prosilca – podpiši se pred uradno osebo. Upravna enota in Številka registra sta uradna podatka. Način in datum vročitve (PO / UE) beleži način in datum vročitve, Podpis prejemnika pa se nanaša na vročitev.\n- Na hrbtni strani je prostor za črtno kodo in fotografijo. Odstranljivi del Potrdilo o prejemu vloge izpolni upravna enota. Če ga potrebuješ med čakanjem na dovoljenje, vprašaj, ali ga prejmeš in kje velja.\n\n## Kaj plačaš?\n\n- Portal SPOT za zamenjavo dovoljenja navaja 25,85 €. Pri upravni enoti preveri znesek in način plačila ter shrani dokazilo o plačilu.\n- Zdravniški pregled, fotografijo, morebitni prevod, izpit in storitve šole vožnje plačaš posebej, kadar so potrebni.\n\n## E-pošta za preverjanje konkretnega primera\n\n- Prilagodi podatke v oglatih oklepajih in pošlji sporočilo izbrani upravni enoti, če imaš srbsko dovoljenje vrste probna vozačka dozvola ali želiš preveriti izpit in dodatna dokazila.\n- Zadeva: Zamenjava tujega vozniškega dovoljenja\n- Pozdravljeni, imam vozniško dovoljenje, izdano v [država izdaje], vrste [redno ali probna vozačka dozvola], za kategorijo [kategorija]. Prebivališče v Sloveniji sem prijavil/-a [datum]. Ali lahko to dovoljenje zamenjam za slovensko in ali potrebujem praktični izpit? Prosim, sporočite tudi, ali podatke preverite sami oziroma katero potrdilo izdajatelja ali prevod moram predložiti. Hvala in lep pozdrav, [ime in priimek]"
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "87a03ff2-f856-53d3-b0a2-d6a12d2cc40d",
      "vrstni_red": 6,
      "naziv": {
        "sr": "Položi praktični ispit ako je potreban",
        "en": "Take the practical test if required",
        "sl": "Opravi praktični izpit, če je potreben"
      },
      "opis": {
        "sr": "## Kako da zakažeš i polažeš?\n\n- Ako upravna enota utvrdi da treba da polažeš, prati njen poziv za dopunu. Sa auto-školom dogovori vozilo, pripremu i kategoriju koja ti je potrebna.\n- Prijavi praktični ispit kod upravne enote i proveri slobodne termine. Kad položiš, dostavi dokaz ako ga enota ne može pribaviti iz službene evidencije.\n\n## Rok za dopunu\n\n- Infotujci navodi rok od 180 dana za dokaz o položenom ispitu. Prati tačan rok iz svog poziva. Ako iz opravdanog razloga ne možeš da ga ispuniš, traži produženje od upravne enote pre isteka.\n\n## Primer za kategoriju B\n\n- AVP navodi 37,50 € za praktični ispit kategorije B prema objavljenoj tarifi. Auto-škola posebno naplaćuje vozilo i dogovorene usluge. Proveri iznos prilikom prijave.",
        "_meta": {
          "slug": "take-licence-practical-test",
          "summary": {
            "sr": "Prati poziv za dopunu, dogovori vozilo sa auto-školom i prijavi se kod upravne enote.",
            "en": "Follow the request for further evidence, arrange a vehicle with a driving school and register at an administrative unit.",
            "sl": "Upoštevaj poziv za dopolnitev, dogovori se za vozilo s šolo vožnje in se prijavi na upravni enoti."
          },
          "required": false,
          "sources": [
            {
              "title": "Infotujci – Zamenjava vozniškega dovoljenja, izdanega v tujini",
              "url": "https://infotujci.si/vsebina/drzavljani-izven-eu/voznisko-dovoljenje-in-vozila/voznisko-dovoljenje/"
            },
            {
              "title": "AVP – Prijava na vozniški izpit",
              "url": "https://www.avp-rs.si/vozniski-izpiti/o-vozniskem-izpitu/"
            },
            {
              "title": "AVP – Tarifa vozniških izpitov",
              "url": "https://www.avp-rs.si/tarifa-o-dolocitvi-cene-vozniskega-izpita-javne-agencije-republike-slovenije-za-varnost-prometa/"
            },
            {
              "title": "AVP – Register šol vožnje",
              "url": "https://rpo.avp-rs.si/Register.aspx"
            },
            {
              "title": "eUprava – Prosti termini za opravljanje vozniškega izpita",
              "url": "https://e-uprava.gov.si/si/javne-evidence/prosti-termini-zemljevid.html?lang=si"
            }
          ],
          "documents": [
            {
              "slug": "driving-practical-test-proof",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Potreban ako za zamenu moraš da položiš praktični deo ispita.",
                "en": "Required if you must take a practical test for the exchange.",
                "sl": "Potrebuješ ga, če je za zamenjavo zahtevan praktični del izpita."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Kako da zakažeš i polažeš?",
                "markdown": "- Ako upravna enota utvrdi da treba da polažeš, prati njen poziv za dopunu. Sa auto-školom dogovori vozilo, pripremu i kategoriju koja ti je potrebna.\n- Prijavi praktični ispit kod upravne enote i proveri slobodne termine. Kad položiš, dostavi dokaz ako ga enota ne može pribaviti iz službene evidencije.",
                "type": "actions",
                "items": [
                  "Ako upravna enota utvrdi da treba da polažeš, prati njen poziv za dopunu. Sa auto-školom dogovori vozilo, pripremu i kategoriju koja ti je potrebna.",
                  "Prijavi praktični ispit kod upravne enote i proveri slobodne termine. Kad položiš, dostavi dokaz ako ga enota ne može pribaviti iz službene evidencije."
                ]
              },
              {
                "title": "Rok za dopunu",
                "markdown": "- Infotujci navodi rok od 180 dana za dokaz o položenom ispitu. Prati tačan rok iz svog poziva. Ako iz opravdanog razloga ne možeš da ga ispuniš, traži produženje od upravne enote pre isteka.",
                "type": "deadline",
                "items": [
                  "Infotujci navodi rok od 180 dana za dokaz o položenom ispitu. Prati tačan rok iz svog poziva. Ako iz opravdanog razloga ne možeš da ga ispuniš, traži produženje od upravne enote pre isteka."
                ]
              },
              {
                "title": "Primer za kategoriju B",
                "markdown": "- AVP navodi 37,50 € za praktični ispit kategorije B prema objavljenoj tarifi. Auto-škola posebno naplaćuje vozilo i dogovorene usluge. Proveri iznos prilikom prijave.",
                "type": "fees",
                "items": [
                  "AVP navodi 37,50 € za praktični ispit kategorije B prema objavljenoj tarifi. Auto-škola posebno naplaćuje vozilo i dogovorene usluge. Proveri iznos prilikom prijave."
                ]
              }
            ],
            "en": [
              {
                "title": "How do you book and take the test?",
                "markdown": "- If the administrative unit decides you need a test, follow its request for further evidence. Arrange the vehicle, preparation and appropriate category with a driving school.\n- Register for the practical test with an administrative unit and check available dates. After passing, submit proof if the administrative unit cannot obtain it from official records.",
                "type": "actions",
                "items": [
                  "If the administrative unit decides you need a test, follow its request for further evidence. Arrange the vehicle, preparation and appropriate category with a driving school.",
                  "Register for the practical test with an administrative unit and check available dates. After passing, submit proof if the administrative unit cannot obtain it from official records."
                ]
              },
              {
                "title": "Time limit for further evidence",
                "markdown": "- Infotujci gives 180 days to submit proof that you passed. Follow the exact deadline in your notice. If you have a valid reason for needing more time, ask the administrative unit for an extension before the deadline.",
                "type": "deadline",
                "items": [
                  "Infotujci gives 180 days to submit proof that you passed. Follow the exact deadline in your notice. If you have a valid reason for needing more time, ask the administrative unit for an extension before the deadline."
                ]
              },
              {
                "title": "Category B example",
                "markdown": "- The AVP published tariff lists €37.50 for the category B practical test. The driving school charges separately for the vehicle and agreed services. Confirm the amount when booking.",
                "type": "fees",
                "items": [
                  "The AVP published tariff lists €37.50 for the category B practical test. The driving school charges separately for the vehicle and agreed services. Confirm the amount when booking."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kako se prijaviš in opravljaš izpit?",
                "markdown": "- Če upravna enota ugotovi, da potrebuješ izpit, upoštevaj njen poziv za dopolnitev. S šolo vožnje se dogovori za vozilo, pripravo in kategorijo, ki jo potrebuješ.\n- Na praktični izpit se prijavi pri upravni enoti in preveri proste termine. Ko izpit opraviš, predloži dokazilo, če ga enota ne more pridobiti iz uradne evidence.",
                "type": "actions",
                "items": [
                  "Če upravna enota ugotovi, da potrebuješ izpit, upoštevaj njen poziv za dopolnitev. S šolo vožnje se dogovori za vozilo, pripravo in kategorijo, ki jo potrebuješ.",
                  "Na praktični izpit se prijavi pri upravni enoti in preveri proste termine. Ko izpit opraviš, predloži dokazilo, če ga enota ne more pridobiti iz uradne evidence."
                ]
              },
              {
                "title": "Rok za dopolnitev",
                "markdown": "- Infotujci navaja 180 dni za predložitev dokazila o opravljenem izpitu. Upoštevaj rok iz svojega poziva. Če ga iz upravičenega razloga ne moreš spoštovati, pred iztekom zaprosi upravno enoto za podaljšanje.",
                "type": "deadline",
                "items": [
                  "Infotujci navaja 180 dni za predložitev dokazila o opravljenem izpitu. Upoštevaj rok iz svojega poziva. Če ga iz upravičenega razloga ne moreš spoštovati, pred iztekom zaprosi upravno enoto za podaljšanje."
                ]
              },
              {
                "title": "Primer za kategorijo B",
                "markdown": "- AVP po objavljeni tarifi navaja 37,50 € za praktični izpit kategorije B. Šola vožnje posebej zaračuna vozilo in dogovorjene storitve. Ob prijavi preveri znesek.",
                "type": "fees",
                "items": [
                  "AVP po objavljeni tarifi navaja 37,50 € za praktični izpit kategorije B. Šola vožnje posebej zaračuna vozilo in dogovorjene storitve. Ob prijavi preveri znesek."
                ]
              }
            ]
          }
        },
        "en": "## How do you book and take the test?\n\n- If the administrative unit decides you need a test, follow its request for further evidence. Arrange the vehicle, preparation and appropriate category with a driving school.\n- Register for the practical test with an administrative unit and check available dates. After passing, submit proof if the administrative unit cannot obtain it from official records.\n\n## Time limit for further evidence\n\n- Infotujci gives 180 days to submit proof that you passed. Follow the exact deadline in your notice. If you have a valid reason for needing more time, ask the administrative unit for an extension before the deadline.\n\n## Category B example\n\n- The AVP published tariff lists €37.50 for the category B practical test. The driving school charges separately for the vehicle and agreed services. Confirm the amount when booking.",
        "sl": "## Kako se prijaviš in opravljaš izpit?\n\n- Če upravna enota ugotovi, da potrebuješ izpit, upoštevaj njen poziv za dopolnitev. S šolo vožnje se dogovori za vozilo, pripravo in kategorijo, ki jo potrebuješ.\n- Na praktični izpit se prijavi pri upravni enoti in preveri proste termine. Ko izpit opraviš, predloži dokazilo, če ga enota ne more pridobiti iz uradne evidence.\n\n## Rok za dopolnitev\n\n- Infotujci navaja 180 dni za predložitev dokazila o opravljenem izpitu. Upoštevaj rok iz svojega poziva. Če ga iz upravičenega razloga ne moreš spoštovati, pred iztekom zaprosi upravno enoto za podaljšanje.\n\n## Primer za kategorijo B\n\n- AVP po objavljeni tarifi navaja 37,50 € za praktični izpit kategorije B. Šola vožnje posebej zaračuna vozilo in dogovorjene storitve. Ob prijavi preveri znesek."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "4c5b29cf-5c28-5789-aed3-ed6b5655b889",
      "vrstni_red": 7,
      "naziv": {
        "sr": "Preuzmi i proveri slovenačku dozvolu",
        "en": "Receive and check your Slovenian licence",
        "sl": "Prevzemi in preveri slovensko dovoljenje"
      },
      "opis": {
        "sr": "## Kako dobijaš novu dozvolu?\n\n- Pri predaji zahteva dogovori način uručenja i kada ostavljaš original strane dozvole. Ako je još kod tebe, postupi po uputstvu upravne enote za predaju originala i lično preuzimanje.\n- Po preuzimanju proveri ime i prezime, datum važenja kartice, priznate kategorije, datume važenja kategorija i ograničenja.\n\n## Šta se dešava sa starom dozvolom?\n\n- Upravna enota vraća zamenjenu dozvolu nadležnom organu koji ju je izdao. Nacionalne kategorije za koje ne postoji slovenačka kategorija mogu biti izostavljene.",
        "_meta": {
          "slug": "receive-slovenian-driving-licence",
          "summary": {
            "sr": "Dogovori uručenje i predaju strane dozvole, pa proveri podatke na novoj kartici.",
            "en": "Arrange delivery and handover of the foreign licence, then check the details on your new card.",
            "sl": "Dogovori se za vročitev in oddajo tujega dovoljenja, nato preveri podatke na novi kartici."
          },
          "required": true,
          "sources": [
            {
              "title": "Infotujci – Zamenjava vozniškega dovoljenja, izdanega v tujini",
              "url": "https://infotujci.si/vsebina/drzavljani-izven-eu/voznisko-dovoljenje-in-vozila/voznisko-dovoljenje/"
            },
            {
              "title": "PISRS – Pravilnik o vozniških dovoljenjih",
              "url": "https://pisrs.si/api/datoteke/integracije/351512624"
            },
            {
              "title": "PISRS – ZVoz-1F (68.a člen in prehodna določba)",
              "url": "https://pisrs.si/api/datoteke/integracije/415141920"
            }
          ],
          "documents": [
            {
              "slug": "slovenian-driving-licence",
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
                "title": "Kako dobijaš novu dozvolu?",
                "markdown": "- Pri predaji zahteva dogovori način uručenja i kada ostavljaš original strane dozvole. Ako je još kod tebe, postupi po uputstvu upravne enote za predaju originala i lično preuzimanje.\n- Po preuzimanju proveri ime i prezime, datum važenja kartice, priznate kategorije, datume važenja kategorija i ograničenja.",
                "type": "actions",
                "items": [
                  "Pri predaji zahteva dogovori način uručenja i kada ostavljaš original strane dozvole. Ako je još kod tebe, postupi po uputstvu upravne enote za predaju originala i lično preuzimanje.",
                  "Po preuzimanju proveri ime i prezime, datum važenja kartice, priznate kategorije, datume važenja kategorija i ograničenja."
                ]
              },
              {
                "title": "Šta se dešava sa starom dozvolom?",
                "markdown": "- Upravna enota vraća zamenjenu dozvolu nadležnom organu koji ju je izdao. Nacionalne kategorije za koje ne postoji slovenačka kategorija mogu biti izostavljene.",
                "type": "result",
                "items": [
                  "Upravna enota vraća zamenjenu dozvolu nadležnom organu koji ju je izdao. Nacionalne kategorije za koje ne postoji slovenačka kategorija mogu biti izostavljene."
                ]
              }
            ],
            "en": [
              {
                "title": "How do you receive the new licence?",
                "markdown": "- When applying, confirm how it will be delivered and when you must surrender your original foreign licence. If you still have it, follow the administrative unit''s instructions for handing it over and collecting the new licence in person.\n- When you receive it, check your name, the card expiry date, recognised categories, category expiry dates and restrictions.",
                "type": "actions",
                "items": [
                  "When applying, confirm how it will be delivered and when you must surrender your original foreign licence. If you still have it, follow the administrative unit''s instructions for handing it over and collecting the new licence in person.",
                  "When you receive it, check your name, the card expiry date, recognised categories, category expiry dates and restrictions."
                ]
              },
              {
                "title": "What happens to the foreign licence?",
                "markdown": "- The administrative unit returns the exchanged licence to the authority that issued it. National categories with no Slovenian equivalent can be omitted.",
                "type": "result",
                "items": [
                  "The administrative unit returns the exchanged licence to the authority that issued it. National categories with no Slovenian equivalent can be omitted."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kako dobiš novo dovoljenje?",
                "markdown": "- Ob oddaji vloge se dogovori o načinu vročitve in kdaj oddaš izvirnik tujega dovoljenja. Če ga še imaš, glede oddaje izvirnika in osebnega prevzema upoštevaj navodila upravne enote.\n- Po prevzemu preveri ime in priimek, veljavnost kartice, priznane kategorije, njihovo veljavnost in omejitve.",
                "type": "actions",
                "items": [
                  "Ob oddaji vloge se dogovori o načinu vročitve in kdaj oddaš izvirnik tujega dovoljenja. Če ga še imaš, glede oddaje izvirnika in osebnega prevzema upoštevaj navodila upravne enote.",
                  "Po prevzemu preveri ime in priimek, veljavnost kartice, priznane kategorije, njihovo veljavnost in omejitve."
                ]
              },
              {
                "title": "Kaj se zgodi s starim dovoljenjem?",
                "markdown": "- Upravna enota zamenjano dovoljenje vrne pristojnemu organu, ki ga je izdal. Nacionalne kategorije brez slovenske ustreznice se lahko opustijo.",
                "type": "result",
                "items": [
                  "Upravna enota zamenjano dovoljenje vrne pristojnemu organu, ki ga je izdal. Nacionalne kategorije brez slovenske ustreznice se lahko opustijo."
                ]
              }
            ]
          }
        },
        "en": "## How do you receive the new licence?\n\n- When applying, confirm how it will be delivered and when you must surrender your original foreign licence. If you still have it, follow the administrative unit''s instructions for handing it over and collecting the new licence in person.\n- When you receive it, check your name, the card expiry date, recognised categories, category expiry dates and restrictions.\n\n## What happens to the foreign licence?\n\n- The administrative unit returns the exchanged licence to the authority that issued it. National categories with no Slovenian equivalent can be omitted.",
        "sl": "## Kako dobiš novo dovoljenje?\n\n- Ob oddaji vloge se dogovori o načinu vročitve in kdaj oddaš izvirnik tujega dovoljenja. Če ga še imaš, glede oddaje izvirnika in osebnega prevzema upoštevaj navodila upravne enote.\n- Po prevzemu preveri ime in priimek, veljavnost kartice, priznane kategorije, njihovo veljavnost in omejitve.\n\n## Kaj se zgodi s starim dovoljenjem?\n\n- Upravna enota zamenjano dovoljenje vrne pristojnemu organu, ki ga je izdal. Nacionalne kategorije brez slovenske ustreznice se lahko opustijo."
      },
      "ciljna_skupina": "ALL"
    }
  ],
  "institutions": [
    "upravna_enota"
  ]
}'::jsonb;
    process_id uuid;
    step record;
    doc record;
    doc_id uuid;
    link jsonb;
    document_ids jsonb := '{}';
    institution_ids jsonb;
    missing_institution text;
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

    -- An explicit list manages links only for this guide. Legacy manifests leave them as they are.
    if content ? 'institutions' then
        select coalesce(jsonb_object_agg(i.koda, i.id), '{}'::jsonb)
        into institution_ids
        from public.ustanove i
        where (content->'institutions') ? i.koda;

        select code into missing_institution
        from jsonb_array_elements_text(content->'institutions') as institutions(code)
        where not (institution_ids ? code)
        limit 1;
        if found then
            raise exception 'Unknown institution % in %. Use a code from public.ustanove.',
                missing_institution, content->>'koda';
        end if;

        delete from public.postopek_ustanove
        where postopek_id = process_id
          and not exists (
              select 1 from jsonb_each_text(institution_ids) as i(code, id)
              where i.id::uuid = ustanova_id
          );
        insert into public.postopek_ustanove (postopek_id, ustanova_id, vrstni_red)
        select process_id, (institution_ids->>code)::uuid, position::smallint
        from jsonb_array_elements_text(content->'institutions') with ordinality as institutions(code, position)
        on conflict (postopek_id, ustanova_id) do update set vrstni_red = excluded.vrstni_red;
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
        "sr": "PPPEU-1 – zahtev za potvrdu o prijavi boravka",
        "en": "PPPEU-1 – application for a residence registration certificate",
        "sl": "PPPEU-1 – prošnja za izdajo potrdila o prijavi prebivanja"
      },
      "kratek_opis": {
        "sr": "Preuzmi, popuni i potpiši zahtev za Potrdilo o prijavi prebivanja.",
        "en": "Download, complete and sign the application for a residence registration certificate.",
        "sl": "Prenesite, izpolnite in podpišite prošnjo za izdajo potrdila o prijavi prebivanja."
      },
      "podroben_opis": {
        "sr": "Obrazac preuzmi sa GOV.SI. Označi Potrdilo o prijavi prebivanja i u rubriku Namen prebivanja upiši študij.",
        "_meta": {
          "slug": "eu-residence-application-form",
          "type": "obrazac"
        },
        "en": "Download the form from GOV.SI. Mark “POTRDILA O PRIJAVI PREBIVANJA” and enter “študij” in “Namen prebivanja v Republiki Sloveniji”.",
        "sl": "Prenesite obrazec z GOV.SI. Označite »POTRDILA O PRIJAVI PREBIVANJA« in v polje »Namen prebivanja v Republiki Sloveniji« vpišite »študij«."
      },
      "pristojna_ustanova": {
        "sr": "Ministrstvo za notranje zadeve (GOV.SI)",
        "en": "Ministry of the Interior (GOV.SI)",
        "sl": "Ministrstvo za notranje zadeve (GOV.SI)"
      },
      "obrazec_url": "https://www.gov.si/assets/ministrstva/MNZJU/Dokumenti/DM/obrazci-EU-CH-okt2023/Prosnja-za-izdajo-potrdila-o-prijavi-prebivanja-potrdila-o-prijavi-stalnega-prebivanja-za-drzavljana-EU.pdf",
      "polozaj_na_seznamu": 1
    },
    "eu-residence-signature-form": {
      "id": "5cfcf494-fae5-5e5e-8f8c-88d81afb5720",
      "naziv": {
        "sr": "PPPEU-6 – prilog za potpis",
        "en": "PPPEU-6 – signature attachment",
        "sl": "PPPEU-6 – priloga za podpis"
      },
      "kratek_opis": {
        "sr": "Popuni i potpiši prilog uz glavni zahtev.",
        "en": "Fill in and sign the appendix to the main application.",
        "sl": "Izpolnite in podpišite prilogo k glavni vlogi."
      },
      "podroben_opis": {
        "sr": "Preuzmi prilog sa GOV.SI, upiši prezime, ime, datum rođenja i državljanstvo. Potpiši se unutar označenog pravougaonika bez dodirivanja ivica.",
        "_meta": {
          "slug": "eu-residence-signature-form",
          "type": "obrazac"
        },
        "en": "Download the form from GOV.SI, fill in your surname, first name, date of birth and nationality. Sign inside the marked rectangle without touching the edges.",
        "sl": "Prenesite obrazec s spletne strani GOV.SI, vpišite svoj priimek, ime, datum rojstva in državljanstvo. Podpišite se znotraj označenega pravokotnika, ne da bi se dotaknili robov."
      },
      "pristojna_ustanova": {
        "sr": "Ministrstvo za notranje zadeve (GOV.SI)",
        "en": "Ministry of the Interior (GOV.SI)",
        "sl": "Ministrstvo za notranje zadeve (GOV.SI)"
      },
      "obrazec_url": "https://www.gov.si/assets/ministrstva/MNZJU/Dokumenti/DM/obrazci-drzavljani-EU/Priloga-k-prosnji.pdf",
      "polozaj_na_seznamu": 2
    },
    "identity-photo": {
      "id": "1bf4bb8f-d80a-52b4-a31b-baf60483b65f",
      "naziv": {
        "sr": "Lična fotografija ili elektronski referentni broj",
        "en": "ID photograph or electronic reference number",
        "sl": "Fotografija za dokument ali elektronska referenčna številka"
      },
      "kratek_opis": {
        "sr": "Priloži fotografiju za dokument ili navedi referentni broj iz elektronskog repozitorijuma fotografija.",
        "en": "Attach a photograph for the document or provide the reference number from the electronic photo repository.",
        "sl": "Priložite fotografijo za dokument ali navedite referenčno številko iz elektronske zbirke fotografij."
      },
      "podroben_opis": {
        "sr": "Kod fotografa traži fotografiju za slovenačku boravišnu karticu. Ako dobiješ referentni broj iz elektronskog repozitorijuma, koristi ga u polju Ref. št.",
        "_meta": {
          "slug": "identity-photo",
          "type": "ostalo"
        },
        "en": "Ask a photographer for a photograph for your Slovenian residence permit card. If you receive a reference number from the electronic photo repository, enter it in the Ref. št. field.",
        "sl": "Pri fotografu zahtevajte fotografijo za slovensko kartico dovoljenja za prebivanje. Če dobite referenčno številko iz elektronskega odložišča, jo vpišite v polje Ref. št."
      },
      "pristojna_ustanova": {
        "sr": "Fotograf",
        "en": "Photographer",
        "sl": "Fotograf"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 3
    },
    "national-identity-card": {
      "id": "4971891d-f595-50ea-b39c-5dace08e7a63",
      "naziv": {
        "sr": "Lična karta",
        "en": "Identity card",
        "sl": "Osebna izkaznica"
      },
      "kratek_opis": {
        "sr": "Ličnom kartom možeš da dokažeš identitet.",
        "en": "You can use an identity card to prove your identity.",
        "sl": "Z osebno izkaznico lahko dokažeš istovetnost."
      },
      "podroben_opis": {
        "sr": "Ličnu kartu izdaje nadležni organ države koja ti izdaje dokument.",
        "_meta": {
          "slug": "national-identity-card",
          "type": "licni_dokument"
        },
        "en": "The competent authority of the country issuing your identity card is responsible for issuing it.",
        "sl": "Osebno izkaznico izda pristojni organ države, ki ti izdaja dokument."
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje lične karte",
        "en": "The authority in your country responsible for issuing identity cards",
        "sl": "Organ tvoje države, pristojen za izdajo osebnih izkaznic"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 4
    },
    "passport": {
      "id": "3a80059b-4c17-5be4-b9e4-cfdba6774d6d",
      "naziv": {
        "sr": "Važeći pasoš",
        "en": "Valid passport",
        "sl": "Veljaven potni list"
      },
      "kratek_opis": {
        "sr": "Pripremi važeći pasoš.",
        "en": "Prepare a valid passport.",
        "sl": "Pripravi veljaven potni list."
      },
      "podroben_opis": {
        "sr": "Ako ti treba novi pasoš, obrati se nadležnom organu svoje države. Način predaje i posebne uslove važenja proveri u uputstvu za korak.",
        "_meta": {
          "slug": "passport",
          "type": "licni_dokument"
        },
        "en": "If you need a new passport, contact the competent authority in your country. Check the instructions for this step for submission details and any special validity requirements.",
        "sl": "Če potrebuješ nov potni list, se obrni na pristojni organ svoje države. Način oddaje in posebne pogoje veljavnosti preveri v navodilih za korak."
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje pasoša",
        "en": "The authority in your country responsible for issuing passports",
        "sl": "Organ tvoje države, pristojen za izdajo potnih listov"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 5
    },
    "study-admission": {
      "id": "00562d55-4fc6-538d-b842-54352189c8f0",
      "naziv": {
        "sr": "Potvrda o upisu ili odgovarajući dokaz o prijemu",
        "en": "Certificate of enrolment or other suitable proof of admission",
        "sl": "Potrdilo o vpisu ali ustrezno dokazilo o sprejemu"
      },
      "kratek_opis": {
        "sr": "Od ustanove traži potrdilo o vpisu ili drugi dokaz o prijemu koji odgovara tvom programu.",
        "en": "Ask the institution for a potrdilo o vpisu or other proof of admission that fits your programme.",
        "sl": "Pri ustanovi zaprosi za potrdilo o vpisu ali drugo dokazilo o sprejemu, ki ustreza tvojemu programu."
      },
      "podroben_opis": {
        "sr": "Za redovne studije obrati se studentskoj službi ustanove. Za razmenu ili obuku traži dokaz od ustanove ili organizacije koja vodi program. U odgovarajućim slučajevima potvrdu može izdati nadležni državni organ ili davalac stipendije.",
        "_meta": {
          "slug": "study-admission",
          "type": "potvrda"
        },
        "en": "For regular studies, contact the institution’s student services. For an exchange or training programme, ask the institution or organisation that runs it. Where applicable, the relevant public authority or scholarship provider can issue the certificate.",
        "sl": "Pri rednem študiju se obrni na študentski referat ustanove. Za izmenjavo ali usposabljanje zaprosi za dokazilo pri ustanovi ali organizaciji, ki izvaja program. Kjer je ustrezno, lahko potrdilo izda pristojni državni organ ali štipenditor."
      },
      "pristojna_ustanova": {
        "sr": "Obrazovna ustanova ili drugi nadležni izdavalac za tvoj program",
        "en": "The educational institution or another competent issuer for your programme",
        "sl": "Izobraževalna ustanova ali drug pristojni izdajatelj za tvoj program"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 6
    },
    "health-insurance": {
      "id": "00121247-4be7-5ea1-b301-91c8358063e0",
      "naziv": {
        "sr": "Dokaz o zdravstvenom osiguranju",
        "en": "Proof of health insurance",
        "sl": "Dokazilo o zdravstvenem zavarovanju"
      },
      "kratek_opis": {
        "sr": "Traži dokaz da osiguranje pokriva bar hitne zdravstvene usluge u Sloveniji.",
        "en": "Get proof that your insurance covers at least emergency health services in Slovenia.",
        "sl": "Pridobite dokazilo, da zavarovanje krije najmanj nujne zdravstvene storitve v Sloveniji."
      },
      "podroben_opis": {
        "sr": "Dokaz izdaje tvoj osiguravač. Ako si obavezno osiguran u Sloveniji, navedi to u obrascu. Upravna enota podatak pribavlja službenim putem.",
        "_meta": {
          "slug": "health-insurance",
          "type": "potvrda"
        },
        "en": "Your insurer issues the proof. If you have compulsory health insurance in Slovenia, state this on the form. The administrative unit obtains the information through official channels.",
        "sl": "Dokazilo izda zavarovalnica. Če ste v Sloveniji obvezno zdravstveno zavarovani, to navedite na obrazcu. Upravna enota podatek pridobi po uradni dolžnosti."
      },
      "pristojna_ustanova": {
        "sr": "Tvoj osiguravač ili slovenačka evidencija obaveznog osiguranja",
        "en": "Your insurer or the Slovenian compulsory health insurance register",
        "sl": "Vaša zavarovalnica ali slovenska evidenca obveznega zdravstvenega zavarovanja"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 7
    },
    "eu-student-financial-declaration": {
      "id": "4faee336-2ed9-540c-90d8-132f2912d16b",
      "naziv": {
        "sr": "Izjava studenta o sredstvima za izdržavanje",
        "en": "Student''s statement on means of support",
        "sl": "Izjava študenta o sredstvih za preživljanje"
      },
      "kratek_opis": {
        "sr": "Pripremi izjavu o dovoljnim sredstvima za izdržavanje.",
        "en": "Prepare a statement of sufficient means of support.",
        "sl": "Pripravite izjavo o zadostnih sredstvih za lastno preživljanje."
      },
      "podroben_opis": {
        "sr": "Izjavu pripremaš sam. Član 122 ZTuj-2 predviđa da je izjava studenta dovoljna kao dokaz o sredstvima.",
        "_meta": {
          "slug": "eu-student-financial-declaration",
          "type": "potvrda"
        },
        "en": "You prepare the statement yourself. Article 122 of the ZTuj-2 provides that the student''s statement is sufficient as proof of funds.",
        "sl": "Izjavo pripravite sami. Člen 122 Zakona o tujcih (ZTuj-2) določa, da študentova izjava zadostuje kot dokaz o finančnih sredstvih."
      },
      "pristojna_ustanova": {
        "sr": "Student",
        "en": "Student",
        "sl": "Študent"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 8
    },
    "eu-residence-application-receipt": {
      "id": "f2733e6b-098a-5dd8-9cda-90bec57d0ae0",
      "naziv": {
        "sr": "Potvrda o podnetom zahtevu",
        "en": "Application receipt",
        "sl": "Potrdilo o vloženi prošnji"
      },
      "kratek_opis": {
        "sr": "Sačuvaj potvrdu koju izdaje upravna enota.",
        "en": "Keep the confirmation issued by the administrative unit.",
        "sl": "Shranite potrdilo, ki ga je izdala upravna enota."
      },
      "podroben_opis": {
        "sr": "Upravna enota izdaje potvrdu kada podneseš zahtev za Potrdilo o prijavi prebivanja.",
        "_meta": {
          "slug": "eu-residence-application-receipt",
          "type": "potvrda"
        },
        "en": "The administrative unit issues this receipt when you submit an application for a residence registration certificate.",
        "sl": "Upravna enota izda potrdilo, ko vložite prošnjo za potrdilo o prijavi prebivanja."
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota",
        "en": "Administrative unit",
        "sl": "Upravna enota"
      },
      "obrazec_url": null
    },
    "eu-residence-registration-card": {
      "id": "9aae1455-c989-5371-ae40-8197545f4902",
      "naziv": {
        "sr": "Potrdilo o prijavi prebivanja – kartica",
        "en": "Residence registration certificate (card)",
        "sl": "Potrdilo o prijavi prebivanja – kartica"
      },
      "kratek_opis": {
        "sr": "Preuzmi karticu nakon odobrenja zahteva.",
        "en": "Collect the card after the application is approved.",
        "sl": "Kartico prevzemite po odobritvi vloge."
      },
      "podroben_opis": {
        "sr": "Karticu preuzimaš u upravnoj enoti koja ju je izdala. Proveri lične podatke i datum isteka.",
        "_meta": {
          "slug": "eu-residence-registration-card",
          "type": "licni_dokument"
        },
        "en": "You collect the card from the administrative unit that issued it. Check your personal details and the expiry date.",
        "sl": "Kartico prevzamete v upravni enoti, ki jo je izdala. Preverite svoje osebne podatke in datum veljavnosti."
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota koja izdaje potvrdu",
        "en": "The administrative unit that issues the certificate",
        "sl": "Upravna enota, ki izda potrdilo"
      },
      "obrazec_url": null
    }
  },
  "naziv": {
    "sr": "Potvrda o prijavi boravka za studente iz EU",
    "en": "Residence registration certificate for EU students",
    "sl": "Potrdilo o prijavi prebivanja za študente iz EU"
  },
  "opis": {
    "sr": "Podnesi zahtev za Potrdilo o prijavi prebivanja ako studiraš u Sloveniji i planiraš da ostaneš duže od 90 dana.",
    "_meta": {
      "target": "EU",
      "status": "published"
    },
    "en": "Apply for a residence registration certificate if you study in Slovenia and plan to stay for more than 90 days.",
    "sl": "Če študirate v Sloveniji in nameravate ostati dlje kot 90 dni, vložite prošnjo za izdajo potrdila o prijavi prebivanja."
  },
  "vrstni_red": 5,
  "steps": [
    {
      "id": "eae47d28-cfb8-52b3-87e9-dcbd0a0a969c",
      "vrstni_red": 1,
      "naziv": {
        "sr": "Popuni zahtev i pripremi priloge",
        "en": "Fill in the application and prepare the supporting documents",
        "sl": "Izpolnite prošnjo in pripravite priloge"
      },
      "opis": {
        "sr": "## Kome je namenjen zahtev?\n\n- Ako si državljanin EU i planiraš da studiraš u Sloveniji duže od 90 dana, podnesi zahtev za Potrdilo o prijavi prebivanja.\n- U obrascu PPPEU-1 označi Potrdilo o prijavi prebivanja. Isti obrazac služi i za stalni boravak, koji ima posebne uslove.\n\n## Pripremi priloge\n\n- Pripremi jednu važeću ispravu, ličnu kartu ili pasoš.\n- Zatraži dokaz o prijemu ili upisu od obrazovne ustanove. Za poseban program prihvata se i potvrda nadležnog državnog organa ili ovlašćene organizacije koja vodi program.\n- Priloži dokaz o osiguranju koje pokriva bar hitne zdravstvene usluge u Sloveniji. Možeš koristiti važeću evropsku karticu zdravstvenog osiguranja.\n- Ako si obavezno osiguran u Sloveniji, navedi to u zahtevu. Upravna enota podatak pribavlja službenim putem.\n- Pripremi izjavu o dovoljnim sredstvima za izdržavanje. Prema članu 122 ZTuj-2, izjava studenta dovoljna je kao dokaz.\n- Pripremi fotografiju ili referentni broj iz elektronskog repozitorijuma fotografija. Obrazac ima prostor za fotografiju ili njen referentni broj.\n\n## Popuni lične podatke u obrascu PPPEU-1\n\n- 1. EMŠO, če je določena — upiši slovenački matični broj ako ti je već dodeljen.\n- 2. Priimek in ime — upiši prezime i ime kao na važećoj ispravi.\n- 3. Priimek pred sklenitvijo zakonske zveze — upiši prezime pre braka ako se rubrika odnosi na tebe.\n- 4. Spol — upiši pol prema podacima na ispravi.\n- 5. Državljanstvo — navedi državljanstvo koje dokazuješ priloženom ispravom.\n- 6. Rojstni datum — upiši dan, mesec i godinu rođenja.\n- 7. Rojstni kraj — upiši mesto i državu rođenja.\n- 8. Zakonski stan — navedi bračno stanje.\n- 9. Datum vstopa v Republiko Slovenijo — upiši datum ulaska u Sloveniju.\n\n## Upiši adrese, osnov boravka i podatke o ispravi\n\n- 10. Zadnje stalno oziroma začasno prebivališče — upiši prethodnu adresu, uključujući državu, mesto, ulicu i kućni broj.\n- 11. Naslov prebivanja oziroma sedanje začasno prebivališče — upiši adresu na kojoj sada boraviš u Sloveniji.\n- 12. Naslov, na katerega naj se vlagatelju vročajo pošiljke — upiši adresu na kojoj možeš da primiš službenu poštu.\n- 13. Namen prebivanja v Republiki Sloveniji — upiši študij.\n- 14. Poklic — navedi svoje zanimanje.\n- 15. Način zagotovitve sredstev za preživljanje — opiši kako obezbeđuješ sredstva. Podatak uskladi sa izjavom koju prilažeš.\n- 16. Podatek o zdravstvenem zavarovanju — navedi osiguranje na osnovu priloženog dokaza ili upiši da si obavezno osiguran u Sloveniji.\n- 17. Vrsta in številka potnega lista ali druge listine — sa isprave prepiši vrstu, broj, datum i mesto izdavanja i datum isteka.\n\n## Završi i potpiši zahtev\n\n- Polja 18–21 namenjena su spajanju porodice. Ostavi ih prazna za zahtev po osnovu studiranja.\n- 22. Način osebne vročitve potrdila o prijavi prebivanja — ostavi prazno prema fusnoti 2 za ovu vrstu zahteva.\n- 23. Datum vložitve prošnje — upiši datum podnošenja zahteva.\n- 24. Podpis vlagatelja — potpiši glavni zahtev.\n- Deo IZPOLNI URADNA OSEBA ostavi službenom licu.\n\n## Popuni prilog za potpis PPPEU-6\n\n- Upiši prezime i ime u polje priimek in ime.\n- Upiši dan, mesec i godinu rođenja u polje rojen/a.\n- Upiši državljanstvo u polje državljan/ka.\n- Potpiši se unutar pravougaonika tako da potpis ne dodiruje njegove ivice.",
        "_meta": {
          "slug": "prepare-eu-application",
          "summary": {
            "sr": "Popuni PPPEU-1, potpiši prilog PPPEU-6 i pripremi dokaze sa checkliste.",
            "en": "Fill in form PPPEU-1, sign the PPPEU-6 attachment and prepare the documents on the checklist.",
            "sl": "Izpolnite obrazec PPPEU-1, podpišite prilogo PPPEU-6 in pripravite dokazila s kontrolnega seznama."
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
                "sr": "Priloži ako za ovaj zahtev koristiš ličnu kartu. Dovoljna je jedna važeća isprava, lična karta ili pasoš.",
                "en": "Provide your national identity card if you use it for this application. One valid identity document is sufficient, either a national identity card or a passport.",
                "sl": "Osebno izkaznico priložite, če jo uporabljate za to prošnjo. Zadostuje ena veljavna listina, osebna izkaznica ali potni list."
              }
            },
            {
              "slug": "passport",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako za ovaj zahtev koristiš pasoš. Dovoljna je jedna važeća isprava, pasoš ili lična karta.",
                "en": "Provide your passport if you use it for this application. One valid identity document is sufficient, either a passport or a national identity card.",
                "sl": "Potni list priložite, če ga uporabljate za to prošnjo. Zadostuje ena veljavna listina, potni list ali osebna izkaznica."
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
                "sr": "Priloži dokaz ako nisi obavezno osiguran u Sloveniji. Možeš koristiti važeću evropsku karticu zdravstvenog osiguranja. Slovenačko obavezno osiguranje navedi u zahtevu da ga upravna enota proveri službenim putem.",
                "en": "Provide proof of insurance if you do not have compulsory health insurance in Slovenia. You can use a valid European Health Insurance Card. If you have compulsory health insurance in Slovenia, indicate this in the application so the administrative unit can verify it.",
                "sl": "Priložite dokazilo o zavarovanju, če v Sloveniji niste obvezno zdravstveno zavarovani. Uporabite lahko veljavno evropsko kartico zdravstvenega zavarovanja. Če ste obvezno zdravstveno zavarovani v Sloveniji, to navedite v prošnji, da upravna enota podatek preveri po uradni dolžnosti."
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
            ],
            "en": [
              {
                "title": "Who can apply?",
                "markdown": "- If you are an EU citizen and plan to study in Slovenia for more than 90 days, apply for a residence registration certificate.\n- On form PPPEU-1, mark “POTRDILA O PRIJAVI PREBIVANJA” in the heading. The same form is also used for permanent residence, which has separate requirements.",
                "type": "eligibility",
                "items": [
                  "If you are an EU citizen and plan to study in Slovenia for more than 90 days, apply for a residence registration certificate.",
                  "On form PPPEU-1, mark “POTRDILA O PRIJAVI PREBIVANJA” in the heading. The same form is also used for permanent residence, which has separate requirements."
                ]
              },
              {
                "title": "Prepare the supporting documents",
                "markdown": "- Prepare one valid identity document, either a national identity card or a passport.\n- Request proof of admission or enrolment from the educational institution. For a special programme, a certificate from the competent state authority or the authorised organisation running the programme is also accepted.\n- Provide proof of insurance that covers at least emergency healthcare services in Slovenia. You can use a valid European Health Insurance Card.\n- If you have compulsory health insurance in Slovenia, indicate this in the application. The administrative unit obtains the information through official channels.\n- Prepare a statement of sufficient means of support. Under Article 122 of the ZTuj-2, the student''s statement is sufficient as evidence.\n- Prepare a photograph or its reference number from the electronic photo repository. The form has a space for the photograph or its reference number.",
                "type": "actions",
                "items": [
                  "Prepare one valid identity document, either a national identity card or a passport.",
                  "Request proof of admission or enrolment from the educational institution. For a special programme, a certificate from the competent state authority or the authorised organisation running the programme is also accepted.",
                  "Provide proof of insurance that covers at least emergency healthcare services in Slovenia. You can use a valid European Health Insurance Card.",
                  "If you have compulsory health insurance in Slovenia, indicate this in the application. The administrative unit obtains the information through official channels.",
                  "Prepare a statement of sufficient means of support. Under Article 122 of the ZTuj-2, the student''s statement is sufficient as evidence.",
                  "Prepare a photograph or its reference number from the electronic photo repository. The form has a space for the photograph or its reference number."
                ]
              },
              {
                "title": "Enter your personal details on form PPPEU-1",
                "markdown": "- 1. EMŠO, če je določena — enter your Slovenian personal identification number if you already have one.\n- 2. Priimek in ime — enter your surname and first name exactly as they appear on your valid identity document.\n- 3. Priimek pred sklenitvijo zakonske zveze — enter your surname before marriage if the field applies to you.\n- 4. Spol — enter the sex shown on your document.\n- 5. Državljanstvo — state the citizenship shown by the identity document you are providing.\n- 6. Rojstni datum — enter your day, month and year of birth.\n- 7. Rojstni kraj — enter your place and country of birth.\n- 8. Zakonski stan — state your marital status.\n- 9. Datum vstopa v Republiko Slovenijo — enter the date you entered Slovenia.",
                "type": "actions",
                "items": [
                  "1. EMŠO, če je določena — enter your Slovenian personal identification number if you already have one.",
                  "2. Priimek in ime — enter your surname and first name exactly as they appear on your valid identity document.",
                  "3. Priimek pred sklenitvijo zakonske zveze — enter your surname before marriage if the field applies to you.",
                  "4. Spol — enter the sex shown on your document.",
                  "5. Državljanstvo — state the citizenship shown by the identity document you are providing.",
                  "6. Rojstni datum — enter your day, month and year of birth.",
                  "7. Rojstni kraj — enter your place and country of birth.",
                  "8. Zakonski stan — state your marital status.",
                  "9. Datum vstopa v Republiko Slovenijo — enter the date you entered Slovenia."
                ]
              },
              {
                "title": "Enter your addresses, purpose of stay and identity document details",
                "markdown": "- 10. Zadnje stalno oziroma začasno prebivališče — enter your previous address, including the country, town, street and house number.\n- 11. Naslov prebivanja oziroma sedanje začasno prebivališče v Republiki Sloveniji — enter the address where you currently live in Slovenia.\n- 12. Naslov, na katerega naj se vlagatelju vročajo pošiljke — enter the address where you can receive official correspondence.\n- 13. Namen prebivanja v Republiki Sloveniji — enter “študij” (study).\n- 14. Poklic — state your occupation.\n- 15. Način zagotovitve sredstev za preživljanje — explain how you cover your living costs. Use the same information as in the statement you are submitting.\n- 16. Podatek o zdravstvenem zavarovanju — state the cover shown in your supporting document or indicate that you have compulsory health insurance in Slovenia.\n- 17. Vrsta in številka potnega lista ali druge listine, datum in kraj izdaje ter njena veljavnost — copy the type, number, date and place of issue, and expiry date from your identity document.",
                "type": "actions",
                "items": [
                  "10. Zadnje stalno oziroma začasno prebivališče — enter your previous address, including the country, town, street and house number.",
                  "11. Naslov prebivanja oziroma sedanje začasno prebivališče v Republiki Sloveniji — enter the address where you currently live in Slovenia.",
                  "12. Naslov, na katerega naj se vlagatelju vročajo pošiljke — enter the address where you can receive official correspondence.",
                  "13. Namen prebivanja v Republiki Sloveniji — enter “študij” (study).",
                  "14. Poklic — state your occupation.",
                  "15. Način zagotovitve sredstev za preživljanje — explain how you cover your living costs. Use the same information as in the statement you are submitting.",
                  "16. Podatek o zdravstvenem zavarovanju — state the cover shown in your supporting document or indicate that you have compulsory health insurance in Slovenia.",
                  "17. Vrsta in številka potnega lista ali druge listine, datum in kraj izdaje ter njena veljavnost — copy the type, number, date and place of issue, and expiry date from your identity document."
                ]
              },
              {
                "title": "Complete and sign the application",
                "markdown": "- Fields 18–21 are for family reunification. Leave them blank for a study-based application.\n- 22. Način osebne vročitve potrdila o prijavi prebivanja — leave this field blank for this application, as stated in footnote 2.\n- 23. Datum vložitve prošnje — enter the date you submit the application.\n- 24. Podpis vlagatelja — sign the main application.\n- Leave the “IZPOLNI URADNA OSEBA” section for the official to fill in.",
                "type": "actions",
                "items": [
                  "Fields 18–21 are for family reunification. Leave them blank for a study-based application.",
                  "22. Način osebne vročitve potrdila o prijavi prebivanja — leave this field blank for this application, as stated in footnote 2.",
                  "23. Datum vložitve prošnje — enter the date you submit the application.",
                  "24. Podpis vlagatelja — sign the main application.",
                  "Leave the “IZPOLNI URADNA OSEBA” section for the official to fill in."
                ]
              },
              {
                "title": "Fill in the PPPEU-6 signature attachment",
                "markdown": "- Enter your surname and first name in “priimek in ime”.\n- In “rojen/a”, enter the day, month and year of your birth.\n- Enter your citizenship in “državljan/ka”.\n- Sign inside the rectangle so that the signature does not touch its edges.",
                "type": "actions",
                "items": [
                  "Enter your surname and first name in “priimek in ime”.",
                  "In “rojen/a”, enter the day, month and year of your birth.",
                  "Enter your citizenship in “državljan/ka”.",
                  "Sign inside the rectangle so that the signature does not touch its edges."
                ]
              }
            ],
            "sl": [
              {
                "title": "Komu je namenjena prošnja?",
                "markdown": "- Če ste državljan EU in nameravate študirati v Sloveniji dlje kot 90 dni, vložite prošnjo za potrdilo o prijavi prebivanja.\n- Na obrazcu PPPEU-1 označite »POTRDILA O PRIJAVI PREBIVANJA«. Isti obrazec se uporablja tudi za stalno prebivanje, za katero veljajo posebni pogoji.",
                "type": "eligibility",
                "items": [
                  "Če ste državljan EU in nameravate študirati v Sloveniji dlje kot 90 dni, vložite prošnjo za potrdilo o prijavi prebivanja.",
                  "Na obrazcu PPPEU-1 označite »POTRDILA O PRIJAVI PREBIVANJA«. Isti obrazec se uporablja tudi za stalno prebivanje, za katero veljajo posebni pogoji."
                ]
              },
              {
                "title": "Pripravite priloge",
                "markdown": "- Pripravite eno veljavno listino, osebno izkaznico ali potni list.\n- Od izobraževalne ustanove zahtevajte potrdilo o sprejemu ali vpisu. V primeru posebnega programa se sprejme tudi potrdilo pristojnega državnega organa ali pooblaščene organizacije, ki izvaja program.\n- Predložite dokazilo o zavarovanju, ki krije vsaj nujno zdravstveno oskrbo v Sloveniji. Uporabite lahko veljavno evropsko kartico zdravstvenega zavarovanja.\n- Če ste v Sloveniji obvezno zdravstveno zavarovani, to navedite v prošnji. Upravna enota podatek pridobi po uradni dolžnosti.\n- Pripravite izjavo o zadostnih sredstvih za preživljanje. V skladu s členom 122 Zakona o tujcih (ZTuj-2) kot dokaz zadostuje izjava študenta.\n- Pripravite fotografijo ali njeno referenčno številko iz elektronske zbirke fotografij. V obrazcu je prostor za fotografijo ali njeno referenčno številko.",
                "type": "actions",
                "items": [
                  "Pripravite eno veljavno listino, osebno izkaznico ali potni list.",
                  "Od izobraževalne ustanove zahtevajte potrdilo o sprejemu ali vpisu. V primeru posebnega programa se sprejme tudi potrdilo pristojnega državnega organa ali pooblaščene organizacije, ki izvaja program.",
                  "Predložite dokazilo o zavarovanju, ki krije vsaj nujno zdravstveno oskrbo v Sloveniji. Uporabite lahko veljavno evropsko kartico zdravstvenega zavarovanja.",
                  "Če ste v Sloveniji obvezno zdravstveno zavarovani, to navedite v prošnji. Upravna enota podatek pridobi po uradni dolžnosti.",
                  "Pripravite izjavo o zadostnih sredstvih za preživljanje. V skladu s členom 122 Zakona o tujcih (ZTuj-2) kot dokaz zadostuje izjava študenta.",
                  "Pripravite fotografijo ali njeno referenčno številko iz elektronske zbirke fotografij. V obrazcu je prostor za fotografijo ali njeno referenčno številko."
                ]
              },
              {
                "title": "Vpišite osebne podatke v obrazec PPPEU-1",
                "markdown": "- 1. EMŠO, če je določena — vpišite slovensko osebno identifikacijsko številko, če vam je že dodeljena.\n- 2. Priimek in ime — vnesite priimek in ime tako, kot sta navedena v veljavnem dokumentu.\n- 3. Priimek pred sklenitvijo zakonske zveze — vpišite priimek pred poroko, če se polje nanaša na vas.\n- 4. Spol — vpišite spol v skladu s podatki v dokumentu.\n- 5. Državljanstvo — navedite državljanstvo, ki ga dokazujete s priloženo listino.\n- 6. Rojstni datum — vpišite dan, mesec in leto rojstva.\n- 7. Rojstni kraj — vpišite kraj in državo rojstva.\n- 8. Zakonski stan — navedite svoj zakonski stan.\n- 9. Datum vstopa v Republiko Slovenijo — vpišite datum vstopa v Slovenijo.",
                "type": "actions",
                "items": [
                  "1. EMŠO, če je določena — vpišite slovensko osebno identifikacijsko številko, če vam je že dodeljena.",
                  "2. Priimek in ime — vnesite priimek in ime tako, kot sta navedena v veljavnem dokumentu.",
                  "3. Priimek pred sklenitvijo zakonske zveze — vpišite priimek pred poroko, če se polje nanaša na vas.",
                  "4. Spol — vpišite spol v skladu s podatki v dokumentu.",
                  "5. Državljanstvo — navedite državljanstvo, ki ga dokazujete s priloženo listino.",
                  "6. Rojstni datum — vpišite dan, mesec in leto rojstva.",
                  "7. Rojstni kraj — vpišite kraj in državo rojstva.",
                  "8. Zakonski stan — navedite svoj zakonski stan.",
                  "9. Datum vstopa v Republiko Slovenijo — vpišite datum vstopa v Slovenijo."
                ]
              },
              {
                "title": "Vpišite naslove, namen prebivanja in podatke o listini",
                "markdown": "- 10. Zadnje stalno oziroma začasno prebivališče — vpišite prejšnji naslov, vključno z državo, krajem, ulico in hišno številko.\n- 11. Naslov prebivanja oziroma sedanje začasno prebivališče v Republiki Sloveniji — vpišite naslov, na katerem trenutno prebivate v Sloveniji.\n- 12. Naslov, na katerega naj se vlagatelju vročajo pošiljke — vpišite naslov, na katerem lahko prejemate uradno pošto.\n- 13. Namen prebivanja v Republiki Sloveniji — vpišite »študij«.\n- 14. Poklic — navedite svoj poklic.\n- 15. Način zagotovitve sredstev za preživljanje — opišite, kako zagotavljate sredstva za preživljanje. Podatek uskladite s priloženo izjavo.\n- 16. Podatek o zdravstvenem zavarovanju — navedite zavarovanje s priloženega dokazila ali vpišite, da ste obvezno zdravstveno zavarovani v Sloveniji.\n- 17. Vrsta in številka potnega lista ali druge listine, datum in kraj izdaje ter njena veljavnost — z listine prepišite vrsto, številko, datum in kraj izdaje ter datum izteka veljavnosti.",
                "type": "actions",
                "items": [
                  "10. Zadnje stalno oziroma začasno prebivališče — vpišite prejšnji naslov, vključno z državo, krajem, ulico in hišno številko.",
                  "11. Naslov prebivanja oziroma sedanje začasno prebivališče v Republiki Sloveniji — vpišite naslov, na katerem trenutno prebivate v Sloveniji.",
                  "12. Naslov, na katerega naj se vlagatelju vročajo pošiljke — vpišite naslov, na katerem lahko prejemate uradno pošto.",
                  "13. Namen prebivanja v Republiki Sloveniji — vpišite »študij«.",
                  "14. Poklic — navedite svoj poklic.",
                  "15. Način zagotovitve sredstev za preživljanje — opišite, kako zagotavljate sredstva za preživljanje. Podatek uskladite s priloženo izjavo.",
                  "16. Podatek o zdravstvenem zavarovanju — navedite zavarovanje s priloženega dokazila ali vpišite, da ste obvezno zdravstveno zavarovani v Sloveniji.",
                  "17. Vrsta in številka potnega lista ali druge listine, datum in kraj izdaje ter njena veljavnost — z listine prepišite vrsto, številko, datum in kraj izdaje ter datum izteka veljavnosti."
                ]
              },
              {
                "title": "Dokončajte in podpišite prošnjo",
                "markdown": "- Polja 18–21 so namenjena združitvi družine. Pri vlogi za študij jih pustite prazna.\n- 22. Način osebne vročitve potrdila o prijavi prebivanja — pri tej vrsti prošnje polje v skladu z opombo 2 pustite prazno.\n- 23. Datum vložitve prošnje — vpišite datum vložitve prošnje.\n- 24. Podpis vlagatelja — podpišite glavno prošnjo.\n- Razdelek »IZPOLNI URADNA OSEBA« pustite uradni osebi.",
                "type": "actions",
                "items": [
                  "Polja 18–21 so namenjena združitvi družine. Pri vlogi za študij jih pustite prazna.",
                  "22. Način osebne vročitve potrdila o prijavi prebivanja — pri tej vrsti prošnje polje v skladu z opombo 2 pustite prazno.",
                  "23. Datum vložitve prošnje — vpišite datum vložitve prošnje.",
                  "24. Podpis vlagatelja — podpišite glavno prošnjo.",
                  "Razdelek »IZPOLNI URADNA OSEBA« pustite uradni osebi."
                ]
              },
              {
                "title": "Izpolnite prilogo za podpis PPPEU-6",
                "markdown": "- V polje »priimek in ime« vpišite priimek in ime.\n- V polje »rojen/a« vpišite dan, mesec in leto rojstva.\n- V polje »državljan/ka« vpišite državljanstvo.\n- Podpišite se znotraj pravokotnika tako, da se podpis ne dotika njegovih robov.",
                "type": "actions",
                "items": [
                  "V polje »priimek in ime« vpišite priimek in ime.",
                  "V polje »rojen/a« vpišite dan, mesec in leto rojstva.",
                  "V polje »državljan/ka« vpišite državljanstvo.",
                  "Podpišite se znotraj pravokotnika tako, da se podpis ne dotika njegovih robov."
                ]
              }
            ]
          }
        },
        "en": "## Who can apply?\n\n- If you are an EU citizen and plan to study in Slovenia for more than 90 days, apply for a residence registration certificate.\n- On form PPPEU-1, mark “POTRDILA O PRIJAVI PREBIVANJA” in the heading. The same form is also used for permanent residence, which has separate requirements.\n\n## Prepare the supporting documents\n\n- Prepare one valid identity document, either a national identity card or a passport.\n- Request proof of admission or enrolment from the educational institution. For a special programme, a certificate from the competent state authority or the authorised organisation running the programme is also accepted.\n- Provide proof of insurance that covers at least emergency healthcare services in Slovenia. You can use a valid European Health Insurance Card.\n- If you have compulsory health insurance in Slovenia, indicate this in the application. The administrative unit obtains the information through official channels.\n- Prepare a statement of sufficient means of support. Under Article 122 of the ZTuj-2, the student''s statement is sufficient as evidence.\n- Prepare a photograph or its reference number from the electronic photo repository. The form has a space for the photograph or its reference number.\n\n## Enter your personal details on form PPPEU-1\n\n- 1. EMŠO, če je določena — enter your Slovenian personal identification number if you already have one.\n- 2. Priimek in ime — enter your surname and first name exactly as they appear on your valid identity document.\n- 3. Priimek pred sklenitvijo zakonske zveze — enter your surname before marriage if the field applies to you.\n- 4. Spol — enter the sex shown on your document.\n- 5. Državljanstvo — state the citizenship shown by the identity document you are providing.\n- 6. Rojstni datum — enter your day, month and year of birth.\n- 7. Rojstni kraj — enter your place and country of birth.\n- 8. Zakonski stan — state your marital status.\n- 9. Datum vstopa v Republiko Slovenijo — enter the date you entered Slovenia.\n\n## Enter your addresses, purpose of stay and identity document details\n\n- 10. Zadnje stalno oziroma začasno prebivališče — enter your previous address, including the country, town, street and house number.\n- 11. Naslov prebivanja oziroma sedanje začasno prebivališče v Republiki Sloveniji — enter the address where you currently live in Slovenia.\n- 12. Naslov, na katerega naj se vlagatelju vročajo pošiljke — enter the address where you can receive official correspondence.\n- 13. Namen prebivanja v Republiki Sloveniji — enter “študij” (study).\n- 14. Poklic — state your occupation.\n- 15. Način zagotovitve sredstev za preživljanje — explain how you cover your living costs. Use the same information as in the statement you are submitting.\n- 16. Podatek o zdravstvenem zavarovanju — state the cover shown in your supporting document or indicate that you have compulsory health insurance in Slovenia.\n- 17. Vrsta in številka potnega lista ali druge listine, datum in kraj izdaje ter njena veljavnost — copy the type, number, date and place of issue, and expiry date from your identity document.\n\n## Complete and sign the application\n\n- Fields 18–21 are for family reunification. Leave them blank for a study-based application.\n- 22. Način osebne vročitve potrdila o prijavi prebivanja — leave this field blank for this application, as stated in footnote 2.\n- 23. Datum vložitve prošnje — enter the date you submit the application.\n- 24. Podpis vlagatelja — sign the main application.\n- Leave the “IZPOLNI URADNA OSEBA” section for the official to fill in.\n\n## Fill in the PPPEU-6 signature attachment\n\n- Enter your surname and first name in “priimek in ime”.\n- In “rojen/a”, enter the day, month and year of your birth.\n- Enter your citizenship in “državljan/ka”.\n- Sign inside the rectangle so that the signature does not touch its edges.",
        "sl": "## Komu je namenjena prošnja?\n\n- Če ste državljan EU in nameravate študirati v Sloveniji dlje kot 90 dni, vložite prošnjo za potrdilo o prijavi prebivanja.\n- Na obrazcu PPPEU-1 označite »POTRDILA O PRIJAVI PREBIVANJA«. Isti obrazec se uporablja tudi za stalno prebivanje, za katero veljajo posebni pogoji.\n\n## Pripravite priloge\n\n- Pripravite eno veljavno listino, osebno izkaznico ali potni list.\n- Od izobraževalne ustanove zahtevajte potrdilo o sprejemu ali vpisu. V primeru posebnega programa se sprejme tudi potrdilo pristojnega državnega organa ali pooblaščene organizacije, ki izvaja program.\n- Predložite dokazilo o zavarovanju, ki krije vsaj nujno zdravstveno oskrbo v Sloveniji. Uporabite lahko veljavno evropsko kartico zdravstvenega zavarovanja.\n- Če ste v Sloveniji obvezno zdravstveno zavarovani, to navedite v prošnji. Upravna enota podatek pridobi po uradni dolžnosti.\n- Pripravite izjavo o zadostnih sredstvih za preživljanje. V skladu s členom 122 Zakona o tujcih (ZTuj-2) kot dokaz zadostuje izjava študenta.\n- Pripravite fotografijo ali njeno referenčno številko iz elektronske zbirke fotografij. V obrazcu je prostor za fotografijo ali njeno referenčno številko.\n\n## Vpišite osebne podatke v obrazec PPPEU-1\n\n- 1. EMŠO, če je določena — vpišite slovensko osebno identifikacijsko številko, če vam je že dodeljena.\n- 2. Priimek in ime — vnesite priimek in ime tako, kot sta navedena v veljavnem dokumentu.\n- 3. Priimek pred sklenitvijo zakonske zveze — vpišite priimek pred poroko, če se polje nanaša na vas.\n- 4. Spol — vpišite spol v skladu s podatki v dokumentu.\n- 5. Državljanstvo — navedite državljanstvo, ki ga dokazujete s priloženo listino.\n- 6. Rojstni datum — vpišite dan, mesec in leto rojstva.\n- 7. Rojstni kraj — vpišite kraj in državo rojstva.\n- 8. Zakonski stan — navedite svoj zakonski stan.\n- 9. Datum vstopa v Republiko Slovenijo — vpišite datum vstopa v Slovenijo.\n\n## Vpišite naslove, namen prebivanja in podatke o listini\n\n- 10. Zadnje stalno oziroma začasno prebivališče — vpišite prejšnji naslov, vključno z državo, krajem, ulico in hišno številko.\n- 11. Naslov prebivanja oziroma sedanje začasno prebivališče v Republiki Sloveniji — vpišite naslov, na katerem trenutno prebivate v Sloveniji.\n- 12. Naslov, na katerega naj se vlagatelju vročajo pošiljke — vpišite naslov, na katerem lahko prejemate uradno pošto.\n- 13. Namen prebivanja v Republiki Sloveniji — vpišite »študij«.\n- 14. Poklic — navedite svoj poklic.\n- 15. Način zagotovitve sredstev za preživljanje — opišite, kako zagotavljate sredstva za preživljanje. Podatek uskladite s priloženo izjavo.\n- 16. Podatek o zdravstvenem zavarovanju — navedite zavarovanje s priloženega dokazila ali vpišite, da ste obvezno zdravstveno zavarovani v Sloveniji.\n- 17. Vrsta in številka potnega lista ali druge listine, datum in kraj izdaje ter njena veljavnost — z listine prepišite vrsto, številko, datum in kraj izdaje ter datum izteka veljavnosti.\n\n## Dokončajte in podpišite prošnjo\n\n- Polja 18–21 so namenjena združitvi družine. Pri vlogi za študij jih pustite prazna.\n- 22. Način osebne vročitve potrdila o prijavi prebivanja — pri tej vrsti prošnje polje v skladu z opombo 2 pustite prazno.\n- 23. Datum vložitve prošnje — vpišite datum vložitve prošnje.\n- 24. Podpis vlagatelja — podpišite glavno prošnjo.\n- Razdelek »IZPOLNI URADNA OSEBA« pustite uradni osebi.\n\n## Izpolnite prilogo za podpis PPPEU-6\n\n- V polje »priimek in ime« vpišite priimek in ime.\n- V polje »rojen/a« vpišite dan, mesec in leto rojstva.\n- V polje »državljan/ka« vpišite državljanstvo.\n- Podpišite se znotraj pravokotnika tako, da se podpis ne dotika njegovih robov."
      },
      "ciljna_skupina": "EU"
    },
    {
      "id": "603de984-1928-5663-a5cb-e6aed8f90f11",
      "vrstni_red": 2,
      "naziv": {
        "sr": "Predaj zahtev u upravnoj enoti",
        "en": "Submit your application to an administrative unit",
        "sl": "Oddajte prošnjo pri upravni enoti"
      },
      "opis": {
        "sr": "## Gde i kako predaješ zahtev?\n\n- Predaj potpisan PPPEU-1, prilog za potpis i dokumente sa checkliste u bilo kojoj upravnoj enoti u Sloveniji.\n- Zahtev možeš predati lično, preporučenom poštom ili e-poštom. Za predaju na daljinu proveri uputstva i adresu izabrane upravne enote.\n\n## Kada podnosiš zahtev?\n\n- Ako planiraš boravak duži od 90 dana, zahtev možeš predati odmah po ulasku u Sloveniju.\n- Predaj ga pre isteka 90 dana od dana ulaska u Sloveniju.\n\n## Šta dobijaš posle predaje?\n\n- Sačuvaj potvrdu o podnetom zahtevu koju izdaje upravna enota.",
        "_meta": {
          "slug": "submit-eu-application",
          "summary": {
            "sr": "Predaj zahtev i priloge pre isteka 90 dana od ulaska u Sloveniju.",
            "en": "Submit the application and supporting documents before 90 days have passed since entering Slovenia.",
            "sl": "Prošnjo in priloge oddajte pred iztekom 90 dni od vstopa v Slovenijo."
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
            ],
            "en": [
              {
                "title": "Where and how do you submit the application?",
                "markdown": "- Submit the signed PPPEU-1 form, the signature attachment and the documents on the checklist to any administrative unit in Slovenia.\n- You can submit the application in person, by registered post or by email. For remote submission, check the instructions and address of your chosen administrative unit.",
                "type": "location",
                "items": [
                  "Submit the signed PPPEU-1 form, the signature attachment and the documents on the checklist to any administrative unit in Slovenia.",
                  "You can submit the application in person, by registered post or by email. For remote submission, check the instructions and address of your chosen administrative unit."
                ]
              },
              {
                "title": "When do you submit the application?",
                "markdown": "- If you plan to stay for longer than 90 days, you can submit the application immediately upon entering Slovenia.\n- Submit the application before 90 days have passed from the day you entered Slovenia.",
                "type": "deadline",
                "items": [
                  "If you plan to stay for longer than 90 days, you can submit the application immediately upon entering Slovenia.",
                  "Submit the application before 90 days have passed from the day you entered Slovenia."
                ]
              },
              {
                "title": "What do you receive after applying?",
                "markdown": "- Keep the receipt for your application issued by the administrative unit.",
                "type": "result",
                "items": [
                  "Keep the receipt for your application issued by the administrative unit."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kje in kako se vloži vloga?",
                "markdown": "- Podpisani obrazec PPPEU-1, prilogo za podpis in dokumente s kontrolnega seznama oddajte pri kateri koli upravni enoti v Sloveniji.\n- Prošnjo lahko oddate osebno, po priporočeni pošti ali po e-pošti. Za oddajo na daljavo preverite navodila in naslov izbrane upravne enote.",
                "type": "location",
                "items": [
                  "Podpisani obrazec PPPEU-1, prilogo za podpis in dokumente s kontrolnega seznama oddajte pri kateri koli upravni enoti v Sloveniji.",
                  "Prošnjo lahko oddate osebno, po priporočeni pošti ali po e-pošti. Za oddajo na daljavo preverite navodila in naslov izbrane upravne enote."
                ]
              },
              {
                "title": "Kdaj oddate vlogo?",
                "markdown": "- Če nameravate ostati dlje kot 90 dni, lahko vlogo vložite takoj ob vstopu v Slovenijo.\n- Prošnjo oddajte pred iztekom 90 dni od dneva vstopa v Slovenijo.",
                "type": "deadline",
                "items": [
                  "Če nameravate ostati dlje kot 90 dni, lahko vlogo vložite takoj ob vstopu v Slovenijo.",
                  "Prošnjo oddajte pred iztekom 90 dni od dneva vstopa v Slovenijo."
                ]
              },
              {
                "title": "Kaj prejmete po oddaji prošnje?",
                "markdown": "- Shranite potrdilo o vloženi prošnji, ki ga izda upravna enota.",
                "type": "result",
                "items": [
                  "Shranite potrdilo o vloženi prošnji, ki ga izda upravna enota."
                ]
              }
            ]
          }
        },
        "en": "## Where and how do you submit the application?\n\n- Submit the signed PPPEU-1 form, the signature attachment and the documents on the checklist to any administrative unit in Slovenia.\n- You can submit the application in person, by registered post or by email. For remote submission, check the instructions and address of your chosen administrative unit.\n\n## When do you submit the application?\n\n- If you plan to stay for longer than 90 days, you can submit the application immediately upon entering Slovenia.\n- Submit the application before 90 days have passed from the day you entered Slovenia.\n\n## What do you receive after applying?\n\n- Keep the receipt for your application issued by the administrative unit.",
        "sl": "## Kje in kako se vloži vloga?\n\n- Podpisani obrazec PPPEU-1, prilogo za podpis in dokumente s kontrolnega seznama oddajte pri kateri koli upravni enoti v Sloveniji.\n- Prošnjo lahko oddate osebno, po priporočeni pošti ali po e-pošti. Za oddajo na daljavo preverite navodila in naslov izbrane upravne enote.\n\n## Kdaj oddate vlogo?\n\n- Če nameravate ostati dlje kot 90 dni, lahko vlogo vložite takoj ob vstopu v Slovenijo.\n- Prošnjo oddajte pred iztekom 90 dni od dneva vstopa v Slovenijo.\n\n## Kaj prejmete po oddaji prošnje?\n\n- Shranite potrdilo o vloženi prošnji, ki ga izda upravna enota."
      },
      "ciljna_skupina": "EU"
    },
    {
      "id": "4d5c172c-5d04-54ae-8052-0682317f6c1e",
      "vrstni_red": 3,
      "naziv": {
        "sr": "Plati administrativne takse",
        "en": "Pay the administrative fees",
        "sl": "Plačajte upravne takse"
      },
      "opis": {
        "sr": "## Koliko košta postupak?\n\n- Prema Infotujci, taksa za zahtev iznosi 0,50 EUR, a taksa za izdavanje potvrde 9,10 EUR.\n- Izrada kartice za lično uručenje iznosi 12,32 EUR. Sa obe takse ukupno je 21,92 EUR.\n\n## Kako plaćaš?\n\n- Prilikom predaje proveri uputstvo upravne enote za plaćanje, naročito ako zahtev šalješ poštom ili e-poštom.",
        "_meta": {
          "slug": "pay-administrative-fees",
          "summary": {
            "sr": "Plati taksu za zahtev, izdavanje potvrde i izradu kartice prema uputstvu upravne enote.",
            "en": "Pay the application fee, the certificate issuance fee and the card production charge as instructed by the administrative unit.",
            "sl": "Po navodilih upravne enote plačajte taksi za prošnjo in izdajo potrdila ter strošek izdelave kartice."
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
            ],
            "en": [
              {
                "title": "How much does the procedure cost?",
                "markdown": "- Infotujci lists an application fee of EUR 0.50 and a certificate issuance fee of EUR 9.10.\n- Producing the card for personal service costs EUR 12.32. The total including both fees is EUR 21.92.",
                "type": "fees",
                "items": [
                  "Infotujci lists an application fee of EUR 0.50 and a certificate issuance fee of EUR 9.10.",
                  "Producing the card for personal service costs EUR 12.32. The total including both fees is EUR 21.92."
                ]
              },
              {
                "title": "How do you pay?",
                "markdown": "- When submitting, check the administrative unit''s payment instructions, especially if you are sending the request by post or email.",
                "type": "actions",
                "items": [
                  "When submitting, check the administrative unit''s payment instructions, especially if you are sending the request by post or email."
                ]
              }
            ],
            "sl": [
              {
                "title": "Koliko stane postopek?",
                "markdown": "- Po podatkih portala Infotujci je taksa za prošnjo 0,50 EUR, taksa za izdajo potrdila pa 9,10 EUR.\n- Izdelava kartice za osebno vročitev stane 12,32 EUR. Z obema taksama znaša skupni znesek 21,92 EUR.",
                "type": "fees",
                "items": [
                  "Po podatkih portala Infotujci je taksa za prošnjo 0,50 EUR, taksa za izdajo potrdila pa 9,10 EUR.",
                  "Izdelava kartice za osebno vročitev stane 12,32 EUR. Z obema taksama znaša skupni znesek 21,92 EUR."
                ]
              },
              {
                "title": "Kako boste plačali?",
                "markdown": "- Ob oddaji prošnje preverite navodila upravne enote za plačilo, zlasti če jo pošiljate po pošti ali e-pošti.",
                "type": "actions",
                "items": [
                  "Ob oddaji prošnje preverite navodila upravne enote za plačilo, zlasti če jo pošiljate po pošti ali e-pošti."
                ]
              }
            ]
          }
        },
        "en": "## How much does the procedure cost?\n\n- Infotujci lists an application fee of EUR 0.50 and a certificate issuance fee of EUR 9.10.\n- Producing the card for personal service costs EUR 12.32. The total including both fees is EUR 21.92.\n\n## How do you pay?\n\n- When submitting, check the administrative unit''s payment instructions, especially if you are sending the request by post or email.",
        "sl": "## Koliko stane postopek?\n\n- Po podatkih portala Infotujci je taksa za prošnjo 0,50 EUR, taksa za izdajo potrdila pa 9,10 EUR.\n- Izdelava kartice za osebno vročitev stane 12,32 EUR. Z obema taksama znaša skupni znesek 21,92 EUR.\n\n## Kako boste plačali?\n\n- Ob oddaji prošnje preverite navodila upravne enote za plačilo, zlasti če jo pošiljate po pošti ali e-pošti."
      },
      "ciljna_skupina": "EU"
    },
    {
      "id": "a3191d76-e64e-5f21-95bc-ed6da8fb28f2",
      "vrstni_red": 4,
      "naziv": {
        "sr": "Prati obradu zahteva",
        "en": "Track your application",
        "sl": "Spremljajte obravnavo prošnje"
      },
      "opis": {
        "sr": "## Šta treba da uradiš?\n\n- Prati obaveštenja dok upravna enota proverava zahtev.\n- Ako traže dopunu, dostavi navedeni dokaz u roku i na način iz poziva.",
        "_meta": {
          "slug": "application-review",
          "summary": {
            "sr": "Prati obaveštenja i po potrebi dopuni zahtev u roku koji odredi upravna enota.",
            "en": "Check for notices and, if asked, provide additional information by the deadline set by the administrative unit.",
            "sl": "Spremljajte obvestila in po potrebi dopolnite prošnjo v roku, ki ga določi upravna enota."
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
            ],
            "en": [
              {
                "title": "What should you do?",
                "markdown": "- Check for notices while the administrative unit reviews your application.\n- If the administrative unit requests more information, submit the specified evidence by the deadline and in the manner stated in the notice.",
                "type": "actions",
                "items": [
                  "Check for notices while the administrative unit reviews your application.",
                  "If the administrative unit requests more information, submit the specified evidence by the deadline and in the manner stated in the notice."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kaj morate storiti?",
                "markdown": "- Spremljajte obvestila, medtem ko upravna enota obravnava prošnjo.\n- Če upravna enota zahteva dopolnitev, predložite navedeno dokazilo v roku in na način iz poziva.",
                "type": "actions",
                "items": [
                  "Spremljajte obvestila, medtem ko upravna enota obravnava prošnjo.",
                  "Če upravna enota zahteva dopolnitev, predložite navedeno dokazilo v roku in na način iz poziva."
                ]
              }
            ]
          }
        },
        "en": "## What should you do?\n\n- Check for notices while the administrative unit reviews your application.\n- If the administrative unit requests more information, submit the specified evidence by the deadline and in the manner stated in the notice.",
        "sl": "## Kaj morate storiti?\n\n- Spremljajte obvestila, medtem ko upravna enota obravnava prošnjo.\n- Če upravna enota zahteva dopolnitev, predložite navedeno dokazilo v roku in na način iz poziva."
      },
      "ciljna_skupina": "EU"
    },
    {
      "id": "30b77762-9266-587e-9c1d-2e8df135f91e",
      "vrstni_red": 5,
      "naziv": {
        "sr": "Preuzmi potvrdu o prijavi boravka",
        "en": "Collect your residence registration certificate",
        "sl": "Prevzemite potrdilo o prijavi prebivanja"
      },
      "opis": {
        "sr": "## Kako preuzimaš karticu?\n\n- Kada dobiješ obaveštenje da je potvrda spremna, preuzmi je lično u upravnoj enoti koja ju je izdala.\n- Proveri lične podatke i datum isteka na kartici. Ako uočiš grešku, prijavi je službeniku.\n\n## Koliko važi potvrda?\n\n- Potrdilo o prijavi prebivanja izdaje se na pet godina ili na kraće vreme ako je planirani boravak kraći.",
        "_meta": {
          "slug": "collect-registration-certificate",
          "summary": {
            "sr": "Lično preuzmi karticu i proveri podatke i datum isteka.",
            "en": "Collect the card in person and check the details and the expiry date.",
            "sl": "Kartico prevzemite osebno in preverite podatke ter datum veljavnosti."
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
                "sr": "Dobijaš je kada upravna enota odobri zahtev.",
                "en": "You receive the card when the administrative unit approves your application.",
                "sl": "Kartico prejmete, ko upravna enota odobri prošnjo."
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
            ],
            "en": [
              {
                "title": "How do you collect the card?",
                "markdown": "- When you are notified that the certificate is ready, collect it in person at the administrative unit that issued it.\n- Check the personal details and expiry date on the card. If you notice an error, report it to the officer.",
                "type": "actions",
                "items": [
                  "When you are notified that the certificate is ready, collect it in person at the administrative unit that issued it.",
                  "Check the personal details and expiry date on the card. If you notice an error, report it to the officer."
                ]
              },
              {
                "title": "How long is the certificate valid for?",
                "markdown": "- The residence registration certificate is issued for five years or for a shorter period if you plan to stay for less time.",
                "type": "result",
                "items": [
                  "The residence registration certificate is issued for five years or for a shorter period if you plan to stay for less time."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kako prevzamete kartico?",
                "markdown": "- Ko prejmete obvestilo, da je potrdilo pripravljeno, ga osebno prevzemite pri upravni enoti, ki ga je izdala.\n- Preverite osebne podatke in datum veljavnosti na kartici. Če opazite napako, to sporočite uradniku.",
                "type": "actions",
                "items": [
                  "Ko prejmete obvestilo, da je potrdilo pripravljeno, ga osebno prevzemite pri upravni enoti, ki ga je izdala.",
                  "Preverite osebne podatke in datum veljavnosti na kartici. Če opazite napako, to sporočite uradniku."
                ]
              },
              {
                "title": "Kako dolgo velja potrdilo?",
                "markdown": "- Potrdilo o prijavi prebivanja se izda za pet let ali za krajši čas, če je načrtovano prebivanje krajše.",
                "type": "result",
                "items": [
                  "Potrdilo o prijavi prebivanja se izda za pet let ali za krajši čas, če je načrtovano prebivanje krajše."
                ]
              }
            ]
          }
        },
        "en": "## How do you collect the card?\n\n- When you are notified that the certificate is ready, collect it in person at the administrative unit that issued it.\n- Check the personal details and expiry date on the card. If you notice an error, report it to the officer.\n\n## How long is the certificate valid for?\n\n- The residence registration certificate is issued for five years or for a shorter period if you plan to stay for less time.",
        "sl": "## Kako prevzamete kartico?\n\n- Ko prejmete obvestilo, da je potrdilo pripravljeno, ga osebno prevzemite pri upravni enoti, ki ga je izdala.\n- Preverite osebne podatke in datum veljavnosti na kartici. Če opazite napako, to sporočite uradniku.\n\n## Kako dolgo velja potrdilo?\n\n- Potrdilo o prijavi prebivanja se izda za pet let ali za krajši čas, če je načrtovano prebivanje krajše."
      },
      "ciljna_skupina": "EU"
    },
    {
      "id": "de1085b5-2ff5-589e-a499-850cdeca2528",
      "vrstni_red": 6,
      "naziv": {
        "sr": "Prijavi privremenu adresu u Sloveniji",
        "en": "Register a temporary address in Slovenia",
        "sl": "Prijavite začasno prebivališče v Sloveniji"
      },
      "opis": {
        "sr": "## Kako prijavljuješ adresu?\n\n- Proveri ko prijavljuje adresu na kojoj stvarno boraviš. Ako si u studentskom domu, pitaj upravu doma da li podnosi prijavu za tebe.\n- Ako prijavljuješ samostalno, prati vodič Prijava začasnega prebivališča. Prijavu možeš podneti u upravnoj enoti ili preko eUprave uz elektronsku identifikaciju.\n- Pripremi dokaz o pravu stanovanja ako je potreban za tvoj slučaj.\n\n## Od kada teče rok?\n\n- Ako već stanuješ na adresi, prijavi je najkasnije osam dana od uručenja potvrde o boravku.\n- Ako se useljavaš nakon što dobiješ potvrdu, rok je osam dana od useljenja.",
        "_meta": {
          "slug": "register-temporary-address",
          "summary": {
            "sr": "Proveri ko prijavljuje adresu i od kada teče rok za prijavu.",
            "en": "Check who registers your address and when the deadline starts.",
            "sl": "Preverite, kdo prijavi naslov in od kdaj teče rok za prijavo."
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
            ],
            "en": [
              {
                "title": "How do you register an address?",
                "markdown": "- Check who registers the address where you actually live. If you live in a student residence, ask its management whether they register it for you.\n- If you register the address yourself, follow the guide “Prijava začasnega prebivališča” (temporary address registration). You can register at an administrative unit or through eUprava using electronic identification.\n- Prepare proof of your right to live at the address if it is required in your case.",
                "type": "actions",
                "items": [
                  "Check who registers the address where you actually live. If you live in a student residence, ask its management whether they register it for you.",
                  "If you register the address yourself, follow the guide “Prijava začasnega prebivališča” (temporary address registration). You can register at an administrative unit or through eUprava using electronic identification.",
                  "Prepare proof of your right to live at the address if it is required in your case."
                ]
              },
              {
                "title": "When does the deadline start?",
                "markdown": "- If you already live at the address, register it within eight days of being served with your residence registration certificate.\n- If you move in after receiving the certificate, the deadline is eight days from the day you move in.",
                "type": "deadline",
                "items": [
                  "If you already live at the address, register it within eight days of being served with your residence registration certificate.",
                  "If you move in after receiving the certificate, the deadline is eight days from the day you move in."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kako prijavite naslov?",
                "markdown": "- Preverite, kdo prijavi naslov, na katerem dejansko prebivate. Če ste v študentskem domu, pri upravi doma preverite, ali vas prijavi ona.\n- Če naslov prijavljate sami, sledite vodiču »Prijava začasnega prebivališča«. Prijavo lahko oddate pri upravni enoti ali prek eUprave z elektronsko identifikacijo.\n- Pripravite dokazilo o pravici do prebivanja na naslovu, če ga v vašem primeru potrebujete.",
                "type": "actions",
                "items": [
                  "Preverite, kdo prijavi naslov, na katerem dejansko prebivate. Če ste v študentskem domu, pri upravi doma preverite, ali vas prijavi ona.",
                  "Če naslov prijavljate sami, sledite vodiču »Prijava začasnega prebivališča«. Prijavo lahko oddate pri upravni enoti ali prek eUprave z elektronsko identifikacijo.",
                  "Pripravite dokazilo o pravici do prebivanja na naslovu, če ga v vašem primeru potrebujete."
                ]
              },
              {
                "title": "Od kdaj teče rok?",
                "markdown": "- Če na naslovu že prebivate, ga prijavite najpozneje v osmih dneh od vročitve potrdila o prijavi prebivanja.\n- Če se vselite po prejemu potrdila, je rok osem dni od vselitve.",
                "type": "deadline",
                "items": [
                  "Če na naslovu že prebivate, ga prijavite najpozneje v osmih dneh od vročitve potrdila o prijavi prebivanja.",
                  "Če se vselite po prejemu potrdila, je rok osem dni od vselitve."
                ]
              }
            ]
          }
        },
        "en": "## How do you register an address?\n\n- Check who registers the address where you actually live. If you live in a student residence, ask its management whether they register it for you.\n- If you register the address yourself, follow the guide “Prijava začasnega prebivališča” (temporary address registration). You can register at an administrative unit or through eUprava using electronic identification.\n- Prepare proof of your right to live at the address if it is required in your case.\n\n## When does the deadline start?\n\n- If you already live at the address, register it within eight days of being served with your residence registration certificate.\n- If you move in after receiving the certificate, the deadline is eight days from the day you move in.",
        "sl": "## Kako prijavite naslov?\n\n- Preverite, kdo prijavi naslov, na katerem dejansko prebivate. Če ste v študentskem domu, pri upravi doma preverite, ali vas prijavi ona.\n- Če naslov prijavljate sami, sledite vodiču »Prijava začasnega prebivališča«. Prijavo lahko oddate pri upravni enoti ali prek eUprave z elektronsko identifikacijo.\n- Pripravite dokazilo o pravici do prebivanja na naslovu, če ga v vašem primeru potrebujete.\n\n## Od kdaj teče rok?\n\n- Če na naslovu že prebivate, ga prijavite najpozneje v osmih dneh od vročitve potrdila o prijavi prebivanja.\n- Če se vselite po prejemu potrdila, je rok osem dni od vselitve."
      },
      "ciljna_skupina": "EU"
    }
  ],
  "institutions": [
    "upravna_enota"
  ]
}'::jsonb;
    process_id uuid;
    step record;
    doc record;
    doc_id uuid;
    link jsonb;
    document_ids jsonb := '{}';
    institution_ids jsonb;
    missing_institution text;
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

    -- An explicit list manages links only for this guide. Legacy manifests leave them as they are.
    if content ? 'institutions' then
        select coalesce(jsonb_object_agg(i.koda, i.id), '{}'::jsonb)
        into institution_ids
        from public.ustanove i
        where (content->'institutions') ? i.koda;

        select code into missing_institution
        from jsonb_array_elements_text(content->'institutions') as institutions(code)
        where not (institution_ids ? code)
        limit 1;
        if found then
            raise exception 'Unknown institution % in %. Use a code from public.ustanove.',
                missing_institution, content->>'koda';
        end if;

        delete from public.postopek_ustanove
        where postopek_id = process_id
          and not exists (
              select 1 from jsonb_each_text(institution_ids) as i(code, id)
              where i.id::uuid = ustanova_id
          );
        insert into public.postopek_ustanove (postopek_id, ustanova_id, vrstni_red)
        select process_id, (institution_ids->>code)::uuid, position::smallint
        from jsonb_array_elements_text(content->'institutions') with ordinality as institutions(code, position)
        on conflict (postopek_id, ustanova_id) do update set vrstni_red = excluded.vrstni_red;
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

-- Guide: vracilo_davka_nerezidenti
-- Imports one validated guide atomically. Generated seed data comes from process.json and Markdown.
-- Used by the AuslenderSI Python importer and local Supabase initialization.
do $import$
declare
    content jsonb := '{
  "koda": "vracilo_davka_nerezidenti",
  "ciljna_skupina": "ALL",
  "drzava_koda": null,
  "documents": {
    "foreign-tax-residency-certificate": {
      "id": "49348889-493a-5b67-bc74-b518a73a67be",
      "naziv": {
        "sr": "Potvrda o stranoj poreskoj rezidentnosti",
        "en": "Certificate of foreign tax residence",
        "sl": "Potrdilo o davčnem rezidentstvu v tujini"
      },
      "kratek_opis": {
        "sr": "Zatraži potvrdu države u kojoj si poreski rezident.",
        "en": "Request a certificate from the country where you are tax resident.",
        "sl": "Zaprosi za potrdilo države, v kateri si davčni rezident."
      },
      "podroben_opis": {
        "sr": "Obrati se nadležnom organu države poreske rezidentnosti za potvrdu o svom statusu.",
        "_meta": {
          "slug": "foreign-tax-residency-certificate",
          "type": "potvrda"
        },
        "en": "Contact the competent authority in your country of tax residence for proof of your status.",
        "sl": "Za potrdilo o statusu se obrni na pristojni organ države davčnega rezidentstva."
      },
      "pristojna_ustanova": {
        "sr": "Nadležni organ države poreske rezidentnosti",
        "en": "The competent authority in your country of tax residence",
        "sl": "Pristojni organ države davčnega rezidentstva"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 2
    },
    "kido-payment-tax-statement": {
      "id": "d6a66b19-412e-5e2f-bb33-e992112b0243",
      "naziv": {
        "sr": "Specifikacija isplata i odbijenog poreza",
        "en": "Itemized statement of payments and tax withheld",
        "sl": "Specifikacija izplačil in odtegnjenega davka"
      },
      "kratek_opis": {
        "sr": "Zatraži od isplatioca pregled prihoda i odbijenog poreza.",
        "en": "Ask the payer for a breakdown of income and tax withheld.",
        "sl": "Plačnika prosi za pregled dohodkov in odtegnjenega davka."
      },
      "podroben_opis": {
        "sr": "Od studentskog servisa traži specifikaciju po isplatama. Za zaradu ili drugi prihod koristi obračun ili potvrdu isplatioca koja pokazuje iznos prihoda i porez.",
        "_meta": {
          "slug": "kido-payment-tax-statement",
          "type": "potvrda"
        },
        "en": "Ask your student employment service for an itemized statement. For salary or other income, use a payslip or payer statement showing the income amount and tax.",
        "sl": "Študentski servis prosi za specifikacijo po izplačilih. Za plačo ali drug dohodek uporabi obračun ali potrdilo plačnika, ki prikazuje znesek dohodka in davek."
      },
      "pristojna_ustanova": {
        "sr": "Isplatilac prihoda ili studentski servis",
        "en": "Income payer or student employment service",
        "sl": "Plačnik dohodka ali študentski servis"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 3
    },
    "study-admission": {
      "id": "00562d55-4fc6-538d-b842-54352189c8f0",
      "naziv": {
        "sr": "Potvrda o upisu ili odgovarajući dokaz o prijemu",
        "en": "Certificate of enrolment or other suitable proof of admission",
        "sl": "Potrdilo o vpisu ali ustrezno dokazilo o sprejemu"
      },
      "kratek_opis": {
        "sr": "Od ustanove traži potrdilo o vpisu ili drugi dokaz o prijemu koji odgovara tvom programu.",
        "en": "Ask the institution for a potrdilo o vpisu or other proof of admission that fits your programme.",
        "sl": "Pri ustanovi zaprosi za potrdilo o vpisu ali drugo dokazilo o sprejemu, ki ustreza tvojemu programu."
      },
      "podroben_opis": {
        "sr": "Za redovne studije obrati se studentskoj službi ustanove. Za razmenu ili obuku traži dokaz od ustanove ili organizacije koja vodi program. U odgovarajućim slučajevima potvrdu može izdati nadležni državni organ ili davalac stipendije.",
        "_meta": {
          "slug": "study-admission",
          "type": "potvrda"
        },
        "en": "For regular studies, contact the institution’s student services. For an exchange or training programme, ask the institution or organisation that runs it. Where applicable, the relevant public authority or scholarship provider can issue the certificate.",
        "sl": "Pri rednem študiju se obrni na študentski referat ustanove. Za izmenjavo ali usposabljanje zaprosi za dokazilo pri ustanovi ali organizaciji, ki izvaja program. Kjer je ustrezno, lahko potrdilo izda pristojni državni organ ali štipenditor."
      },
      "pristojna_ustanova": {
        "sr": "Obrazovna ustanova ili drugi nadležni izdavalac za tvoj program",
        "en": "The educational institution or another competent issuer for your programme",
        "sl": "Izobraževalna ustanova ali drug pristojni izdajatelj za tvoj program"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 4
    },
    "employment-contract": {
      "id": "09ef5d33-6dc0-58a6-8dbd-6f828d652acd",
      "naziv": {
        "sr": "Ugovor o radu",
        "en": "Employment contract",
        "sl": "Pogodba o zaposlitvi"
      },
      "kratek_opis": {
        "sr": "Pripremi kopiju ugovora koji važi za relevantan period.",
        "en": "Prepare a copy of the contract covering the relevant period.",
        "sl": "Pripravi kopijo pogodbe, ki velja za zadevno obdobje."
      },
      "podroben_opis": {
        "sr": "Uzmi kopiju potpisanog ugovora sa podacima o poslodavcu i periodu zaposlenja. Zatraži kopiju od poslodavca ako je nemaš.",
        "_meta": {
          "slug": "employment-contract",
          "type": "ostalo"
        },
        "en": "Use a copy of the signed contract showing the employer and employment period. Ask your employer for a copy if you do not have one.",
        "sl": "Uporabi kopijo podpisane pogodbe s podatki o delodajalcu in obdobju zaposlitve. Če je nimaš, zanjo prosi delodajalca."
      },
      "pristojna_ustanova": {
        "sr": "Poslodavac i zaposleni",
        "en": "Employer and employee",
        "sl": "Delodajalec in zaposleni"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 5
    },
    "kido-12-form": {
      "id": "ed3f8b0a-4450-5aff-ae94-fe9169575bb2",
      "naziv": {
        "sr": "Zahtev za povrat poreza – KIDO 12",
        "en": "Tax refund claim – KIDO 12",
        "sl": "Zahtevek za vračilo davka – KIDO 12"
      },
      "kratek_opis": {
        "sr": "Preuzmi i popuni obrazac za povrat poreza na druge prihode.",
        "en": "Download and fill in the form for a tax refund on other income.",
        "sl": "Prenesi in izpolni obrazec za vračilo davka od drugih dohodkov."
      },
      "podroben_opis": {
        "sr": "Otvori KIDO 12 na eDavki. Za papirnu predaju upiši podatke čitko i potpiši zahtev. Dvojezičnu verziju možeš koristiti za potvrdu u inostranstvu.",
        "_meta": {
          "slug": "kido-12-form",
          "type": "obrazac"
        },
        "en": "Open KIDO 12 on eDavki. For paper submission, write legibly and sign the claim. You can use the bilingual version to request certification abroad.",
        "sl": "Odpri KIDO 12 na eDavkih. Za oddajo na papirju podatke vpiši čitljivo in zahtevek podpiši. Dvojezično različico lahko uporabiš za potrditev v tujini."
      },
      "pristojna_ustanova": {
        "sr": "Finančna uprava Republike Slovenije (FURS)",
        "en": "Finančna uprava Republike Slovenije (FURS)",
        "sl": "Finančna uprava Republike Slovenije (FURS)"
      },
      "obrazec_url": "https://edavki.durs.si/OpenPortal/Dokumenti/kido_12.i.sl.pdf",
      "polozaj_na_seznamu": 1
    },
    "kido-12-power-of-attorney": {
      "id": "11ec9cc8-4555-5b2d-8264-d87b88df17ac",
      "naziv": {
        "sr": "Punomoćje za KIDO 12",
        "en": "Authorization for KIDO 12",
        "sl": "Pooblastilo za KIDO 12"
      },
      "kratek_opis": {
        "sr": "Pripremi punomoćje ako te neko zastupa.",
        "en": "Prepare an authorization if someone represents you.",
        "sl": "Pripravi pooblastilo, če te kdo zastopa."
      },
      "podroben_opis": {
        "sr": "Navedi koga ovlašćuješ i da ovlašćenje obuhvata podnošenje zahteva KIDO 12. Potpiši punomoćje i priloži ga uz zahtev.",
        "_meta": {
          "slug": "kido-12-power-of-attorney",
          "type": "ostalo"
        },
        "en": "Name the person you authorize and state that they may file the KIDO 12 claim. Sign the authorization and attach it to the claim.",
        "sl": "Navedi, koga pooblaščaš in da pooblastilo zajema vložitev zahtevka KIDO 12. Pooblastilo podpiši in ga priloži zahtevku."
      },
      "pristojna_ustanova": {
        "sr": "Podnosilac zahteva",
        "en": "Claimant",
        "sl": "Vlagatelj zahtevka"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 6
    },
    "kido-eligibility-evidence": {
      "id": "c3ebadde-bcc7-59dd-8de0-865edd6625e1",
      "naziv": {
        "sr": "Dodatni dokazi za primenu poreskog sporazuma",
        "en": "Additional evidence for treaty eligibility",
        "sl": "Dodatna dokazila za uporabo davčnega sporazuma"
      },
      "kratek_opis": {
        "sr": "Pripremi dokaze koje FURS zatraži za tvoj zahtev.",
        "en": "Prepare any evidence FURS requests for your claim.",
        "sl": "Pripravi dokazila, ki jih FURS zahteva za tvoj zahtevek."
      },
      "podroben_opis": {
        "sr": "Po pozivu proveri koje činjenice treba dodatno dokazati i priloži tražena dokazila ili objašnjenje.",
        "_meta": {
          "slug": "kido-eligibility-evidence",
          "type": "ostalo"
        },
        "en": "If you receive a notice, check which facts you need to substantiate and attach the requested evidence or explanation.",
        "sl": "Po prejemu poziva preveri, katera dejstva moraš dodatno dokazati, ter priloži zahtevana dokazila ali pojasnilo."
      },
      "pristojna_ustanova": {
        "sr": "Izdavalac odgovarajućeg dokaza",
        "en": "Issuer of the relevant evidence",
        "sl": "Izdajatelj ustreznega dokazila"
      },
      "obrazec_url": null
    }
  },
  "naziv": {
    "sr": "Povrat poreza za nerezidente – KIDO 12",
    "en": "Tax refund for non-residents – KIDO 12",
    "sl": "Vračilo davka za nerezidente – KIDO 12"
  },
  "opis": {
    "sr": "Zatraži povrat poreza plaćenog u Sloveniji ako ti primenljivi sporazum daje oslobođenje ili niži porez.",
    "_meta": {
      "target": "ALL",
      "status": "published"
    },
    "en": "Claim back tax paid in Slovenia if the applicable treaty exempts your income or reduces the tax.",
    "sl": "Zahtevaj vračilo davka, plačanega v Sloveniji, če ti veljavni sporazum daje pravico do oprostitve ali nižjega davka."
  },
  "vrstni_red": 8,
  "steps": [
    {
      "id": "1bce69a5-18ea-53ef-a6a2-507de9373f3d",
      "vrstni_red": 1,
      "naziv": {
        "sr": "Proveri da li možeš tražiti povrat",
        "en": "Check whether you can claim a refund",
        "sl": "Preveri, ali lahko zahtevaš vračilo"
      },
      "opis": {
        "sr": "## Kada možeš da koristiš KIDO 12?\n\n- Koristi KIDO 12 ako si u vreme isplate bio poreski rezident druge države, slovenački isplatilac je već odbio i uplatio porez, a sporazum sa tom državom predviđa oslobođenje ili niži porez za taj prihod.\n- Odaberi sporazum prema državi poreskog rezidentstva. Za povrat poreza na dividende, kamate i naknade za korišćenje imovinskih prava eDavki navodi posebne obrasce KIDO 9, KIDO 10 i KIDO 11.\n\n## Ako radiš preko studentskog servisa\n\n- Proveri da li član o studentima daje pravo na domaće olakšice i da li ispunjavaš uslove u godini isplate, uključujući status i starost. Ako je porez već plaćen, zahtev podnosiš FURS-u. Za oslobođenje pre isplate proveri KIDO 4 kod studentskog servisa.\n- Za 2026. godinu FURS navodi posebnu studentsku olakšicu od 3.886,35 EUR poreske osnovice. Za isplate u drugoj godini proveri iznos koji je važio tada.\n\n## Ako radiš po ugovoru o radu\n\n- Proveri član o zaposlenju i gde se rad obavlja. Za rad u Sloveniji, član 15 sporazuma sa Srbijom dopušta oporezivanje u Sloveniji. Za izuzetak iz stava 2. moraju zajedno biti ispunjeni uslovi o trajanju boravka, rezidentstvu poslodavca i tome da zaradu ne snosi njegova stalna poslovna jedinica ili baza u Sloveniji.",
        "_meta": {
          "slug": "check-kido-eligibility",
          "summary": {
            "sr": "Proveri poresko rezidentstvo, vrstu prihoda i da li je u Sloveniji već plaćen porez.",
            "en": "Check your tax residence, the type of income and whether tax has already been paid in Slovenia.",
            "sl": "Preveri davčno rezidentstvo, vrsto dohodka in ali je bil v Sloveniji davek že plačan."
          },
          "required": true,
          "sources": [
            {
              "title": "FURS – Sem tuj študent in opravljam študentsko delo v Sloveniji",
              "url": "https://www.fu.gov.si/zivljenjski_dogodki_prebivalci/sem_tuj_student_in_opravljam_studentsko_delo_v_sloveniji/"
            },
            {
              "title": "FURS – Sem nerezident in pridobivam obdavčljive dohodke v Sloveniji",
              "url": "https://www.fu.gov.si/zivljenjski_dogodki_prebivalci/sem_nerezident_in_pridobivam_obdavcljive_dohodke_v_sloveniji/"
            },
            {
              "title": "Ministrstvo za finance – Seznam veljavnih konvencij",
              "url": "https://www.gov.si/drzavna-uprava/ministrstva/ministrstvo-za-finance/o-ministrstvu/direktorat-za-sistem-davcnih-carinskih-in-drugih-javnih-prihodkov/seznam-veljavnih-konvencij-o-izogibanju-dvojnega-obdavcevanja-dohodka-in-premozenja/"
            },
            {
              "title": "Ministrstvo za finance – Konvencija s Srbijo in MLI, 15. in 20. člen",
              "url": "https://www.gov.si/assets/ministrstva/MF/Davcni-direktorat/KIDO/ZB_MLI_KIDO_SLO_-_SRB_slov.pdf"
            },
            {
              "title": "eDavki – Vračilo davka na podlagi mednarodnih pogodb",
              "url": "https://edavki.durs.si/EdavkiPortal/OpenPortal/CommonPages/Opdynp/PageD.aspx?category=vracilo_fo"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Kada možeš da koristiš KIDO 12?",
                "markdown": "- Koristi KIDO 12 ako si u vreme isplate bio poreski rezident druge države, slovenački isplatilac je već odbio i uplatio porez, a sporazum sa tom državom predviđa oslobođenje ili niži porez za taj prihod.\n- Odaberi sporazum prema državi poreskog rezidentstva. Za povrat poreza na dividende, kamate i naknade za korišćenje imovinskih prava eDavki navodi posebne obrasce KIDO 9, KIDO 10 i KIDO 11.",
                "type": "eligibility",
                "items": [
                  "Koristi KIDO 12 ako si u vreme isplate bio poreski rezident druge države, slovenački isplatilac je već odbio i uplatio porez, a sporazum sa tom državom predviđa oslobođenje ili niži porez za taj prihod.",
                  "Odaberi sporazum prema državi poreskog rezidentstva. Za povrat poreza na dividende, kamate i naknade za korišćenje imovinskih prava eDavki navodi posebne obrasce KIDO 9, KIDO 10 i KIDO 11."
                ]
              },
              {
                "title": "Ako radiš preko studentskog servisa",
                "markdown": "- Proveri da li član o studentima daje pravo na domaće olakšice i da li ispunjavaš uslove u godini isplate, uključujući status i starost. Ako je porez već plaćen, zahtev podnosiš FURS-u. Za oslobođenje pre isplate proveri KIDO 4 kod studentskog servisa.\n- Za 2026. godinu FURS navodi posebnu studentsku olakšicu od 3.886,35 EUR poreske osnovice. Za isplate u drugoj godini proveri iznos koji je važio tada.",
                "type": "actions",
                "items": [
                  "Proveri da li član o studentima daje pravo na domaće olakšice i da li ispunjavaš uslove u godini isplate, uključujući status i starost. Ako je porez već plaćen, zahtev podnosiš FURS-u. Za oslobođenje pre isplate proveri KIDO 4 kod studentskog servisa.",
                  "Za 2026. godinu FURS navodi posebnu studentsku olakšicu od 3.886,35 EUR poreske osnovice. Za isplate u drugoj godini proveri iznos koji je važio tada."
                ]
              },
              {
                "title": "Ako radiš po ugovoru o radu",
                "markdown": "- Proveri član o zaposlenju i gde se rad obavlja. Za rad u Sloveniji, član 15 sporazuma sa Srbijom dopušta oporezivanje u Sloveniji. Za izuzetak iz stava 2. moraju zajedno biti ispunjeni uslovi o trajanju boravka, rezidentstvu poslodavca i tome da zaradu ne snosi njegova stalna poslovna jedinica ili baza u Sloveniji.",
                "type": "warning",
                "items": [
                  "Proveri član o zaposlenju i gde se rad obavlja. Za rad u Sloveniji, član 15 sporazuma sa Srbijom dopušta oporezivanje u Sloveniji. Za izuzetak iz stava 2. moraju zajedno biti ispunjeni uslovi o trajanju boravka, rezidentstvu poslodavca i tome da zaradu ne snosi njegova stalna poslovna jedinica ili baza u Sloveniji."
                ]
              }
            ],
            "en": [
              {
                "title": "When can you use KIDO 12?",
                "markdown": "- Use KIDO 12 if you were tax resident in another country when paid, the Slovenian payer already withheld and paid the tax, and the treaty with that country exempts the income or provides for a lower tax.\n- Choose the treaty that applies to your country of tax residence. eDavki lists separate forms for refunds on dividends, interest and royalties, KIDO 9, KIDO 10 and KIDO 11.",
                "type": "eligibility",
                "items": [
                  "Use KIDO 12 if you were tax resident in another country when paid, the Slovenian payer already withheld and paid the tax, and the treaty with that country exempts the income or provides for a lower tax.",
                  "Choose the treaty that applies to your country of tax residence. eDavki lists separate forms for refunds on dividends, interest and royalties, KIDO 9, KIDO 10 and KIDO 11."
                ]
              },
              {
                "title": "If you work through a student employment service",
                "markdown": "- Check that the student article grants domestic relief and that you meet the conditions for the year of payment, including student status and age. If tax has already been paid, submit the claim to FURS. For relief before payment, ask your student employment service about KIDO 4.\n- For 2026, FURS lists a special student allowance covering EUR 3,886.35 of the tax base. For payments in another year, check the figure that applied at the time.",
                "type": "actions",
                "items": [
                  "Check that the student article grants domestic relief and that you meet the conditions for the year of payment, including student status and age. If tax has already been paid, submit the claim to FURS. For relief before payment, ask your student employment service about KIDO 4.",
                  "For 2026, FURS lists a special student allowance covering EUR 3,886.35 of the tax base. For payments in another year, check the figure that applied at the time."
                ]
              },
              {
                "title": "If you work under an employment contract",
                "markdown": "- Check the employment article and where the work is carried out. Article 15 of the treaty with Serbia allows Slovenia to tax work carried out in Slovenia. The paragraph 2 exception requires all conditions to be met, including length of presence, employer residence and that the pay is not borne by the employer’s permanent establishment or fixed base in Slovenia.",
                "type": "warning",
                "items": [
                  "Check the employment article and where the work is carried out. Article 15 of the treaty with Serbia allows Slovenia to tax work carried out in Slovenia. The paragraph 2 exception requires all conditions to be met, including length of presence, employer residence and that the pay is not borne by the employer’s permanent establishment or fixed base in Slovenia."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kdaj lahko uporabiš KIDO 12?",
                "markdown": "- KIDO 12 uporabi, če si bil ob izplačilu davčni rezident druge države, je slovenski plačnik davek že odtegnil in plačal, sporazum s to državo pa za ta dohodek določa oprostitev ali nižji davek.\n- Sporazum izberi glede na državo davčnega rezidentstva. Za vračilo davka od dividend, obresti in plačil za uporabo premoženjskih pravic eDavki navaja ločene obrazce KIDO 9, KIDO 10 in KIDO 11.",
                "type": "eligibility",
                "items": [
                  "KIDO 12 uporabi, če si bil ob izplačilu davčni rezident druge države, je slovenski plačnik davek že odtegnil in plačal, sporazum s to državo pa za ta dohodek določa oprostitev ali nižji davek.",
                  "Sporazum izberi glede na državo davčnega rezidentstva. Za vračilo davka od dividend, obresti in plačil za uporabo premoženjskih pravic eDavki navaja ločene obrazce KIDO 9, KIDO 10 in KIDO 11."
                ]
              },
              {
                "title": "Če delaš prek študentskega servisa",
                "markdown": "- Preveri, ali člen o študentih omogoča domače olajšave in ali v letu izplačila izpolnjuješ pogoje glede statusa in starosti. Če je davek že plačan, zahtevek vložiš pri FURS-u. Za oprostitev pred izplačilom se pri študentskem servisu pozanimaj o KIDO 4.\n- Za leto 2026 FURS navaja posebno študentsko olajšavo v višini 3.886,35 EUR davčne osnove. Za izplačila v drugem letu preveri takrat veljavni znesek.",
                "type": "actions",
                "items": [
                  "Preveri, ali člen o študentih omogoča domače olajšave in ali v letu izplačila izpolnjuješ pogoje glede statusa in starosti. Če je davek že plačan, zahtevek vložiš pri FURS-u. Za oprostitev pred izplačilom se pri študentskem servisu pozanimaj o KIDO 4.",
                  "Za leto 2026 FURS navaja posebno študentsko olajšavo v višini 3.886,35 EUR davčne osnove. Za izplačila v drugem letu preveri takrat veljavni znesek."
                ]
              },
              {
                "title": "Če delaš po pogodbi o zaposlitvi",
                "markdown": "- Preveri člen o zaposlitvi in kraj opravljanja dela. Pri delu v Sloveniji člen 15 sporazuma s Srbijo dopušča obdavčitev v Sloveniji. Za izjemo iz drugega odstavka morajo biti hkrati izpolnjeni pogoji glede trajanja navzočnosti, rezidentstva delodajalca in tega, da plačila ne krije njegova stalna poslovna enota ali stalna baza v Sloveniji.",
                "type": "warning",
                "items": [
                  "Preveri člen o zaposlitvi in kraj opravljanja dela. Pri delu v Sloveniji člen 15 sporazuma s Srbijo dopušča obdavčitev v Sloveniji. Za izjemo iz drugega odstavka morajo biti hkrati izpolnjeni pogoji glede trajanja navzočnosti, rezidentstva delodajalca in tega, da plačila ne krije njegova stalna poslovna enota ali stalna baza v Sloveniji."
                ]
              }
            ]
          }
        },
        "en": "## When can you use KIDO 12?\n\n- Use KIDO 12 if you were tax resident in another country when paid, the Slovenian payer already withheld and paid the tax, and the treaty with that country exempts the income or provides for a lower tax.\n- Choose the treaty that applies to your country of tax residence. eDavki lists separate forms for refunds on dividends, interest and royalties, KIDO 9, KIDO 10 and KIDO 11.\n\n## If you work through a student employment service\n\n- Check that the student article grants domestic relief and that you meet the conditions for the year of payment, including student status and age. If tax has already been paid, submit the claim to FURS. For relief before payment, ask your student employment service about KIDO 4.\n- For 2026, FURS lists a special student allowance covering EUR 3,886.35 of the tax base. For payments in another year, check the figure that applied at the time.\n\n## If you work under an employment contract\n\n- Check the employment article and where the work is carried out. Article 15 of the treaty with Serbia allows Slovenia to tax work carried out in Slovenia. The paragraph 2 exception requires all conditions to be met, including length of presence, employer residence and that the pay is not borne by the employer’s permanent establishment or fixed base in Slovenia.",
        "sl": "## Kdaj lahko uporabiš KIDO 12?\n\n- KIDO 12 uporabi, če si bil ob izplačilu davčni rezident druge države, je slovenski plačnik davek že odtegnil in plačal, sporazum s to državo pa za ta dohodek določa oprostitev ali nižji davek.\n- Sporazum izberi glede na državo davčnega rezidentstva. Za vračilo davka od dividend, obresti in plačil za uporabo premoženjskih pravic eDavki navaja ločene obrazce KIDO 9, KIDO 10 in KIDO 11.\n\n## Če delaš prek študentskega servisa\n\n- Preveri, ali člen o študentih omogoča domače olajšave in ali v letu izplačila izpolnjuješ pogoje glede statusa in starosti. Če je davek že plačan, zahtevek vložiš pri FURS-u. Za oprostitev pred izplačilom se pri študentskem servisu pozanimaj o KIDO 4.\n- Za leto 2026 FURS navaja posebno študentsko olajšavo v višini 3.886,35 EUR davčne osnove. Za izplačila v drugem letu preveri takrat veljavni znesek.\n\n## Če delaš po pogodbi o zaposlitvi\n\n- Preveri člen o zaposlitvi in kraj opravljanja dela. Pri delu v Sloveniji člen 15 sporazuma s Srbijo dopušča obdavčitev v Sloveniji. Za izjemo iz drugega odstavka morajo biti hkrati izpolnjeni pogoji glede trajanja navzočnosti, rezidentstva delodajalca in tega, da plačila ne krije njegova stalna poslovna enota ali stalna baza v Sloveniji."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "f9d47168-b6b7-5710-8fd6-15c026d9f441",
      "vrstni_red": 2,
      "naziv": {
        "sr": "Pribavi dokaz o poreskom rezidentstvu",
        "en": "Get proof of tax residence",
        "sl": "Pridobi dokazilo o davčnem rezidentstvu"
      },
      "opis": {
        "sr": "## Kako potvrđuješ rezidentstvo?\n\n- U rubrici 7 obrasca KIDO 12 rezidentstvo u vreme primitka prihoda potvrđuje nadležni strani poreski organ. Pripremi datume isplata i zatraži potvrdu koja ih pokriva.\n- Ako imaš zasebnu poresku potvrdu, pitaj FURS da li je prihvata umesto overe rubrike 7 za tvoje isplate. Potvrda o prijavljenoj adresi može biti prilog za dobijanje poreske potvrde i sama ne potvrđuje poreski status za KIDO 12.\n\n## Ako si poreski rezident Srbije\n\n- Podnesi potpisan zahtev nadležnoj filijali Poreske uprave Srbije prema mestu prebivališta ili boravišta. Možeš ga predati na pisarnici, poštom ili na objavljenu adresu za elektronske podneske. Navedi lične podatke, adresu, Sloveniju kao državu za primenu sporazuma, godinu isplate i datum zahteva.\n- Za POR-1 domaće fizičko lice po uputstvu filijale prilaže potvrdu MUP-a o prebivalištu sa datumom prijave i dokaz o uplati srpske administrativne takse. Proveri važeći iznos i podatke za uplatu. Ako FURS traži overu rubrike 7, dostavi filijali dvojezični KIDO 12 i zatraži potvrdu na tom obrascu.",
        "_meta": {
          "slug": "get-tax-residence-certificate",
          "summary": {
            "sr": "Traži potvrdu za vreme isplate od poreskog organa države rezidentstva.",
            "en": "Ask the tax authority in your country of residence to certify your status at the time of payment.",
            "sl": "Pristojni davčni organ države rezidentstva prosi za potrditev rezidentstva ob izplačilu."
          },
          "required": true,
          "sources": [
            {
              "title": "eDavki – Obrazec KIDO 12",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/kido_12.i.sl.pdf"
            },
            {
              "title": "eDavki – Navodila za KIDO 12",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/kido_12.n.sl.pdf"
            },
            {
              "title": "eDavki – Dvojezični obrazec KIDO 12",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/kido_12.i.en.pdf"
            },
            {
              "title": "Poreska uprava Srbije – Potvrda o rezidentnosti (POR-1)",
              "url": "https://purs.gov.rs/upload/media/2026/2/2/760624/%D0%9F%D0%BE%D1%82%D0%B2%D1%80%D0%B4%D0%B0_%D0%BE_%D1%80%D0%B5%D0%B7%D0%B8%D0%B4%D0%B5%D0%BD%D1%82%D0%BD%D0%BE%D1%81%D1%82%D0%B8.pdf#page=6"
            },
            {
              "title": "Poreska uprava Srbije – Adresar",
              "url": "https://www.purs.gov.rs/kontakt/adresar.html"
            }
          ],
          "documents": [
            {
              "slug": "foreign-tax-residency-certificate",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ako FURS prihvati zasebnu potvrdu, priloži dokaz koji pokriva vreme isplate. U suprotnom traži potvrdu u rubrici 7.",
                "en": "If FURS accepts a separate certificate, attach evidence covering the time of payment. Otherwise request certification in section 7.",
                "sl": "Če FURS sprejme ločeno potrdilo, priloži dokazilo, ki zajema čas izplačila. Sicer zaprosi za potrditev v točki 7."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Kako potvrđuješ rezidentstvo?",
                "markdown": "- U rubrici 7 obrasca KIDO 12 rezidentstvo u vreme primitka prihoda potvrđuje nadležni strani poreski organ. Pripremi datume isplata i zatraži potvrdu koja ih pokriva.\n- Ako imaš zasebnu poresku potvrdu, pitaj FURS da li je prihvata umesto overe rubrike 7 za tvoje isplate. Potvrda o prijavljenoj adresi može biti prilog za dobijanje poreske potvrde i sama ne potvrđuje poreski status za KIDO 12.",
                "type": "actions",
                "items": [
                  "U rubrici 7 obrasca KIDO 12 rezidentstvo u vreme primitka prihoda potvrđuje nadležni strani poreski organ. Pripremi datume isplata i zatraži potvrdu koja ih pokriva.",
                  "Ako imaš zasebnu poresku potvrdu, pitaj FURS da li je prihvata umesto overe rubrike 7 za tvoje isplate. Potvrda o prijavljenoj adresi može biti prilog za dobijanje poreske potvrde i sama ne potvrđuje poreski status za KIDO 12."
                ]
              },
              {
                "title": "Ako si poreski rezident Srbije",
                "markdown": "- Podnesi potpisan zahtev nadležnoj filijali Poreske uprave Srbije prema mestu prebivališta ili boravišta. Možeš ga predati na pisarnici, poštom ili na objavljenu adresu za elektronske podneske. Navedi lične podatke, adresu, Sloveniju kao državu za primenu sporazuma, godinu isplate i datum zahteva.\n- Za POR-1 domaće fizičko lice po uputstvu filijale prilaže potvrdu MUP-a o prebivalištu sa datumom prijave i dokaz o uplati srpske administrativne takse. Proveri važeći iznos i podatke za uplatu. Ako FURS traži overu rubrike 7, dostavi filijali dvojezični KIDO 12 i zatraži potvrdu na tom obrascu.",
                "type": "location",
                "items": [
                  "Podnesi potpisan zahtev nadležnoj filijali Poreske uprave Srbije prema mestu prebivališta ili boravišta. Možeš ga predati na pisarnici, poštom ili na objavljenu adresu za elektronske podneske. Navedi lične podatke, adresu, Sloveniju kao državu za primenu sporazuma, godinu isplate i datum zahteva.",
                  "Za POR-1 domaće fizičko lice po uputstvu filijale prilaže potvrdu MUP-a o prebivalištu sa datumom prijave i dokaz o uplati srpske administrativne takse. Proveri važeći iznos i podatke za uplatu. Ako FURS traži overu rubrike 7, dostavi filijali dvojezični KIDO 12 i zatraži potvrdu na tom obrascu."
                ]
              }
            ],
            "en": [
              {
                "title": "How do you prove tax residence?",
                "markdown": "- The competent foreign tax authority certifies your residence at the time of payment in section 7 of KIDO 12. Gather the payment dates and request certification that covers them.\n- If you have a separate tax residence certificate, ask FURS whether it accepts it in place of certification in section 7 for your payments. Proof of a registered address may support a request for a tax certificate and does not by itself prove tax residence for KIDO 12.",
                "type": "actions",
                "items": [
                  "The competent foreign tax authority certifies your residence at the time of payment in section 7 of KIDO 12. Gather the payment dates and request certification that covers them.",
                  "If you have a separate tax residence certificate, ask FURS whether it accepts it in place of certification in section 7 for your payments. Proof of a registered address may support a request for a tax certificate and does not by itself prove tax residence for KIDO 12."
                ]
              },
              {
                "title": "If you are tax resident in Serbia",
                "markdown": "- Submit a signed request to the Serbian Tax Administration office responsible for your permanent or temporary address. You can submit it at the registry desk, by post or to the published address for electronic submissions. Include your personal details, address, Slovenia as the treaty country, the payment year and the date of your request.\n- For POR-1, follow the branch’s instructions for resident individuals. Attach the Serbian Interior Ministry’s proof of registered residence showing the registration date and proof of payment of the Serbian administrative fee. Check the current amount and payment details. If FURS requires section 7 to be certified, give the branch the bilingual KIDO 12 and request certification on that form.",
                "type": "location",
                "items": [
                  "Submit a signed request to the Serbian Tax Administration office responsible for your permanent or temporary address. You can submit it at the registry desk, by post or to the published address for electronic submissions. Include your personal details, address, Slovenia as the treaty country, the payment year and the date of your request.",
                  "For POR-1, follow the branch’s instructions for resident individuals. Attach the Serbian Interior Ministry’s proof of registered residence showing the registration date and proof of payment of the Serbian administrative fee. Check the current amount and payment details. If FURS requires section 7 to be certified, give the branch the bilingual KIDO 12 and request certification on that form."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kako dokažeš rezidentstvo?",
                "markdown": "- V točki 7 obrazca KIDO 12 rezidentstvo v času prejema dohodka potrdi pristojni tuji davčni organ. Pripravi datume izplačil in zaprosi za potrditev, ki jih zajema.\n- Če imaš ločeno davčno potrdilo, pri FURS-u preveri, ali ga za tvoja izplačila sprejme namesto potrditve točke 7. Potrdilo o prijavljenem prebivališču je lahko priloga k zahtevi za davčno potrdilo in samo po sebi ne dokazuje davčnega rezidentstva za KIDO 12.",
                "type": "actions",
                "items": [
                  "V točki 7 obrazca KIDO 12 rezidentstvo v času prejema dohodka potrdi pristojni tuji davčni organ. Pripravi datume izplačil in zaprosi za potrditev, ki jih zajema.",
                  "Če imaš ločeno davčno potrdilo, pri FURS-u preveri, ali ga za tvoja izplačila sprejme namesto potrditve točke 7. Potrdilo o prijavljenem prebivališču je lahko priloga k zahtevi za davčno potrdilo in samo po sebi ne dokazuje davčnega rezidentstva za KIDO 12."
                ]
              },
              {
                "title": "Če si davčni rezident Srbije",
                "markdown": "- Podpisano zahtevo vloži pri pristojni izpostavi srbske davčne uprave glede na prebivališče ali bivališče. Oddaš jo lahko v vložišču, po pošti ali na objavljeni naslov za elektronske vloge. Navedi osebne podatke, naslov, Slovenijo kot državo za uporabo sporazuma, leto izplačila in datum vloge.\n- Po navodilih izpostave domača fizična oseba za POR-1 priloži potrdilo srbskega notranjega ministrstva o prebivališču z datumom prijave in dokazilo o plačilu srbske upravne takse. Preveri veljavni znesek in podatke za plačilo. Če FURS zahteva potrditev točke 7, izpostavi predloži dvojezični KIDO 12 in zaprosi za potrditev na tem obrazcu.",
                "type": "location",
                "items": [
                  "Podpisano zahtevo vloži pri pristojni izpostavi srbske davčne uprave glede na prebivališče ali bivališče. Oddaš jo lahko v vložišču, po pošti ali na objavljeni naslov za elektronske vloge. Navedi osebne podatke, naslov, Slovenijo kot državo za uporabo sporazuma, leto izplačila in datum vloge.",
                  "Po navodilih izpostave domača fizična oseba za POR-1 priloži potrdilo srbskega notranjega ministrstva o prebivališču z datumom prijave in dokazilo o plačilu srbske upravne takse. Preveri veljavni znesek in podatke za plačilo. Če FURS zahteva potrditev točke 7, izpostavi predloži dvojezični KIDO 12 in zaprosi za potrditev na tem obrazcu."
                ]
              }
            ]
          }
        },
        "en": "## How do you prove tax residence?\n\n- The competent foreign tax authority certifies your residence at the time of payment in section 7 of KIDO 12. Gather the payment dates and request certification that covers them.\n- If you have a separate tax residence certificate, ask FURS whether it accepts it in place of certification in section 7 for your payments. Proof of a registered address may support a request for a tax certificate and does not by itself prove tax residence for KIDO 12.\n\n## If you are tax resident in Serbia\n\n- Submit a signed request to the Serbian Tax Administration office responsible for your permanent or temporary address. You can submit it at the registry desk, by post or to the published address for electronic submissions. Include your personal details, address, Slovenia as the treaty country, the payment year and the date of your request.\n- For POR-1, follow the branch’s instructions for resident individuals. Attach the Serbian Interior Ministry’s proof of registered residence showing the registration date and proof of payment of the Serbian administrative fee. Check the current amount and payment details. If FURS requires section 7 to be certified, give the branch the bilingual KIDO 12 and request certification on that form.",
        "sl": "## Kako dokažeš rezidentstvo?\n\n- V točki 7 obrazca KIDO 12 rezidentstvo v času prejema dohodka potrdi pristojni tuji davčni organ. Pripravi datume izplačil in zaprosi za potrditev, ki jih zajema.\n- Če imaš ločeno davčno potrdilo, pri FURS-u preveri, ali ga za tvoja izplačila sprejme namesto potrditve točke 7. Potrdilo o prijavljenem prebivališču je lahko priloga k zahtevi za davčno potrdilo in samo po sebi ne dokazuje davčnega rezidentstva za KIDO 12.\n\n## Če si davčni rezident Srbije\n\n- Podpisano zahtevo vloži pri pristojni izpostavi srbske davčne uprave glede na prebivališče ali bivališče. Oddaš jo lahko v vložišču, po pošti ali na objavljeni naslov za elektronske vloge. Navedi osebne podatke, naslov, Slovenijo kot državo za uporabo sporazuma, leto izplačila in datum vloge.\n- Po navodilih izpostave domača fizična oseba za POR-1 priloži potrdilo srbskega notranjega ministrstva o prebivališču z datumom prijave in dokazilo o plačilu srbske upravne takse. Preveri veljavni znesek in podatke za plačilo. Če FURS zahteva potrditev točke 7, izpostavi predloži dvojezični KIDO 12 in zaprosi za potrditev na tem obrazcu."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "72ed5286-db56-5a1e-a880-19e1c715e87d",
      "vrstni_red": 3,
      "naziv": {
        "sr": "Prikupi podatke o isplatama i porezu",
        "en": "Collect payment and tax records",
        "sl": "Zberi podatke o izplačilih in davku"
      },
      "opis": {
        "sr": "## Studentski rad\n\n- Zatraži od svog studentskog servisa specifikaciju po isplatama za godinu za koju tražiš povrat. Trebaju ti podaci o isplatiocu, datumi isplata, iznosi prihoda i odbijene akontacije.\n- Ako si radio preko e-Študentskog Servisa, zatraži dokumenta preko kontakta na njihovoj stranici za KIDO 12. Nakon uplate na račun servis ti na zahtev šalje pripremljeni obrazac i specifikaciju mejlom.\n- Od škole ili fakulteta zatraži potvrdu o statusu za period isplata. Ako pravo zasnivaš na izuzetku od starosnog uslova, pripremi i dokaz o prvom upisu.\n\n## Mejl koji možeš poslati servisu\n\n- Zameni datume i ime u uglastim zagradama. Pošalji poruku svom studentskom servisu.\n- Zadeva: Prošnja za KIDO 12 in specifikacijo izplačil\n- Pozdravljeni, prosim, da mi za zahtevek KIDO 12 pošljete pripravljen obrazec in specifikacijo izplačil za obdobje od [datum] do [datum], z datumi izplačil, zneski dohodka in odtegnjeno akontacijo dohodnine. Hvala in lep pozdrav, [ime in priimek]\n\n## Zarada ili druga isplata\n\n- Od isplatioca zatraži obračun ili potvrdu sa iznosom prihoda i porezom koji je odbijen i plaćen. Pripremi dodatne dokaze koji potkrepljuju član sporazuma na koji se pozivaš, na primer ugovor o radu ako je bitan za taj slučaj.\n\n## Jedna ili više isplata\n\n- Opšte uputstvo KIDO 12 traži poseban zahtev za svaku isplatu. FURS za studentski rad dopušta da u jednom zahtevu obuhvatiš više isplata uz njihovu specifikaciju. Ako imaš više servisa ili godina, prikupi podatke razvrstane po isplatiocu i godini i proveri sa FURS-om kako da ih priložiš.",
        "_meta": {
          "slug": "collect-payment-records",
          "summary": {
            "sr": "Zatraži datume, iznose i potvrdu o porezu od isplatioca ili studentskog servisa.",
            "en": "Ask the payer or student employment service for dates, amounts and evidence of tax.",
            "sl": "Plačnika ali študentski servis prosi za datume, zneske in dokazilo o davku."
          },
          "required": true,
          "sources": [
            {
              "title": "FURS – Sem tuj študent in opravljam študentsko delo v Sloveniji",
              "url": "https://www.fu.gov.si/zivljenjski_dogodki_prebivalci/sem_tuj_student_in_opravljam_studentsko_delo_v_sloveniji/"
            },
            {
              "title": "eDavki – Navodila za KIDO 12",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/kido_12.n.sl.pdf"
            },
            {
              "title": "e-Študentski Servis – Kaj je obrazec KIDO 12 in kje ga dobim?",
              "url": "https://www.studentski-servis.com/studenti/pomembne-informacije/za-tuje-studente/kaj-je-obrazec-kido-12-kje-ga-dobim"
            },
            {
              "title": "PISRS – ZDavP-2, 262. člen",
              "url": "https://pisrs.si/api/datoteke/integracije/358731846#page=160"
            }
          ],
          "documents": [
            {
              "slug": "kido-payment-tax-statement",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži specifikaciju ako zahtev obuhvata više studentskih isplata. Za pojedinačne isplate pripremi obračun i priloži ga ako je potreban kao dokaz.",
                "en": "Attach an itemized statement if the claim covers several student payments. Prepare a statement for individual payments and attach it if needed as evidence.",
                "sl": "Priloži specifikacijo, če zahtevek obsega več študentskih izplačil. Za posamezna izplačila pripravi obračun in ga priloži, če ga potrebuješ kot dokazilo."
              }
            },
            {
              "slug": "study-admission",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ako tražiš studentsku olakšicu, priloži dokaz o statusu za period isplate. Ako koristiš izuzetak od starosnog uslova, pripremi i dokaz o prvom upisu.",
                "en": "If you claim student relief, attach proof of status for the payment period. If you rely on an exception to the age condition, also prepare proof of first enrollment.",
                "sl": "Če uveljavljaš študentsko olajšavo, priloži dokazilo o statusu za obdobje izplačila. Če uveljavljaš izjemo od starostnega pogoja, pripravi tudi dokazilo o prvem vpisu."
              }
            },
            {
              "slug": "employment-contract",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako ugovor potkrepljuje osnov povrata za redovno zaposlenje ili ako ga FURS traži.",
                "en": "Attach it if the contract supports the refund claim for employment or FURS asks for it.",
                "sl": "Priloži, če pogodba dokazuje podlago za vračilo pri zaposlitvi ali če jo zahteva FURS."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Studentski rad",
                "markdown": "- Zatraži od svog studentskog servisa specifikaciju po isplatama za godinu za koju tražiš povrat. Trebaju ti podaci o isplatiocu, datumi isplata, iznosi prihoda i odbijene akontacije.\n- Ako si radio preko e-Študentskog Servisa, zatraži dokumenta preko kontakta na njihovoj stranici za KIDO 12. Nakon uplate na račun servis ti na zahtev šalje pripremljeni obrazac i specifikaciju mejlom.\n- Od škole ili fakulteta zatraži potvrdu o statusu za period isplata. Ako pravo zasnivaš na izuzetku od starosnog uslova, pripremi i dokaz o prvom upisu.",
                "type": "actions",
                "items": [
                  "Zatraži od svog studentskog servisa specifikaciju po isplatama za godinu za koju tražiš povrat. Trebaju ti podaci o isplatiocu, datumi isplata, iznosi prihoda i odbijene akontacije.",
                  "Ako si radio preko e-Študentskog Servisa, zatraži dokumenta preko kontakta na njihovoj stranici za KIDO 12. Nakon uplate na račun servis ti na zahtev šalje pripremljeni obrazac i specifikaciju mejlom.",
                  "Od škole ili fakulteta zatraži potvrdu o statusu za period isplata. Ako pravo zasnivaš na izuzetku od starosnog uslova, pripremi i dokaz o prvom upisu."
                ]
              },
              {
                "title": "Mejl koji možeš poslati servisu",
                "markdown": "- Zameni datume i ime u uglastim zagradama. Pošalji poruku svom studentskom servisu.\n- Zadeva: Prošnja za KIDO 12 in specifikacijo izplačil\n- Pozdravljeni, prosim, da mi za zahtevek KIDO 12 pošljete pripravljen obrazec in specifikacijo izplačil za obdobje od [datum] do [datum], z datumi izplačil, zneski dohodka in odtegnjeno akontacijo dohodnine. Hvala in lep pozdrav, [ime in priimek]",
                "type": "actions",
                "items": [
                  "Zameni datume i ime u uglastim zagradama. Pošalji poruku svom studentskom servisu.",
                  "Zadeva: Prošnja za KIDO 12 in specifikacijo izplačil",
                  "Pozdravljeni, prosim, da mi za zahtevek KIDO 12 pošljete pripravljen obrazec in specifikacijo izplačil za obdobje od [datum] do [datum], z datumi izplačil, zneski dohodka in odtegnjeno akontacijo dohodnine. Hvala in lep pozdrav, [ime in priimek]"
                ]
              },
              {
                "title": "Zarada ili druga isplata",
                "markdown": "- Od isplatioca zatraži obračun ili potvrdu sa iznosom prihoda i porezom koji je odbijen i plaćen. Pripremi dodatne dokaze koji potkrepljuju član sporazuma na koji se pozivaš, na primer ugovor o radu ako je bitan za taj slučaj.",
                "type": "actions",
                "items": [
                  "Od isplatioca zatraži obračun ili potvrdu sa iznosom prihoda i porezom koji je odbijen i plaćen. Pripremi dodatne dokaze koji potkrepljuju član sporazuma na koji se pozivaš, na primer ugovor o radu ako je bitan za taj slučaj."
                ]
              },
              {
                "title": "Jedna ili više isplata",
                "markdown": "- Opšte uputstvo KIDO 12 traži poseban zahtev za svaku isplatu. FURS za studentski rad dopušta da u jednom zahtevu obuhvatiš više isplata uz njihovu specifikaciju. Ako imaš više servisa ili godina, prikupi podatke razvrstane po isplatiocu i godini i proveri sa FURS-om kako da ih priložiš.",
                "type": "warning",
                "items": [
                  "Opšte uputstvo KIDO 12 traži poseban zahtev za svaku isplatu. FURS za studentski rad dopušta da u jednom zahtevu obuhvatiš više isplata uz njihovu specifikaciju. Ako imaš više servisa ili godina, prikupi podatke razvrstane po isplatiocu i godini i proveri sa FURS-om kako da ih priložiš."
                ]
              }
            ],
            "en": [
              {
                "title": "Student work",
                "markdown": "- Ask your student employment service for an itemized statement for the year you are claiming. You need the payer’s details, payment dates, income amounts and tax withheld.\n- If you worked through e-Študentski Servis, request the documents using the contact on its KIDO 12 page. After the payment reaches your account, the service will email you the prepared form and statement on request.\n- Ask your school or university for proof of student status covering the payment period. If you rely on an exception to the age condition, prepare evidence of your first enrollment as well.",
                "type": "actions",
                "items": [
                  "Ask your student employment service for an itemized statement for the year you are claiming. You need the payer’s details, payment dates, income amounts and tax withheld.",
                  "If you worked through e-Študentski Servis, request the documents using the contact on its KIDO 12 page. After the payment reaches your account, the service will email you the prepared form and statement on request.",
                  "Ask your school or university for proof of student status covering the payment period. If you rely on an exception to the age condition, prepare evidence of your first enrollment as well."
                ]
              },
              {
                "title": "Email template for your student employment service",
                "markdown": "- Replace the dates and name in square brackets. Send the message to your student employment service.\n- Zadeva: Prošnja za KIDO 12 in specifikacijo izplačil\n- Pozdravljeni, prosim, da mi za zahtevek KIDO 12 pošljete pripravljen obrazec in specifikacijo izplačil za obdobje od [datum] do [datum], z datumi izplačil, zneski dohodka in odtegnjeno akontacijo dohodnine. Hvala in lep pozdrav, [ime in priimek]",
                "type": "actions",
                "items": [
                  "Replace the dates and name in square brackets. Send the message to your student employment service.",
                  "Zadeva: Prošnja za KIDO 12 in specifikacijo izplačil",
                  "Pozdravljeni, prosim, da mi za zahtevek KIDO 12 pošljete pripravljen obrazec in specifikacijo izplačil za obdobje od [datum] do [datum], z datumi izplačil, zneski dohodka in odtegnjeno akontacijo dohodnine. Hvala in lep pozdrav, [ime in priimek]"
                ]
              },
              {
                "title": "Salary or another payment",
                "markdown": "- Ask the payer for a statement or payslip showing the income and tax withheld and paid. Prepare evidence supporting the treaty article you rely on, such as an employment contract if relevant to your case.",
                "type": "actions",
                "items": [
                  "Ask the payer for a statement or payslip showing the income and tax withheld and paid. Prepare evidence supporting the treaty article you rely on, such as an employment contract if relevant to your case."
                ]
              },
              {
                "title": "One or more payments",
                "markdown": "- The general KIDO 12 instructions require a separate claim for each payment. FURS allows one student-work claim to cover several payments if you attach an itemized statement. If you have several services or years, separate the records by payer and year and check with FURS how to submit them.",
                "type": "warning",
                "items": [
                  "The general KIDO 12 instructions require a separate claim for each payment. FURS allows one student-work claim to cover several payments if you attach an itemized statement. If you have several services or years, separate the records by payer and year and check with FURS how to submit them."
                ]
              }
            ],
            "sl": [
              {
                "title": "Študentsko delo",
                "markdown": "- Svoj študentski servis prosi za specifikacijo posameznih izplačil za leto, za katero zahtevaš vračilo. Potrebuješ podatke o plačniku, datume izplačil, zneske dohodkov in odtegnjene akontacije.\n- Če si delal prek e-Študentskega Servisa, zaprosi za dokumente prek kontakta na njihovi strani za KIDO 12. Po nakazilu na račun ti servis na zahtevo po e-pošti pošlje pripravljen obrazec in specifikacijo.\n- Šolo ali fakulteto prosi za potrdilo o statusu za obdobje izplačil. Če uveljavljaš izjemo od starostnega pogoja, pripravi tudi dokazilo o prvem vpisu.",
                "type": "actions",
                "items": [
                  "Svoj študentski servis prosi za specifikacijo posameznih izplačil za leto, za katero zahtevaš vračilo. Potrebuješ podatke o plačniku, datume izplačil, zneske dohodkov in odtegnjene akontacije.",
                  "Če si delal prek e-Študentskega Servisa, zaprosi za dokumente prek kontakta na njihovi strani za KIDO 12. Po nakazilu na račun ti servis na zahtevo po e-pošti pošlje pripravljen obrazec in specifikacijo.",
                  "Šolo ali fakulteto prosi za potrdilo o statusu za obdobje izplačil. Če uveljavljaš izjemo od starostnega pogoja, pripravi tudi dokazilo o prvem vpisu."
                ]
              },
              {
                "title": "Predloga e-pošte za študentski servis",
                "markdown": "- Zamenjaj datume in ime v oglatih oklepajih. Sporočilo pošlji svojemu študentskemu servisu.\n- Zadeva: Prošnja za KIDO 12 in specifikacijo izplačil\n- Pozdravljeni, prosim, da mi za zahtevek KIDO 12 pošljete pripravljen obrazec in specifikacijo izplačil za obdobje od [datum] do [datum], z datumi izplačil, zneski dohodka in odtegnjeno akontacijo dohodnine. Hvala in lep pozdrav, [ime in priimek]",
                "type": "actions",
                "items": [
                  "Zamenjaj datume in ime v oglatih oklepajih. Sporočilo pošlji svojemu študentskemu servisu.",
                  "Zadeva: Prošnja za KIDO 12 in specifikacijo izplačil",
                  "Pozdravljeni, prosim, da mi za zahtevek KIDO 12 pošljete pripravljen obrazec in specifikacijo izplačil za obdobje od [datum] do [datum], z datumi izplačil, zneski dohodka in odtegnjeno akontacijo dohodnine. Hvala in lep pozdrav, [ime in priimek]"
                ]
              },
              {
                "title": "Plača ali drugo izplačilo",
                "markdown": "- Plačnika prosi za obračun ali potrdilo z zneskom dohodka ter odtegnjenim in plačanim davkom. Pripravi dodatna dokazila za člen sporazuma, na katerega se sklicuješ, na primer pogodbo o zaposlitvi, če je pomembna za tvoj primer.",
                "type": "actions",
                "items": [
                  "Plačnika prosi za obračun ali potrdilo z zneskom dohodka ter odtegnjenim in plačanim davkom. Pripravi dodatna dokazila za člen sporazuma, na katerega se sklicuješ, na primer pogodbo o zaposlitvi, če je pomembna za tvoj primer."
                ]
              },
              {
                "title": "Eno ali več izplačil",
                "markdown": "- Splošna navodila za KIDO 12 zahtevajo ločen zahtevek za vsako izplačilo. FURS pri študentskem delu dopušča en zahtevek za več izplačil, če priložiš njihovo specifikacijo. Če imaš več servisov ali let, zberi podatke po plačniku in letu ter pri FURS-u preveri, kako jih priložiti.",
                "type": "warning",
                "items": [
                  "Splošna navodila za KIDO 12 zahtevajo ločen zahtevek za vsako izplačilo. FURS pri študentskem delu dopušča en zahtevek za več izplačil, če priložiš njihovo specifikacijo. Če imaš več servisov ali let, zberi podatke po plačniku in letu ter pri FURS-u preveri, kako jih priložiti."
                ]
              }
            ]
          }
        },
        "en": "## Student work\n\n- Ask your student employment service for an itemized statement for the year you are claiming. You need the payer’s details, payment dates, income amounts and tax withheld.\n- If you worked through e-Študentski Servis, request the documents using the contact on its KIDO 12 page. After the payment reaches your account, the service will email you the prepared form and statement on request.\n- Ask your school or university for proof of student status covering the payment period. If you rely on an exception to the age condition, prepare evidence of your first enrollment as well.\n\n## Email template for your student employment service\n\n- Replace the dates and name in square brackets. Send the message to your student employment service.\n- Zadeva: Prošnja za KIDO 12 in specifikacijo izplačil\n- Pozdravljeni, prosim, da mi za zahtevek KIDO 12 pošljete pripravljen obrazec in specifikacijo izplačil za obdobje od [datum] do [datum], z datumi izplačil, zneski dohodka in odtegnjeno akontacijo dohodnine. Hvala in lep pozdrav, [ime in priimek]\n\n## Salary or another payment\n\n- Ask the payer for a statement or payslip showing the income and tax withheld and paid. Prepare evidence supporting the treaty article you rely on, such as an employment contract if relevant to your case.\n\n## One or more payments\n\n- The general KIDO 12 instructions require a separate claim for each payment. FURS allows one student-work claim to cover several payments if you attach an itemized statement. If you have several services or years, separate the records by payer and year and check with FURS how to submit them.",
        "sl": "## Študentsko delo\n\n- Svoj študentski servis prosi za specifikacijo posameznih izplačil za leto, za katero zahtevaš vračilo. Potrebuješ podatke o plačniku, datume izplačil, zneske dohodkov in odtegnjene akontacije.\n- Če si delal prek e-Študentskega Servisa, zaprosi za dokumente prek kontakta na njihovi strani za KIDO 12. Po nakazilu na račun ti servis na zahtevo po e-pošti pošlje pripravljen obrazec in specifikacijo.\n- Šolo ali fakulteto prosi za potrdilo o statusu za obdobje izplačil. Če uveljavljaš izjemo od starostnega pogoja, pripravi tudi dokazilo o prvem vpisu.\n\n## Predloga e-pošte za študentski servis\n\n- Zamenjaj datume in ime v oglatih oklepajih. Sporočilo pošlji svojemu študentskemu servisu.\n- Zadeva: Prošnja za KIDO 12 in specifikacijo izplačil\n- Pozdravljeni, prosim, da mi za zahtevek KIDO 12 pošljete pripravljen obrazec in specifikacijo izplačil za obdobje od [datum] do [datum], z datumi izplačil, zneski dohodka in odtegnjeno akontacijo dohodnine. Hvala in lep pozdrav, [ime in priimek]\n\n## Plača ali drugo izplačilo\n\n- Plačnika prosi za obračun ali potrdilo z zneskom dohodka ter odtegnjenim in plačanim davkom. Pripravi dodatna dokazila za člen sporazuma, na katerega se sklicuješ, na primer pogodbo o zaposlitvi, če je pomembna za tvoj primer.\n\n## Eno ali več izplačil\n\n- Splošna navodila za KIDO 12 zahtevajo ločen zahtevek za vsako izplačilo. FURS pri študentskem delu dopušča en zahtevek za več izplačil, če priložiš njihovo specifikacijo. Če imaš več servisov ali let, zberi podatke po plačniku in letu ter pri FURS-u preveri, kako jih priložiti."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "a29f9eb3-412c-562e-8d56-39707bf7987b",
      "vrstni_red": 4,
      "naziv": {
        "sr": "Popuni obrazac KIDO 12",
        "en": "Complete the KIDO 12 form",
        "sl": "Izpolni obrazec KIDO 12"
      },
      "opis": {
        "sr": "## 1. Mednarodna pogodba\n\n- Upiši državu poreskog rezidentstva, član i stav sporazuma koji daju pravo na olakšicu. Ako verzija obrasca prikazuje izbor, označi oslobođenje ili upiši primenljivu nižu stopu.\n\n## 2. Podatki o prejemniku dohodka\n\n- Pod Ime in priimek/firma upiši ime i prezime. U Podatki o prebivališču unesi mesto, ulicu, kućni broj i poštu. U Telefon upiši kontakt, a u Državljanstvo svoju državu državljanstva.\n- Država rezidentstva prejemnika označava poresko rezidentstvo u vreme isplate. Za Davčna številka uputstvo dopušta poreski ili drugi identifikacioni broj i navodi da ovaj podatak na papirnom obrascu nije obavezan.\n- Polja Sedež i Kraj dejanskega upravljanja namenjena su pravnim licima. Kod Poslovna enota v Republiki Sloveniji označi Ne ako se to na tebe ne odnosi. Naziv, Sedež/kraj, Telefon i Opis dejavnosti te jedinice popunjavaju se samo uz Da.\n\n## 3. Podatki o plačniku dohodka\n\n- Iz specifikacije ili obračuna prepiši Naziv in pravno-organizacijska oblika, Naslov, Telefon i Davčna številka isplatioca. Kod studentskog rada koristi podatke servisa koji je isplatio prihod.\n- Kod Poslovna enota v Republiki Sloveniji označi Da samo ako je isplatilac slovenačka poslovna jedinica nerezidenta. Tada iz podataka isplatioca popuni Naziv, Opis dejavnosti, Sedež/kraj, Telefon i Davčna številka jedinice. U suprotnom označi Ne.\n\n## 4. Podatki o dohodku\n\n- Vrsta dohodka — opiši prihod dovoljno precizno za primenu sporazuma, na primer študentsko delo.\n- Datum plačila — prepiši stvarni datum isplate iz specifikacije ili obračuna.\n- Znesek dohodka — unesi iznos prihoda iz obračuna. Iznose unesi u EUR na dve decimale.\n- Znesek odtegnjenega davka — upiši iznos poreza koji je isplatilac već odbio i uplatio.\n- Znesek davka po pogodbi — upiši porez koji za tu isplatu proizlazi iz sporazuma i primenljive olakšice.\n- Znesek zahtevanega vračila — upiši razliku između plaćenog poreza i poreza po sporazumu.\n- Primer iz Srbije — ako si poreski rezident Srbije i ispunjavaš uslove iz člana 20, stav 2 za studentski rad, u tački 1 navedi Srbiju i tu odredbu. Ako je servis na jednoj isplati odbio i platio 50,00 EUR, a olakšica pokriva celu isplatu tako da po sporazumu duguješ 0,00 EUR, tražiš 50,00 EUR. Iznosi su ilustrativni.\n\n## 5. Drugo\n\n- Navedi dodatno objašnjenje ako pomaže obradi, na primer da uz studentski zahtev prilažeš specifikaciju više isplata.\n\n## 6. Izjavljam\n\n- Proveri izjave o stvarnom primaocu prihoda, pravu na olakšicu i tačnosti podataka. U V/Na upiši mesto, u dne datum, a zahtev potpisuješ ti ili punomoćnik.\n\n## 7. Potrdilo pristojnega organa\n\n- Ovu rubriku prepusti nadležnom organu države rezidentstva. Organ potvrđuje državu rezidentstva u vreme isplate prema odredbi o rezidentstvu, upisuje mesto i datum, pečatira i potpisuje. Član i stav o rezidentstvu u ovoj rubrici imaju drugu svrhu od osnova olakšice iz tačke 1.\n\n## 8. Podatki o pooblaščencu\n\n- Ako te zastupa punomoćnik, upiši njegovo Ime in priimek, Naslov i Telefon i uz zahtev priloži Pooblastilo. Polje označeno Izpolni davčni organ ostavi FURS-u.\n\n## 9. Podatki o bančnem računu\n\n- Upiši broj računa i naziv banke za uplatu povrata. Prepiši podatke iz svoje banke i proveri svaku cifru.",
        "_meta": {
          "slug": "fill-kido-12",
          "summary": {
            "sr": "Upiši pravni osnov, podatke o isplati i iznos povrata, pa proveri potpise i račun.",
            "en": "Enter the legal basis, payment details and refund amount, then check signatures and the bank account.",
            "sl": "Vpiši pravno podlago, podatke o izplačilu in znesek vračila ter preveri podpise in račun."
          },
          "required": true,
          "sources": [
            {
              "title": "eDavki – Obrazec KIDO 12",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/kido_12.i.sl.pdf"
            },
            {
              "title": "eDavki – Dvojezični obrazec KIDO 12",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/kido_12.i.en.pdf"
            },
            {
              "title": "eDavki – Navodila za KIDO 12",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/kido_12.n.sl.pdf"
            },
            {
              "title": "Ministrstvo za finance – Konvencija s Srbijo in MLI, 15. in 20. člen",
              "url": "https://www.gov.si/assets/ministrstva/MF/Davcni-direktorat/KIDO/ZB_MLI_KIDO_SLO_-_SRB_slov.pdf"
            }
          ],
          "documents": [
            {
              "slug": "kido-12-form",
              "roles": [
                "potreban",
                "za_preuzimanje"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "kido-12-power-of-attorney",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako zahtev podnosi punomoćnik.",
                "en": "Attach it if a representative submits the claim.",
                "sl": "Priloži, če zahtevek vloži pooblaščenec."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "1. Mednarodna pogodba",
                "markdown": "- Upiši državu poreskog rezidentstva, član i stav sporazuma koji daju pravo na olakšicu. Ako verzija obrasca prikazuje izbor, označi oslobođenje ili upiši primenljivu nižu stopu.",
                "type": "actions",
                "items": [
                  "Upiši državu poreskog rezidentstva, član i stav sporazuma koji daju pravo na olakšicu. Ako verzija obrasca prikazuje izbor, označi oslobođenje ili upiši primenljivu nižu stopu."
                ]
              },
              {
                "title": "2. Podatki o prejemniku dohodka",
                "markdown": "- Pod Ime in priimek/firma upiši ime i prezime. U Podatki o prebivališču unesi mesto, ulicu, kućni broj i poštu. U Telefon upiši kontakt, a u Državljanstvo svoju državu državljanstva.\n- Država rezidentstva prejemnika označava poresko rezidentstvo u vreme isplate. Za Davčna številka uputstvo dopušta poreski ili drugi identifikacioni broj i navodi da ovaj podatak na papirnom obrascu nije obavezan.\n- Polja Sedež i Kraj dejanskega upravljanja namenjena su pravnim licima. Kod Poslovna enota v Republiki Sloveniji označi Ne ako se to na tebe ne odnosi. Naziv, Sedež/kraj, Telefon i Opis dejavnosti te jedinice popunjavaju se samo uz Da.",
                "type": "actions",
                "items": [
                  "Pod Ime in priimek/firma upiši ime i prezime. U Podatki o prebivališču unesi mesto, ulicu, kućni broj i poštu. U Telefon upiši kontakt, a u Državljanstvo svoju državu državljanstva.",
                  "Država rezidentstva prejemnika označava poresko rezidentstvo u vreme isplate. Za Davčna številka uputstvo dopušta poreski ili drugi identifikacioni broj i navodi da ovaj podatak na papirnom obrascu nije obavezan.",
                  "Polja Sedež i Kraj dejanskega upravljanja namenjena su pravnim licima. Kod Poslovna enota v Republiki Sloveniji označi Ne ako se to na tebe ne odnosi. Naziv, Sedež/kraj, Telefon i Opis dejavnosti te jedinice popunjavaju se samo uz Da."
                ]
              },
              {
                "title": "3. Podatki o plačniku dohodka",
                "markdown": "- Iz specifikacije ili obračuna prepiši Naziv in pravno-organizacijska oblika, Naslov, Telefon i Davčna številka isplatioca. Kod studentskog rada koristi podatke servisa koji je isplatio prihod.\n- Kod Poslovna enota v Republiki Sloveniji označi Da samo ako je isplatilac slovenačka poslovna jedinica nerezidenta. Tada iz podataka isplatioca popuni Naziv, Opis dejavnosti, Sedež/kraj, Telefon i Davčna številka jedinice. U suprotnom označi Ne.",
                "type": "actions",
                "items": [
                  "Iz specifikacije ili obračuna prepiši Naziv in pravno-organizacijska oblika, Naslov, Telefon i Davčna številka isplatioca. Kod studentskog rada koristi podatke servisa koji je isplatio prihod.",
                  "Kod Poslovna enota v Republiki Sloveniji označi Da samo ako je isplatilac slovenačka poslovna jedinica nerezidenta. Tada iz podataka isplatioca popuni Naziv, Opis dejavnosti, Sedež/kraj, Telefon i Davčna številka jedinice. U suprotnom označi Ne."
                ]
              },
              {
                "title": "4. Podatki o dohodku",
                "markdown": "- Vrsta dohodka — opiši prihod dovoljno precizno za primenu sporazuma, na primer študentsko delo.\n- Datum plačila — prepiši stvarni datum isplate iz specifikacije ili obračuna.\n- Znesek dohodka — unesi iznos prihoda iz obračuna. Iznose unesi u EUR na dve decimale.\n- Znesek odtegnjenega davka — upiši iznos poreza koji je isplatilac već odbio i uplatio.\n- Znesek davka po pogodbi — upiši porez koji za tu isplatu proizlazi iz sporazuma i primenljive olakšice.\n- Znesek zahtevanega vračila — upiši razliku između plaćenog poreza i poreza po sporazumu.\n- Primer iz Srbije — ako si poreski rezident Srbije i ispunjavaš uslove iz člana 20, stav 2 za studentski rad, u tački 1 navedi Srbiju i tu odredbu. Ako je servis na jednoj isplati odbio i platio 50,00 EUR, a olakšica pokriva celu isplatu tako da po sporazumu duguješ 0,00 EUR, tražiš 50,00 EUR. Iznosi su ilustrativni.",
                "type": "actions",
                "items": [
                  "Vrsta dohodka — opiši prihod dovoljno precizno za primenu sporazuma, na primer študentsko delo.",
                  "Datum plačila — prepiši stvarni datum isplate iz specifikacije ili obračuna.",
                  "Znesek dohodka — unesi iznos prihoda iz obračuna. Iznose unesi u EUR na dve decimale.",
                  "Znesek odtegnjenega davka — upiši iznos poreza koji je isplatilac već odbio i uplatio.",
                  "Znesek davka po pogodbi — upiši porez koji za tu isplatu proizlazi iz sporazuma i primenljive olakšice.",
                  "Znesek zahtevanega vračila — upiši razliku između plaćenog poreza i poreza po sporazumu.",
                  "Primer iz Srbije — ako si poreski rezident Srbije i ispunjavaš uslove iz člana 20, stav 2 za studentski rad, u tački 1 navedi Srbiju i tu odredbu. Ako je servis na jednoj isplati odbio i platio 50,00 EUR, a olakšica pokriva celu isplatu tako da po sporazumu duguješ 0,00 EUR, tražiš 50,00 EUR. Iznosi su ilustrativni."
                ]
              },
              {
                "title": "5. Drugo",
                "markdown": "- Navedi dodatno objašnjenje ako pomaže obradi, na primer da uz studentski zahtev prilažeš specifikaciju više isplata.",
                "type": "actions",
                "items": [
                  "Navedi dodatno objašnjenje ako pomaže obradi, na primer da uz studentski zahtev prilažeš specifikaciju više isplata."
                ]
              },
              {
                "title": "6. Izjavljam",
                "markdown": "- Proveri izjave o stvarnom primaocu prihoda, pravu na olakšicu i tačnosti podataka. U V/Na upiši mesto, u dne datum, a zahtev potpisuješ ti ili punomoćnik.",
                "type": "actions",
                "items": [
                  "Proveri izjave o stvarnom primaocu prihoda, pravu na olakšicu i tačnosti podataka. U V/Na upiši mesto, u dne datum, a zahtev potpisuješ ti ili punomoćnik."
                ]
              },
              {
                "title": "7. Potrdilo pristojnega organa",
                "markdown": "- Ovu rubriku prepusti nadležnom organu države rezidentstva. Organ potvrđuje državu rezidentstva u vreme isplate prema odredbi o rezidentstvu, upisuje mesto i datum, pečatira i potpisuje. Član i stav o rezidentstvu u ovoj rubrici imaju drugu svrhu od osnova olakšice iz tačke 1.",
                "type": "actions",
                "items": [
                  "Ovu rubriku prepusti nadležnom organu države rezidentstva. Organ potvrđuje državu rezidentstva u vreme isplate prema odredbi o rezidentstvu, upisuje mesto i datum, pečatira i potpisuje. Član i stav o rezidentstvu u ovoj rubrici imaju drugu svrhu od osnova olakšice iz tačke 1."
                ]
              },
              {
                "title": "8. Podatki o pooblaščencu",
                "markdown": "- Ako te zastupa punomoćnik, upiši njegovo Ime in priimek, Naslov i Telefon i uz zahtev priloži Pooblastilo. Polje označeno Izpolni davčni organ ostavi FURS-u.",
                "type": "actions",
                "items": [
                  "Ako te zastupa punomoćnik, upiši njegovo Ime in priimek, Naslov i Telefon i uz zahtev priloži Pooblastilo. Polje označeno Izpolni davčni organ ostavi FURS-u."
                ]
              },
              {
                "title": "9. Podatki o bančnem računu",
                "markdown": "- Upiši broj računa i naziv banke za uplatu povrata. Prepiši podatke iz svoje banke i proveri svaku cifru.",
                "type": "actions",
                "items": [
                  "Upiši broj računa i naziv banke za uplatu povrata. Prepiši podatke iz svoje banke i proveri svaku cifru."
                ]
              }
            ],
            "en": [
              {
                "title": "1. Mednarodna pogodba",
                "markdown": "- Enter your country of tax residence and the treaty article and paragraph granting relief. If your version shows this option, select exemption or enter the applicable lower rate.",
                "type": "actions",
                "items": [
                  "Enter your country of tax residence and the treaty article and paragraph granting relief. If your version shows this option, select exemption or enter the applicable lower rate."
                ]
              },
              {
                "title": "2. Podatki o prejemniku dohodka",
                "markdown": "- Enter your full name in Ime in priimek/firma. Under Podatki o prebivališču, enter your town, street, house number and postal details. Enter your contact number in Telefon and your country of citizenship in Državljanstvo.\n- Država rezidentstva prejemnika means your country of tax residence at the time of payment. The instructions allow a tax or other identification number in Davčna številka and say it is optional on the paper form.\n- Sedež and Kraj dejanskega upravljanja apply to entities. Select Ne under Poslovna enota v Republiki Sloveniji if this does not apply to you. Complete the establishment’s Naziv, Sedež/kraj, Telefon and Opis dejavnosti only if you select Da.",
                "type": "actions",
                "items": [
                  "Enter your full name in Ime in priimek/firma. Under Podatki o prebivališču, enter your town, street, house number and postal details. Enter your contact number in Telefon and your country of citizenship in Državljanstvo.",
                  "Država rezidentstva prejemnika means your country of tax residence at the time of payment. The instructions allow a tax or other identification number in Davčna številka and say it is optional on the paper form.",
                  "Sedež and Kraj dejanskega upravljanja apply to entities. Select Ne under Poslovna enota v Republiki Sloveniji if this does not apply to you. Complete the establishment’s Naziv, Sedež/kraj, Telefon and Opis dejavnosti only if you select Da."
                ]
              },
              {
                "title": "3. Podatki o plačniku dohodka",
                "markdown": "- Use the payment statement to enter the payer’s Naziv in pravno-organizacijska oblika, Naslov, Telefon and Davčna številka. For student work, use the details of the service that paid the income.\n- Select Da under Poslovna enota v Republiki Sloveniji only if the payer is a Slovenian permanent establishment of a non-resident. Use the payer’s records for the establishment’s Naziv, Opis dejavnosti, Sedež/kraj, Telefon and Davčna številka. Otherwise select Ne.",
                "type": "actions",
                "items": [
                  "Use the payment statement to enter the payer’s Naziv in pravno-organizacijska oblika, Naslov, Telefon and Davčna številka. For student work, use the details of the service that paid the income.",
                  "Select Da under Poslovna enota v Republiki Sloveniji only if the payer is a Slovenian permanent establishment of a non-resident. Use the payer’s records for the establishment’s Naziv, Opis dejavnosti, Sedež/kraj, Telefon and Davčna številka. Otherwise select Ne."
                ]
              },
              {
                "title": "4. Podatki o dohodku",
                "markdown": "- Vrsta dohodka — describe the income precisely enough to apply the treaty, for example študentsko delo (student work).\n- Datum plačila — copy the actual payment date from your statement or payslip.\n- Znesek dohodka — enter the income amount shown on the statement. Use EUR to two decimal places.\n- Znesek odtegnjenega davka — enter the tax the payer has already withheld and paid.\n- Znesek davka po pogodbi — enter the tax due for this payment under the treaty and applicable relief.\n- Znesek zahtevanega vračila — enter the difference between the tax paid and the tax due under the treaty.\n- Example for Serbia — if you are a Serbian tax resident and qualify for student-work relief under Article 20(2), enter Serbia and that provision in section 1. If the service withheld and paid EUR 50.00 on one payment and the allowance covers that payment in full so the treaty tax is EUR 0.00, claim EUR 50.00. The amounts are illustrative.",
                "type": "actions",
                "items": [
                  "Vrsta dohodka — describe the income precisely enough to apply the treaty, for example študentsko delo (student work).",
                  "Datum plačila — copy the actual payment date from your statement or payslip.",
                  "Znesek dohodka — enter the income amount shown on the statement. Use EUR to two decimal places.",
                  "Znesek odtegnjenega davka — enter the tax the payer has already withheld and paid.",
                  "Znesek davka po pogodbi — enter the tax due for this payment under the treaty and applicable relief.",
                  "Znesek zahtevanega vračila — enter the difference between the tax paid and the tax due under the treaty.",
                  "Example for Serbia — if you are a Serbian tax resident and qualify for student-work relief under Article 20(2), enter Serbia and that provision in section 1. If the service withheld and paid EUR 50.00 on one payment and the allowance covers that payment in full so the treaty tax is EUR 0.00, claim EUR 50.00. The amounts are illustrative."
                ]
              },
              {
                "title": "5. Drugo",
                "markdown": "- Add an explanation if it helps, for example that your student claim includes an itemized statement for multiple payments.",
                "type": "actions",
                "items": [
                  "Add an explanation if it helps, for example that your student claim includes an itemized statement for multiple payments."
                ]
              },
              {
                "title": "6. Izjavljam",
                "markdown": "- Check the declarations on beneficial ownership, entitlement to relief and accuracy. Enter the place in V/Na and the date in dne, then sign the claim yourself or have your authorized representative sign.",
                "type": "actions",
                "items": [
                  "Check the declarations on beneficial ownership, entitlement to relief and accuracy. Enter the place in V/Na and the date in dne, then sign the claim yourself or have your authorized representative sign."
                ]
              },
              {
                "title": "7. Potrdilo pristojnega organa",
                "markdown": "- Leave this section to your country’s competent authority. It certifies your country of residence at the time of payment under the residence provision, enters the place and date, then stamps and signs. The residence article and paragraph serve a different purpose from the relief provision in section 1.",
                "type": "actions",
                "items": [
                  "Leave this section to your country’s competent authority. It certifies your country of residence at the time of payment under the residence provision, enters the place and date, then stamps and signs. The residence article and paragraph serve a different purpose from the relief provision in section 1."
                ]
              },
              {
                "title": "8. Podatki o pooblaščencu",
                "markdown": "- If a representative is acting for you, enter their Ime in priimek, Naslov and Telefon and attach the Pooblastilo. Leave the area marked Izpolni davčni organ for FURS.",
                "type": "actions",
                "items": [
                  "If a representative is acting for you, enter their Ime in priimek, Naslov and Telefon and attach the Pooblastilo. Leave the area marked Izpolni davčni organ for FURS."
                ]
              },
              {
                "title": "9. Podatki o bančnem računu",
                "markdown": "- Enter the account number and bank name for payment of the refund. Copy the details from your bank and check every digit.",
                "type": "actions",
                "items": [
                  "Enter the account number and bank name for payment of the refund. Copy the details from your bank and check every digit."
                ]
              }
            ],
            "sl": [
              {
                "title": "1. Mednarodna pogodba",
                "markdown": "- Vpiši državo davčnega rezidentstva ter člen in odstavek sporazuma, ki omogočata olajšavo. Če različica obrazca ponuja izbiro, označi oprostitev ali vpiši veljavno nižjo stopnjo.",
                "type": "actions",
                "items": [
                  "Vpiši državo davčnega rezidentstva ter člen in odstavek sporazuma, ki omogočata olajšavo. Če različica obrazca ponuja izbiro, označi oprostitev ali vpiši veljavno nižjo stopnjo."
                ]
              },
              {
                "title": "2. Podatki o prejemniku dohodka",
                "markdown": "- V Ime in priimek/firma vpiši ime in priimek. V Podatki o prebivališču vpiši naselje, ulico, hišno številko in pošto. V Telefon vpiši kontaktno številko, v Državljanstvo pa državo državljanstva.\n- Država rezidentstva prejemnika pomeni državo davčnega rezidentstva ob izplačilu. Navodila pri Davčna številka dopuščajo davčno ali drugo identifikacijsko številko in določajo, da ta podatek na papirnem obrazcu ni obvezen.\n- Polji Sedež in Kraj dejanskega upravljanja sta namenjeni pravnim osebam. Pri Poslovna enota v Republiki Sloveniji označi Ne, če ne velja zate. Naziv, Sedež/kraj, Telefon in Opis dejavnosti enote izpolniš le ob odgovoru Da.",
                "type": "actions",
                "items": [
                  "V Ime in priimek/firma vpiši ime in priimek. V Podatki o prebivališču vpiši naselje, ulico, hišno številko in pošto. V Telefon vpiši kontaktno številko, v Državljanstvo pa državo državljanstva.",
                  "Država rezidentstva prejemnika pomeni državo davčnega rezidentstva ob izplačilu. Navodila pri Davčna številka dopuščajo davčno ali drugo identifikacijsko številko in določajo, da ta podatek na papirnem obrazcu ni obvezen.",
                  "Polji Sedež in Kraj dejanskega upravljanja sta namenjeni pravnim osebam. Pri Poslovna enota v Republiki Sloveniji označi Ne, če ne velja zate. Naziv, Sedež/kraj, Telefon in Opis dejavnosti enote izpolniš le ob odgovoru Da."
                ]
              },
              {
                "title": "3. Podatki o plačniku dohodka",
                "markdown": "- Iz specifikacije ali obračuna prepiši Naziv in pravno-organizacijska oblika, Naslov, Telefon in Davčna številka plačnika. Pri študentskem delu uporabi podatke servisa, ki je izplačal dohodek.\n- Pri Poslovna enota v Republiki Sloveniji označi Da le, če je plačnik slovenska poslovna enota nerezidenta. Nato iz podatkov plačnika izpolni Naziv, Opis dejavnosti, Sedež/kraj, Telefon in Davčna številka enote. Sicer označi Ne.",
                "type": "actions",
                "items": [
                  "Iz specifikacije ali obračuna prepiši Naziv in pravno-organizacijska oblika, Naslov, Telefon in Davčna številka plačnika. Pri študentskem delu uporabi podatke servisa, ki je izplačal dohodek.",
                  "Pri Poslovna enota v Republiki Sloveniji označi Da le, če je plačnik slovenska poslovna enota nerezidenta. Nato iz podatkov plačnika izpolni Naziv, Opis dejavnosti, Sedež/kraj, Telefon in Davčna številka enote. Sicer označi Ne."
                ]
              },
              {
                "title": "4. Podatki o dohodku",
                "markdown": "- Vrsta dohodka — dohodek opiši dovolj natančno za uporabo sporazuma, na primer študentsko delo.\n- Datum plačila — prepiši dejanski datum izplačila iz specifikacije ali obračuna.\n- Znesek dohodka — vpiši znesek dohodka iz obračuna. Zneske vpiši v EUR na dve decimalni mesti.\n- Znesek odtegnjenega davka — vpiši znesek davka, ki ga je plačnik že odtegnil in plačal.\n- Znesek davka po pogodbi — vpiši davek, ki za to izplačilo izhaja iz sporazuma in veljavne olajšave.\n- Znesek zahtevanega vračila — vpiši razliko med plačanim davkom in davkom po sporazumu.\n- Primer iz Srbije — če si davčni rezident Srbije in pri študentskem delu izpolnjuješ pogoje iz drugega odstavka 20. člena, v točki 1 navedi Srbijo in to določbo. Če je servis ob enem izplačilu odtegnil in plačal 50,00 EUR, olajšava pa pokriva celotno izplačilo tako, da po sporazumu dolguješ 0,00 EUR, zahtevaš 50,00 EUR. Zneski so ponazoritveni.",
                "type": "actions",
                "items": [
                  "Vrsta dohodka — dohodek opiši dovolj natančno za uporabo sporazuma, na primer študentsko delo.",
                  "Datum plačila — prepiši dejanski datum izplačila iz specifikacije ali obračuna.",
                  "Znesek dohodka — vpiši znesek dohodka iz obračuna. Zneske vpiši v EUR na dve decimalni mesti.",
                  "Znesek odtegnjenega davka — vpiši znesek davka, ki ga je plačnik že odtegnil in plačal.",
                  "Znesek davka po pogodbi — vpiši davek, ki za to izplačilo izhaja iz sporazuma in veljavne olajšave.",
                  "Znesek zahtevanega vračila — vpiši razliko med plačanim davkom in davkom po sporazumu.",
                  "Primer iz Srbije — če si davčni rezident Srbije in pri študentskem delu izpolnjuješ pogoje iz drugega odstavka 20. člena, v točki 1 navedi Srbijo in to določbo. Če je servis ob enem izplačilu odtegnil in plačal 50,00 EUR, olajšava pa pokriva celotno izplačilo tako, da po sporazumu dolguješ 0,00 EUR, zahtevaš 50,00 EUR. Zneski so ponazoritveni."
                ]
              },
              {
                "title": "5. Drugo",
                "markdown": "- Po potrebi dodaj pojasnilo, na primer da k študentskemu zahtevku prilagaš specifikacijo več izplačil.",
                "type": "actions",
                "items": [
                  "Po potrebi dodaj pojasnilo, na primer da k študentskemu zahtevku prilagaš specifikacijo več izplačil."
                ]
              },
              {
                "title": "6. Izjavljam",
                "markdown": "- Preveri izjave o upravičenem lastniku dohodka, pravici do ugodnosti in točnosti podatkov. V V/Na vpiši kraj, v dne datum, zahtevek pa podpišeš ti ali pooblaščenec.",
                "type": "actions",
                "items": [
                  "Preveri izjave o upravičenem lastniku dohodka, pravici do ugodnosti in točnosti podatkov. V V/Na vpiši kraj, v dne datum, zahtevek pa podpišeš ti ali pooblaščenec."
                ]
              },
              {
                "title": "7. Potrdilo pristojnega organa",
                "markdown": "- To rubriko prepusti pristojnemu organu države rezidentstva. Organ potrdi državo rezidentstva ob izplačilu po določbi o rezidentstvu, vpiše kraj in datum ter obrazec žigosa in podpiše. Člen in odstavek o rezidentstvu imata drug namen kot podlaga za olajšavo v točki 1.",
                "type": "actions",
                "items": [
                  "To rubriko prepusti pristojnemu organu države rezidentstva. Organ potrdi državo rezidentstva ob izplačilu po določbi o rezidentstvu, vpiše kraj in datum ter obrazec žigosa in podpiše. Člen in odstavek o rezidentstvu imata drug namen kot podlaga za olajšavo v točki 1."
                ]
              },
              {
                "title": "8. Podatki o pooblaščencu",
                "markdown": "- Če te zastopa pooblaščenec, vpiši njegovo Ime in priimek, Naslov in Telefon ter zahtevku priloži Pooblastilo. Polje z oznako Izpolni davčni organ prepusti FURS-u.",
                "type": "actions",
                "items": [
                  "Če te zastopa pooblaščenec, vpiši njegovo Ime in priimek, Naslov in Telefon ter zahtevku priloži Pooblastilo. Polje z oznako Izpolni davčni organ prepusti FURS-u."
                ]
              },
              {
                "title": "9. Podatki o bančnem računu",
                "markdown": "- Vpiši številko računa in naziv banke za nakazilo vračila. Podatke prepiši iz podatkov banke in preveri vsako številko.",
                "type": "actions",
                "items": [
                  "Vpiši številko računa in naziv banke za nakazilo vračila. Podatke prepiši iz podatkov banke in preveri vsako številko."
                ]
              }
            ]
          }
        },
        "en": "## 1. Mednarodna pogodba\n\n- Enter your country of tax residence and the treaty article and paragraph granting relief. If your version shows this option, select exemption or enter the applicable lower rate.\n\n## 2. Podatki o prejemniku dohodka\n\n- Enter your full name in Ime in priimek/firma. Under Podatki o prebivališču, enter your town, street, house number and postal details. Enter your contact number in Telefon and your country of citizenship in Državljanstvo.\n- Država rezidentstva prejemnika means your country of tax residence at the time of payment. The instructions allow a tax or other identification number in Davčna številka and say it is optional on the paper form.\n- Sedež and Kraj dejanskega upravljanja apply to entities. Select Ne under Poslovna enota v Republiki Sloveniji if this does not apply to you. Complete the establishment’s Naziv, Sedež/kraj, Telefon and Opis dejavnosti only if you select Da.\n\n## 3. Podatki o plačniku dohodka\n\n- Use the payment statement to enter the payer’s Naziv in pravno-organizacijska oblika, Naslov, Telefon and Davčna številka. For student work, use the details of the service that paid the income.\n- Select Da under Poslovna enota v Republiki Sloveniji only if the payer is a Slovenian permanent establishment of a non-resident. Use the payer’s records for the establishment’s Naziv, Opis dejavnosti, Sedež/kraj, Telefon and Davčna številka. Otherwise select Ne.\n\n## 4. Podatki o dohodku\n\n- Vrsta dohodka — describe the income precisely enough to apply the treaty, for example študentsko delo (student work).\n- Datum plačila — copy the actual payment date from your statement or payslip.\n- Znesek dohodka — enter the income amount shown on the statement. Use EUR to two decimal places.\n- Znesek odtegnjenega davka — enter the tax the payer has already withheld and paid.\n- Znesek davka po pogodbi — enter the tax due for this payment under the treaty and applicable relief.\n- Znesek zahtevanega vračila — enter the difference between the tax paid and the tax due under the treaty.\n- Example for Serbia — if you are a Serbian tax resident and qualify for student-work relief under Article 20(2), enter Serbia and that provision in section 1. If the service withheld and paid EUR 50.00 on one payment and the allowance covers that payment in full so the treaty tax is EUR 0.00, claim EUR 50.00. The amounts are illustrative.\n\n## 5. Drugo\n\n- Add an explanation if it helps, for example that your student claim includes an itemized statement for multiple payments.\n\n## 6. Izjavljam\n\n- Check the declarations on beneficial ownership, entitlement to relief and accuracy. Enter the place in V/Na and the date in dne, then sign the claim yourself or have your authorized representative sign.\n\n## 7. Potrdilo pristojnega organa\n\n- Leave this section to your country’s competent authority. It certifies your country of residence at the time of payment under the residence provision, enters the place and date, then stamps and signs. The residence article and paragraph serve a different purpose from the relief provision in section 1.\n\n## 8. Podatki o pooblaščencu\n\n- If a representative is acting for you, enter their Ime in priimek, Naslov and Telefon and attach the Pooblastilo. Leave the area marked Izpolni davčni organ for FURS.\n\n## 9. Podatki o bančnem računu\n\n- Enter the account number and bank name for payment of the refund. Copy the details from your bank and check every digit.",
        "sl": "## 1. Mednarodna pogodba\n\n- Vpiši državo davčnega rezidentstva ter člen in odstavek sporazuma, ki omogočata olajšavo. Če različica obrazca ponuja izbiro, označi oprostitev ali vpiši veljavno nižjo stopnjo.\n\n## 2. Podatki o prejemniku dohodka\n\n- V Ime in priimek/firma vpiši ime in priimek. V Podatki o prebivališču vpiši naselje, ulico, hišno številko in pošto. V Telefon vpiši kontaktno številko, v Državljanstvo pa državo državljanstva.\n- Država rezidentstva prejemnika pomeni državo davčnega rezidentstva ob izplačilu. Navodila pri Davčna številka dopuščajo davčno ali drugo identifikacijsko številko in določajo, da ta podatek na papirnem obrazcu ni obvezen.\n- Polji Sedež in Kraj dejanskega upravljanja sta namenjeni pravnim osebam. Pri Poslovna enota v Republiki Sloveniji označi Ne, če ne velja zate. Naziv, Sedež/kraj, Telefon in Opis dejavnosti enote izpolniš le ob odgovoru Da.\n\n## 3. Podatki o plačniku dohodka\n\n- Iz specifikacije ali obračuna prepiši Naziv in pravno-organizacijska oblika, Naslov, Telefon in Davčna številka plačnika. Pri študentskem delu uporabi podatke servisa, ki je izplačal dohodek.\n- Pri Poslovna enota v Republiki Sloveniji označi Da le, če je plačnik slovenska poslovna enota nerezidenta. Nato iz podatkov plačnika izpolni Naziv, Opis dejavnosti, Sedež/kraj, Telefon in Davčna številka enote. Sicer označi Ne.\n\n## 4. Podatki o dohodku\n\n- Vrsta dohodka — dohodek opiši dovolj natančno za uporabo sporazuma, na primer študentsko delo.\n- Datum plačila — prepiši dejanski datum izplačila iz specifikacije ali obračuna.\n- Znesek dohodka — vpiši znesek dohodka iz obračuna. Zneske vpiši v EUR na dve decimalni mesti.\n- Znesek odtegnjenega davka — vpiši znesek davka, ki ga je plačnik že odtegnil in plačal.\n- Znesek davka po pogodbi — vpiši davek, ki za to izplačilo izhaja iz sporazuma in veljavne olajšave.\n- Znesek zahtevanega vračila — vpiši razliko med plačanim davkom in davkom po sporazumu.\n- Primer iz Srbije — če si davčni rezident Srbije in pri študentskem delu izpolnjuješ pogoje iz drugega odstavka 20. člena, v točki 1 navedi Srbijo in to določbo. Če je servis ob enem izplačilu odtegnil in plačal 50,00 EUR, olajšava pa pokriva celotno izplačilo tako, da po sporazumu dolguješ 0,00 EUR, zahtevaš 50,00 EUR. Zneski so ponazoritveni.\n\n## 5. Drugo\n\n- Po potrebi dodaj pojasnilo, na primer da k študentskemu zahtevku prilagaš specifikacijo več izplačil.\n\n## 6. Izjavljam\n\n- Preveri izjave o upravičenem lastniku dohodka, pravici do ugodnosti in točnosti podatkov. V V/Na vpiši kraj, v dne datum, zahtevek pa podpišeš ti ali pooblaščenec.\n\n## 7. Potrdilo pristojnega organa\n\n- To rubriko prepusti pristojnemu organu države rezidentstva. Organ potrdi državo rezidentstva ob izplačilu po določbi o rezidentstvu, vpiše kraj in datum ter obrazec žigosa in podpiše. Člen in odstavek o rezidentstvu imata drug namen kot podlaga za olajšavo v točki 1.\n\n## 8. Podatki o pooblaščencu\n\n- Če te zastopa pooblaščenec, vpiši njegovo Ime in priimek, Naslov in Telefon ter zahtevku priloži Pooblastilo. Polje z oznako Izpolni davčni organ prepusti FURS-u.\n\n## 9. Podatki o bančnem računu\n\n- Vpiši številko računa in naziv banke za nakazilo vračila. Podatke prepiši iz podatkov banke in preveri vsako številko."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "d3191f84-7982-5d7a-94f2-3327aa628d30",
      "vrstni_red": 5,
      "naziv": {
        "sr": "Predaj zahtev FURS-u",
        "en": "Submit your claim to FURS",
        "sl": "Oddaj zahtevek FURS-u"
      },
      "opis": {
        "sr": "## Gde i kako predaješ zahtev?\n\n- U eDavki otvori elektronsku predaju uz KIDO 12 u grupi KIDO 9–12. Možeš ga predati i poštom ili lično u finansijskom uredu. Priloži dokaze za scenario koji se odnosi na tebe.\n- Ako za fizičko lice zahtev podnosi punomoćnik koji obavlja delatnost, eDavki navodi obaveznu elektronsku predaju.\n\n## Na koji rok da paziš?\n\n- Po članu 125, stav 4 ZDavP-2, opšti rok za povrat poreza koji nisi bio dužan da platiš je pet godina od plaćanja ili od sticanja pravnog osnova kojim je utvrđeno da porez nije bio dugovan. Za starije isplate zatraži od FURS-a da potvrdi početak roka za konkretan slučaj.\n\n## Koliko košta?\n\n- FURS ne naplaćuje taksu za podnošenje KIDO 12. Strani organ može naplatiti izdavanje potvrde o rezidentstvu.",
        "_meta": {
          "slug": "submit-kido-12",
          "summary": {
            "sr": "Predaj zahtev posle isplate i sačuvaj potvrdu o predaji.",
            "en": "Submit the claim after payment and keep proof of submission.",
            "sl": "Zahtevek oddaj po izplačilu in shrani potrdilo o oddaji."
          },
          "required": true,
          "sources": [
            {
              "title": "eDavki – Vračilo davka na podlagi mednarodnih pogodb",
              "url": "https://edavki.durs.si/EdavkiPortal/OpenPortal/CommonPages/Opdynp/PageD.aspx?category=vracilo_fo"
            },
            {
              "title": "PISRS – ZDavP-2, 125. člen",
              "url": "https://pisrs.si/api/datoteke/integracije/358731846#page=69"
            },
            {
              "title": "FURS – Finančni uradi",
              "url": "https://www.fu.gov.si/kontakti/kontaktni_center_furs/#c6535"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Gde i kako predaješ zahtev?",
                "markdown": "- U eDavki otvori elektronsku predaju uz KIDO 12 u grupi KIDO 9–12. Možeš ga predati i poštom ili lično u finansijskom uredu. Priloži dokaze za scenario koji se odnosi na tebe.\n- Ako za fizičko lice zahtev podnosi punomoćnik koji obavlja delatnost, eDavki navodi obaveznu elektronsku predaju.",
                "type": "location",
                "items": [
                  "U eDavki otvori elektronsku predaju uz KIDO 12 u grupi KIDO 9–12. Možeš ga predati i poštom ili lično u finansijskom uredu. Priloži dokaze za scenario koji se odnosi na tebe.",
                  "Ako za fizičko lice zahtev podnosi punomoćnik koji obavlja delatnost, eDavki navodi obaveznu elektronsku predaju."
                ]
              },
              {
                "title": "Na koji rok da paziš?",
                "markdown": "- Po članu 125, stav 4 ZDavP-2, opšti rok za povrat poreza koji nisi bio dužan da platiš je pet godina od plaćanja ili od sticanja pravnog osnova kojim je utvrđeno da porez nije bio dugovan. Za starije isplate zatraži od FURS-a da potvrdi početak roka za konkretan slučaj.",
                "type": "deadline",
                "items": [
                  "Po članu 125, stav 4 ZDavP-2, opšti rok za povrat poreza koji nisi bio dužan da platiš je pet godina od plaćanja ili od sticanja pravnog osnova kojim je utvrđeno da porez nije bio dugovan. Za starije isplate zatraži od FURS-a da potvrdi početak roka za konkretan slučaj."
                ]
              },
              {
                "title": "Koliko košta?",
                "markdown": "- FURS ne naplaćuje taksu za podnošenje KIDO 12. Strani organ može naplatiti izdavanje potvrde o rezidentstvu.",
                "type": "fees",
                "items": [
                  "FURS ne naplaćuje taksu za podnošenje KIDO 12. Strani organ može naplatiti izdavanje potvrde o rezidentstvu."
                ]
              }
            ],
            "en": [
              {
                "title": "Where and how do you submit the claim?",
                "markdown": "- In eDavki, open electronic submission for KIDO 12 in the KIDO 9–12 group. You can also submit by post or in person at a financial office. Attach the evidence relevant to your case.\n- If a representative acting for an individual is a business or carries out a professional activity, eDavki requires electronic submission.",
                "type": "location",
                "items": [
                  "In eDavki, open electronic submission for KIDO 12 in the KIDO 9–12 group. You can also submit by post or in person at a financial office. Attach the evidence relevant to your case.",
                  "If a representative acting for an individual is a business or carries out a professional activity, eDavki requires electronic submission."
                ]
              },
              {
                "title": "Which time limit applies?",
                "markdown": "- Article 125(4) of ZDavP-2 sets a general five-year limitation period for recovering tax you did not owe. It runs from payment or from obtaining the legal basis establishing that the tax was not due. For older payments, ask FURS to confirm when the period started in your case.",
                "type": "deadline",
                "items": [
                  "Article 125(4) of ZDavP-2 sets a general five-year limitation period for recovering tax you did not owe. It runs from payment or from obtaining the legal basis establishing that the tax was not due. For older payments, ask FURS to confirm when the period started in your case."
                ]
              },
              {
                "title": "What does it cost?",
                "markdown": "- FURS charges no filing fee for KIDO 12. The foreign authority may charge for issuing the residence certificate.",
                "type": "fees",
                "items": [
                  "FURS charges no filing fee for KIDO 12. The foreign authority may charge for issuing the residence certificate."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kje in kako oddaš zahtevek?",
                "markdown": "- V eDavkih odpri elektronsko oddajo pri KIDO 12 v skupini KIDO 9–12. Zahtevek lahko oddaš tudi po pošti ali osebno na finančnem uradu. Priloži dokazila za svoj primer.\n- Če vlogo za fizično osebo oddaja pooblaščenec, ki opravlja dejavnost, je po navodilih eDavkov obvezna elektronska oddaja.",
                "type": "location",
                "items": [
                  "V eDavkih odpri elektronsko oddajo pri KIDO 12 v skupini KIDO 9–12. Zahtevek lahko oddaš tudi po pošti ali osebno na finančnem uradu. Priloži dokazila za svoj primer.",
                  "Če vlogo za fizično osebo oddaja pooblaščenec, ki opravlja dejavnost, je po navodilih eDavkov obvezna elektronska oddaja."
                ]
              },
              {
                "title": "Na kateri rok moraš paziti?",
                "markdown": "- Po četrtem odstavku 125. člena ZDavP-2 je splošni zastaralni rok za vračilo davka, ki ga nisi bil dolžan plačati, pet let od plačila ali pridobitve pravnega naslova, s katerim je bilo ugotovljeno, da davek ni bil dolgovan. Pri starejših izplačilih naj FURS potrdi začetek roka za tvoj primer.",
                "type": "deadline",
                "items": [
                  "Po četrtem odstavku 125. člena ZDavP-2 je splošni zastaralni rok za vračilo davka, ki ga nisi bil dolžan plačati, pet let od plačila ali pridobitve pravnega naslova, s katerim je bilo ugotovljeno, da davek ni bil dolgovan. Pri starejših izplačilih naj FURS potrdi začetek roka za tvoj primer."
                ]
              },
              {
                "title": "Koliko stane?",
                "markdown": "- FURS za vložitev KIDO 12 ne zaračuna takse. Tuji organ lahko zaračuna izdajo potrdila o rezidentstvu.",
                "type": "fees",
                "items": [
                  "FURS za vložitev KIDO 12 ne zaračuna takse. Tuji organ lahko zaračuna izdajo potrdila o rezidentstvu."
                ]
              }
            ]
          }
        },
        "en": "## Where and how do you submit the claim?\n\n- In eDavki, open electronic submission for KIDO 12 in the KIDO 9–12 group. You can also submit by post or in person at a financial office. Attach the evidence relevant to your case.\n- If a representative acting for an individual is a business or carries out a professional activity, eDavki requires electronic submission.\n\n## Which time limit applies?\n\n- Article 125(4) of ZDavP-2 sets a general five-year limitation period for recovering tax you did not owe. It runs from payment or from obtaining the legal basis establishing that the tax was not due. For older payments, ask FURS to confirm when the period started in your case.\n\n## What does it cost?\n\n- FURS charges no filing fee for KIDO 12. The foreign authority may charge for issuing the residence certificate.",
        "sl": "## Kje in kako oddaš zahtevek?\n\n- V eDavkih odpri elektronsko oddajo pri KIDO 12 v skupini KIDO 9–12. Zahtevek lahko oddaš tudi po pošti ali osebno na finančnem uradu. Priloži dokazila za svoj primer.\n- Če vlogo za fizično osebo oddaja pooblaščenec, ki opravlja dejavnost, je po navodilih eDavkov obvezna elektronska oddaja.\n\n## Na kateri rok moraš paziti?\n\n- Po četrtem odstavku 125. člena ZDavP-2 je splošni zastaralni rok za vračilo davka, ki ga nisi bil dolžan plačati, pet let od plačila ali pridobitve pravnega naslova, s katerim je bilo ugotovljeno, da davek ni bil dolgovan. Pri starejših izplačilih naj FURS potrdi začetek roka za tvoj primer.\n\n## Koliko stane?\n\n- FURS za vložitev KIDO 12 ne zaračuna takse. Tuji organ lahko zaračuna izdajo potrdila o rezidentstvu."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "339ceac9-b3e1-5d79-ab4b-1ebd7ac10cad",
      "vrstni_red": 6,
      "naziv": {
        "sr": "Prati obradu i po potrebi dopuni zahtev",
        "en": "Track the claim and provide evidence if asked",
        "sl": "Spremljaj obravnavo in po potrebi dopolni zahtevek"
      },
      "opis": {
        "sr": "## Šta radiš dok FURS obrađuje zahtev?\n\n- Sačuvaj kopiju zahteva i dokaz o predaji. Prati eDavki ili poštu, zavisno od načina dostave.\n- Ako te FURS pozove da dopuniš zahtev, predaj tražene dokaze ili pojašnjenja do roka iz poziva. Na primer, može tražiti dodatne dokaze da ispunjavaš uslove sporazuma.",
        "_meta": {
          "slug": "follow-kido-claim",
          "summary": {
            "sr": "Prati obaveštenja i odgovori na zahtev FURS-a za dopunu.",
            "en": "Watch for notices and respond if FURS requests more information.",
            "sl": "Spremljaj obvestila in odgovori na poziv FURS-a za dopolnitev."
          },
          "required": false,
          "sources": [
            {
              "title": "eDavki – Obrazec KIDO 12",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/kido_12.i.sl.pdf"
            },
            {
              "title": "eDavki – Vračilo davka na podlagi mednarodnih pogodb",
              "url": "https://edavki.durs.si/EdavkiPortal/OpenPortal/CommonPages/Opdynp/PageD.aspx?category=vracilo_fo"
            }
          ],
          "documents": [
            {
              "slug": "kido-eligibility-evidence",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako FURS zatraži dopunu.",
                "en": "Provide it if FURS requests additional evidence.",
                "sl": "Priloži, če FURS zahteva dopolnitev."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Šta radiš dok FURS obrađuje zahtev?",
                "markdown": "- Sačuvaj kopiju zahteva i dokaz o predaji. Prati eDavki ili poštu, zavisno od načina dostave.\n- Ako te FURS pozove da dopuniš zahtev, predaj tražene dokaze ili pojašnjenja do roka iz poziva. Na primer, može tražiti dodatne dokaze da ispunjavaš uslove sporazuma.",
                "type": "actions",
                "items": [
                  "Sačuvaj kopiju zahteva i dokaz o predaji. Prati eDavki ili poštu, zavisno od načina dostave.",
                  "Ako te FURS pozove da dopuniš zahtev, predaj tražene dokaze ili pojašnjenja do roka iz poziva. Na primer, može tražiti dodatne dokaze da ispunjavaš uslove sporazuma."
                ]
              }
            ],
            "en": [
              {
                "title": "What should you do while FURS reviews the claim?",
                "markdown": "- Keep a copy of your claim and proof of submission. Check eDavki or post, depending on how notices are delivered.\n- If FURS requests more information, submit the requested evidence or explanation by the deadline in the notice. It may, for example, ask for more proof that you qualify under the treaty.",
                "type": "actions",
                "items": [
                  "Keep a copy of your claim and proof of submission. Check eDavki or post, depending on how notices are delivered.",
                  "If FURS requests more information, submit the requested evidence or explanation by the deadline in the notice. It may, for example, ask for more proof that you qualify under the treaty."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kaj storiš med obravnavo zahtevka?",
                "markdown": "- Shrani kopijo zahtevka in dokazilo o oddaji. Spremljaj eDavke ali pošto glede na način vročanja.\n- Če te FURS pozove k dopolnitvi, predloži zahtevana dokazila ali pojasnila do roka v pozivu. Zahteva lahko na primer dodatna dokazila o izpolnjevanju pogojev iz sporazuma.",
                "type": "actions",
                "items": [
                  "Shrani kopijo zahtevka in dokazilo o oddaji. Spremljaj eDavke ali pošto glede na način vročanja.",
                  "Če te FURS pozove k dopolnitvi, predloži zahtevana dokazila ali pojasnila do roka v pozivu. Zahteva lahko na primer dodatna dokazila o izpolnjevanju pogojev iz sporazuma."
                ]
              }
            ]
          }
        },
        "en": "## What should you do while FURS reviews the claim?\n\n- Keep a copy of your claim and proof of submission. Check eDavki or post, depending on how notices are delivered.\n- If FURS requests more information, submit the requested evidence or explanation by the deadline in the notice. It may, for example, ask for more proof that you qualify under the treaty.",
        "sl": "## Kaj storiš med obravnavo zahtevka?\n\n- Shrani kopijo zahtevka in dokazilo o oddaji. Spremljaj eDavke ali pošto glede na način vročanja.\n- Če te FURS pozove k dopolnitvi, predloži zahtevana dokazila ali pojasnila do roka v pozivu. Zahteva lahko na primer dodatna dokazila o izpolnjevanju pogojev iz sporazuma."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "cb3dc38f-7545-57b8-8f0e-b7c7c41cb0a3",
      "vrstni_red": 7,
      "naziv": {
        "sr": "Proveri odluku i uplatu",
        "en": "Check the decision and refund payment",
        "sl": "Preveri odločbo in nakazilo"
      },
      "opis": {
        "sr": "## Šta dobijaš?\n\n- Pročitaj odluku FURS-a, proveri na koje se isplate odnosi i koliki je povrat odobren. Ako je odobren, proveri uplatu na račun koji si naveo.\n- Ako je zahtev odbijen ili delimično odobren, pročitaj razloge i pouku o pravnom leku. U odluci proveri rok i način podnošenja pravnog leka.",
        "_meta": {
          "slug": "review-kido-decision",
          "summary": {
            "sr": "Proveri odobreni iznos i račun za uplatu, a po potrebi pročitaj uputstvo o pravnom leku.",
            "en": "Check the approved amount and payment account and read the appeal instructions if needed.",
            "sl": "Preveri odobreni znesek in račun za nakazilo ter po potrebi preberi pravni pouk."
          },
          "required": true,
          "sources": [
            {
              "title": "eDavki – Vračilo davka na podlagi mednarodnih pogodb",
              "url": "https://edavki.durs.si/EdavkiPortal/OpenPortal/CommonPages/Opdynp/PageD.aspx?category=vracilo_fo"
            },
            {
              "title": "PISRS – ZDavP-2, 262. člen",
              "url": "https://pisrs.si/api/datoteke/integracije/358731846#page=160"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Šta dobijaš?",
                "markdown": "- Pročitaj odluku FURS-a, proveri na koje se isplate odnosi i koliki je povrat odobren. Ako je odobren, proveri uplatu na račun koji si naveo.\n- Ako je zahtev odbijen ili delimično odobren, pročitaj razloge i pouku o pravnom leku. U odluci proveri rok i način podnošenja pravnog leka.",
                "type": "result",
                "items": [
                  "Pročitaj odluku FURS-a, proveri na koje se isplate odnosi i koliki je povrat odobren. Ako je odobren, proveri uplatu na račun koji si naveo.",
                  "Ako je zahtev odbijen ili delimično odobren, pročitaj razloge i pouku o pravnom leku. U odluci proveri rok i način podnošenja pravnog leka."
                ]
              }
            ],
            "en": [
              {
                "title": "What do you receive?",
                "markdown": "- Read the FURS decision, check which payments it covers and what refund was approved. If approved, check the payment to the account you supplied.\n- If the claim is refused or only partly approved, read the reasons and the appeal instructions. Check the decision for the deadline and method for filing an appeal.",
                "type": "result",
                "items": [
                  "Read the FURS decision, check which payments it covers and what refund was approved. If approved, check the payment to the account you supplied.",
                  "If the claim is refused or only partly approved, read the reasons and the appeal instructions. Check the decision for the deadline and method for filing an appeal."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kaj prejmeš?",
                "markdown": "- Preberi odločbo FURS-a, preveri, na katera izplačila se nanaša, in višino odobrenega vračila. Če je vračilo odobreno, preveri nakazilo na račun, ki si ga navedel.\n- Če je zahtevek zavrnjen ali je vračilo odobreno le delno, preberi obrazložitev in pravni pouk. V odločbi preveri rok in način vložitve pravnega sredstva.",
                "type": "result",
                "items": [
                  "Preberi odločbo FURS-a, preveri, na katera izplačila se nanaša, in višino odobrenega vračila. Če je vračilo odobreno, preveri nakazilo na račun, ki si ga navedel.",
                  "Če je zahtevek zavrnjen ali je vračilo odobreno le delno, preberi obrazložitev in pravni pouk. V odločbi preveri rok in način vložitve pravnega sredstva."
                ]
              }
            ]
          }
        },
        "en": "## What do you receive?\n\n- Read the FURS decision, check which payments it covers and what refund was approved. If approved, check the payment to the account you supplied.\n- If the claim is refused or only partly approved, read the reasons and the appeal instructions. Check the decision for the deadline and method for filing an appeal.",
        "sl": "## Kaj prejmeš?\n\n- Preberi odločbo FURS-a, preveri, na katera izplačila se nanaša, in višino odobrenega vračila. Če je vračilo odobreno, preveri nakazilo na račun, ki si ga navedel.\n- Če je zahtevek zavrnjen ali je vračilo odobreno le delno, preberi obrazložitev in pravni pouk. V odločbi preveri rok in način vložitve pravnega sredstva."
      },
      "ciljna_skupina": "ALL"
    }
  ],
  "institutions": [
    "furs"
  ]
}'::jsonb;
    process_id uuid;
    step record;
    doc record;
    doc_id uuid;
    link jsonb;
    document_ids jsonb := '{}';
    institution_ids jsonb;
    missing_institution text;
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

    -- An explicit list manages links only for this guide. Legacy manifests leave them as they are.
    if content ? 'institutions' then
        select coalesce(jsonb_object_agg(i.koda, i.id), '{}'::jsonb)
        into institution_ids
        from public.ustanove i
        where (content->'institutions') ? i.koda;

        select code into missing_institution
        from jsonb_array_elements_text(content->'institutions') as institutions(code)
        where not (institution_ids ? code)
        limit 1;
        if found then
            raise exception 'Unknown institution % in %. Use a code from public.ustanove.',
                missing_institution, content->>'koda';
        end if;

        delete from public.postopek_ustanove
        where postopek_id = process_id
          and not exists (
              select 1 from jsonb_each_text(institution_ids) as i(code, id)
              where i.id::uuid = ustanova_id
          );
        insert into public.postopek_ustanove (postopek_id, ustanova_id, vrstni_red)
        select process_id, (institution_ids->>code)::uuid, position::smallint
        from jsonb_array_elements_text(content->'institutions') with ordinality as institutions(code, position)
        on conflict (postopek_id, ustanova_id) do update set vrstni_red = excluded.vrstni_red;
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
        "sr": "Obrazac 11/1 – zahtev za boravak radi studiranja",
        "en": "Form 11/1 – Application for a temporary residence permit for studies",
        "sl": "Obrazec 11/1 – prošnja za dovoljenje za začasno prebivanje zaradi študija"
      },
      "kratek_opis": {
        "sr": "Preuzmi slovenački obrazac za izdavanje ili produženje dozvole.",
        "en": "Download the Slovenian form for issuing or extending a permit.",
        "sl": "Prenesite si slovenski obrazec za izdajo ali podaljšanje dovoljenja."
      },
      "podroben_opis": {
        "sr": "Na obrascu označi IZDAJO za prvi zahtev ili PODALJŠANJE za produženje, pa popuni rubrike za izabrani postupak.",
        "_meta": {
          "slug": "study-permit-form-11-1",
          "type": "obrazac"
        },
        "en": "On the form, mark IZDAJO (first issue) or PODALJŠANJE (renewal), then complete the fields for the selected procedure.",
        "sl": "Na obrazcu označite IZDAJO za prvo vlogo ali PODALJŠANJE za podaljšanje dovoljenja in izpolnite polja za izbrani postopek."
      },
      "pristojna_ustanova": {
        "sr": "Ministrstvo za notranje zadeve (Infotujci)",
        "en": "Ministry of the Interior (Infotujci)",
        "sl": "Ministrstvo za notranje zadeve (Infotujci)"
      },
      "obrazec_url": "https://infotujci.si/wp-content/uploads/2026/06/11d3d-Dovoljenje-za-zacasno-prebivanje-zaradi-studija-44.-clen.pdf",
      "polozaj_na_seznamu": 1
    },
    "identity-photo": {
      "id": "1bf4bb8f-d80a-52b4-a31b-baf60483b65f",
      "naziv": {
        "sr": "Lična fotografija ili elektronski referentni broj",
        "en": "ID photograph or electronic reference number",
        "sl": "Fotografija za dokument ali elektronska referenčna številka"
      },
      "kratek_opis": {
        "sr": "Priloži fotografiju za dokument ili navedi referentni broj iz elektronskog repozitorijuma fotografija.",
        "en": "Attach a photograph for the document or provide the reference number from the electronic photo repository.",
        "sl": "Priložite fotografijo za dokument ali navedite referenčno številko iz elektronske zbirke fotografij."
      },
      "podroben_opis": {
        "sr": "Kod fotografa traži fotografiju za slovenačku boravišnu karticu. Ako dobiješ referentni broj iz elektronskog repozitorijuma, koristi ga u polju Ref. št.",
        "_meta": {
          "slug": "identity-photo",
          "type": "ostalo"
        },
        "en": "Ask a photographer for a photograph for your Slovenian residence permit card. If you receive a reference number from the electronic photo repository, enter it in the Ref. št. field.",
        "sl": "Pri fotografu zahtevajte fotografijo za slovensko kartico dovoljenja za prebivanje. Če dobite referenčno številko iz elektronskega odložišča, jo vpišite v polje Ref. št."
      },
      "pristojna_ustanova": {
        "sr": "Fotograf",
        "en": "Photographer",
        "sl": "Fotograf"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 2
    },
    "passport": {
      "id": "3a80059b-4c17-5be4-b9e4-cfdba6774d6d",
      "naziv": {
        "sr": "Važeći pasoš",
        "en": "Valid passport",
        "sl": "Veljaven potni list"
      },
      "kratek_opis": {
        "sr": "Pripremi važeći pasoš.",
        "en": "Prepare a valid passport.",
        "sl": "Pripravi veljaven potni list."
      },
      "podroben_opis": {
        "sr": "Ako ti treba novi pasoš, obrati se nadležnom organu svoje države. Način predaje i posebne uslove važenja proveri u uputstvu za korak.",
        "_meta": {
          "slug": "passport",
          "type": "licni_dokument"
        },
        "en": "If you need a new passport, contact the competent authority in your country. Check the instructions for this step for submission details and any special validity requirements.",
        "sl": "Če potrebuješ nov potni list, se obrni na pristojni organ svoje države. Način oddaje in posebne pogoje veljavnosti preveri v navodilih za korak."
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje pasoša",
        "en": "The authority in your country responsible for issuing passports",
        "sl": "Organ tvoje države, pristojen za izdajo potnih listov"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 3
    },
    "health-insurance": {
      "id": "00121247-4be7-5ea1-b301-91c8358063e0",
      "naziv": {
        "sr": "Dokaz o zdravstvenom osiguranju",
        "en": "Proof of health insurance",
        "sl": "Dokazilo o zdravstvenem zavarovanju"
      },
      "kratek_opis": {
        "sr": "Traži dokaz da osiguranje pokriva bar hitne zdravstvene usluge u Sloveniji.",
        "en": "Get proof that your insurance covers at least emergency health services in Slovenia.",
        "sl": "Pridobite dokazilo, da zavarovanje krije najmanj nujne zdravstvene storitve v Sloveniji."
      },
      "podroben_opis": {
        "sr": "Dokaz izdaje tvoj osiguravač. Ako si obavezno osiguran u Sloveniji, navedi to u obrascu. Upravna enota podatak pribavlja službenim putem.",
        "_meta": {
          "slug": "health-insurance",
          "type": "potvrda"
        },
        "en": "Your insurer issues the proof. If you have compulsory health insurance in Slovenia, state this on the form. The administrative unit obtains the information through official channels.",
        "sl": "Dokazilo izda zavarovalnica. Če ste v Sloveniji obvezno zdravstveno zavarovani, to navedite na obrazcu. Upravna enota podatek pridobi po uradni dolžnosti."
      },
      "pristojna_ustanova": {
        "sr": "Tvoj osiguravač ili slovenačka evidencija obaveznog osiguranja",
        "en": "Your insurer or the Slovenian compulsory health insurance register",
        "sl": "Vaša zavarovalnica ali slovenska evidenca obveznega zdravstvenega zavarovanja"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 4
    },
    "means-of-support": {
      "id": "455ffd4d-0af8-5a14-9ca1-90cdab8583de",
      "naziv": {
        "sr": "Dokaz o dovoljnim sredstvima za izdržavanje",
        "en": "Proof of sufficient means of subsistence",
        "sl": "Dokazilo o zadostnih sredstvih za preživljanje"
      },
      "kratek_opis": {
        "sr": "Dokaži izvor sredstava za vreme boravka.",
        "en": "Provide proof of your source of funds for the duration of your stay.",
        "sl": "Predložite dokazilo o viru sredstev za čas vašega bivanja."
      },
      "podroben_opis": {
        "sr": "U zavisnosti od izvora, traži izvod od banke ili potvrdu od davaoca stipendije. Zakon vezuje mesečni minimum za slovenački osnovni iznos minimalnog dohotka (osnovni znesek minimalnega dohodka). Ako su roditelji po pravu tvoje države dužni da te izdržavaju, Infotujci navodi overenu i prevedenu izjavu roditelja kao prihvatljiv dokaz.",
        "_meta": {
          "slug": "means-of-support",
          "type": "potvrda"
        },
        "en": "Depending on the source of your funds, ask for a bank statement or a certificate from the scholarship provider. The law links the monthly minimum to Slovenia’s basic minimum income amount (osnovni znesek minimalnega dohodka). If your parents must support you under the law of your country, Infotujci lists a certified, translated statement from them as acceptable evidence.",
        "sl": "Glede na vir sredstev zahtevajte bančni izpisek ali potrdilo štipenditorja. Zakon mesečni minimum veže na slovenski osnovni znesek minimalnega dohodka. Če so vas starši po pravu vaše države dolžni preživljati, Infotujci kot sprejemljivo dokazilo navaja overjeno in prevedeno izjavo staršev."
      },
      "pristojna_ustanova": {
        "sr": "Banka, davalac stipendije ili drugi izdavalac, prema izvoru sredstava",
        "en": "Bank, scholarship provider or other issuer, according to the source of funds",
        "sl": "Banka, ponudnik štipendije ali drug izdajatelj, odvisno od vira sredstev"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 5
    },
    "criminal-record": {
      "id": "068dc163-d881-5c93-82e5-48ac80a1bdd7",
      "naziv": {
        "sr": "Potvrda iz kaznene evidencije matične države",
        "en": "Criminal record certificate from your home country",
        "sl": "Potrdilo iz kazenske evidence matične države"
      },
      "kratek_opis": {
        "sr": "Priloži potvrdu za prvi zahtev ili pri produženju ako je organ zatraži.",
        "en": "Provide the certificate with your first application. For a renewal, provide it if the authority requests it.",
        "sl": "Potrdilo priložite pri prvi vlogi. Pri podaljšanju ga priložite, če ga organ zahteva."
      },
      "podroben_opis": {
        "sr": "Zatraži potvrdu kod organa koji vodi kaznenu evidenciju u tvojoj matičnoj državi. Kod slovenačkog organa koji prima zahtev proveri da li za tu ispravu traži prevod ili overu.",
        "_meta": {
          "slug": "criminal-record",
          "type": "potvrda"
        },
        "en": "Request the certificate from the authority that keeps criminal records in your home country. Check with the Slovenian authority receiving your application whether it requires translation or certification.",
        "sl": "Za potrdilo zaprosite pri organu, ki vodi kazensko evidenco v vaši matični državi. Pri slovenskem organu, ki sprejema vlogo, preverite, ali zahteva prevod ali overitev listine."
      },
      "pristojna_ustanova": {
        "sr": "Organ matične države nadležan za kaznenu evidenciju",
        "en": "The competent authority of the home state for criminal records",
        "sl": "Pristojni organ matične države za kazenske evidence"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 6
    },
    "study-admission": {
      "id": "00562d55-4fc6-538d-b842-54352189c8f0",
      "naziv": {
        "sr": "Potvrda o upisu ili odgovarajući dokaz o prijemu",
        "en": "Certificate of enrolment or other suitable proof of admission",
        "sl": "Potrdilo o vpisu ali ustrezno dokazilo o sprejemu"
      },
      "kratek_opis": {
        "sr": "Od ustanove traži potrdilo o vpisu ili drugi dokaz o prijemu koji odgovara tvom programu.",
        "en": "Ask the institution for a potrdilo o vpisu or other proof of admission that fits your programme.",
        "sl": "Pri ustanovi zaprosi za potrdilo o vpisu ali drugo dokazilo o sprejemu, ki ustreza tvojemu programu."
      },
      "podroben_opis": {
        "sr": "Za redovne studije obrati se studentskoj službi ustanove. Za razmenu ili obuku traži dokaz od ustanove ili organizacije koja vodi program. U odgovarajućim slučajevima potvrdu može izdati nadležni državni organ ili davalac stipendije.",
        "_meta": {
          "slug": "study-admission",
          "type": "potvrda"
        },
        "en": "For regular studies, contact the institution’s student services. For an exchange or training programme, ask the institution or organisation that runs it. Where applicable, the relevant public authority or scholarship provider can issue the certificate.",
        "sl": "Pri rednem študiju se obrni na študentski referat ustanove. Za izmenjavo ali usposabljanje zaprosi za dokazilo pri ustanovi ali organizaciji, ki izvaja program. Kjer je ustrezno, lahko potrdilo izda pristojni državni organ ali štipenditor."
      },
      "pristojna_ustanova": {
        "sr": "Obrazovna ustanova ili drugi nadležni izdavalac za tvoj program",
        "en": "The educational institution or another competent issuer for your programme",
        "sl": "Izobraževalna ustanova ali drug pristojni izdajatelj za tvoj program"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 7
    },
    "additional-evidence": {
      "id": "fb8f1bcd-5eb5-5ed1-a171-a30d998cce6a",
      "naziv": {
        "sr": "Dodatni dokazi po zahtevu upravne jedinice",
        "en": "Additional evidence upon request of the administrative unit",
        "sl": "Dodatna dokazila na zahtevo upravne enote"
      },
      "kratek_opis": {
        "sr": "Priloži dodatne isprave koje upravna jedinica traži za tvoj slučaj.",
        "en": "Provide the additional documents that the administrative unit is requesting for your case.",
        "sl": "Predložite dodatne dokumente, ki jih upravna enota zahteva v zvezi z vašo zadevo."
      },
      "podroben_opis": {
        "sr": "U pozivu za dopunu proveri koji dokaz treba da dostaviš, kako da ga predaš i u kom roku.",
        "_meta": {
          "slug": "additional-evidence",
          "type": "ostalo"
        },
        "en": "Check the notice requesting additional evidence for the document you need, how to submit it and the deadline.",
        "sl": "V pozivu za dopolnitev preverite, katero dokazilo morate predložiti, kako ga predložiti in do kdaj."
      },
      "pristojna_ustanova": {
        "sr": "Izdavalac zavisi od traženog dokaza",
        "en": "The issuer depends on the requested evidence.",
        "sl": "Izdajatelj je odvisen od zahtevanega dokazila."
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 8
    },
    "study-permit-card": {
      "id": "337229cf-e2a3-5c38-917f-ca54b152cde5",
      "naziv": {
        "sr": "Kartica dozvole za privremeni boravak radi studiranja",
        "en": "Temporary residence permit card for studies",
        "sl": "Kartica dovoljenja za začasno prebivanje zaradi študija"
      },
      "kratek_opis": {
        "sr": "Karticu preuzimaš lično nakon odobrenja zahteva.",
        "en": "Collect the card in person after your application is approved.",
        "sl": "Kartico prevzamete osebno po odobritvi vloge."
      },
      "podroben_opis": {
        "sr": "Na kartici je kao osnov boravka navedeno študent. Pri preuzimanju proveri lične podatke i datum isteka.",
        "_meta": {
          "slug": "study-permit-card",
          "type": "licni_dokument"
        },
        "en": "The card lists študent (student) as the basis for residence. Check your personal details and the expiry date when you collect it.",
        "sl": "Na kartici je kot podlaga za prebivanje navedeno »študent«. Ob prevzemu preverite osebne podatke in datum veljavnosti."
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota koja izdaje dozvolu",
        "en": "The administrative unit that issues the permit",
        "sl": "Upravna enota, ki izda dovoljenje"
      },
      "obrazec_url": null
    },
    "right-to-reside-at-address": {
      "id": "8c533c0a-1f50-5038-8599-cc9d06316000",
      "naziv": {
        "sr": "Dokaz o pravu stanovanja na adresi",
        "en": "Proof of the right to live at the address",
        "sl": "Dokazilo o pravici do prebivanja na naslovu"
      },
      "kratek_opis": {
        "sr": "Pripremi dokaz da imaš pravo da boraviš na adresi koju prijavljuješ.",
        "en": "Prepare proof that you have the right to live at the address you are registering.",
        "sl": "Pripravite dokazilo, da imate pravico prebivati na naslovu, ki ga prijavljate."
      },
      "podroben_opis": {
        "sr": "Primeri su ugovor o zakupu ili podzakupu i saglasnost vlasnika. U zavisnosti od smeštaja, traži odgovarajući dokaz od vlasnika ili pružaoca smeštaja.",
        "_meta": {
          "slug": "right-to-reside-at-address",
          "type": "ostalo"
        },
        "en": "Examples include a tenancy or subletting agreement and the owner''s consent. Ask the owner or accommodation provider for suitable evidence for your accommodation.",
        "sl": "Primeri so najemna ali podnajemna pogodba in soglasje lastnika. Ustrezno dokazilo glede na vrsto nastanitve zahtevajte od lastnika ali ponudnika nastanitve."
      },
      "pristojna_ustanova": {
        "sr": "Vlasnik ili pružalac smeštaja, prema vrsti dokaza",
        "en": "Owner or accommodation provider, depending on the type of evidence",
        "sl": "Lastnik ali ponudnik nastanitve, odvisno od vrste dokazila"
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
        "sr": "Predaj zahtev i dokumentaciju",
        "en": "Submit the application and documentation",
        "sl": "Predložite vlogo in dokumentacijo"
      },
      "opis": {
        "sr": "## Šta treba da uradiš?\n\n- Popuni obrazac 11/1, označi IZDAJO i potpiši ga.\n- Pripremi priloge iz checkliste, uključujući dokaz o studiranju.\n\n## Kome je namenjeno?\n\n- Studentima izvan EU i EGP za prvi zahtev po članu 44 ZTuj-2.\n- Ako si iz Švajcarske ili imaš studentsku dozvolu druge članice EU, proveri poseban režim.\n\n## Gde predaješ zahtev?\n\n- Ako zakonito boraviš u Sloveniji, predaj zahtev u upravnoj jedinici.\n- Iz inostranstva se obrati nadležnoj slovenačkoj ambasadi ili konzulatu.\n- Pitaj obrazovnu ustanovu da li može predati zahtev u tvoje ime.\n\n## Na koji rok da paziš?\n\n- Ako podnosiš zahtev u Sloveniji po članu 44 stav 6, predaj ga pre isteka dozvoljenog boravka.\n\n## Koliko košta?\n\n- Proveri ukupan iznos i način plaćanja kod organa koji prima zahtev.",
        "_meta": {
          "slug": "submit-study-permit-application",
          "summary": {
            "sr": "Pripremi obrazac 11/1 i priloge, pa predaj zahtev nadležnom organu.",
            "en": "Prepare Form 11/1 and the supporting documents, then submit the application to the competent authority.",
            "sl": "Pripravite obrazec 11/1 in priloge, nato pa vlogo predložite pristojnemu organu."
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
                "sr": "Dokaz prilažeš ako nemaš obavezno zdravstveno osiguranje u Sloveniji. Odgovarajuće osiguranje jeste uslov za dozvolu.",
                "en": "You must provide proof if you do not have compulsory health insurance in Slovenia. Appropriate insurance is a requirement for the permit.",
                "sl": "Če v Sloveniji nimate obveznega zdravstvenega zavarovanja, morate predložiti dokazilo o tem. Ustrezno zavarovanje je pogoj za izdajo dovoljenja."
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
                "sr": "Prilažeš samo ako upravna jedinica zatraži konkretan dokaz.",
                "en": "You only provide it if the administrative unit requests specific evidence.",
                "sl": "To predložite le, če upravna enota zahteva konkretna dokazila."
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
            ],
            "en": [
              {
                "title": "What do you need to do?",
                "markdown": "- Fill in Form 11/1, mark IZDAJO (first issue) and sign it.\n- Prepare the supporting documents on the checklist, including proof of studies.",
                "type": "actions",
                "items": [
                  "Fill in Form 11/1, mark IZDAJO (first issue) and sign it.",
                  "Prepare the supporting documents on the checklist, including proof of studies."
                ]
              },
              {
                "title": "Who is this for?",
                "markdown": "- This first application under Article 44 of the Foreigners Act (ZTuj-2) is for students from outside the EU and EEA.\n- If you are from Switzerland or hold a residence permit for studies from another EU member state, check which special rules apply.",
                "type": "eligibility",
                "items": [
                  "This first application under Article 44 of the Foreigners Act (ZTuj-2) is for students from outside the EU and EEA.",
                  "If you are from Switzerland or hold a residence permit for studies from another EU member state, check which special rules apply."
                ]
              },
              {
                "title": "Where do you submit the application?",
                "markdown": "- If you are lawfully staying in Slovenia, submit the application at an administrative unit.\n- If you are abroad, contact the competent Slovenian embassy or consulate.\n- Ask your educational institution whether it can submit the application on your behalf.",
                "type": "location",
                "items": [
                  "If you are lawfully staying in Slovenia, submit the application at an administrative unit.",
                  "If you are abroad, contact the competent Slovenian embassy or consulate.",
                  "Ask your educational institution whether it can submit the application on your behalf."
                ]
              },
              {
                "title": "What deadline applies?",
                "markdown": "- If you apply in Slovenia under Article 44(6), submit your application before your permitted stay expires.",
                "type": "deadline",
                "items": [
                  "If you apply in Slovenia under Article 44(6), submit your application before your permitted stay expires."
                ]
              },
              {
                "title": "How much does it cost?",
                "markdown": "- Check the total fee and payment method with the authority receiving the application.",
                "type": "fees",
                "items": [
                  "Check the total fee and payment method with the authority receiving the application."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kaj morate storiti?",
                "markdown": "- Izpolnite obrazec 11/1, označite IZDAJO in ga podpišite.\n- Pripravite priloge s kontrolnega seznama, vključno z dokazilom o študiju.",
                "type": "actions",
                "items": [
                  "Izpolnite obrazec 11/1, označite IZDAJO in ga podpišite.",
                  "Pripravite priloge s kontrolnega seznama, vključno z dokazilom o študiju."
                ]
              },
              {
                "title": "Komu je namenjena vloga?",
                "markdown": "- Prva vloga po 44. členu Zakona o tujcih (ZTuj-2) je namenjena študentom iz držav zunaj EU in EGP.\n- Če ste iz Švice ali imate dovoljenje za prebivanje zaradi študija iz druge države članice EU, preverite posebna pravila.",
                "type": "eligibility",
                "items": [
                  "Prva vloga po 44. členu Zakona o tujcih (ZTuj-2) je namenjena študentom iz držav zunaj EU in EGP.",
                  "Če ste iz Švice ali imate dovoljenje za prebivanje zaradi študija iz druge države članice EU, preverite posebna pravila."
                ]
              },
              {
                "title": "Kje oddate vlogo?",
                "markdown": "- Če v Sloveniji zakonito bivate, oddajte vlogo na upravni enoti.\n- Če ste v tujini, se obrnite na pristojno slovensko veleposlaništvo ali konzulat.\n- Vprašajte izobraževalno ustanovo, ali lahko vlogo odda v vašem imenu.",
                "type": "location",
                "items": [
                  "Če v Sloveniji zakonito bivate, oddajte vlogo na upravni enoti.",
                  "Če ste v tujini, se obrnite na pristojno slovensko veleposlaništvo ali konzulat.",
                  "Vprašajte izobraževalno ustanovo, ali lahko vlogo odda v vašem imenu."
                ]
              },
              {
                "title": "Kateri rok velja?",
                "markdown": "- Če vlogo v Sloveniji vlagate po šestem odstavku 44. člena, jo oddajte pred iztekom dovoljenega bivanja.",
                "type": "deadline",
                "items": [
                  "Če vlogo v Sloveniji vlagate po šestem odstavku 44. člena, jo oddajte pred iztekom dovoljenega bivanja."
                ]
              },
              {
                "title": "Koliko stane?",
                "markdown": "- Pri organu, ki sprejema vlogo, preverite skupni znesek in način plačila.",
                "type": "fees",
                "items": [
                  "Pri organu, ki sprejema vlogo, preverite skupni znesek in način plačila."
                ]
              }
            ]
          }
        },
        "en": "## What do you need to do?\n\n- Fill in Form 11/1, mark IZDAJO (first issue) and sign it.\n- Prepare the supporting documents on the checklist, including proof of studies.\n\n## Who is this for?\n\n- This first application under Article 44 of the Foreigners Act (ZTuj-2) is for students from outside the EU and EEA.\n- If you are from Switzerland or hold a residence permit for studies from another EU member state, check which special rules apply.\n\n## Where do you submit the application?\n\n- If you are lawfully staying in Slovenia, submit the application at an administrative unit.\n- If you are abroad, contact the competent Slovenian embassy or consulate.\n- Ask your educational institution whether it can submit the application on your behalf.\n\n## What deadline applies?\n\n- If you apply in Slovenia under Article 44(6), submit your application before your permitted stay expires.\n\n## How much does it cost?\n\n- Check the total fee and payment method with the authority receiving the application.",
        "sl": "## Kaj morate storiti?\n\n- Izpolnite obrazec 11/1, označite IZDAJO in ga podpišite.\n- Pripravite priloge s kontrolnega seznama, vključno z dokazilom o študiju.\n\n## Komu je namenjena vloga?\n\n- Prva vloga po 44. členu Zakona o tujcih (ZTuj-2) je namenjena študentom iz držav zunaj EU in EGP.\n- Če ste iz Švice ali imate dovoljenje za prebivanje zaradi študija iz druge države članice EU, preverite posebna pravila.\n\n## Kje oddate vlogo?\n\n- Če v Sloveniji zakonito bivate, oddajte vlogo na upravni enoti.\n- Če ste v tujini, se obrnite na pristojno slovensko veleposlaništvo ali konzulat.\n- Vprašajte izobraževalno ustanovo, ali lahko vlogo odda v vašem imenu.\n\n## Kateri rok velja?\n\n- Če vlogo v Sloveniji vlagate po šestem odstavku 44. člena, jo oddajte pred iztekom dovoljenega bivanja.\n\n## Koliko stane?\n\n- Pri organu, ki sprejema vlogo, preverite skupni znesek in način plačila."
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "495340ae-fb78-54de-89d4-678b5bdedef4",
      "vrstni_red": 2,
      "naziv": {
        "sr": "Daj biometrijske podatke",
        "en": "Provide biometric data",
        "sl": "Posredujte biometrične podatke"
      },
      "opis": {
        "sr": "## Šta treba da uradiš?\n\n- Daj otiske prstiju prema uputstvu organa, obično pri predaji zahteva.\n- Fotografiju ili njen referentni broj pripremi uz dokumentaciju iz prvog koraka.\n\n## Gde daješ otiske?\n\n- Na upravnoj jedinici ili u slovenačkoj ambasadi ili konzulatu, prema uputstvu organa.\n- Ako zahtev predaje obrazovna ustanova, proveri kada i gde dolaziš lično.",
        "_meta": {
          "slug": "provide-biometrics",
          "summary": {
            "sr": "Daj otiske prstiju i prati uputstvo organa za fotografiju.",
            "en": "Give your fingerprints and follow the authority’s instructions about the photograph.",
            "sl": "Oddajte prstne odtise in upoštevajte navodila pristojnega organa glede fotografije."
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
            ],
            "en": [
              {
                "title": "What do you need to do?",
                "markdown": "- Give your fingerprints as instructed by the authority, usually when submitting the application.\n- Prepare the photograph or its reference number with the documents from the first step.",
                "type": "actions",
                "items": [
                  "Give your fingerprints as instructed by the authority, usually when submitting the application.",
                  "Prepare the photograph or its reference number with the documents from the first step."
                ]
              },
              {
                "title": "Where do you give your fingerprints?",
                "markdown": "- At the administrative unit or at a Slovenian embassy or consulate, as instructed by the authority.\n- If your educational institution submits the application, check when and where you need to appear in person.",
                "type": "location",
                "items": [
                  "At the administrative unit or at a Slovenian embassy or consulate, as instructed by the authority.",
                  "If your educational institution submits the application, check when and where you need to appear in person."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kaj morate storiti?",
                "markdown": "- Oddajte prstne odtise po navodilih pristojnega organa, običajno ob oddaji vloge.\n- Fotografijo ali njeno referenčno številko pripravite skupaj s prilogami iz prvega koraka.",
                "type": "actions",
                "items": [
                  "Oddajte prstne odtise po navodilih pristojnega organa, običajno ob oddaji vloge.",
                  "Fotografijo ali njeno referenčno številko pripravite skupaj s prilogami iz prvega koraka."
                ]
              },
              {
                "title": "Kje oddate prstne odtise?",
                "markdown": "- Na upravni enoti ali na slovenskem veleposlaništvu ali konzulatu, po navodilih organa.\n- Če vlogo odda izobraževalna ustanova, preverite, kdaj in kam morate priti osebno.",
                "type": "location",
                "items": [
                  "Na upravni enoti ali na slovenskem veleposlaništvu ali konzulatu, po navodilih organa.",
                  "Če vlogo odda izobraževalna ustanova, preverite, kdaj in kam morate priti osebno."
                ]
              }
            ]
          }
        },
        "en": "## What do you need to do?\n\n- Give your fingerprints as instructed by the authority, usually when submitting the application.\n- Prepare the photograph or its reference number with the documents from the first step.\n\n## Where do you give your fingerprints?\n\n- At the administrative unit or at a Slovenian embassy or consulate, as instructed by the authority.\n- If your educational institution submits the application, check when and where you need to appear in person.",
        "sl": "## Kaj morate storiti?\n\n- Oddajte prstne odtise po navodilih pristojnega organa, običajno ob oddaji vloge.\n- Fotografijo ali njeno referenčno številko pripravite skupaj s prilogami iz prvega koraka.\n\n## Kje oddate prstne odtise?\n\n- Na upravni enoti ali na slovenskem veleposlaništvu ali konzulatu, po navodilih organa.\n- Če vlogo odda izobraževalna ustanova, preverite, kdaj in kam morate priti osebno."
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "0b088eea-6601-55ce-ab43-1aa1b88b6dfa",
      "vrstni_red": 3,
      "naziv": {
        "sr": "Obrada zahteva u upravnoj jedinici",
        "en": "Application review at the administrative unit",
        "sl": "Obravnava vloge na upravni enoti"
      },
      "opis": {
        "sr": "## Šta treba da uradiš?\n\n- Prati obaveštenja dok upravna jedinica proverava zahtev.\n- Ako traže dopunu, dostavi navedeni dokaz u roku i na način iz poziva.",
        "_meta": {
          "slug": "application-review",
          "summary": {
            "sr": "Prati obaveštenja dok upravna jedinica proverava zahtev i priloge.",
            "en": "Follow the notifications while the administrative unit verifies the request and the attachments.",
            "sl": "Sledite obvestilom, medtem ko upravna enota preverja zahtevek in priloge."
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
            ],
            "en": [
              {
                "title": "What do you need to do?",
                "markdown": "- Check for notices while the administrative unit reviews your application.\n- If the authority asks for additional evidence, provide the specified document by the deadline and in the manner stated in the notice.",
                "type": "actions",
                "items": [
                  "Check for notices while the administrative unit reviews your application.",
                  "If the authority asks for additional evidence, provide the specified document by the deadline and in the manner stated in the notice."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kaj morate storiti?",
                "markdown": "- Spremljajte obvestila, medtem ko upravna enota preverja vlogo.\n- Če organ zahteva dopolnitev, predložite navedeno dokazilo v roku in na način iz poziva.",
                "type": "actions",
                "items": [
                  "Spremljajte obvestila, medtem ko upravna enota preverja vlogo.",
                  "Če organ zahteva dopolnitev, predložite navedeno dokazilo v roku in na način iz poziva."
                ]
              }
            ]
          }
        },
        "en": "## What do you need to do?\n\n- Check for notices while the administrative unit reviews your application.\n- If the authority asks for additional evidence, provide the specified document by the deadline and in the manner stated in the notice.",
        "sl": "## Kaj morate storiti?\n\n- Spremljajte obvestila, medtem ko upravna enota preverja vlogo.\n- Če organ zahteva dopolnitev, predložite navedeno dokazilo v roku in na način iz poziva."
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "c3c98206-bf9a-5035-a845-681b7be09ebc",
      "vrstni_red": 4,
      "naziv": {
        "sr": "Odluka o izdavanju dozvole",
        "en": "Decision on the permit application",
        "sl": "Odločba o izdaji dovoljenja"
      },
      "opis": {
        "sr": "## Šta treba da uradiš?\n\n- Prati obaveštenja o odluci.\n- Ako je zahtev odobren, prati uputstvo za lično preuzimanje.\n- Ako je zahtev odbijen, pročitaj obrazloženje i pouku o pravnom sredstvu.",
        "_meta": {
          "slug": "permit-decision",
          "summary": {
            "sr": "Prati obaveštenje o ishodu zahteva.",
            "en": "Follow the notification of the outcome of the request.",
            "sl": "Spremljajte obvestilo o izidu zahtevka."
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
            ],
            "en": [
              {
                "title": "What should you do?",
                "markdown": "- Follow updates on the decision.\n- If the request is approved, follow the instructions for in-person collection.\n- If the request has been refused, read the reasons and the guidance on the legal remedy.",
                "type": "actions",
                "items": [
                  "Follow updates on the decision.",
                  "If the request is approved, follow the instructions for in-person collection.",
                  "If the request has been refused, read the reasons and the guidance on the legal remedy."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kaj morate storiti?",
                "markdown": "- Spremljajte obvestila o odločitvi.\n- Če je vloga odobrena, upoštevajte navodila za osebni prevzem.\n- Če je vloga zavrnjena, preberite obrazložitev in pouk o pravnem sredstvu.",
                "type": "actions",
                "items": [
                  "Spremljajte obvestila o odločitvi.",
                  "Če je vloga odobrena, upoštevajte navodila za osebni prevzem.",
                  "Če je vloga zavrnjena, preberite obrazložitev in pouk o pravnem sredstvu."
                ]
              }
            ]
          }
        },
        "en": "## What should you do?\n\n- Follow updates on the decision.\n- If the request is approved, follow the instructions for in-person collection.\n- If the request has been refused, read the reasons and the guidance on the legal remedy.",
        "sl": "## Kaj morate storiti?\n\n- Spremljajte obvestila o odločitvi.\n- Če je vloga odobrena, upoštevajte navodila za osebni prevzem.\n- Če je vloga zavrnjena, preberite obrazložitev in pouk o pravnem sredstvu."
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "ba2f9301-faee-5348-a226-f67cd282378f",
      "vrstni_red": 5,
      "naziv": {
        "sr": "Lično preuzmi boravišnu karticu",
        "en": "Collect your residence card in person",
        "sl": "Osebno prevzemite kartico dovoljenja za prebivanje"
      },
      "opis": {
        "sr": "## Šta treba da uradiš?\n\n- Ako je zahtev odobren, preuzmi karticu lično kod organa navedenog u obaveštenju.\n- Proveri da li ti treba termin.\n\n## Šta dobijaš?\n\n- Dobijaš boravišnu karticu. Proveri lične podatke i datum isteka.",
        "_meta": {
          "slug": "collect-permit-card",
          "summary": {
            "sr": "Ako je zahtev odobren, preuzmi karticu kod organa navedenog u pozivu.",
            "en": "If the request is approved, collect the card from the authority specified in the notification.",
            "sl": "Če je vloga odobrena, kartico prevzemite pri organu, navedenem v obvestilu."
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
                "sr": "Dobijaš je kada organ odobri zahtev.",
                "en": "You receive the card when the authority approves the application.",
                "sl": "Kartico prejmete, ko organ odobri vlogo."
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
            ],
            "en": [
              {
                "title": "What should you do?",
                "markdown": "- If the request is approved, collect the card in person from the body specified in the notification.\n- Check if you need an appointment.",
                "type": "actions",
                "items": [
                  "If the request is approved, collect the card in person from the body specified in the notification.",
                  "Check if you need an appointment."
                ]
              },
              {
                "title": "What do you get?",
                "markdown": "- You are receiving a residence permit card. Check your personal details and the expiry date.",
                "type": "result",
                "items": [
                  "You are receiving a residence permit card. Check your personal details and the expiry date."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kaj morate storiti?",
                "markdown": "- Če je vloga odobrena, kartico osebno prevzemite pri organu, navedenem v obvestilu.\n- Preverite, ali potrebujete termin.",
                "type": "actions",
                "items": [
                  "Če je vloga odobrena, kartico osebno prevzemite pri organu, navedenem v obvestilu.",
                  "Preverite, ali potrebujete termin."
                ]
              },
              {
                "title": "Kaj prejmete?",
                "markdown": "- Prejeli boste kartico dovoljenja za prebivanje. Preverite osebne podatke in datum veljavnosti.",
                "type": "result",
                "items": [
                  "Prejeli boste kartico dovoljenja za prebivanje. Preverite osebne podatke in datum veljavnosti."
                ]
              }
            ]
          }
        },
        "en": "## What should you do?\n\n- If the request is approved, collect the card in person from the body specified in the notification.\n- Check if you need an appointment.\n\n## What do you get?\n\n- You are receiving a residence permit card. Check your personal details and the expiry date.",
        "sl": "## Kaj morate storiti?\n\n- Če je vloga odobrena, kartico osebno prevzemite pri organu, navedenem v obvestilu.\n- Preverite, ali potrebujete termin.\n\n## Kaj prejmete?\n\n- Prejeli boste kartico dovoljenja za prebivanje. Preverite osebne podatke in datum veljavnosti."
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "fa6bd742-7ef8-5b15-9a9e-40e81ee1cc04",
      "vrstni_red": 6,
      "naziv": {
        "sr": "Prijavi privremenu adresu u Sloveniji",
        "en": "Register a temporary address in Slovenia",
        "sl": "Prijavite začasno prebivališče v Sloveniji"
      },
      "opis": {
        "sr": "## Šta treba da uradiš?\n\n- Prijavi adresu na kojoj stvarno boraviš ili proveri da li prijavu obavlja tvoj smeštaj.\n- Ako prijavljuješ samostalno, koristi upravnu jedinicu ili eUpravu uz elektronsku identifikaciju.\n- Pripremi dokaz o pravu stanovanja ako je potreban za tvoj slučaj.\n\n## Koji je rok?\n\n- Ako već stanuješ na adresi, prijava je u roku od 8 dana od uručenja dozvole.\n- Ako se useljavaš nakon dobijanja dozvole, rok je 8 dana od useljenja.\n- Ako te smeštaj vodi kao gosta, obavesti ga o uručenju dozvole u roku od 3 dana.",
        "_meta": {
          "slug": "register-temporary-address",
          "summary": {
            "sr": "Nakon preuzimanja kartice proveri da li ti je privremena adresa prijavljena i po potrebi je prijavi.",
            "en": "After collecting the card, check if your temporary address has been registered and, if necessary, register it.",
            "sl": "Ko prevzamete kartico, preverite, ali je vaš začasni naslov že vpisan, in ga po potrebi vpišite."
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
                "sr": "Prilažeš kada samostalno prijavljuješ adresu i za tebe ne važi zakonski izuzetak.",
                "en": "Provide this if you register your address yourself and no statutory exemption applies.",
                "sl": "Dokazilo predložite, če naslov prijavljate sami in za vas ne velja zakonska izjema."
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
            ],
            "en": [
              {
                "title": "What do you need to do?",
                "markdown": "- Register the address where you actually live or check whether your accommodation provider registers it for you.\n- If you register yourself, contact an administrative unit or use eUprava with electronic identification.\n- Prepare proof of your right to live at the address if it is required in your case.",
                "type": "actions",
                "items": [
                  "Register the address where you actually live or check whether your accommodation provider registers it for you.",
                  "If you register yourself, contact an administrative unit or use eUprava with electronic identification.",
                  "Prepare proof of your right to live at the address if it is required in your case."
                ]
              },
              {
                "title": "What deadline applies?",
                "markdown": "- If you already live at the address, register it within 8 days of the permit being served on you.\n- If you move in after receiving the permit, the deadline is 8 days from moving in.\n- If your accommodation provider lists you as a guest, tell them within 3 days of receiving the permit.",
                "type": "deadline",
                "items": [
                  "If you already live at the address, register it within 8 days of the permit being served on you.",
                  "If you move in after receiving the permit, the deadline is 8 days from moving in.",
                  "If your accommodation provider lists you as a guest, tell them within 3 days of receiving the permit."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kaj morate storiti?",
                "markdown": "- Prijavite naslov, na katerem dejansko prebivate, ali preverite, ali vas prijavi ponudnik nastanitve.\n- Če se prijavljate sami, se obrnite na upravno enoto ali uporabite eUpravo z elektronsko identifikacijo.\n- Pripravite dokazilo o pravici do prebivanja na naslovu, če je v vašem primeru potrebno.",
                "type": "actions",
                "items": [
                  "Prijavite naslov, na katerem dejansko prebivate, ali preverite, ali vas prijavi ponudnik nastanitve.",
                  "Če se prijavljate sami, se obrnite na upravno enoto ali uporabite eUpravo z elektronsko identifikacijo.",
                  "Pripravite dokazilo o pravici do prebivanja na naslovu, če je v vašem primeru potrebno."
                ]
              },
              {
                "title": "Kateri rok velja?",
                "markdown": "- Če na naslovu že stanujete, ga prijavite v 8 dneh od vročitve dovoljenja.\n- Če se vselite po prejemu dovoljenja, je rok 8 dni od vselitve.\n- Če vas ponudnik nastanitve vodi kot gosta, ga o vročitvi dovoljenja obvestite v 3 dneh.",
                "type": "deadline",
                "items": [
                  "Če na naslovu že stanujete, ga prijavite v 8 dneh od vročitve dovoljenja.",
                  "Če se vselite po prejemu dovoljenja, je rok 8 dni od vselitve.",
                  "Če vas ponudnik nastanitve vodi kot gosta, ga o vročitvi dovoljenja obvestite v 3 dneh."
                ]
              }
            ]
          }
        },
        "en": "## What do you need to do?\n\n- Register the address where you actually live or check whether your accommodation provider registers it for you.\n- If you register yourself, contact an administrative unit or use eUprava with electronic identification.\n- Prepare proof of your right to live at the address if it is required in your case.\n\n## What deadline applies?\n\n- If you already live at the address, register it within 8 days of the permit being served on you.\n- If you move in after receiving the permit, the deadline is 8 days from moving in.\n- If your accommodation provider lists you as a guest, tell them within 3 days of receiving the permit.",
        "sl": "## Kaj morate storiti?\n\n- Prijavite naslov, na katerem dejansko prebivate, ali preverite, ali vas prijavi ponudnik nastanitve.\n- Če se prijavljate sami, se obrnite na upravno enoto ali uporabite eUpravo z elektronsko identifikacijo.\n- Pripravite dokazilo o pravici do prebivanja na naslovu, če je v vašem primeru potrebno.\n\n## Kateri rok velja?\n\n- Če na naslovu že stanujete, ga prijavite v 8 dneh od vročitve dovoljenja.\n- Če se vselite po prejemu dovoljenja, je rok 8 dni od vselitve.\n- Če vas ponudnik nastanitve vodi kot gosta, ga o vročitvi dovoljenja obvestite v 3 dneh."
      },
      "ciljna_skupina": "NON_EU"
    }
  ],
  "institutions": [
    "upravna_enota"
  ]
}'::jsonb;
    process_id uuid;
    step record;
    doc record;
    doc_id uuid;
    link jsonb;
    document_ids jsonb := '{}';
    institution_ids jsonb;
    missing_institution text;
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

    -- An explicit list manages links only for this guide. Legacy manifests leave them as they are.
    if content ? 'institutions' then
        select coalesce(jsonb_object_agg(i.koda, i.id), '{}'::jsonb)
        into institution_ids
        from public.ustanove i
        where (content->'institutions') ? i.koda;

        select code into missing_institution
        from jsonb_array_elements_text(content->'institutions') as institutions(code)
        where not (institution_ids ? code)
        limit 1;
        if found then
            raise exception 'Unknown institution % in %. Use a code from public.ustanove.',
                missing_institution, content->>'koda';
        end if;

        delete from public.postopek_ustanove
        where postopek_id = process_id
          and not exists (
              select 1 from jsonb_each_text(institution_ids) as i(code, id)
              where i.id::uuid = ustanova_id
          );
        insert into public.postopek_ustanove (postopek_id, ustanova_id, vrstni_red)
        select process_id, (institution_ids->>code)::uuid, position::smallint
        from jsonb_array_elements_text(content->'institutions') with ordinality as institutions(code, position)
        on conflict (postopek_id, ustanova_id) do update set vrstni_red = excluded.vrstni_red;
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
        "sr": "Obrazac 11/1 – zahtev za boravak radi studiranja",
        "en": "Form 11/1 – Application for a temporary residence permit for studies",
        "sl": "Obrazec 11/1 – prošnja za dovoljenje za začasno prebivanje zaradi študija"
      },
      "kratek_opis": {
        "sr": "Preuzmi slovenački obrazac za izdavanje ili produženje dozvole.",
        "en": "Download the Slovenian form for issuing or extending a permit.",
        "sl": "Prenesite si slovenski obrazec za izdajo ali podaljšanje dovoljenja."
      },
      "podroben_opis": {
        "sr": "Na obrascu označi IZDAJO za prvi zahtev ili PODALJŠANJE za produženje, pa popuni rubrike za izabrani postupak.",
        "_meta": {
          "slug": "study-permit-form-11-1",
          "type": "obrazac"
        },
        "en": "On the form, mark IZDAJO (first issue) or PODALJŠANJE (renewal), then complete the fields for the selected procedure.",
        "sl": "Na obrazcu označite IZDAJO za prvo vlogo ali PODALJŠANJE za podaljšanje dovoljenja in izpolnite polja za izbrani postopek."
      },
      "pristojna_ustanova": {
        "sr": "Ministrstvo za notranje zadeve (Infotujci)",
        "en": "Ministry of the Interior (Infotujci)",
        "sl": "Ministrstvo za notranje zadeve (Infotujci)"
      },
      "obrazec_url": "https://infotujci.si/wp-content/uploads/2026/06/11d3d-Dovoljenje-za-zacasno-prebivanje-zaradi-studija-44.-clen.pdf",
      "polozaj_na_seznamu": 1
    },
    "identity-photo": {
      "id": "1bf4bb8f-d80a-52b4-a31b-baf60483b65f",
      "naziv": {
        "sr": "Lična fotografija ili elektronski referentni broj",
        "en": "ID photograph or electronic reference number",
        "sl": "Fotografija za dokument ali elektronska referenčna številka"
      },
      "kratek_opis": {
        "sr": "Priloži fotografiju za dokument ili navedi referentni broj iz elektronskog repozitorijuma fotografija.",
        "en": "Attach a photograph for the document or provide the reference number from the electronic photo repository.",
        "sl": "Priložite fotografijo za dokument ali navedite referenčno številko iz elektronske zbirke fotografij."
      },
      "podroben_opis": {
        "sr": "Kod fotografa traži fotografiju za slovenačku boravišnu karticu. Ako dobiješ referentni broj iz elektronskog repozitorijuma, koristi ga u polju Ref. št.",
        "_meta": {
          "slug": "identity-photo",
          "type": "ostalo"
        },
        "en": "Ask a photographer for a photograph for your Slovenian residence permit card. If you receive a reference number from the electronic photo repository, enter it in the Ref. št. field.",
        "sl": "Pri fotografu zahtevajte fotografijo za slovensko kartico dovoljenja za prebivanje. Če dobite referenčno številko iz elektronskega odložišča, jo vpišite v polje Ref. št."
      },
      "pristojna_ustanova": {
        "sr": "Fotograf",
        "en": "Photographer",
        "sl": "Fotograf"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 2
    },
    "passport": {
      "id": "3a80059b-4c17-5be4-b9e4-cfdba6774d6d",
      "naziv": {
        "sr": "Važeći pasoš",
        "en": "Valid passport",
        "sl": "Veljaven potni list"
      },
      "kratek_opis": {
        "sr": "Pripremi važeći pasoš.",
        "en": "Prepare a valid passport.",
        "sl": "Pripravi veljaven potni list."
      },
      "podroben_opis": {
        "sr": "Ako ti treba novi pasoš, obrati se nadležnom organu svoje države. Način predaje i posebne uslove važenja proveri u uputstvu za korak.",
        "_meta": {
          "slug": "passport",
          "type": "licni_dokument"
        },
        "en": "If you need a new passport, contact the competent authority in your country. Check the instructions for this step for submission details and any special validity requirements.",
        "sl": "Če potrebuješ nov potni list, se obrni na pristojni organ svoje države. Način oddaje in posebne pogoje veljavnosti preveri v navodilih za korak."
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje pasoša",
        "en": "The authority in your country responsible for issuing passports",
        "sl": "Organ tvoje države, pristojen za izdajo potnih listov"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 3
    },
    "health-insurance": {
      "id": "00121247-4be7-5ea1-b301-91c8358063e0",
      "naziv": {
        "sr": "Dokaz o zdravstvenom osiguranju",
        "en": "Proof of health insurance",
        "sl": "Dokazilo o zdravstvenem zavarovanju"
      },
      "kratek_opis": {
        "sr": "Traži dokaz da osiguranje pokriva bar hitne zdravstvene usluge u Sloveniji.",
        "en": "Get proof that your insurance covers at least emergency health services in Slovenia.",
        "sl": "Pridobite dokazilo, da zavarovanje krije najmanj nujne zdravstvene storitve v Sloveniji."
      },
      "podroben_opis": {
        "sr": "Dokaz izdaje tvoj osiguravač. Ako si obavezno osiguran u Sloveniji, navedi to u obrascu. Upravna enota podatak pribavlja službenim putem.",
        "_meta": {
          "slug": "health-insurance",
          "type": "potvrda"
        },
        "en": "Your insurer issues the proof. If you have compulsory health insurance in Slovenia, state this on the form. The administrative unit obtains the information through official channels.",
        "sl": "Dokazilo izda zavarovalnica. Če ste v Sloveniji obvezno zdravstveno zavarovani, to navedite na obrazcu. Upravna enota podatek pridobi po uradni dolžnosti."
      },
      "pristojna_ustanova": {
        "sr": "Tvoj osiguravač ili slovenačka evidencija obaveznog osiguranja",
        "en": "Your insurer or the Slovenian compulsory health insurance register",
        "sl": "Vaša zavarovalnica ali slovenska evidenca obveznega zdravstvenega zavarovanja"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 4
    },
    "means-of-support": {
      "id": "455ffd4d-0af8-5a14-9ca1-90cdab8583de",
      "naziv": {
        "sr": "Dokaz o dovoljnim sredstvima za izdržavanje",
        "en": "Proof of sufficient means of subsistence",
        "sl": "Dokazilo o zadostnih sredstvih za preživljanje"
      },
      "kratek_opis": {
        "sr": "Dokaži izvor sredstava za vreme boravka.",
        "en": "Provide proof of your source of funds for the duration of your stay.",
        "sl": "Predložite dokazilo o viru sredstev za čas vašega bivanja."
      },
      "podroben_opis": {
        "sr": "U zavisnosti od izvora, traži izvod od banke ili potvrdu od davaoca stipendije. Zakon vezuje mesečni minimum za slovenački osnovni iznos minimalnog dohotka (osnovni znesek minimalnega dohodka). Ako su roditelji po pravu tvoje države dužni da te izdržavaju, Infotujci navodi overenu i prevedenu izjavu roditelja kao prihvatljiv dokaz.",
        "_meta": {
          "slug": "means-of-support",
          "type": "potvrda"
        },
        "en": "Depending on the source of your funds, ask for a bank statement or a certificate from the scholarship provider. The law links the monthly minimum to Slovenia’s basic minimum income amount (osnovni znesek minimalnega dohodka). If your parents must support you under the law of your country, Infotujci lists a certified, translated statement from them as acceptable evidence.",
        "sl": "Glede na vir sredstev zahtevajte bančni izpisek ali potrdilo štipenditorja. Zakon mesečni minimum veže na slovenski osnovni znesek minimalnega dohodka. Če so vas starši po pravu vaše države dolžni preživljati, Infotujci kot sprejemljivo dokazilo navaja overjeno in prevedeno izjavo staršev."
      },
      "pristojna_ustanova": {
        "sr": "Banka, davalac stipendije ili drugi izdavalac, prema izvoru sredstava",
        "en": "Bank, scholarship provider or other issuer, according to the source of funds",
        "sl": "Banka, ponudnik štipendije ali drug izdajatelj, odvisno od vira sredstev"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 5
    },
    "study-admission": {
      "id": "00562d55-4fc6-538d-b842-54352189c8f0",
      "naziv": {
        "sr": "Potvrda o upisu ili odgovarajući dokaz o prijemu",
        "en": "Certificate of enrolment or other suitable proof of admission",
        "sl": "Potrdilo o vpisu ali ustrezno dokazilo o sprejemu"
      },
      "kratek_opis": {
        "sr": "Od ustanove traži potrdilo o vpisu ili drugi dokaz o prijemu koji odgovara tvom programu.",
        "en": "Ask the institution for a potrdilo o vpisu or other proof of admission that fits your programme.",
        "sl": "Pri ustanovi zaprosi za potrdilo o vpisu ali drugo dokazilo o sprejemu, ki ustreza tvojemu programu."
      },
      "podroben_opis": {
        "sr": "Za redovne studije obrati se studentskoj službi ustanove. Za razmenu ili obuku traži dokaz od ustanove ili organizacije koja vodi program. U odgovarajućim slučajevima potvrdu može izdati nadležni državni organ ili davalac stipendije.",
        "_meta": {
          "slug": "study-admission",
          "type": "potvrda"
        },
        "en": "For regular studies, contact the institution’s student services. For an exchange or training programme, ask the institution or organisation that runs it. Where applicable, the relevant public authority or scholarship provider can issue the certificate.",
        "sl": "Pri rednem študiju se obrni na študentski referat ustanove. Za izmenjavo ali usposabljanje zaprosi za dokazilo pri ustanovi ali organizaciji, ki izvaja program. Kjer je ustrezno, lahko potrdilo izda pristojni državni organ ali štipenditor."
      },
      "pristojna_ustanova": {
        "sr": "Obrazovna ustanova ili drugi nadležni izdavalac za tvoj program",
        "en": "The educational institution or another competent issuer for your programme",
        "sl": "Izobraževalna ustanova ali drug pristojni izdajatelj za tvoj program"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 6
    },
    "criminal-record": {
      "id": "068dc163-d881-5c93-82e5-48ac80a1bdd7",
      "naziv": {
        "sr": "Potvrda iz kaznene evidencije matične države",
        "en": "Criminal record certificate from your home country",
        "sl": "Potrdilo iz kazenske evidence matične države"
      },
      "kratek_opis": {
        "sr": "Priloži potvrdu za prvi zahtev ili pri produženju ako je organ zatraži.",
        "en": "Provide the certificate with your first application. For a renewal, provide it if the authority requests it.",
        "sl": "Potrdilo priložite pri prvi vlogi. Pri podaljšanju ga priložite, če ga organ zahteva."
      },
      "podroben_opis": {
        "sr": "Zatraži potvrdu kod organa koji vodi kaznenu evidenciju u tvojoj matičnoj državi. Kod slovenačkog organa koji prima zahtev proveri da li za tu ispravu traži prevod ili overu.",
        "_meta": {
          "slug": "criminal-record",
          "type": "potvrda"
        },
        "en": "Request the certificate from the authority that keeps criminal records in your home country. Check with the Slovenian authority receiving your application whether it requires translation or certification.",
        "sl": "Za potrdilo zaprosite pri organu, ki vodi kazensko evidenco v vaši matični državi. Pri slovenskem organu, ki sprejema vlogo, preverite, ali zahteva prevod ali overitev listine."
      },
      "pristojna_ustanova": {
        "sr": "Organ matične države nadležan za kaznenu evidenciju",
        "en": "The competent authority of the home state for criminal records",
        "sl": "Pristojni organ matične države za kazenske evidence"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 7
    },
    "additional-evidence": {
      "id": "fb8f1bcd-5eb5-5ed1-a171-a30d998cce6a",
      "naziv": {
        "sr": "Dodatni dokazi po zahtevu upravne jedinice",
        "en": "Additional evidence upon request of the administrative unit",
        "sl": "Dodatna dokazila na zahtevo upravne enote"
      },
      "kratek_opis": {
        "sr": "Priloži dodatne isprave koje upravna jedinica traži za tvoj slučaj.",
        "en": "Provide the additional documents that the administrative unit is requesting for your case.",
        "sl": "Predložite dodatne dokumente, ki jih upravna enota zahteva v zvezi z vašo zadevo."
      },
      "podroben_opis": {
        "sr": "U pozivu za dopunu proveri koji dokaz treba da dostaviš, kako da ga predaš i u kom roku.",
        "_meta": {
          "slug": "additional-evidence",
          "type": "ostalo"
        },
        "en": "Check the notice requesting additional evidence for the document you need, how to submit it and the deadline.",
        "sl": "V pozivu za dopolnitev preverite, katero dokazilo morate predložiti, kako ga predložiti in do kdaj."
      },
      "pristojna_ustanova": {
        "sr": "Izdavalac zavisi od traženog dokaza",
        "en": "The issuer depends on the requested evidence.",
        "sl": "Izdajatelj je odvisen od zahtevanega dokazila."
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 8
    },
    "study-permit-renewal-filing-certificate": {
      "id": "4ae1bbfe-6cfc-55aa-973b-ddecacddc302",
      "naziv": {
        "sr": "Potvrda o blagovremeno podnetom zahtevu za produženje",
        "en": "Certificate of a timely renewal application",
        "sl": "Potrdilo o pravočasno vloženi vlogi za podaljšanje"
      },
      "kratek_opis": {
        "sr": "Sačuvaj potvrdu koju dobijaš nakon blagovremene predaje.",
        "en": "Keep the certificate you receive after submitting your application on time.",
        "sl": "Shranite potrdilo, ki ga prejmete po pravočasni oddaji vloge."
      },
      "podroben_opis": {
        "sr": "Po isteku prethodne dozvole potvrda omogućava boravak u Sloveniji do konačne odluke o zahtevu za produženje studentske dozvole.",
        "_meta": {
          "slug": "study-permit-renewal-filing-certificate",
          "type": "potvrda"
        },
        "en": "Upon the expiry of the previous permit, the certificate allows you to stay in Slovenia until a final decision is made on the application for an extension of your student permit.",
        "sl": "Po izteku prejšnjega dovoljenja vam potrdilo omogoča bivanje v Sloveniji do sprejetja končne odločbe o prošnji za podaljšanje študentskega dovoljenja."
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota koja prima zahtev",
        "en": "The administrative unit receiving the application",
        "sl": "Upravna enota, ki sprejme vlogo"
      },
      "obrazec_url": null
    },
    "renewed-study-permit-card": {
      "id": "5ad404dd-50fb-542e-865f-6f659cef35be",
      "naziv": {
        "sr": "Nova kartica studentske boravišne dozvole",
        "en": "New student residence permit card",
        "sl": "Nova kartica dovoljenja za prebivanje za študente"
      },
      "kratek_opis": {
        "sr": "Preuzmi novu karticu na način označen u polju 20.",
        "en": "Retrieve the new card in the manner indicated in field 20.",
        "sl": "Novo kartico prevzemite na način, ki je naveden v polju 20."
      },
      "podroben_opis": {
        "sr": "Karticu uručuje organ ili pošta, prema izboru iz zahteva za produženje. Proveri lične podatke i datum isteka.",
        "_meta": {
          "slug": "renewed-study-permit-card",
          "type": "licni_dokument"
        },
        "en": "The card is served at the authority or by post, according to the option selected in your renewal application. Check your personal details and the expiry date.",
        "sl": "Kartica se vroči pri organu ali po pošti, kot ste izbrali v vlogi za podaljšanje. Preverite osebne podatke in datum veljavnosti."
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota koja izdaje dozvolu",
        "en": "The administrative unit that issues the permit",
        "sl": "Upravna enota, ki izda dovoljenje"
      },
      "obrazec_url": null
    },
    "right-to-reside-at-address": {
      "id": "8c533c0a-1f50-5038-8599-cc9d06316000",
      "naziv": {
        "sr": "Dokaz o pravu stanovanja na adresi",
        "en": "Proof of the right to live at the address",
        "sl": "Dokazilo o pravici do prebivanja na naslovu"
      },
      "kratek_opis": {
        "sr": "Pripremi dokaz da imaš pravo da boraviš na adresi koju prijavljuješ.",
        "en": "Prepare proof that you have the right to live at the address you are registering.",
        "sl": "Pripravite dokazilo, da imate pravico prebivati na naslovu, ki ga prijavljate."
      },
      "podroben_opis": {
        "sr": "Primeri su ugovor o zakupu ili podzakupu i saglasnost vlasnika. U zavisnosti od smeštaja, traži odgovarajući dokaz od vlasnika ili pružaoca smeštaja.",
        "_meta": {
          "slug": "right-to-reside-at-address",
          "type": "ostalo"
        },
        "en": "Examples include a tenancy or subletting agreement and the owner''s consent. Ask the owner or accommodation provider for suitable evidence for your accommodation.",
        "sl": "Primeri so najemna ali podnajemna pogodba in soglasje lastnika. Ustrezno dokazilo glede na vrsto nastanitve zahtevajte od lastnika ali ponudnika nastanitve."
      },
      "pristojna_ustanova": {
        "sr": "Vlasnik ili pružalac smeštaja, prema vrsti dokaza",
        "en": "Owner or accommodation provider, depending on the type of evidence",
        "sl": "Lastnik ali ponudnik nastanitve, odvisno od vrste dokazila"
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
        "sr": "Proveri uslove i rok",
        "en": "Check the conditions and deadline",
        "sl": "Preverite pogoje in rok"
      },
      "opis": {
        "sr": "## Kome je namenjeno?\n\n- Studentima iz trećih zemalja koji već imaju slovenačku dozvolu za boravak radi studiranja i nastavljaju isti osnov boravka.\n- Zatraži potvrdu o upisu za naredni period ili odgovarajući dokaz za svoj program.\n\n## Kada podnosiš zahtev?\n\n- Predaj zahtev pre isteka važeće dozvole. Proveri prijem i termine na vreme.\n- Ako je dozvola već istekla, odmah se obrati upravnoj jedinici za uputstvo.",
        "_meta": {
          "slug": "check-renewal-conditions",
          "summary": {
            "sr": "Pogledaj datum isteka na kartici i pripremi dokaz da nastavljaš studije.",
            "en": "Check the expiry date on the card and prepare proof that you are continuing your studies.",
            "sl": "Preverite datum veljavnosti na kartici in pripravite dokazilo, da nadaljujete študij."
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
            ],
            "en": [
              {
                "title": "Who is this for?",
                "markdown": "- Students from third countries who already hold a Slovenian residence permit for studies and are continuing their stay on the same basis.\n- Request a certificate of enrolment for the next period or suitable evidence for your programme.",
                "type": "eligibility",
                "items": [
                  "Students from third countries who already hold a Slovenian residence permit for studies and are continuing their stay on the same basis.",
                  "Request a certificate of enrolment for the next period or suitable evidence for your programme."
                ]
              },
              {
                "title": "When should you apply?",
                "markdown": "- Submit the application before your current permit expires. Check in good time how to submit it and which appointments are available.\n- If your permit has already expired, contact the administrative unit immediately for instructions.",
                "type": "deadline",
                "items": [
                  "Submit the application before your current permit expires. Check in good time how to submit it and which appointments are available.",
                  "If your permit has already expired, contact the administrative unit immediately for instructions."
                ]
              }
            ],
            "sl": [
              {
                "title": "Komu je namenjena vloga?",
                "markdown": "- Študentom iz tretjih držav, ki že imajo slovensko dovoljenje za prebivanje zaradi študija in še naprej prebivajo na isti podlagi.\n- Zahtevajte potrdilo o vpisu za naslednje obdobje ali ustrezno dokazilo za vaš program.",
                "type": "eligibility",
                "items": [
                  "Študentom iz tretjih držav, ki že imajo slovensko dovoljenje za prebivanje zaradi študija in še naprej prebivajo na isti podlagi.",
                  "Zahtevajte potrdilo o vpisu za naslednje obdobje ali ustrezno dokazilo za vaš program."
                ]
              },
              {
                "title": "Kdaj oddate vlogo?",
                "markdown": "- Vlogo oddajte pred iztekom veljavnega dovoljenja. Pravočasno preverite način sprejema vlog in razpoložljive termine.\n- Če je dovoljenje že poteklo, se takoj obrnite na upravno enoto za navodila.",
                "type": "deadline",
                "items": [
                  "Vlogo oddajte pred iztekom veljavnega dovoljenja. Pravočasno preverite način sprejema vlog in razpoložljive termine.",
                  "Če je dovoljenje že poteklo, se takoj obrnite na upravno enoto za navodila."
                ]
              }
            ]
          }
        },
        "en": "## Who is this for?\n\n- Students from third countries who already hold a Slovenian residence permit for studies and are continuing their stay on the same basis.\n- Request a certificate of enrolment for the next period or suitable evidence for your programme.\n\n## When should you apply?\n\n- Submit the application before your current permit expires. Check in good time how to submit it and which appointments are available.\n- If your permit has already expired, contact the administrative unit immediately for instructions.",
        "sl": "## Komu je namenjena vloga?\n\n- Študentom iz tretjih držav, ki že imajo slovensko dovoljenje za prebivanje zaradi študija in še naprej prebivajo na isti podlagi.\n- Zahtevajte potrdilo o vpisu za naslednje obdobje ali ustrezno dokazilo za vaš program.\n\n## Kdaj oddate vlogo?\n\n- Vlogo oddajte pred iztekom veljavnega dovoljenja. Pravočasno preverite način sprejema vlog in razpoložljive termine.\n- Če je dovoljenje že poteklo, se takoj obrnite na upravno enoto za navodila."
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "d24894a5-d4f4-5d83-a017-4275a5f71798",
      "vrstni_red": 2,
      "naziv": {
        "sr": "Pripremi obrazac i priloge",
        "en": "Prepare the form and attachments",
        "sl": "Pripravite obrazec in priloge"
      },
      "opis": {
        "sr": "## Kako popunjavaš obrazac 11/1?\n\n- Označi PODALJŠANJE. Preskoči polje 11 i u polje 12 upiši adresu za dostavu pismena.\n- U polju 20 izaberi lično uručenje kod organa ili lično uručenje poštom. Za poštu upiši adresu.\n- Navedi datum predaje u polju 21 i potpiši se u polju 22.\n\n## Koji prilozi zavise od slučaja?\n\n- Pripremi važeći pasoš ili overenu kopiju i fotografiju ili elektronski referentni broj.\n- Ako si obavezno osiguran u Sloveniji, navedi to u obrascu. Organ proverava podatak službeno.\n- Potvrdu iz kaznene evidencije priloži samo ako je upravna jedinica zatraži.",
        "_meta": {
          "slug": "prepare-renewal-documents",
          "summary": {
            "sr": "U obrascu 11/1 označi PODALJŠANJE i prati checklistu za produženje.",
            "en": "On Form 11/1, mark PODALJŠANJE (renewal) and follow the renewal checklist.",
            "sl": "Na obrazcu 11/1 označite PODALJŠANJE in upoštevajte kontrolni seznam za podaljšanje dovoljenja."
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
                "sr": "Dokaz prilažeš ako nemaš obavezno zdravstveno osiguranje u Sloveniji. Odgovarajuće osiguranje jeste uslov za dozvolu.",
                "en": "You must provide proof if you do not have compulsory health insurance in Slovenia. Appropriate insurance is a requirement for the permit.",
                "sl": "Če v Sloveniji nimate obveznega zdravstvenega zavarovanja, morate predložiti dokazilo o tem. Ustrezno zavarovanje je pogoj za izdajo dovoljenja."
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
                "sr": "Za produženje priloži samo ako nadležni organ zatraži potvrdu.",
                "en": "For renewal, provide the criminal record certificate only if the competent authority asks for it.",
                "sl": "Pri podaljšanju potrdilo priložite le, če ga zahteva pristojni organ."
              }
            },
            {
              "slug": "additional-evidence",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Prilažeš samo ako upravna jedinica zatraži konkretan dokaz.",
                "en": "You only provide it if the administrative unit requests specific evidence.",
                "sl": "To predložite le, če upravna enota zahteva konkretna dokazila."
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
            ],
            "en": [
              {
                "title": "How do you fill in Form 11/1?",
                "markdown": "- Mark PODALJŠANJE (renewal). Leave field 11 blank and enter the address for service in field 12.\n- In field 20, choose personal service at the issuing authority or personal service by post. If you choose post, enter the address.\n- Enter the submission date in field 21 and sign in field 22.",
                "type": "actions",
                "items": [
                  "Mark PODALJŠANJE (renewal). Leave field 11 blank and enter the address for service in field 12.",
                  "In field 20, choose personal service at the issuing authority or personal service by post. If you choose post, enter the address.",
                  "Enter the submission date in field 21 and sign in field 22."
                ]
              },
              {
                "title": "Which documents depend on your case?",
                "markdown": "- Prepare a valid passport or a certified copy, plus a photograph or its electronic reference number.\n- If you have compulsory health insurance in Slovenia, state this on the form. The authority checks the information through official channels.\n- Provide a criminal record certificate only if the administrative unit requests it.",
                "type": "warning",
                "items": [
                  "Prepare a valid passport or a certified copy, plus a photograph or its electronic reference number.",
                  "If you have compulsory health insurance in Slovenia, state this on the form. The authority checks the information through official channels.",
                  "Provide a criminal record certificate only if the administrative unit requests it."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kako izpolnite obrazec 11/1?",
                "markdown": "- Označite PODALJŠANJE. Polje 11 pustite prazno, v polje 12 pa vpišite naslov za vročanje pošiljk.\n- V polju 20 izberite osebno vročitev pri organu ali osebno vročitev po pošti. Pri izbiri pošte vpišite naslov.\n- V polje 21 vpišite datum oddaje, v polju 22 pa se podpišite.",
                "type": "actions",
                "items": [
                  "Označite PODALJŠANJE. Polje 11 pustite prazno, v polje 12 pa vpišite naslov za vročanje pošiljk.",
                  "V polju 20 izberite osebno vročitev pri organu ali osebno vročitev po pošti. Pri izbiri pošte vpišite naslov.",
                  "V polje 21 vpišite datum oddaje, v polju 22 pa se podpišite."
                ]
              },
              {
                "title": "Katere priloge so odvisne od primera?",
                "markdown": "- Pripravite veljaven potni list ali overjeno kopijo ter fotografijo ali elektronsko referenčno številko.\n- Če ste v Sloveniji obvezno zdravstveno zavarovani, to navedite na obrazcu. Organ podatek preveri po uradni dolžnosti.\n- Potrdilo iz kazenske evidence priložite le, če ga zahteva upravna enota.",
                "type": "warning",
                "items": [
                  "Pripravite veljaven potni list ali overjeno kopijo ter fotografijo ali elektronsko referenčno številko.",
                  "Če ste v Sloveniji obvezno zdravstveno zavarovani, to navedite na obrazcu. Organ podatek preveri po uradni dolžnosti.",
                  "Potrdilo iz kazenske evidence priložite le, če ga zahteva upravna enota."
                ]
              }
            ]
          }
        },
        "en": "## How do you fill in Form 11/1?\n\n- Mark PODALJŠANJE (renewal). Leave field 11 blank and enter the address for service in field 12.\n- In field 20, choose personal service at the issuing authority or personal service by post. If you choose post, enter the address.\n- Enter the submission date in field 21 and sign in field 22.\n\n## Which documents depend on your case?\n\n- Prepare a valid passport or a certified copy, plus a photograph or its electronic reference number.\n- If you have compulsory health insurance in Slovenia, state this on the form. The authority checks the information through official channels.\n- Provide a criminal record certificate only if the administrative unit requests it.",
        "sl": "## Kako izpolnite obrazec 11/1?\n\n- Označite PODALJŠANJE. Polje 11 pustite prazno, v polje 12 pa vpišite naslov za vročanje pošiljk.\n- V polju 20 izberite osebno vročitev pri organu ali osebno vročitev po pošti. Pri izbiri pošte vpišite naslov.\n- V polje 21 vpišite datum oddaje, v polju 22 pa se podpišite.\n\n## Katere priloge so odvisne od primera?\n\n- Pripravite veljaven potni list ali overjeno kopijo ter fotografijo ali elektronsko referenčno številko.\n- Če ste v Sloveniji obvezno zdravstveno zavarovani, to navedite na obrazcu. Organ podatek preveri po uradni dolžnosti.\n- Potrdilo iz kazenske evidence priložite le, če ga zahteva upravna enota."
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "6eae4bfb-d5e2-5485-801c-693ba96de7e1",
      "vrstni_red": 3,
      "naziv": {
        "sr": "Predaj zahtev za produženje",
        "en": "Submit the renewal application",
        "sl": "Oddajte vlogo za podaljšanje dovoljenja"
      },
      "opis": {
        "sr": "## Gde predaješ zahtev?\n\n- Predaj zahtev nadležnoj upravnoj jedinici (upravna enota) u Sloveniji. Proveri gde se predaje i da li treba termin.\n- Obrazovna ustanova može da podnese zahtev u tvoje ime ako to organizuje.\n\n## Koliko košta?\n\n- Taksa za zahtev je 4,50 EUR, a za produženje dozvole 50,00 EUR.\n- Kartica košta 15,47 EUR za uručenje kod organa ili 26,51 EUR za lično uručenje poštom.\n\n## Šta dobijaš nakon predaje?\n\n- Sačuvaj potvrdu o blagovremeno podnetom zahtevu. Po isteku stare dozvole ona pokriva boravak u Sloveniji do konačne odluke o zahtevu.",
        "_meta": {
          "slug": "submit-renewal",
          "summary": {
            "sr": "Predaj zahtev u Sloveniji pre isteka dozvole i sačuvaj potvrdu o blagovremenoj predaji.",
            "en": "Submit the application in Slovenia before the permit expires and keep the proof of timely submission.",
            "sl": "Vlogo vložite v Sloveniji pred iztekom veljavnosti dovoljenja in shranite dokazilo o pravočasni vložitvi."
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
            ],
            "en": [
              {
                "title": "Where do you submit the application?",
                "markdown": "- Submit the application to the competent administrative unit in Slovenia. Check where to submit it and whether you need an appointment.\n- Your educational institution can submit the application on your behalf if it arranges to do so.",
                "type": "location",
                "items": [
                  "Submit the application to the competent administrative unit in Slovenia. Check where to submit it and whether you need an appointment.",
                  "Your educational institution can submit the application on your behalf if it arranges to do so."
                ]
              },
              {
                "title": "How much does it cost?",
                "markdown": "- The application fee is EUR 4.50 and the permit renewal fee is EUR 50.00.\n- The card costs EUR 15.47 for service at the authority or EUR 26.51 for personal service by post.",
                "type": "fees",
                "items": [
                  "The application fee is EUR 4.50 and the permit renewal fee is EUR 50.00.",
                  "The card costs EUR 15.47 for service at the authority or EUR 26.51 for personal service by post."
                ]
              },
              {
                "title": "What do you receive after applying?",
                "markdown": "- Keep the certificate confirming that you applied on time. After your old permit expires, the certificate allows you to stay in Slovenia until a final decision on your application.",
                "type": "result",
                "items": [
                  "Keep the certificate confirming that you applied on time. After your old permit expires, the certificate allows you to stay in Slovenia until a final decision on your application."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kje oddate vlogo?",
                "markdown": "- Vlogo oddajte pri pristojni upravni enoti v Sloveniji. Preverite, kje jo oddate in ali potrebujete termin.\n- Izobraževalna ustanova lahko vlogo odda v vašem imenu, če to organizira.",
                "type": "location",
                "items": [
                  "Vlogo oddajte pri pristojni upravni enoti v Sloveniji. Preverite, kje jo oddate in ali potrebujete termin.",
                  "Izobraževalna ustanova lahko vlogo odda v vašem imenu, če to organizira."
                ]
              },
              {
                "title": "Koliko stane?",
                "markdown": "- Taksa za vlogo je 4,50 EUR, za podaljšanje dovoljenja pa 50,00 EUR.\n- Kartica stane 15,47 EUR pri vročitvi pri organu oziroma 26,51 EUR pri osebni vročitvi po pošti.",
                "type": "fees",
                "items": [
                  "Taksa za vlogo je 4,50 EUR, za podaljšanje dovoljenja pa 50,00 EUR.",
                  "Kartica stane 15,47 EUR pri vročitvi pri organu oziroma 26,51 EUR pri osebni vročitvi po pošti."
                ]
              },
              {
                "title": "Kaj prejmete po oddaji?",
                "markdown": "- Shranite potrdilo o pravočasno vloženi vlogi. Po izteku starega dovoljenja vam potrdilo omogoča prebivanje v Sloveniji do dokončne odločitve o vlogi.",
                "type": "result",
                "items": [
                  "Shranite potrdilo o pravočasno vloženi vlogi. Po izteku starega dovoljenja vam potrdilo omogoča prebivanje v Sloveniji do dokončne odločitve o vlogi."
                ]
              }
            ]
          }
        },
        "en": "## Where do you submit the application?\n\n- Submit the application to the competent administrative unit in Slovenia. Check where to submit it and whether you need an appointment.\n- Your educational institution can submit the application on your behalf if it arranges to do so.\n\n## How much does it cost?\n\n- The application fee is EUR 4.50 and the permit renewal fee is EUR 50.00.\n- The card costs EUR 15.47 for service at the authority or EUR 26.51 for personal service by post.\n\n## What do you receive after applying?\n\n- Keep the certificate confirming that you applied on time. After your old permit expires, the certificate allows you to stay in Slovenia until a final decision on your application.",
        "sl": "## Kje oddate vlogo?\n\n- Vlogo oddajte pri pristojni upravni enoti v Sloveniji. Preverite, kje jo oddate in ali potrebujete termin.\n- Izobraževalna ustanova lahko vlogo odda v vašem imenu, če to organizira.\n\n## Koliko stane?\n\n- Taksa za vlogo je 4,50 EUR, za podaljšanje dovoljenja pa 50,00 EUR.\n- Kartica stane 15,47 EUR pri vročitvi pri organu oziroma 26,51 EUR pri osebni vročitvi po pošti.\n\n## Kaj prejmete po oddaji?\n\n- Shranite potrdilo o pravočasno vloženi vlogi. Po izteku starega dovoljenja vam potrdilo omogoča prebivanje v Sloveniji do dokončne odločitve o vlogi."
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "930f449f-7892-52a2-9cbf-bc1a64686aa8",
      "vrstni_red": 4,
      "naziv": {
        "sr": "Daj otiske ako ih organ zatraži",
        "en": "Give fingerprints if requested",
        "sl": "Oddajte prstne odtise, če jih zahteva organ"
      },
      "opis": {
        "sr": "## Kada daješ otiske?\n\n- Ako su otisci već u evidenciji privremenih dozvola, upravna jedinica može da ih koristi.\n- Ako se otisci ne čuvaju u evidenciji, prati uputstvo za davanje otisaka.\n- Fotografija ili njen elektronski referentni broj i dalje su deo prijave.",
        "_meta": {
          "slug": "provide-biometrics",
          "summary": {
            "sr": "Proveri da li upravna jedinica može da upotrebi ranije date otiske.",
            "en": "Check if the administrative unit can use previously provided fingerprints.",
            "sl": "Preverite, ali lahko upravna enota uporabi že predložene prstne odtise."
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
            ],
            "en": [
              {
                "title": "When do you give your fingerprints?",
                "markdown": "- If your fingerprints are already in the temporary permit records, the administrative unit can use them.\n- If your fingerprints are not on record, follow the instructions for providing them.\n- A photograph or its electronic reference number is still part of the application.",
                "type": "actions",
                "items": [
                  "If your fingerprints are already in the temporary permit records, the administrative unit can use them.",
                  "If your fingerprints are not on record, follow the instructions for providing them.",
                  "A photograph or its electronic reference number is still part of the application."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kdaj oddate prstne odtise?",
                "markdown": "- Če so prstni odtisi že v evidenci začasnih dovoljenj, jih lahko upravna enota uporabi.\n- Če prstnih odtisov ni v evidenci, upoštevajte navodila za njihov zajem.\n- Fotografija ali njena elektronska referenčna številka je še vedno del vloge.",
                "type": "actions",
                "items": [
                  "Če so prstni odtisi že v evidenci začasnih dovoljenj, jih lahko upravna enota uporabi.",
                  "Če prstnih odtisov ni v evidenci, upoštevajte navodila za njihov zajem.",
                  "Fotografija ali njena elektronska referenčna številka je še vedno del vloge."
                ]
              }
            ]
          }
        },
        "en": "## When do you give your fingerprints?\n\n- If your fingerprints are already in the temporary permit records, the administrative unit can use them.\n- If your fingerprints are not on record, follow the instructions for providing them.\n- A photograph or its electronic reference number is still part of the application.",
        "sl": "## Kdaj oddate prstne odtise?\n\n- Če so prstni odtisi že v evidenci začasnih dovoljenj, jih lahko upravna enota uporabi.\n- Če prstnih odtisov ni v evidenci, upoštevajte navodila za njihov zajem.\n- Fotografija ali njena elektronska referenčna številka je še vedno del vloge."
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "3da245d5-2460-5e6f-9718-ef4e8b06a012",
      "vrstni_red": 5,
      "naziv": {
        "sr": "Prati obradu zahteva",
        "en": "Track your application",
        "sl": "Spremljajte obravnavo vloge"
      },
      "opis": {
        "sr": "## Ako organ traži dopunu\n\n- Dostavi tačno ono što piše u pozivu, u navedenom roku i na traženi način.",
        "_meta": {
          "slug": "application-review",
          "summary": {
            "sr": "Redovno proveravaj obaveštenja upravne jedinice.",
            "en": "Regularly check the notices from the administrative unit.",
            "sl": "Redno preverjajte obvestila upravne enote."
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
            ],
            "en": [
              {
                "title": "If the authority requests additional information",
                "markdown": "- Provide exactly what the notice requests, by the stated deadline and in the requested manner.",
                "type": "actions",
                "items": [
                  "Provide exactly what the notice requests, by the stated deadline and in the requested manner."
                ]
              }
            ],
            "sl": [
              {
                "title": "Če organ zahteva dopolnitev",
                "markdown": "- Predložite točno tisto, kar zahteva poziv, v navedenem roku in na zahtevan način.",
                "type": "actions",
                "items": [
                  "Predložite točno tisto, kar zahteva poziv, v navedenem roku in na zahtevan način."
                ]
              }
            ]
          }
        },
        "en": "## If the authority requests additional information\n\n- Provide exactly what the notice requests, by the stated deadline and in the requested manner.",
        "sl": "## Če organ zahteva dopolnitev\n\n- Predložite točno tisto, kar zahteva poziv, v navedenem roku in na zahtevan način."
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "f15d6818-a265-59ed-a4b1-b5bd0a6e7a35",
      "vrstni_red": 6,
      "naziv": {
        "sr": "Proveri odluku o produženju",
        "en": "Check the renewal decision",
        "sl": "Preverite odločitev o podaljšanju"
      },
      "opis": {
        "sr": "## Kako postupaš po odluci?\n\n- Ako je zahtev odobren, prati uputstvo za uručenje nove kartice.\n- Ako je zahtev odbijen, odbačen ili obustavljen, proveri pouku o pravnom sredstvu. Rok za žalbu po članu 36 je 15 dana od uručenja odluke ili rešenja.",
        "_meta": {
          "slug": "renewal-decision",
          "summary": {
            "sr": "Postupi prema obaveštenju ili odluci upravne jedinice.",
            "en": "Act in accordance with the notice or decision of the administrative unit.",
            "sl": "Ravnajte v skladu z obvestilom ali odločbo upravne enote."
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
            ],
            "en": [
              {
                "title": "What should you do after the decision?",
                "markdown": "- If the application is approved, follow the instructions for receiving the new card.\n- If the application is refused or dismissed, or proceedings are discontinued, check the notice about legal remedies. The appeal deadline under Article 36 is 15 days from service of the decision or order.",
                "type": "actions",
                "items": [
                  "If the application is approved, follow the instructions for receiving the new card.",
                  "If the application is refused or dismissed, or proceedings are discontinued, check the notice about legal remedies. The appeal deadline under Article 36 is 15 days from service of the decision or order."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kako ravnati po odločitvi?",
                "markdown": "- Če je vloga odobrena, upoštevajte navodila za vročitev nove kartice.\n- Če je vloga zavrnjena, zavržena ali je postopek ustavljen, preverite pouk o pravnem sredstvu. Rok za pritožbo po 36. členu je 15 dni od vročitve odločbe ali sklepa.",
                "type": "actions",
                "items": [
                  "Če je vloga odobrena, upoštevajte navodila za vročitev nove kartice.",
                  "Če je vloga zavrnjena, zavržena ali je postopek ustavljen, preverite pouk o pravnem sredstvu. Rok za pritožbo po 36. členu je 15 dni od vročitve odločbe ali sklepa."
                ]
              }
            ]
          }
        },
        "en": "## What should you do after the decision?\n\n- If the application is approved, follow the instructions for receiving the new card.\n- If the application is refused or dismissed, or proceedings are discontinued, check the notice about legal remedies. The appeal deadline under Article 36 is 15 days from service of the decision or order.",
        "sl": "## Kako ravnati po odločitvi?\n\n- Če je vloga odobrena, upoštevajte navodila za vročitev nove kartice.\n- Če je vloga zavrnjena, zavržena ali je postopek ustavljen, preverite pouk o pravnem sredstvu. Rok za pritožbo po 36. členu je 15 dni od vročitve odločbe ali sklepa."
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "1cfdcea7-3522-5b42-b7d1-3751548a03f9",
      "vrstni_red": 7,
      "naziv": {
        "sr": "Preuzmi novu boravišnu karticu",
        "en": "Collect your new residence card",
        "sl": "Prevzemite svojo novo kartico za prebivanje"
      },
      "opis": {
        "sr": "## Kako dobijaš karticu?\n\n- Preuzmi je lično kod organa koji ju je izdao ili lično poštom, prema načinu koji si izabrao.\n- Ako je poslata poštom, preuzmi je u roku od 15 dana od prijema obaveštenja. Posle tog roka vraća se organu.\n- Na novoj kartici proveri ime i datum isteka.",
        "_meta": {
          "slug": "receive-renewed-permit",
          "summary": {
            "sr": "Kartica se uručuje na način koji si izabrao u polju 20.",
            "en": "The card is delivered in the way you have chosen in field 20.",
            "sl": "Kartica bo dostavljena na način, ki ste ga izbrali v polju 20."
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
                "sr": "Dobijaš je ako je zahtev za produženje odobren.",
                "en": "You receive it if the extension request is approved.",
                "sl": "Kartico prejmete, če je vloga za podaljšanje odobrena."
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
            ],
            "en": [
              {
                "title": "How do you receive the card?",
                "markdown": "- Receive the card in person at the issuing authority or by personal service through the post, depending on your chosen method.\n- If the card is sent by post, collect it within 15 days of receiving the notice. After that it is returned to the authority.\n- Check the name and expiry date on the new card.",
                "type": "actions",
                "items": [
                  "Receive the card in person at the issuing authority or by personal service through the post, depending on your chosen method.",
                  "If the card is sent by post, collect it within 15 days of receiving the notice. After that it is returned to the authority.",
                  "Check the name and expiry date on the new card."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kako prejmete kartico?",
                "markdown": "- Kartico prevzemite osebno pri organu, ki jo je izdal, ali osebno po pošti, glede na izbrani način vročitve.\n- Če je kartica poslana po pošti, jo prevzemite v 15 dneh od prejema obvestila. Po tem roku se vrne organu.\n- Na novi kartici preverite ime in datum veljavnosti.",
                "type": "actions",
                "items": [
                  "Kartico prevzemite osebno pri organu, ki jo je izdal, ali osebno po pošti, glede na izbrani način vročitve.",
                  "Če je kartica poslana po pošti, jo prevzemite v 15 dneh od prejema obvestila. Po tem roku se vrne organu.",
                  "Na novi kartici preverite ime in datum veljavnosti."
                ]
              }
            ]
          }
        },
        "en": "## How do you receive the card?\n\n- Receive the card in person at the issuing authority or by personal service through the post, depending on your chosen method.\n- If the card is sent by post, collect it within 15 days of receiving the notice. After that it is returned to the authority.\n- Check the name and expiry date on the new card.",
        "sl": "## Kako prejmete kartico?\n\n- Kartico prevzemite osebno pri organu, ki jo je izdal, ali osebno po pošti, glede na izbrani način vročitve.\n- Če je kartica poslana po pošti, jo prevzemite v 15 dneh od prejema obvestila. Po tem roku se vrne organu.\n- Na novi kartici preverite ime in datum veljavnosti."
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "5a7b7c84-f00f-5b5d-b787-1ba38bdbf555",
      "vrstni_red": 8,
      "naziv": {
        "sr": "Proveri prijavu privremenog prebivališta",
        "en": "Check your temporary address registration",
        "sl": "Preverite prijavo začasnega prebivališča"
      },
      "opis": {
        "sr": "## Šta proveravaš nakon uručenja?\n\n- Ako te prijavljuje studentski dom ili drugi pružalac smeštaja, proveri s njima ko obnavlja prijavu.\n- Za samostalnu prijavu prati postupak Prijava začasnega prebivališča.\n\n## Na koji rok obrati pažnju?\n\n- Ako je prijava važila na osnovu blagovremeno podnetog zahteva za produženje, ponovo prijavi adresu u roku od 8 dana od uručenja nove dozvole.",
        "_meta": {
          "slug": "check-temporary-address",
          "summary": {
            "sr": "Posle uručenja nove kartice proveri da li treba ponovo da prijaviš adresu.",
            "en": "After receiving the new card, check if you need to register your address again.",
            "sl": "Ko prejmete novo kartico, preverite, ali morate ponovno registrirati svoj naslov."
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
                "sr": "Prilažeš kada samostalno prijavljuješ adresu i za tebe ne važi zakonski izuzetak.",
                "en": "Provide this if you register your address yourself and no statutory exemption applies.",
                "sl": "Dokazilo predložite, če naslov prijavljate sami in za vas ne velja zakonska izjema."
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
            ],
            "en": [
              {
                "title": "What do you check after receiving the new permit?",
                "markdown": "- If a student residence or other accommodation provider handles registration, check who renews it.\n- If you register the address yourself, follow the temporary address registration procedure (Prijava začasnega prebivališča).",
                "type": "actions",
                "items": [
                  "If a student residence or other accommodation provider handles registration, check who renews it.",
                  "If you register the address yourself, follow the temporary address registration procedure (Prijava začasnega prebivališča)."
                ]
              },
              {
                "title": "What deadline applies?",
                "markdown": "- If your address registration remained valid because you applied for renewal on time, register your address again within 8 days of the new permit being served on you.",
                "type": "deadline",
                "items": [
                  "If your address registration remained valid because you applied for renewal on time, register your address again within 8 days of the new permit being served on you."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kaj preverite po vročitvi?",
                "markdown": "- Če vas prijavi študentski dom ali drug ponudnik nastanitve, pri njem preverite, kdo obnovi prijavo.\n- Če naslov prijavljate sami, sledite postopku Prijava začasnega prebivališča.",
                "type": "actions",
                "items": [
                  "Če vas prijavi študentski dom ali drug ponudnik nastanitve, pri njem preverite, kdo obnovi prijavo.",
                  "Če naslov prijavljate sami, sledite postopku Prijava začasnega prebivališča."
                ]
              },
              {
                "title": "Kateri rok velja?",
                "markdown": "- Če je prijava veljala na podlagi pravočasno vložene vloge za podaljšanje, naslov ponovno prijavite v 8 dneh od vročitve novega dovoljenja.",
                "type": "deadline",
                "items": [
                  "Če je prijava veljala na podlagi pravočasno vložene vloge za podaljšanje, naslov ponovno prijavite v 8 dneh od vročitve novega dovoljenja."
                ]
              }
            ]
          }
        },
        "en": "## What do you check after receiving the new permit?\n\n- If a student residence or other accommodation provider handles registration, check who renews it.\n- If you register the address yourself, follow the temporary address registration procedure (Prijava začasnega prebivališča).\n\n## What deadline applies?\n\n- If your address registration remained valid because you applied for renewal on time, register your address again within 8 days of the new permit being served on you.",
        "sl": "## Kaj preverite po vročitvi?\n\n- Če vas prijavi študentski dom ali drug ponudnik nastanitve, pri njem preverite, kdo obnovi prijavo.\n- Če naslov prijavljate sami, sledite postopku Prijava začasnega prebivališča.\n\n## Kateri rok velja?\n\n- Če je prijava veljala na podlagi pravočasno vložene vloge za podaljšanje, naslov ponovno prijavite v 8 dneh od vročitve novega dovoljenja."
      },
      "ciljna_skupina": "NON_EU"
    }
  ],
  "institutions": [
    "upravna_enota"
  ]
}'::jsonb;
    process_id uuid;
    step record;
    doc record;
    doc_id uuid;
    link jsonb;
    document_ids jsonb := '{}';
    institution_ids jsonb;
    missing_institution text;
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

    -- An explicit list manages links only for this guide. Legacy manifests leave them as they are.
    if content ? 'institutions' then
        select coalesce(jsonb_object_agg(i.koda, i.id), '{}'::jsonb)
        into institution_ids
        from public.ustanove i
        where (content->'institutions') ? i.koda;

        select code into missing_institution
        from jsonb_array_elements_text(content->'institutions') as institutions(code)
        where not (institution_ids ? code)
        limit 1;
        if found then
            raise exception 'Unknown institution % in %. Use a code from public.ustanove.',
                missing_institution, content->>'koda';
        end if;

        delete from public.postopek_ustanove
        where postopek_id = process_id
          and not exists (
              select 1 from jsonb_each_text(institution_ids) as i(code, id)
              where i.id::uuid = ustanova_id
          );
        insert into public.postopek_ustanove (postopek_id, ustanova_id, vrstni_red)
        select process_id, (institution_ids->>code)::uuid, position::smallint
        from jsonb_array_elements_text(content->'institutions') with ordinality as institutions(code, position)
        on conflict (postopek_id, ustanova_id) do update set vrstni_red = excluded.vrstni_red;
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
        "sr": "Obrazac DR-02 – prijava za upis u poreski registar",
        "en": "Form DR-02 — Application for entry in the tax register",
        "sl": "Obrazec DR-02 – prijava za vpis v davčni register"
      },
      "kratek_opis": {
        "sr": "Preuzmi zvanični obrazac DR-02, popuni ga i potpiši.",
        "en": "Download, complete and sign the official DR-02 form.",
        "sl": "Prenesi uradni obrazec DR-02, ga izpolni in podpiši."
      },
      "podroben_opis": {
        "sr": "Obrazac možeš preuzeti preko eDavki ili dobiti u finansijskoj ispostavi. Pri prvom upisu polje Davčna številka popunjava FURS.",
        "_meta": {
          "slug": "tax-number-form-dr-02",
          "type": "obrazac"
        },
        "en": "Download the form via eDavki or get it from a financial office. For first registration, FURS completes the Davčna številka field.",
        "sl": "Obrazec lahko preneseš prek eDavkov ali ga dobiš na finančnem uradu. Pri prvem vpisu polje Davčna številka izpolni FURS."
      },
      "pristojna_ustanova": {
        "sr": "Finančna uprava Republike Slovenije (FURS)",
        "en": "Finančna uprava Republike Slovenije (FURS)",
        "sl": "Finančna uprava Republike Slovenije (FURS)"
      },
      "obrazec_url": "https://edavki.durs.si/OpenPortal/Dokumenti/dr_02.i.sl.pdf",
      "polozaj_na_seznamu": 1
    },
    "passport": {
      "id": "3a80059b-4c17-5be4-b9e4-cfdba6774d6d",
      "naziv": {
        "sr": "Važeći pasoš",
        "en": "Valid passport",
        "sl": "Veljaven potni list"
      },
      "kratek_opis": {
        "sr": "Pripremi važeći pasoš.",
        "en": "Prepare a valid passport.",
        "sl": "Pripravi veljaven potni list."
      },
      "podroben_opis": {
        "sr": "Ako ti treba novi pasoš, obrati se nadležnom organu svoje države. Način predaje i posebne uslove važenja proveri u uputstvu za korak.",
        "_meta": {
          "slug": "passport",
          "type": "licni_dokument"
        },
        "en": "If you need a new passport, contact the competent authority in your country. Check the instructions for this step for submission details and any special validity requirements.",
        "sl": "Če potrebuješ nov potni list, se obrni na pristojni organ svoje države. Način oddaje in posebne pogoje veljavnosti preveri v navodilih za korak."
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje pasoša",
        "en": "The authority in your country responsible for issuing passports",
        "sl": "Organ tvoje države, pristojen za izdajo potnih listov"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 2
    },
    "national-identity-card": {
      "id": "4971891d-f595-50ea-b39c-5dace08e7a63",
      "naziv": {
        "sr": "Lična karta",
        "en": "Identity card",
        "sl": "Osebna izkaznica"
      },
      "kratek_opis": {
        "sr": "Ličnom kartom možeš da dokažeš identitet.",
        "en": "You can use an identity card to prove your identity.",
        "sl": "Z osebno izkaznico lahko dokažeš istovetnost."
      },
      "podroben_opis": {
        "sr": "Ličnu kartu izdaje nadležni organ države koja ti izdaje dokument.",
        "_meta": {
          "slug": "national-identity-card",
          "type": "licni_dokument"
        },
        "en": "The competent authority of the country issuing your identity card is responsible for issuing it.",
        "sl": "Osebno izkaznico izda pristojni organ države, ki ti izdaja dokument."
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje lične karte",
        "en": "The authority in your country responsible for issuing identity cards",
        "sl": "Organ tvoje države, pristojen za izdajo osebnih izkaznic"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 3
    },
    "tax-number-power-of-attorney": {
      "id": "786fe38d-73f5-5a5a-a7af-5ca9873cec14",
      "naziv": {
        "sr": "Punomoćje za podnošenje DR-02",
        "en": "Power of attorney to submit form DR-02",
        "sl": "Pooblastilo za oddajo obrazca DR-02"
      },
      "kratek_opis": {
        "sr": "Ovlasti osobu koja predaje prijavu u tvoje ime.",
        "en": "Authorise someone to submit the application on your behalf.",
        "sl": "Pooblasti osebo, ki bo prijavo oddala v tvojem imenu."
      },
      "podroben_opis": {
        "sr": "U punomoćju navedi koga ovlašćuješ i da ovlašćenje obuhvata podnošenje prijave za dodelu poreskog broja.",
        "_meta": {
          "slug": "tax-number-power-of-attorney",
          "type": "ostalo"
        },
        "en": "State whom you authorise and specify that they may submit the application for your tax number.",
        "sl": "V pooblastilu navedi, koga pooblaščaš, in da pooblastilo zajema oddajo prijave za dodelitev davčne številke."
      },
      "pristojna_ustanova": {
        "sr": "Podnosilac prijave",
        "en": "Applicant",
        "sl": "Vlagatelj prijave"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 4
    },
    "study-admission": {
      "id": "00562d55-4fc6-538d-b842-54352189c8f0",
      "naziv": {
        "sr": "Potvrda o upisu ili odgovarajući dokaz o prijemu",
        "en": "Certificate of enrolment or other suitable proof of admission",
        "sl": "Potrdilo o vpisu ali ustrezno dokazilo o sprejemu"
      },
      "kratek_opis": {
        "sr": "Od ustanove traži potrdilo o vpisu ili drugi dokaz o prijemu koji odgovara tvom programu.",
        "en": "Ask the institution for a potrdilo o vpisu or other proof of admission that fits your programme.",
        "sl": "Pri ustanovi zaprosi za potrdilo o vpisu ali drugo dokazilo o sprejemu, ki ustreza tvojemu programu."
      },
      "podroben_opis": {
        "sr": "Za redovne studije obrati se studentskoj službi ustanove. Za razmenu ili obuku traži dokaz od ustanove ili organizacije koja vodi program. U odgovarajućim slučajevima potvrdu može izdati nadležni državni organ ili davalac stipendije.",
        "_meta": {
          "slug": "study-admission",
          "type": "potvrda"
        },
        "en": "For regular studies, contact the institution’s student services. For an exchange or training programme, ask the institution or organisation that runs it. Where applicable, the relevant public authority or scholarship provider can issue the certificate.",
        "sl": "Pri rednem študiju se obrni na študentski referat ustanove. Za izmenjavo ali usposabljanje zaprosi za dokazilo pri ustanovi ali organizaciji, ki izvaja program. Kjer je ustrezno, lahko potrdilo izda pristojni državni organ ali štipenditor."
      },
      "pristojna_ustanova": {
        "sr": "Obrazovna ustanova ili drugi nadležni izdavalac za tvoj program",
        "en": "The educational institution or another competent issuer for your programme",
        "sl": "Izobraževalna ustanova ali drug pristojni izdajatelj za tvoj program"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 5
    },
    "foreign-tax-residency-certificate": {
      "id": "49348889-493a-5b67-bc74-b518a73a67be",
      "naziv": {
        "sr": "Potvrda o stranoj poreskoj rezidentnosti",
        "en": "Certificate of foreign tax residence",
        "sl": "Potrdilo o davčnem rezidentstvu v tujini"
      },
      "kratek_opis": {
        "sr": "Zatraži potvrdu države u kojoj si poreski rezident.",
        "en": "Request a certificate from the country where you are tax resident.",
        "sl": "Zaprosi za potrdilo države, v kateri si davčni rezident."
      },
      "podroben_opis": {
        "sr": "Obrati se nadležnom organu države poreske rezidentnosti za potvrdu o svom statusu.",
        "_meta": {
          "slug": "foreign-tax-residency-certificate",
          "type": "potvrda"
        },
        "en": "Contact the competent authority in your country of tax residence for proof of your status.",
        "sl": "Za potrdilo o statusu se obrni na pristojni organ države davčnega rezidentstva."
      },
      "pristojna_ustanova": {
        "sr": "Nadležni organ države poreske rezidentnosti",
        "en": "The competent authority in your country of tax residence",
        "sl": "Pristojni organ države davčnega rezidentstva"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 6
    },
    "foreign-tax-id-evidence": {
      "id": "e0ade16c-7ed4-5662-856e-6a51d5730560",
      "naziv": {
        "sr": "Dokaz o poreskom broju u državi rezidentnosti",
        "en": "Proof of your tax number in your country of tax residence",
        "sl": "Dokazilo o davčni številki v državi rezidentstva"
      },
      "kratek_opis": {
        "sr": "Pripremi ispravu na kojoj je vidljiv tvoj poreski identifikacioni broj.",
        "en": "Prepare a document that shows your tax identification number.",
        "sl": "Pripravi dokument, iz katerega je razvidna tvoja davčna identifikacijska številka."
      },
      "podroben_opis": {
        "sr": "Koristi dokument na kojem je naveden identifikacioni broj koji koristiš za poreske svrhe. Ako nemaš dokument, obrati se nadležnom organu u državi poreske rezidentnosti.",
        "_meta": {
          "slug": "foreign-tax-id-evidence",
          "type": "ostalo"
        },
        "en": "Use a document showing the identification number you use for tax purposes. If you do not have one, contact the competent authority in your country of tax residence.",
        "sl": "Uporabi dokument, na katerem je navedena identifikacijska številka, ki jo uporabljaš za davčne namene. Če dokumenta nimaš, se obrni na pristojni organ v državi davčnega rezidentstva."
      },
      "pristojna_ustanova": {
        "sr": "Nadležni organ države poreske rezidentnosti",
        "en": "The competent authority in your country of tax residence",
        "sl": "Pristojni organ države davčnega rezidentstva"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 7
    },
    "temporary-address-registration-certificate": {
      "id": "3cce36db-31f0-5bd6-8c5e-84aadb0f54ce",
      "naziv": {
        "sr": "Potvrda o prijavi ili odjavi privremenog prebivališta",
        "en": "Certificate of registration or deregistration of temporary residence",
        "sl": "Potrdilo o prijavi ali odjavi začasnega prebivališča"
      },
      "kratek_opis": {
        "sr": "Pripremi potvrdu koja dokazuje prijavu ili odjavu privremene adrese.",
        "en": "Prepare a certificate showing that your temporary address was registered or deregistered.",
        "sl": "Pripravi potrdilo o prijavi ali odjavi začasnega naslova."
      },
      "podroben_opis": {
        "sr": "Potvrdu zatraži od organa koji je evidentirao prijavu ili odjavu privremenog prebivališta.",
        "_meta": {
          "slug": "temporary-address-registration-certificate",
          "type": "potvrda"
        },
        "en": "Request the certificate from the authority that recorded the registration or deregistration of your temporary residence.",
        "sl": "Za potrdilo zaprosi pri organu, ki je evidentiral prijavo ali odjavo začasnega prebivališča."
      },
      "pristojna_ustanova": {
        "sr": "Organ nadležan za evidenciju privremenog prebivališta",
        "en": "The authority responsible for temporary residence records",
        "sl": "Organ, pristojen za evidenco začasnega prebivališča"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 8
    },
    "slovenian-tax-number-certificate": {
      "id": "be1abfd7-4194-5d40-8932-b1041d1b4f8c",
      "naziv": {
        "sr": "Potrdilo o dodeljeni davčni številki",
        "en": "Potrdilo o dodeljeni davčni številki — Tax number certificate",
        "sl": "Potrdilo o dodeljeni davčni številki"
      },
      "kratek_opis": {
        "sr": "Potvrda FURS-a na kojoj se nalazi dodeljeni slovenački poreski broj.",
        "en": "A FURS certificate showing your assigned Slovenian tax number.",
        "sl": "Potrdilo FURS z dodeljeno slovensko davčno številko."
      },
      "podroben_opis": {
        "sr": "Potvrda se po pravilu dostavlja poštom. Proveri lične podatke i sačuvaj potvrdu.",
        "_meta": {
          "slug": "slovenian-tax-number-certificate",
          "type": "potvrda"
        },
        "en": "The certificate usually arrives by post. Check your personal details and keep the certificate.",
        "sl": "Potrdilo se praviloma pošlje po pošti. Preveri osebne podatke in ga shrani."
      },
      "pristojna_ustanova": {
        "sr": "Finančna uprava Republike Slovenije (FURS)",
        "en": "Finančna uprava Republike Slovenije (FURS)",
        "sl": "Finančna uprava Republike Slovenije (FURS)"
      },
      "obrazec_url": null
    }
  },
  "naziv": {
    "sr": "Dobijanje slovenačkog poreskog broja",
    "en": "Get a Slovenian tax number",
    "sl": "Pridobitev slovenske davčne številke"
  },
  "opis": {
    "sr": "Proveri da li ti je davčna številka već dodeljena i saznaj kako da podneseš DR-02 za prvi upis u poreski registar.",
    "_meta": {
      "target": "ALL",
      "status": "published"
    },
    "en": "Check whether you already have a Slovenian tax number and find out how to submit form DR-02 for your first entry in the tax register.",
    "sl": "Preveri, ali ti je bila davčna številka že dodeljena, in kako oddaš obrazec DR-02 za prvi vpis v davčni register."
  },
  "vrstni_red": 2,
  "steps": [
    {
      "id": "8146d9b8-760b-564b-b931-34e1a0f1492d",
      "vrstni_red": 1,
      "naziv": {
        "sr": "Proveri da li ti treba prvi upis",
        "en": "Check whether you need to register for the first time",
        "sl": "Preveri, ali potrebuješ prvi vpis"
      },
      "opis": {
        "sr": "## Šta prvo proveravaš?\n\n- Ako već imaš slovenačku davčnu številku, koristi isti broj. Ako ga ne znaš, obrati se FURS-u.\n- Ako imaš prijavljeno prebivalište u Sloveniji, FURS vrši upis po službenoj dužnosti.\n- Bez prijavljenog prebivališta, predaj DR-02 ako ti treba prvi upis. Navedi stvarni razlog.\n\n## Na koji rok da paziš?\n\n- Ako nemaš prijavljeno prebivalište, prijavi se pre prve isplate oporezivog prihoda ili pre prvog sticanja oporezive imovine.\n- Ako FURS traži dopunu za službeni upis, dostavi je u roku od 8 dana od prijema poziva.",
        "_meta": {
          "slug": "check-tax-registration",
          "summary": {
            "sr": "Proveri imaš li slovenački poreski broj i da li treba da predaš DR-02.",
            "en": "Check whether you have a Slovenian tax number and whether you need to submit form DR-02.",
            "sl": "Preveri, ali imaš slovensko davčno številko in ali moraš oddati obrazec DR-02."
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
            ],
            "en": [
              {
                "title": "What should you check first?",
                "markdown": "- If you already have a Slovenian tax number, use the same number. If you do not know it, contact FURS.\n- If you have a registered place of residence in Slovenia, FURS registers you on its own initiative.\n- If you do not have a registered place of residence, submit form DR-02 if this is your first registration. State the actual reason.",
                "type": "actions",
                "items": [
                  "If you already have a Slovenian tax number, use the same number. If you do not know it, contact FURS.",
                  "If you have a registered place of residence in Slovenia, FURS registers you on its own initiative.",
                  "If you do not have a registered place of residence, submit form DR-02 if this is your first registration. State the actual reason."
                ]
              },
              {
                "title": "What deadline applies?",
                "markdown": "- If you do not have a registered place of residence, submit the application before the first payment of taxable income or before you first acquire taxable property.\n- If FURS asks for additional information for a registration it is handling on its own initiative, submit it within 8 days of receiving the notice.",
                "type": "deadline",
                "items": [
                  "If you do not have a registered place of residence, submit the application before the first payment of taxable income or before you first acquire taxable property.",
                  "If FURS asks for additional information for a registration it is handling on its own initiative, submit it within 8 days of receiving the notice."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kaj najprej preveriš?",
                "markdown": "- Če že imaš slovensko davčno številko, uporabi isto številko. Če je ne poznaš, se obrni na FURS.\n- Če imaš v Sloveniji prijavljeno prebivališče, te FURS vpiše po uradni dolžnosti.\n- Če nimaš prijavljenega prebivališča, oddaj obrazec DR-02, če potrebuješ prvi vpis. Navedi dejanski razlog.",
                "type": "actions",
                "items": [
                  "Če že imaš slovensko davčno številko, uporabi isto številko. Če je ne poznaš, se obrni na FURS.",
                  "Če imaš v Sloveniji prijavljeno prebivališče, te FURS vpiše po uradni dolžnosti.",
                  "Če nimaš prijavljenega prebivališča, oddaj obrazec DR-02, če potrebuješ prvi vpis. Navedi dejanski razlog."
                ]
              },
              {
                "title": "Na kateri rok paziš?",
                "markdown": "- Če nimaš prijavljenega prebivališča, oddaj prijavo pred prvim izplačilom obdavčljivega dohodka ali pred prvo pridobitvijo obdavčljivega premoženja.\n- Če FURS zahteva dopolnitev za vpis po uradni dolžnosti, jo predloži v 8 dneh od prejema poziva.",
                "type": "deadline",
                "items": [
                  "Če nimaš prijavljenega prebivališča, oddaj prijavo pred prvim izplačilom obdavčljivega dohodka ali pred prvo pridobitvijo obdavčljivega premoženja.",
                  "Če FURS zahteva dopolnitev za vpis po uradni dolžnosti, jo predloži v 8 dneh od prejema poziva."
                ]
              }
            ]
          }
        },
        "en": "## What should you check first?\n\n- If you already have a Slovenian tax number, use the same number. If you do not know it, contact FURS.\n- If you have a registered place of residence in Slovenia, FURS registers you on its own initiative.\n- If you do not have a registered place of residence, submit form DR-02 if this is your first registration. State the actual reason.\n\n## What deadline applies?\n\n- If you do not have a registered place of residence, submit the application before the first payment of taxable income or before you first acquire taxable property.\n- If FURS asks for additional information for a registration it is handling on its own initiative, submit it within 8 days of receiving the notice.",
        "sl": "## Kaj najprej preveriš?\n\n- Če že imaš slovensko davčno številko, uporabi isto številko. Če je ne poznaš, se obrni na FURS.\n- Če imaš v Sloveniji prijavljeno prebivališče, te FURS vpiše po uradni dolžnosti.\n- Če nimaš prijavljenega prebivališča, oddaj obrazec DR-02, če potrebuješ prvi vpis. Navedi dejanski razlog.\n\n## Na kateri rok paziš?\n\n- Če nimaš prijavljenega prebivališča, oddaj prijavo pred prvim izplačilom obdavčljivega dohodka ali pred prvo pridobitvijo obdavčljivega premoženja.\n- Če FURS zahteva dopolnitev za vpis po uradni dolžnosti, jo predloži v 8 dneh od prejema poziva."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "a348c599-bd16-5b51-98c6-e476bf2fed8d",
      "vrstni_red": 2,
      "naziv": {
        "sr": "Popuni DR-02 i pripremi priloge",
        "en": "Complete form DR-02 and prepare the attachments",
        "sl": "Izpolni obrazec DR-02 in pripravi priloge"
      },
      "opis": {
        "sr": "## Šta treba da uradiš?\n\n- Preuzmi DR-02 iz checkliste i popuni ga čitljivo, velikim štampanim slovima.\n- Upiši lične podatke, stalnu adresu i podatke o poreskoj rezidentnosti.\n- Ako nemaš prijavljeno prebivalište u Sloveniji, navedi razlog u rubrici Razlog vpisa.\n- Potpiši obrazac i pripremi jednu važeću identifikacionu ispravu i dokaze za podatke koje prijavljuješ.\n- Ako si državljanin EU, možeš da pripremiš ličnu kartu ili pasoš. Ako si iz zemlje van EU, pripremi pasoš ili prethodno proveri kod FURS-a da li prihvata ličnu kartu koju imaš.\n\n## Na šta da obratiš pažnju?\n\n- Pri prvom upisu ostavi polje Davčna številka prazno.\n- Ako zahtev predaje punomoćnik, pripremi i punomoćje.",
        "_meta": {
          "slug": "prepare-dr-02",
          "summary": {
            "sr": "Popuni prijavu i pripremi jednu identifikacionu ispravu i dokaze za podatke koje prijavljuješ.",
            "en": "Complete the application and prepare one identity document and evidence for the information you are reporting.",
            "sl": "Izpolni prijavo ter pripravi en osebni dokument in dokazila za podatke, ki jih prijavljaš."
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
                "sr": "Ako za identifikaciju koristiš pasoš, dovoljan je pasoš. Ponesi original za ličnu predaju ili pripremi kopiju za poštu ili punomoćnika.",
                "en": "If you use a passport to identify yourself, the passport alone is sufficient. Bring the original if you apply in person, or prepare a copy if you apply by post or through an authorised representative.",
                "sl": "Če se identificiraš s potnim listom, zadošča potni list. Za osebno oddajo prinesi izvirnik, za oddajo po pošti ali prek pooblaščenca pa pripravi kopijo."
              }
            },
            {
              "slug": "national-identity-card",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ako si državljanin EU, možeš koristiti važeću ličnu kartu. Ako si iz zemlje van EU, proveri kod FURS-a da li prihvata tvoju ličnu kartu. Ponesi original za ličnu predaju ili pripremi kopiju za poštu ili punomoćnika.",
                "en": "If you are an EU citizen, you can use a valid identity card. If you are from outside the EU, check with FURS whether it accepts your identity card. Bring the original if you apply in person, or prepare a copy if you apply by post or through an authorised representative.",
                "sl": "Če si državljan EU, lahko uporabiš veljavno osebno izkaznico. Če prihajaš iz države zunaj EU, pri FURS-u preveri, ali sprejema tvojo osebno izkaznico. Za osebno oddajo prinesi izvirnik, za oddajo po pošti ali prek pooblaščenca pa pripravi kopijo."
              }
            },
            {
              "slug": "tax-number-power-of-attorney",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako punomoćnik podnosi prijavu u tvoje ime.",
                "en": "Attach it if an authorised representative applies on your behalf.",
                "sl": "Priloži, če prijavo v tvojem imenu odda pooblaščenec."
              }
            },
            {
              "slug": "study-admission",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ako prijavljuješ status studenta ili učenika i FURS ne može službeno da pribavi podatak, priloži potvrdu koja dokazuje taj status.",
                "en": "If you report student or pupil status and FURS cannot obtain that information from official records, attach evidence of your status.",
                "sl": "Če prijavljaš status študenta ali dijaka in FURS podatka ne more pridobiti po uradni dolžnosti, priloži dokazilo o statusu."
              }
            },
            {
              "slug": "foreign-tax-residency-certificate",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako prijavljuješ stranu poresku rezidentnost koju FURS ne može službeno da utvrdi.",
                "en": "Attach it if you report foreign tax residence that FURS cannot verify through official channels.",
                "sl": "Priloži, če prijavljaš davčno rezidentstvo v tujini, ki ga FURS ne more ugotoviti po uradni dolžnosti."
              }
            },
            {
              "slug": "foreign-tax-id-evidence",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako prijavljuješ broj iz države poreske rezidentnosti i FURS ne može službeno da pribavi podatak.",
                "en": "Attach it if you report a tax number from your country of tax residence and FURS cannot obtain that information through official channels.",
                "sl": "Priloži, če prijavljaš davčno številko države rezidentstva in FURS podatka ne more pridobiti po uradni dolžnosti."
              }
            },
            {
              "slug": "temporary-address-registration-certificate",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako prijavljuješ podatak o privremenom prebivalištu koji FURS ne može da pribavi službeno.",
                "en": "Attach it if you report temporary residence information that FURS cannot obtain from official records.",
                "sl": "Priloži, če prijavljaš podatek o začasnem prebivališču, ki ga FURS ne more pridobiti po uradni dolžnosti."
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
            ],
            "en": [
              {
                "title": "What should you do?",
                "markdown": "- Download form DR-02 from the checklist and fill it in clearly using block capitals.\n- Enter your personal details, permanent residential address and tax residence information.\n- If you have no registered place of residence in Slovenia, state the reason in the Razlog vpisa field.\n- Sign the form and prepare one valid identity document and evidence for the information you are reporting.\n- If you are an EU citizen, you can prepare an identity card or passport. If you are from outside the EU, prepare a passport or check with FURS in advance whether it accepts your identity card.",
                "type": "actions",
                "items": [
                  "Download form DR-02 from the checklist and fill it in clearly using block capitals.",
                  "Enter your personal details, permanent residential address and tax residence information.",
                  "If you have no registered place of residence in Slovenia, state the reason in the Razlog vpisa field.",
                  "Sign the form and prepare one valid identity document and evidence for the information you are reporting.",
                  "If you are an EU citizen, you can prepare an identity card or passport. If you are from outside the EU, prepare a passport or check with FURS in advance whether it accepts your identity card."
                ]
              },
              {
                "title": "What should you watch for?",
                "markdown": "- For your first registration, leave the Davčna številka field blank.\n- If an authorised representative submits the application, prepare a power of attorney as well.",
                "type": "warning",
                "items": [
                  "For your first registration, leave the Davčna številka field blank.",
                  "If an authorised representative submits the application, prepare a power of attorney as well."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kaj moraš narediti?",
                "markdown": "- Prenesi obrazec DR-02 s seznama dokumentov in ga čitljivo izpolni z velikimi tiskanimi črkami.\n- Vpiši osebne podatke, naslov stalnega prebivališča in podatke o davčnem rezidentstvu.\n- Če v Sloveniji nimaš prijavljenega prebivališča, navedi razlog v rubriki Razlog vpisa.\n- Podpiši obrazec ter pripravi en veljaven osebni dokument in dokazila za podatke, ki jih prijavljaš.\n- Če si državljan EU, lahko pripraviš osebno izkaznico ali potni list. Če prihajaš iz države zunaj EU, pripravi potni list ali pri FURS-u vnaprej preveri, ali sprejema tvojo osebno izkaznico.",
                "type": "actions",
                "items": [
                  "Prenesi obrazec DR-02 s seznama dokumentov in ga čitljivo izpolni z velikimi tiskanimi črkami.",
                  "Vpiši osebne podatke, naslov stalnega prebivališča in podatke o davčnem rezidentstvu.",
                  "Če v Sloveniji nimaš prijavljenega prebivališča, navedi razlog v rubriki Razlog vpisa.",
                  "Podpiši obrazec ter pripravi en veljaven osebni dokument in dokazila za podatke, ki jih prijavljaš.",
                  "Če si državljan EU, lahko pripraviš osebno izkaznico ali potni list. Če prihajaš iz države zunaj EU, pripravi potni list ali pri FURS-u vnaprej preveri, ali sprejema tvojo osebno izkaznico."
                ]
              },
              {
                "title": "Na kaj bodi pozoren?",
                "markdown": "- Pri prvem vpisu pusti polje Davčna številka prazno.\n- Če prijavo odda pooblaščenec, pripravi tudi pooblastilo.",
                "type": "warning",
                "items": [
                  "Pri prvem vpisu pusti polje Davčna številka prazno.",
                  "Če prijavo odda pooblaščenec, pripravi tudi pooblastilo."
                ]
              }
            ]
          }
        },
        "en": "## What should you do?\n\n- Download form DR-02 from the checklist and fill it in clearly using block capitals.\n- Enter your personal details, permanent residential address and tax residence information.\n- If you have no registered place of residence in Slovenia, state the reason in the Razlog vpisa field.\n- Sign the form and prepare one valid identity document and evidence for the information you are reporting.\n- If you are an EU citizen, you can prepare an identity card or passport. If you are from outside the EU, prepare a passport or check with FURS in advance whether it accepts your identity card.\n\n## What should you watch for?\n\n- For your first registration, leave the Davčna številka field blank.\n- If an authorised representative submits the application, prepare a power of attorney as well.",
        "sl": "## Kaj moraš narediti?\n\n- Prenesi obrazec DR-02 s seznama dokumentov in ga čitljivo izpolni z velikimi tiskanimi črkami.\n- Vpiši osebne podatke, naslov stalnega prebivališča in podatke o davčnem rezidentstvu.\n- Če v Sloveniji nimaš prijavljenega prebivališča, navedi razlog v rubriki Razlog vpisa.\n- Podpiši obrazec ter pripravi en veljaven osebni dokument in dokazila za podatke, ki jih prijavljaš.\n- Če si državljan EU, lahko pripraviš osebno izkaznico ali potni list. Če prihajaš iz države zunaj EU, pripravi potni list ali pri FURS-u vnaprej preveri, ali sprejema tvojo osebno izkaznico.\n\n## Na kaj bodi pozoren?\n\n- Pri prvem vpisu pusti polje Davčna številka prazno.\n- Če prijavo odda pooblaščenec, pripravi tudi pooblastilo."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "bd423ee2-fd2c-5933-a300-f4438f6e42ef",
      "vrstni_red": 3,
      "naziv": {
        "sr": "Predaj prijavu FURS-u",
        "en": "Submit your application to FURS",
        "sl": "Oddaj prijavo pri FURS"
      },
      "opis": {
        "sr": "## Kako predaješ DR-02?\n\n- Lično: ponesi potpisan DR-02, original identifikacione isprave koju si pripremio u prethodnom koraku i priloge.\n- Poštom: pošalji potpisan DR-02, kopiju identifikacione isprave i priloge.\n- Preko punomoćnika: daj mu DR-02, punomoćje, kopiju svoje isprave i priloge.\n\n## Gde predaješ zahtev?\n\n- Izaberi finansijsku ispostavu FURS-a, osim Generalni finančni urad i Posebni finančni urad.\n\n## Koliko košta?\n\n- Za prijavu se ne plaća upravna taksa.",
        "_meta": {
          "slug": "submit-dr-02",
          "summary": {
            "sr": "Predaj DR-02 i priloge lično, poštom ili preko punomoćnika.",
            "en": "Submit form DR-02 and its attachments in person, by post or through an authorised representative.",
            "sl": "Oddaj obrazec DR-02 in priloge osebno, po pošti ali prek pooblaščenca."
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
            ],
            "en": [
              {
                "title": "How do you submit form DR-02?",
                "markdown": "- In person: bring the signed DR-02 form, the original identity document you prepared in the previous step, and the supporting documents.\n- By post: send the signed form DR-02, a copy of your identity document and the attachments.\n- Through an authorised representative: give them form DR-02, the power of attorney, a copy of your identity document and the attachments.",
                "type": "actions",
                "items": [
                  "In person: bring the signed DR-02 form, the original identity document you prepared in the previous step, and the supporting documents.",
                  "By post: send the signed form DR-02, a copy of your identity document and the attachments.",
                  "Through an authorised representative: give them form DR-02, the power of attorney, a copy of your identity document and the attachments."
                ]
              },
              {
                "title": "Where do you submit the application?",
                "markdown": "- Choose a FURS financial office, except the Generalni finančni urad and Posebni finančni urad.",
                "type": "location",
                "items": [
                  "Choose a FURS financial office, except the Generalni finančni urad and Posebni finančni urad."
                ]
              },
              {
                "title": "How much does it cost?",
                "markdown": "- There is no administrative fee for the application.",
                "type": "fees",
                "items": [
                  "There is no administrative fee for the application."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kako oddaš obrazec DR-02?",
                "markdown": "- Osebno: prinesi podpisan obrazec DR-02, izvirnik osebnega dokumenta, ki si ga pripravil v prejšnjem koraku, in priloge.\n- Po pošti: pošlji podpisan obrazec DR-02, kopijo osebnega dokumenta in priloge.\n- Prek pooblaščenca: izroči mu obrazec DR-02, pooblastilo, kopijo svojega osebnega dokumenta in priloge.",
                "type": "actions",
                "items": [
                  "Osebno: prinesi podpisan obrazec DR-02, izvirnik osebnega dokumenta, ki si ga pripravil v prejšnjem koraku, in priloge.",
                  "Po pošti: pošlji podpisan obrazec DR-02, kopijo osebnega dokumenta in priloge.",
                  "Prek pooblaščenca: izroči mu obrazec DR-02, pooblastilo, kopijo svojega osebnega dokumenta in priloge."
                ]
              },
              {
                "title": "Kje oddaš prijavo?",
                "markdown": "- Izberi finančni urad FURS, razen Generalnega finančnega urada in Posebnega finančnega urada.",
                "type": "location",
                "items": [
                  "Izberi finančni urad FURS, razen Generalnega finančnega urada in Posebnega finančnega urada."
                ]
              },
              {
                "title": "Koliko stane?",
                "markdown": "- Za prijavo se ne plača upravna taksa.",
                "type": "fees",
                "items": [
                  "Za prijavo se ne plača upravna taksa."
                ]
              }
            ]
          }
        },
        "en": "## How do you submit form DR-02?\n\n- In person: bring the signed DR-02 form, the original identity document you prepared in the previous step, and the supporting documents.\n- By post: send the signed form DR-02, a copy of your identity document and the attachments.\n- Through an authorised representative: give them form DR-02, the power of attorney, a copy of your identity document and the attachments.\n\n## Where do you submit the application?\n\n- Choose a FURS financial office, except the Generalni finančni urad and Posebni finančni urad.\n\n## How much does it cost?\n\n- There is no administrative fee for the application.",
        "sl": "## Kako oddaš obrazec DR-02?\n\n- Osebno: prinesi podpisan obrazec DR-02, izvirnik osebnega dokumenta, ki si ga pripravil v prejšnjem koraku, in priloge.\n- Po pošti: pošlji podpisan obrazec DR-02, kopijo osebnega dokumenta in priloge.\n- Prek pooblaščenca: izroči mu obrazec DR-02, pooblastilo, kopijo svojega osebnega dokumenta in priloge.\n\n## Kje oddaš prijavo?\n\n- Izberi finančni urad FURS, razen Generalnega finančnega urada in Posebnega finančnega urada.\n\n## Koliko stane?\n\n- Za prijavo se ne plača upravna taksa."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "f83211e3-bd72-5909-a3c0-6930e609f082",
      "vrstni_red": 4,
      "naziv": {
        "sr": "Primi potvrdu o poreskom broju",
        "en": "Receive your tax number certificate",
        "sl": "Prejmi potrdilo o davčni številki"
      },
      "opis": {
        "sr": "## Šta treba da uradiš?\n\n- Prati poštu. Ako FURS zatraži dopunu, odgovori prema uputstvu iz poziva.\n- Proveri podatke na potvrdi Potrdilo o dodeljeni davčni številki i sačuvaj je.\n\n## Kada stiže potvrda?\n\n- U roku od 8 dana od prijema potpune prijave, po pravilu poštom.\n- Promene koje FURS ne pribavlja službeno prijavi u roku od 8 dana od nastanka.",
        "_meta": {
          "slug": "receive-tax-number",
          "summary": {
            "sr": "Prati poštu i sačuvaj potvrdu FURS-a sa dodeljenim brojem.",
            "en": "Check your post and keep the FURS certificate showing your assigned tax number.",
            "sl": "Spremljaj pošto in shrani potrdilo FURS z dodeljeno davčno številko."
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
            ],
            "en": [
              {
                "title": "What should you do?",
                "markdown": "- Check your post. If FURS asks for additional information, follow the instructions in its notice.\n- Check the details on the Potrdilo o dodeljeni davčni številki certificate and keep it.",
                "type": "actions",
                "items": [
                  "Check your post. If FURS asks for additional information, follow the instructions in its notice.",
                  "Check the details on the Potrdilo o dodeljeni davčni številki certificate and keep it."
                ]
              },
              {
                "title": "When will the certificate arrive?",
                "markdown": "- Within 8 days of receipt of your complete application, usually by post.\n- Report changes that FURS does not obtain from official records within 8 days of the change.",
                "type": "deadline",
                "items": [
                  "Within 8 days of receipt of your complete application, usually by post.",
                  "Report changes that FURS does not obtain from official records within 8 days of the change."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kaj moraš narediti?",
                "markdown": "- Spremljaj pošto. Če FURS zahteva dopolnitev, odgovori v skladu z navodili iz poziva.\n- Preveri podatke na potrdilu Potrdilo o dodeljeni davčni številki in ga shrani.",
                "type": "actions",
                "items": [
                  "Spremljaj pošto. Če FURS zahteva dopolnitev, odgovori v skladu z navodili iz poziva.",
                  "Preveri podatke na potrdilu Potrdilo o dodeljeni davčni številki in ga shrani."
                ]
              },
              {
                "title": "Kdaj prejmeš potrdilo?",
                "markdown": "- V 8 dneh od prejema popolne prijave, praviloma po pošti.\n- Spremembe, ki jih FURS ne pridobi po uradni dolžnosti, prijavi v 8 dneh od nastanka.",
                "type": "deadline",
                "items": [
                  "V 8 dneh od prejema popolne prijave, praviloma po pošti.",
                  "Spremembe, ki jih FURS ne pridobi po uradni dolžnosti, prijavi v 8 dneh od nastanka."
                ]
              }
            ]
          }
        },
        "en": "## What should you do?\n\n- Check your post. If FURS asks for additional information, follow the instructions in its notice.\n- Check the details on the Potrdilo o dodeljeni davčni številki certificate and keep it.\n\n## When will the certificate arrive?\n\n- Within 8 days of receipt of your complete application, usually by post.\n- Report changes that FURS does not obtain from official records within 8 days of the change.",
        "sl": "## Kaj moraš narediti?\n\n- Spremljaj pošto. Če FURS zahteva dopolnitev, odgovori v skladu z navodili iz poziva.\n- Preveri podatke na potrdilu Potrdilo o dodeljeni davčni številki in ga shrani.\n\n## Kdaj prejmeš potrdilo?\n\n- V 8 dneh od prejema popolne prijave, praviloma po pošti.\n- Spremembe, ki jih FURS ne pridobi po uradni dolžnosti, prijavi v 8 dneh od nastanka."
      },
      "ciljna_skupina": "ALL"
    }
  ],
  "institutions": [
    "furs"
  ]
}'::jsonb;
    process_id uuid;
    step record;
    doc record;
    doc_id uuid;
    link jsonb;
    document_ids jsonb := '{}';
    institution_ids jsonb;
    missing_institution text;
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

    -- An explicit list manages links only for this guide. Legacy manifests leave them as they are.
    if content ? 'institutions' then
        select coalesce(jsonb_object_agg(i.koda, i.id), '{}'::jsonb)
        into institution_ids
        from public.ustanove i
        where (content->'institutions') ? i.koda;

        select code into missing_institution
        from jsonb_array_elements_text(content->'institutions') as institutions(code)
        where not (institution_ids ? code)
        limit 1;
        if found then
            raise exception 'Unknown institution % in %. Use a code from public.ustanove.',
                missing_institution, content->>'koda';
        end if;

        delete from public.postopek_ustanove
        where postopek_id = process_id
          and not exists (
              select 1 from jsonb_each_text(institution_ids) as i(code, id)
              where i.id::uuid = ustanova_id
          );
        insert into public.postopek_ustanove (postopek_id, ustanova_id, vrstni_red)
        select process_id, (institution_ids->>code)::uuid, position::smallint
        from jsonb_array_elements_text(content->'institutions') with ordinality as institutions(code, position)
        on conflict (postopek_id, ustanova_id) do update set vrstni_red = excluded.vrstni_red;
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

-- Guide: ugotovitev_rezidentstva_prihod
-- Imports one validated guide atomically. Generated seed data comes from process.json and Markdown.
-- Used by the AuslenderSI Python importer and local Supabase initialization.
do $import$
declare
    content jsonb := '{
  "koda": "ugotovitev_rezidentstva_prihod",
  "ciljna_skupina": "ALL",
  "drzava_koda": null,
  "documents": {
    "single-residence-work-permit": {
      "id": "cfbfa903-e60e-59e1-8421-68d6dbee56fc",
      "naziv": {
        "sr": "Jedinstvena dozvola za boravak i rad",
        "en": "Single residence and work permit",
        "sl": "Enotno dovoljenje za prebivanje in delo"
      },
      "kratek_opis": {
        "sr": "Pripremi kopiju važeće dozvole ako je imaš.",
        "en": "Prepare a copy of your valid permit if you hold one.",
        "sl": "Pripravi kopijo veljavnega dovoljenja, če ga imaš."
      },
      "podroben_opis": {
        "sr": "Koristi kopiju dozvole za period na koji se odnosi zahtev. Ako imaš drugi dokument o boravku ili radu, navedi koji dokument potkrepljuje tvoje navode.",
        "_meta": {
          "slug": "single-residence-work-permit",
          "type": "potvrda"
        },
        "en": "Use a copy of the permit covering the application period. If you hold another residence or work document, indicate which document supports your statements.",
        "sl": "Uporabi kopijo dovoljenja za obdobje, na katero se nanaša vloga. Če imaš drugo listino o prebivanju ali delu, navedi, katera listina dokazuje tvoje navedbe."
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota",
        "en": "Administrative unit (upravna enota)",
        "sl": "Upravna enota"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 2
    },
    "temporary-address-registration-certificate": {
      "id": "3cce36db-31f0-5bd6-8c5e-84aadb0f54ce",
      "naziv": {
        "sr": "Potvrda o prijavi ili odjavi privremenog prebivališta",
        "en": "Certificate of registration or deregistration of temporary residence",
        "sl": "Potrdilo o prijavi ali odjavi začasnega prebivališča"
      },
      "kratek_opis": {
        "sr": "Pripremi potvrdu koja dokazuje prijavu ili odjavu privremene adrese.",
        "en": "Prepare a certificate showing that your temporary address was registered or deregistered.",
        "sl": "Pripravi potrdilo o prijavi ali odjavi začasnega naslova."
      },
      "podroben_opis": {
        "sr": "Potvrdu zatraži od organa koji je evidentirao prijavu ili odjavu privremenog prebivališta.",
        "_meta": {
          "slug": "temporary-address-registration-certificate",
          "type": "potvrda"
        },
        "en": "Request the certificate from the authority that recorded the registration or deregistration of your temporary residence.",
        "sl": "Za potrdilo zaprosi pri organu, ki je evidentiral prijavo ali odjavo začasnega prebivališča."
      },
      "pristojna_ustanova": {
        "sr": "Organ nadležan za evidenciju privremenog prebivališta",
        "en": "The authority responsible for temporary residence records",
        "sl": "Organ, pristojen za evidenco začasnega prebivališča"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 3
    },
    "rental-agreement": {
      "id": "76905358-ad0e-5cae-9781-bc0ca873981f",
      "naziv": {
        "sr": "Ugovor o zakupu stana",
        "en": "Tenancy agreement",
        "sl": "Najemna pogodba"
      },
      "kratek_opis": {
        "sr": "Pripremi kopiju ugovora za adresu koju navodiš.",
        "en": "Prepare a copy of the agreement for the address you report.",
        "sl": "Pripravi kopijo najemne pogodbe za naslov, ki ga navajaš."
      },
      "podroben_opis": {
        "sr": "Koristi potpisani ugovor sa adresom i periodom zakupa. Zatraži kopiju od stanodavca ako je nemaš.",
        "_meta": {
          "slug": "rental-agreement",
          "type": "ostalo"
        },
        "en": "Use the signed agreement showing the address and rental period. Ask your landlord for a copy if you do not have one.",
        "sl": "Uporabi podpisano pogodbo z naslovom in obdobjem najema. Če kopije nimaš, zanjo prosi najemodajalca."
      },
      "pristojna_ustanova": {
        "sr": "Stanodavac i zakupac",
        "en": "Landlord and tenant",
        "sl": "Najemodajalec in najemnik"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 4
    },
    "employment-contract": {
      "id": "09ef5d33-6dc0-58a6-8dbd-6f828d652acd",
      "naziv": {
        "sr": "Ugovor o radu",
        "en": "Employment contract",
        "sl": "Pogodba o zaposlitvi"
      },
      "kratek_opis": {
        "sr": "Pripremi kopiju ugovora koji važi za relevantan period.",
        "en": "Prepare a copy of the contract covering the relevant period.",
        "sl": "Pripravi kopijo pogodbe, ki velja za zadevno obdobje."
      },
      "podroben_opis": {
        "sr": "Uzmi kopiju potpisanog ugovora sa podacima o poslodavcu i periodu zaposlenja. Zatraži kopiju od poslodavca ako je nemaš.",
        "_meta": {
          "slug": "employment-contract",
          "type": "ostalo"
        },
        "en": "Use a copy of the signed contract showing the employer and employment period. Ask your employer for a copy if you do not have one.",
        "sl": "Uporabi kopijo podpisane pogodbe s podatki o delodajalcu in obdobju zaposlitve. Če je nimaš, zanjo prosi delodajalca."
      },
      "pristojna_ustanova": {
        "sr": "Poslodavac i zaposleni",
        "en": "Employer and employee",
        "sl": "Delodajalec in zaposleni"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 5
    },
    "work-permit": {
      "id": "3180d8ee-fd3c-5036-952b-2fe9c43dcf3d",
      "naziv": {
        "sr": "Radna dozvola",
        "en": "Work permit",
        "sl": "Delovno dovoljenje"
      },
      "kratek_opis": {
        "sr": "Pripremi kopiju radne dozvole ako je izdata za tvoj slučaj.",
        "en": "Prepare a copy of the work permit if one was issued in your case.",
        "sl": "Pripravi kopijo delovnega dovoljenja, če je bilo izdano za tvoj primer."
      },
      "podroben_opis": {
        "sr": "Koristi dozvolu koja se odnosi na rad i period koji navodiš u zahtevu.",
        "_meta": {
          "slug": "work-permit",
          "type": "potvrda"
        },
        "en": "Use the permit covering the work and period you report in the application.",
        "sl": "Uporabi dovoljenje, ki se nanaša na delo in obdobje, navedeno v vlogi."
      },
      "pristojna_ustanova": {
        "sr": "Organ koji je izdao radnu dozvolu",
        "en": "Authority that issued the work permit",
        "sl": "Organ, ki je izdal delovno dovoljenje"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 6
    },
    "study-admission": {
      "id": "00562d55-4fc6-538d-b842-54352189c8f0",
      "naziv": {
        "sr": "Potvrda o upisu ili odgovarajući dokaz o prijemu",
        "en": "Certificate of enrolment or other suitable proof of admission",
        "sl": "Potrdilo o vpisu ali ustrezno dokazilo o sprejemu"
      },
      "kratek_opis": {
        "sr": "Od ustanove traži potrdilo o vpisu ili drugi dokaz o prijemu koji odgovara tvom programu.",
        "en": "Ask the institution for a potrdilo o vpisu or other proof of admission that fits your programme.",
        "sl": "Pri ustanovi zaprosi za potrdilo o vpisu ali drugo dokazilo o sprejemu, ki ustreza tvojemu programu."
      },
      "podroben_opis": {
        "sr": "Za redovne studije obrati se studentskoj službi ustanove. Za razmenu ili obuku traži dokaz od ustanove ili organizacije koja vodi program. U odgovarajućim slučajevima potvrdu može izdati nadležni državni organ ili davalac stipendije.",
        "_meta": {
          "slug": "study-admission",
          "type": "potvrda"
        },
        "en": "For regular studies, contact the institution’s student services. For an exchange or training programme, ask the institution or organisation that runs it. Where applicable, the relevant public authority or scholarship provider can issue the certificate.",
        "sl": "Pri rednem študiju se obrni na študentski referat ustanove. Za izmenjavo ali usposabljanje zaprosi za dokazilo pri ustanovi ali organizaciji, ki izvaja program. Kjer je ustrezno, lahko potrdilo izda pristojni državni organ ali štipenditor."
      },
      "pristojna_ustanova": {
        "sr": "Obrazovna ustanova ili drugi nadležni izdavalac za tvoj program",
        "en": "The educational institution or another competent issuer for your programme",
        "sl": "Izobraževalna ustanova ali drug pristojni izdajatelj za tvoj program"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 7
    },
    "tax-residence-arrival-form": {
      "id": "1e1d5157-8c76-5770-acf2-20178805fbfb",
      "naziv": {
        "sr": "Zahtev za utvrđivanje poreskog rezidentstva pri dolasku",
        "en": "Application to determine tax residence on arrival",
        "sl": "Vloga za ugotavljanje rezidentskega statusa – prihod v RS"
      },
      "kratek_opis": {
        "sr": "Preuzmi aktuelni obrazac za dolazak u Sloveniju.",
        "en": "Download the current form for moving to Slovenia.",
        "sl": "Prenesi veljavni obrazec za prihod v Slovenijo."
      },
      "podroben_opis": {
        "sr": "Popuni obrazac za dolazak, navedi dokaze koje prilažeš i potpiši ga pre predaje.",
        "_meta": {
          "slug": "tax-residence-arrival-form",
          "type": "obrazac"
        },
        "en": "Complete the arrival form, list your evidence and sign it before submission.",
        "sl": "Izpolni obrazec za prihod, navedi priložena dokazila in ga pred oddajo podpiši."
      },
      "pristojna_ustanova": {
        "sr": "Finančna uprava Republike Slovenije (FURS)",
        "en": "Finančna uprava Republike Slovenije (FURS)",
        "sl": "Finančna uprava Republike Slovenije (FURS)"
      },
      "obrazec_url": "https://edavki.durs.si/OpenPortal/Dokumenti/rezid_st_prihod.i.sl.pdf",
      "polozaj_na_seznamu": 1
    },
    "family-residence-evidence": {
      "id": "e49d28d4-3ed6-55ca-a04e-f5d4fc4f5810",
      "naziv": {
        "sr": "Dokaz o adresi partnera ili dece",
        "en": "Evidence of your partner’s or children’s address",
        "sl": "Dokazilo o naslovu partnerja ali otrok"
      },
      "kratek_opis": {
        "sr": "Pripremi dokaz o mestu stanovanja člana porodice za relevantan period.",
        "en": "Prepare evidence showing where the family member lived during the relevant period.",
        "sl": "Pripravi dokazilo o prebivališču družinskega člana za zadevno obdobje."
      },
      "podroben_opis": {
        "sr": "Koristi dokaz koji pokriva adresu ili državu koju si naveo. Ako dobiješ poziv, prati uputstvo FURS-a o vrsti dokaza.",
        "_meta": {
          "slug": "family-residence-evidence",
          "type": "ostalo"
        },
        "en": "Use evidence covering the address or country you reported. If you receive a notice, follow the FURS instructions on what kind of evidence to provide.",
        "sl": "Uporabi dokazilo za naslov ali državo, ki jo navajaš. Če prejmeš poziv, upoštevaj navodila FURS-a glede vrste dokazila."
      },
      "pristojna_ustanova": {
        "sr": "Organ ili drugi izdavalac traženog dokaza",
        "en": "Authority or other issuer of the requested evidence",
        "sl": "Organ ali drug izdajatelj zahtevanega dokazila"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 8
    },
    "tax-residency-status-decision": {
      "id": "9623bda0-326a-5df1-b2c0-33adc9ac1bb4",
      "naziv": {
        "sr": "Odluka o poreskom rezidentstvu",
        "en": "Tax residence determination decision",
        "sl": "Odločba o ugotovitvi rezidentskega statusa"
      },
      "kratek_opis": {
        "sr": "Proveri status i period iz odluke FURS-a.",
        "en": "Check the status and period in the FURS decision.",
        "sl": "Preveri status in obdobje iz odločbe FURS-a."
      },
      "podroben_opis": {
        "sr": "Sačuvaj odluku i dostavi je isplatiocima prihoda u Sloveniji da ih obavestiš o utvrđenom ili promenjenom poreskom statusu.",
        "_meta": {
          "slug": "tax-residency-status-decision",
          "type": "potvrda"
        },
        "en": "Keep the decision and provide it to your Slovenian income payers to inform them of the established or changed tax status.",
        "sl": "Odločbo shrani in jo predloži izplačevalcem dohodkov v Sloveniji, da jih obvestiš o ugotovljenem ali spremenjenem davčnem statusu."
      },
      "pristojna_ustanova": {
        "sr": "Finančna uprava Republike Slovenije (FURS)",
        "en": "Finančna uprava Republike Slovenije (FURS)",
        "sl": "Finančna uprava Republike Slovenije (FURS)"
      },
      "obrazec_url": null
    }
  },
  "naziv": {
    "sr": "Utvrđivanje poreskog rezidentstva nakon dolaska u Sloveniju",
    "en": "Determining tax residence when moving to Slovenia",
    "sl": "Ugotovitev rezidentskega statusa – prihod v Republiko Slovenijo"
  },
  "opis": {
    "sr": "Podnesi zahtev FURS-u da utvrdi tvoj poreski status nakon preseljenja ili povratka u Sloveniju.",
    "_meta": {
      "target": "ALL",
      "status": "published"
    },
    "en": "Ask FURS to determine your tax residence after moving or returning to Slovenia.",
    "sl": "Po preselitvi ali vrnitvi v Slovenijo vloži vlogo pri FURS-u za ugotovitev davčnega rezidentstva."
  },
  "vrstni_red": 9,
  "steps": [
    {
      "id": "3cd55035-214d-591b-be3e-7a3ec60ecf62",
      "vrstni_red": 1,
      "naziv": {
        "sr": "Proveri da li treba da urediš poresko rezidentstvo",
        "en": "Check whether you need to establish your tax residence",
        "sl": "Preveri, ali moraš urediti davčno rezidentstvo"
      },
      "opis": {
        "sr": "## Kada podnosiš zahtev?\n\n- Ako se doseliš ili vratiš u Sloveniju i uspostaviš veze koje utiču na poresko rezidentstvo, podnesi zahtev FURS-u da utvrdi tvoj status. Poreski status uređuje FURS. Adresu i dozvolu za boravak uređuješ u odgovarajućem postupku kod upravne enote.\n- FURS, između ostalog, procenjuje prijavljeno stalno prebivalište, uobičajeno mesto stanovanja, središte ličnih i ekonomskih interesa i prisustvo u Sloveniji duže od 183 dana u kalendarskoj godini. Druge veze mogu biti dovoljne i pre tog praga.\n\n## Ako si u Sloveniji isključivo zbog studiranja\n\n- FURS navodi da se osoba koja je došla isključivo zbog studiranja smatra nerezidentom. Ako ispunjavaš kriterijume za rezidentstvo ili su ti se okolnosti promenile, možeš podneti zahtev da FURS utvrdi tvoj status.\n- Ako te dve države smatraju poreskim rezidentom, navedi to FURS-u. Sporazum o izbegavanju dvostrukog oporezivanja može uticati na status za taj period.\n\n## Koji rok važi?\n\n- eDavki navodi rok od 8 dana od nastanka promene koja utiče na poresko rezidentstvo. Utvrdi datum te promene i spremi odgovarajuće dokaze.",
        "_meta": {
          "slug": "check-tax-residency",
          "summary": {
            "sr": "Proveri kriterijume FURS-a i rok posle promene koja utiče na tvoj poreski status.",
            "en": "Check the FURS criteria and the deadline after a change that affects your tax status.",
            "sl": "Preveri merila FURS-a in rok po spremembi, ki vpliva na tvoj davčni status."
          },
          "required": true,
          "sources": [
            {
              "title": "FURS – Preselil oz. vrnil sem se v Slovenijo",
              "url": "https://www.fu.gov.si/zivljenjski_dogodki_prebivalci/preselil_oz_vrnil_sem_se_v_slovenijo/"
            },
            {
              "title": "FURS – Obvestilo davčnim zavezancem ob prihodu v Republiko Slovenijo",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/rezid_st_prihod_ob.n.sl.pdf"
            },
            {
              "title": "FURS – Sem tuj študent in opravljam študentsko delo v Sloveniji",
              "url": "https://www.fu.gov.si/zivljenjski_dogodki_prebivalci/sem_tuj_student_in_opravljam_studentsko_delo_v_sloveniji/"
            },
            {
              "title": "eDavki – Ugotovitev rezidentskega statusa po ZDoh-2",
              "url": "https://edavki.durs.si/EdavkiPortal/OpenPortal/CommonPages/Opdynp/PageD.aspx?category=ugotovitev_rezidentstvo_fo"
            },
            {
              "title": "FURS – Sem nerezident in pridobivam obdavčljive dohodke v Sloveniji",
              "url": "https://www.fu.gov.si/zivljenjski_dogodki_prebivalci/sem_nerezident_in_pridobivam_obdavcljive_dohodke_v_sloveniji/"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Kada podnosiš zahtev?",
                "markdown": "- Ako se doseliš ili vratiš u Sloveniju i uspostaviš veze koje utiču na poresko rezidentstvo, podnesi zahtev FURS-u da utvrdi tvoj status. Poreski status uređuje FURS. Adresu i dozvolu za boravak uređuješ u odgovarajućem postupku kod upravne enote.\n- FURS, između ostalog, procenjuje prijavljeno stalno prebivalište, uobičajeno mesto stanovanja, središte ličnih i ekonomskih interesa i prisustvo u Sloveniji duže od 183 dana u kalendarskoj godini. Druge veze mogu biti dovoljne i pre tog praga.",
                "type": "eligibility",
                "items": [
                  "Ako se doseliš ili vratiš u Sloveniju i uspostaviš veze koje utiču na poresko rezidentstvo, podnesi zahtev FURS-u da utvrdi tvoj status. Poreski status uređuje FURS. Adresu i dozvolu za boravak uređuješ u odgovarajućem postupku kod upravne enote.",
                  "FURS, između ostalog, procenjuje prijavljeno stalno prebivalište, uobičajeno mesto stanovanja, središte ličnih i ekonomskih interesa i prisustvo u Sloveniji duže od 183 dana u kalendarskoj godini. Druge veze mogu biti dovoljne i pre tog praga."
                ]
              },
              {
                "title": "Ako si u Sloveniji isključivo zbog studiranja",
                "markdown": "- FURS navodi da se osoba koja je došla isključivo zbog studiranja smatra nerezidentom. Ako ispunjavaš kriterijume za rezidentstvo ili su ti se okolnosti promenile, možeš podneti zahtev da FURS utvrdi tvoj status.\n- Ako te dve države smatraju poreskim rezidentom, navedi to FURS-u. Sporazum o izbegavanju dvostrukog oporezivanja može uticati na status za taj period.",
                "type": "warning",
                "items": [
                  "FURS navodi da se osoba koja je došla isključivo zbog studiranja smatra nerezidentom. Ako ispunjavaš kriterijume za rezidentstvo ili su ti se okolnosti promenile, možeš podneti zahtev da FURS utvrdi tvoj status.",
                  "Ako te dve države smatraju poreskim rezidentom, navedi to FURS-u. Sporazum o izbegavanju dvostrukog oporezivanja može uticati na status za taj period."
                ]
              },
              {
                "title": "Koji rok važi?",
                "markdown": "- eDavki navodi rok od 8 dana od nastanka promene koja utiče na poresko rezidentstvo. Utvrdi datum te promene i spremi odgovarajuće dokaze.",
                "type": "deadline",
                "items": [
                  "eDavki navodi rok od 8 dana od nastanka promene koja utiče na poresko rezidentstvo. Utvrdi datum te promene i spremi odgovarajuće dokaze."
                ]
              }
            ],
            "en": [
              {
                "title": "When should you apply?",
                "markdown": "- If you move or return to Slovenia and establish ties that affect tax residence, apply to FURS for a determination. FURS deals with tax status. Address registration and residence permits are handled through the respective administrative unit procedures.\n- FURS considers factors including officially registered permanent residence, habitual residence, the centre of personal and economic interests, and presence in Slovenia for more than 183 days in a calendar year. Other ties may be sufficient before reaching that threshold.",
                "type": "eligibility",
                "items": [
                  "If you move or return to Slovenia and establish ties that affect tax residence, apply to FURS for a determination. FURS deals with tax status. Address registration and residence permits are handled through the respective administrative unit procedures.",
                  "FURS considers factors including officially registered permanent residence, habitual residence, the centre of personal and economic interests, and presence in Slovenia for more than 183 days in a calendar year. Other ties may be sufficient before reaching that threshold."
                ]
              },
              {
                "title": "If you are in Slovenia solely to study",
                "markdown": "- FURS states that a person who came solely to study is treated as a non-resident. If you meet residence criteria or your circumstances have changed, you can apply for FURS to determine your status.\n- If two countries treat you as a tax resident, tell FURS. A double taxation treaty may affect your status for that period.",
                "type": "warning",
                "items": [
                  "FURS states that a person who came solely to study is treated as a non-resident. If you meet residence criteria or your circumstances have changed, you can apply for FURS to determine your status.",
                  "If two countries treat you as a tax resident, tell FURS. A double taxation treaty may affect your status for that period."
                ]
              },
              {
                "title": "What is the deadline?",
                "markdown": "- eDavki gives a deadline of 8 days from the change that affects tax residence. Identify the date of that change and gather the supporting evidence.",
                "type": "deadline",
                "items": [
                  "eDavki gives a deadline of 8 days from the change that affects tax residence. Identify the date of that change and gather the supporting evidence."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kdaj vložiš vlogo?",
                "markdown": "- Če se preseliš ali vrneš v Slovenijo in vzpostaviš vezi, ki vplivajo na davčno rezidentstvo, vloži vlogo pri FURS-u za ugotovitev statusa. Davčni status ureja FURS. Prijavo naslova in dovoljenje za prebivanje urediš v ustreznem postopku pri upravni enoti.\n- FURS med drugim presoja uradno prijavljeno stalno prebivališče, običajno bivališče, središče osebnih in ekonomskih interesov ter prisotnost v Sloveniji več kot 183 dni v koledarskem letu. Druge vezi lahko zadoščajo že pred tem pragom.",
                "type": "eligibility",
                "items": [
                  "Če se preseliš ali vrneš v Slovenijo in vzpostaviš vezi, ki vplivajo na davčno rezidentstvo, vloži vlogo pri FURS-u za ugotovitev statusa. Davčni status ureja FURS. Prijavo naslova in dovoljenje za prebivanje urediš v ustreznem postopku pri upravni enoti.",
                  "FURS med drugim presoja uradno prijavljeno stalno prebivališče, običajno bivališče, središče osebnih in ekonomskih interesov ter prisotnost v Sloveniji več kot 183 dni v koledarskem letu. Druge vezi lahko zadoščajo že pred tem pragom."
                ]
              },
              {
                "title": "Če si v Sloveniji izključno zaradi študija",
                "markdown": "- FURS navaja, da se oseba, ki je v Slovenijo prišla izključno zaradi študija, šteje za nerezidenta. Če izpolnjuješ merila za rezidentstvo ali so se ti okoliščine spremenile, lahko vložiš vlogo, da FURS ugotovi tvoj status.\n- Če te dve državi štejeta za davčnega rezidenta, to navedi FURS-u. Sporazum o izogibanju dvojnega obdavčevanja lahko vpliva na status za to obdobje.",
                "type": "warning",
                "items": [
                  "FURS navaja, da se oseba, ki je v Slovenijo prišla izključno zaradi študija, šteje za nerezidenta. Če izpolnjuješ merila za rezidentstvo ali so se ti okoliščine spremenile, lahko vložiš vlogo, da FURS ugotovi tvoj status.",
                  "Če te dve državi štejeta za davčnega rezidenta, to navedi FURS-u. Sporazum o izogibanju dvojnega obdavčevanja lahko vpliva na status za to obdobje."
                ]
              },
              {
                "title": "Kateri rok velja?",
                "markdown": "- eDavki navaja rok 8 dni od nastanka spremembe, ki vpliva na davčno rezidentstvo. Ugotovi datum te spremembe in pripravi ustrezna dokazila.",
                "type": "deadline",
                "items": [
                  "eDavki navaja rok 8 dni od nastanka spremembe, ki vpliva na davčno rezidentstvo. Ugotovi datum te spremembe in pripravi ustrezna dokazila."
                ]
              }
            ]
          }
        },
        "en": "## When should you apply?\n\n- If you move or return to Slovenia and establish ties that affect tax residence, apply to FURS for a determination. FURS deals with tax status. Address registration and residence permits are handled through the respective administrative unit procedures.\n- FURS considers factors including officially registered permanent residence, habitual residence, the centre of personal and economic interests, and presence in Slovenia for more than 183 days in a calendar year. Other ties may be sufficient before reaching that threshold.\n\n## If you are in Slovenia solely to study\n\n- FURS states that a person who came solely to study is treated as a non-resident. If you meet residence criteria or your circumstances have changed, you can apply for FURS to determine your status.\n- If two countries treat you as a tax resident, tell FURS. A double taxation treaty may affect your status for that period.\n\n## What is the deadline?\n\n- eDavki gives a deadline of 8 days from the change that affects tax residence. Identify the date of that change and gather the supporting evidence.",
        "sl": "## Kdaj vložiš vlogo?\n\n- Če se preseliš ali vrneš v Slovenijo in vzpostaviš vezi, ki vplivajo na davčno rezidentstvo, vloži vlogo pri FURS-u za ugotovitev statusa. Davčni status ureja FURS. Prijavo naslova in dovoljenje za prebivanje urediš v ustreznem postopku pri upravni enoti.\n- FURS med drugim presoja uradno prijavljeno stalno prebivališče, običajno bivališče, središče osebnih in ekonomskih interesov ter prisotnost v Sloveniji več kot 183 dni v koledarskem letu. Druge vezi lahko zadoščajo že pred tem pragom.\n\n## Če si v Sloveniji izključno zaradi študija\n\n- FURS navaja, da se oseba, ki je v Slovenijo prišla izključno zaradi študija, šteje za nerezidenta. Če izpolnjuješ merila za rezidentstvo ali so se ti okoliščine spremenile, lahko vložiš vlogo, da FURS ugotovi tvoj status.\n- Če te dve državi štejeta za davčnega rezidenta, to navedi FURS-u. Sporazum o izogibanju dvojnega obdavčevanja lahko vpliva na status za to obdobje.\n\n## Kateri rok velja?\n\n- eDavki navaja rok 8 dni od nastanka spremembe, ki vpliva na davčno rezidentstvo. Ugotovi datum te spremembe in pripravi ustrezna dokazila."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "5230de31-0104-50e8-a57f-6e395617cade",
      "vrstni_red": 2,
      "naziv": {
        "sr": "Pripremi podatke i dokaze",
        "en": "Gather your details and evidence",
        "sl": "Pripravi podatke in dokazila"
      },
      "opis": {
        "sr": "## Koje podatke pripremaš?\n\n- Pronađi slovenačku davčnu številku. Ako je još nemaš, pogledaj vodič Dobijanje slovenačkog poreskog broja i postupak DR-02.\n- Zapiši adresu u Sloveniji, prethodnu adresu u inostranstvu, datum dolaska, planirano trajanje boravka i period za koji tražiš odluku. Pripremi podatke o tome gde živiš i gde su ti posao, porodica ili druge važne veze.\n\n## Koje dokaze prilažeš?\n\n- Priloži dokaze koji potkrepljuju tvoje navode. Na primer, priloži kopiju jedinstvene dozvole za boravak i rad ako ga imaš, ugovor o zakupu ako iznajmljuješ stan ili ugovor o radu ako se pozivaš na zaposlenje.\n- Prema slučaju pripremi dokaz o prijavljenoj adresi, radnu dozvolu ili potvrdu o studiranju. FURS može tražiti i dokaze o adresi partnera ili dece.",
        "_meta": {
          "slug": "collect-residency-evidence",
          "summary": {
            "sr": "Pripremi poreski broj, adrese, datum dolaska i dokaze za okolnosti koje navodiš.",
            "en": "Gather your tax number, addresses, arrival date and evidence for the circumstances you report.",
            "sl": "Pripravi davčno številko, naslove, datum prihoda in dokazila za okoliščine, ki jih navajaš."
          },
          "required": true,
          "sources": [
            {
              "title": "eDavki – Vloga za ugotavljanje rezidentskega statusa – prihod v RS",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/rezid_st_prihod.i.sl.pdf"
            },
            {
              "title": "eDavki – Navodilo za izpolnjevanje vloge – prihod v RS",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/rezid_st_prihod.n.docx"
            },
            {
              "title": "FURS – Pridobitev davčne številke za tujca",
              "url": "https://www.fu.gov.si/zivljenjski_dogodki_prebivalci/pridobitev_davcne_stevilke_za_tujca/"
            }
          ],
          "documents": [
            {
              "slug": "single-residence-work-permit",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako imaš jedinstvenu dozvolu koja dokazuje okolnosti koje navodiš.",
                "en": "Attach this if you hold a single permit that supports the circumstances you report.",
                "sl": "Priloži, če imaš enotno dovoljenje, ki dokazuje navedene okoliščine."
              }
            },
            {
              "slug": "temporary-address-registration-certificate",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako je prijava privremene adrese relevantna za tvoje navode ili ako FURS zatraži dokaz.",
                "en": "Attach this if temporary address registration supports your statements or FURS requests evidence.",
                "sl": "Priloži, če je prijava začasnega prebivališča pomembna za tvoje navedbe ali če FURS zahteva dokazilo."
              }
            },
            {
              "slug": "rental-agreement",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako iznajmljuješ stan i ugovor potkrepljuje navedenu adresu ili period stanovanja.",
                "en": "Attach this if you rent and the agreement supports the address or period of residence you report.",
                "sl": "Priloži, če najemaš stanovanje in pogodba dokazuje navedeni naslov ali obdobje bivanja."
              }
            },
            {
              "slug": "employment-contract",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako zaposlenje navodiš kao razlog dolaska ili kao dokaz ekonomske veze.",
                "en": "Attach this if you cite employment as a reason for moving or as evidence of economic ties.",
                "sl": "Priloži, če zaposlitev navajaš kot razlog prihoda ali kot dokaz ekonomske vezi."
              }
            },
            {
              "slug": "work-permit",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako imaš zasebnu radnu dozvolu koja potkrepljuje podatke o radu.",
                "en": "Attach this if you hold a separate work permit that supports your employment details.",
                "sl": "Priloži, če imaš ločeno delovno dovoljenje, ki dokazuje navedbe o delu."
              }
            },
            {
              "slug": "study-admission",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako studiranje navodiš kao razlog boravka ili kao relevantnu vezu sa Slovenijom.",
                "en": "Attach this if you cite studying as a reason for staying or as a relevant tie to Slovenia.",
                "sl": "Priloži, če študij navajaš kot razlog bivanja ali kot pomembno vez s Slovenijo."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Koje podatke pripremaš?",
                "markdown": "- Pronađi slovenačku davčnu številku. Ako je još nemaš, pogledaj vodič Dobijanje slovenačkog poreskog broja i postupak DR-02.\n- Zapiši adresu u Sloveniji, prethodnu adresu u inostranstvu, datum dolaska, planirano trajanje boravka i period za koji tražiš odluku. Pripremi podatke o tome gde živiš i gde su ti posao, porodica ili druge važne veze.",
                "type": "actions",
                "items": [
                  "Pronađi slovenačku davčnu številku. Ako je još nemaš, pogledaj vodič Dobijanje slovenačkog poreskog broja i postupak DR-02.",
                  "Zapiši adresu u Sloveniji, prethodnu adresu u inostranstvu, datum dolaska, planirano trajanje boravka i period za koji tražiš odluku. Pripremi podatke o tome gde živiš i gde su ti posao, porodica ili druge važne veze."
                ]
              },
              {
                "title": "Koje dokaze prilažeš?",
                "markdown": "- Priloži dokaze koji potkrepljuju tvoje navode. Na primer, priloži kopiju jedinstvene dozvole za boravak i rad ako ga imaš, ugovor o zakupu ako iznajmljuješ stan ili ugovor o radu ako se pozivaš na zaposlenje.\n- Prema slučaju pripremi dokaz o prijavljenoj adresi, radnu dozvolu ili potvrdu o studiranju. FURS može tražiti i dokaze o adresi partnera ili dece.",
                "type": "actions",
                "items": [
                  "Priloži dokaze koji potkrepljuju tvoje navode. Na primer, priloži kopiju jedinstvene dozvole za boravak i rad ako ga imaš, ugovor o zakupu ako iznajmljuješ stan ili ugovor o radu ako se pozivaš na zaposlenje.",
                  "Prema slučaju pripremi dokaz o prijavljenoj adresi, radnu dozvolu ili potvrdu o studiranju. FURS može tražiti i dokaze o adresi partnera ili dece."
                ]
              }
            ],
            "en": [
              {
                "title": "Which details should you gather?",
                "markdown": "- Find your Slovenian tax number. If you do not have one yet, see the guide to getting a Slovenian tax number and the DR-02 procedure.\n- Write down your Slovenian address, previous address abroad, arrival date, expected length of stay and the period you want the decision to cover. Gather details about where you live and where your job, family or other important ties are.",
                "type": "actions",
                "items": [
                  "Find your Slovenian tax number. If you do not have one yet, see the guide to getting a Slovenian tax number and the DR-02 procedure.",
                  "Write down your Slovenian address, previous address abroad, arrival date, expected length of stay and the period you want the decision to cover. Gather details about where you live and where your job, family or other important ties are."
                ]
              },
              {
                "title": "Which evidence should you attach?",
                "markdown": "- Attach evidence supporting your statements. For example, include a copy of your single permit if you hold one, your lease if you rent, or your employment contract if employment is relevant to the application.\n- Depending on your case, prepare proof of registered residence, a work permit or proof of study. FURS may also request proof of your partner’s or children’s address.",
                "type": "actions",
                "items": [
                  "Attach evidence supporting your statements. For example, include a copy of your single permit if you hold one, your lease if you rent, or your employment contract if employment is relevant to the application.",
                  "Depending on your case, prepare proof of registered residence, a work permit or proof of study. FURS may also request proof of your partner’s or children’s address."
                ]
              }
            ],
            "sl": [
              {
                "title": "Katere podatke pripraviš?",
                "markdown": "- Poišči slovensko davčno številko. Če je še nimaš, poglej vodič Pridobitev slovenske davčne številke in postopek DR-02.\n- Zapiši naslov v Sloveniji, prejšnji naslov v tujini, datum prihoda, predvideno trajanje bivanja in obdobje, za katero želiš odločbo. Pripravi podatke o tem, kje živiš ter kje imaš zaposlitev, družino ali druge pomembne vezi.",
                "type": "actions",
                "items": [
                  "Poišči slovensko davčno številko. Če je še nimaš, poglej vodič Pridobitev slovenske davčne številke in postopek DR-02.",
                  "Zapiši naslov v Sloveniji, prejšnji naslov v tujini, datum prihoda, predvideno trajanje bivanja in obdobje, za katero želiš odločbo. Pripravi podatke o tem, kje živiš ter kje imaš zaposlitev, družino ali druge pomembne vezi."
                ]
              },
              {
                "title": "Katera dokazila priložiš?",
                "markdown": "- Priloži dokazila za svoje navedbe. Na primer, priloži kopijo enotnega dovoljenja, če ga imaš, najemno pogodbo, če najemaš stanovanje, ali pogodbo o zaposlitvi, če navajaš zaposlitev.\n- Glede na primer pripravi dokazilo o prijavljenem prebivališču, delovno dovoljenje ali potrdilo o študiju. FURS lahko zahteva tudi dokazila o naslovu partnerja ali otrok.",
                "type": "actions",
                "items": [
                  "Priloži dokazila za svoje navedbe. Na primer, priloži kopijo enotnega dovoljenja, če ga imaš, najemno pogodbo, če najemaš stanovanje, ali pogodbo o zaposlitvi, če navajaš zaposlitev.",
                  "Glede na primer pripravi dokazilo o prijavljenem prebivališču, delovno dovoljenje ali potrdilo o študiju. FURS lahko zahteva tudi dokazila o naslovu partnerja ali otrok."
                ]
              }
            ]
          }
        },
        "en": "## Which details should you gather?\n\n- Find your Slovenian tax number. If you do not have one yet, see the guide to getting a Slovenian tax number and the DR-02 procedure.\n- Write down your Slovenian address, previous address abroad, arrival date, expected length of stay and the period you want the decision to cover. Gather details about where you live and where your job, family or other important ties are.\n\n## Which evidence should you attach?\n\n- Attach evidence supporting your statements. For example, include a copy of your single permit if you hold one, your lease if you rent, or your employment contract if employment is relevant to the application.\n- Depending on your case, prepare proof of registered residence, a work permit or proof of study. FURS may also request proof of your partner’s or children’s address.",
        "sl": "## Katere podatke pripraviš?\n\n- Poišči slovensko davčno številko. Če je še nimaš, poglej vodič Pridobitev slovenske davčne številke in postopek DR-02.\n- Zapiši naslov v Sloveniji, prejšnji naslov v tujini, datum prihoda, predvideno trajanje bivanja in obdobje, za katero želiš odločbo. Pripravi podatke o tem, kje živiš ter kje imaš zaposlitev, družino ali druge pomembne vezi.\n\n## Katera dokazila priložiš?\n\n- Priloži dokazila za svoje navedbe. Na primer, priloži kopijo enotnega dovoljenja, če ga imaš, najemno pogodbo, če najemaš stanovanje, ali pogodbo o zaposlitvi, če navajaš zaposlitev.\n- Glede na primer pripravi dokazilo o prijavljenem prebivališču, delovno dovoljenje ali potrdilo o študiju. FURS lahko zahteva tudi dokazila o naslovu partnerja ali otrok."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "8b3bc78c-995f-52c0-94f8-b37713ea7727",
      "vrstni_red": 3,
      "naziv": {
        "sr": "Popuni zahtev za dolazak u Sloveniju",
        "en": "Complete the arrival application",
        "sl": "Izpolni vlogo za prihod v Slovenijo"
      },
      "opis": {
        "sr": "## Identifikacija posameznika\n\n- Ime in priimek — upiši svoje puno ime i prezime.\n- Davčna številka — upiši slovenački poreski broj.\n- Naslov v Sloveniji — upiši adresu na kojoj stanuješ u Sloveniji.\n- Datum rojstva — upiši datum rođenja.\n- Naslov v tujini pred prihodom v Republiko Slovenijo — upiši adresu na kojoj si živeo pre dolaska.\n- Kontaktni podatki (e-naslov, telefon) — upiši mejl i broj telefona na kojima si dostupan.\n- Datum prihoda v Republiko Slovenijo — upiši stvarni datum dolaska u formatu DD.MM.GGGG.\n- V Sloveniji boste bivali — označi stalno ili začasno. Za privremeni boravak upiši predviđene datume od i do.\n- Vloga se nanaša na — označi obdobje od i upiši početni datum ili označi obdobje, ko so izpolnjeni pogoji ako tražiš da se utvrdi period u kojem ispunjavaš uslove rezidentstva.\n\n## Razlog prihoda oziroma bivanja\n\n- Označi stvarni razlog. Opcije za rad razlikuju zaposlenje kod slovenačkog poslodavca na teritoriji Slovenije, dnevni dolazak na posao iz druge države, rad kod slovenačkog poslodavca pretežno izvan Slovenije (više od 183 dana u kalendarskoj godini) i upućivanje na rad u Sloveniju od stranog poslodavca.\n- Ako obavljaš delatnost u Sloveniji, označi opravljanje dejavnosti v Sloveniji. Ako dolaziš kao partner, dete ili drugi izdržavani član porodice, u Ime/priimek upiši ime i prezime te osobe, u DŠ njen poreski broj, u razmerje vaš odnos, a u čas bivanja v Sloveniji predviđeno trajanje boravka.\n- Opcija 1., 2. ali 3. točka prvega odstavka 7. člena ZDoh-2 odnosi se na posebne slučajeve, uključujući određene diplomatske i konzularne statuse i rad za međunarodne organizacije ili ustanove EU. Pre označavanja proveri tačne uslove u uputstvu.\n- Ako nijedna prethodna opcija ne odgovara, označi drugi razlogi i navedi konkretan razlog, na primer studiranje, penzionisanje ili lečenje.\n\n## Izjava o zakonskem stanu\n\n- Označi da li si sam ili u braku odnosno vanbračnoj zajednici, i da li imaš decu. Gde je primenljivo, označi da li partner ili deca žive v tujini ili v Sloveniji. Ako žive u različitim državama, razjasni to u Drugi podatki.\n\n## Vezi v Sloveniji in vezi v tujini\n\n- Središče vaših osebnih interesov — označi gde su ti najvažnije lične veze, na primer gde žive partner ili deca. Ako označiš TUJINA, upiši državu. Ako nemaš lične veze ni u jednoj državi, obrazac ima opciju OSEBNIH VEZI NIMAM V NOBENI DRŽAVI.\n- Središče vaših ekonomskih interesov — označi gde su ti glavni posao, delatnost, imovina ili ulaganja. Ako su u inostranstvu, upiši državu.\n- Običajno bivališče — označi državu u kojoj redovno živiš u ustaljenom toku života. Ako označiš TUJINA, upiši državu. Obrazac ovde pita gde uobičajeno živiš duže od jedne godine.\n\n## Drugi podatki\n\n- Objasni važne okolnosti koje prethodna polja ne pokrivaju, na primer kada si se vratio u Sloveniju ili zašto su tvoje lične i ekonomske veze u različitim državama.\n\n## Priloge i potpis\n\n- U Priloge označi kopije koje šalješ i dopiši ostale dokaze. U V/Na upiši mesto, u dne datum, a u Podpis davčnega zavezanca/ke se potpiši. Potpisom potvrđuješ da su podaci istiniti, tačni i potpuni.",
        "_meta": {
          "slug": "complete-arrival-questionnaire",
          "summary": {
            "sr": "Popuni službeni obrazac prema svojim okolnostima, navedi priloge i potpiši ga.",
            "en": "Fill in the official form for your circumstances, list the evidence and sign it.",
            "sl": "Uradni obrazec izpolni glede na svoje okoliščine, navedi priloge in se podpiši."
          },
          "required": true,
          "sources": [
            {
              "title": "eDavki – Vloga za ugotavljanje rezidentskega statusa – prihod v RS",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/rezid_st_prihod.i.sl.pdf"
            },
            {
              "title": "eDavki – Navodilo za izpolnjevanje vloge – prihod v RS",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/rezid_st_prihod.n.docx"
            }
          ],
          "documents": [
            {
              "slug": "tax-residence-arrival-form",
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
                "title": "Identifikacija posameznika",
                "markdown": "- Ime in priimek — upiši svoje puno ime i prezime.\n- Davčna številka — upiši slovenački poreski broj.\n- Naslov v Sloveniji — upiši adresu na kojoj stanuješ u Sloveniji.\n- Datum rojstva — upiši datum rođenja.\n- Naslov v tujini pred prihodom v Republiko Slovenijo — upiši adresu na kojoj si živeo pre dolaska.\n- Kontaktni podatki (e-naslov, telefon) — upiši mejl i broj telefona na kojima si dostupan.\n- Datum prihoda v Republiko Slovenijo — upiši stvarni datum dolaska u formatu DD.MM.GGGG.\n- V Sloveniji boste bivali — označi stalno ili začasno. Za privremeni boravak upiši predviđene datume od i do.\n- Vloga se nanaša na — označi obdobje od i upiši početni datum ili označi obdobje, ko so izpolnjeni pogoji ako tražiš da se utvrdi period u kojem ispunjavaš uslove rezidentstva.",
                "type": "actions",
                "items": [
                  "Ime in priimek — upiši svoje puno ime i prezime.",
                  "Davčna številka — upiši slovenački poreski broj.",
                  "Naslov v Sloveniji — upiši adresu na kojoj stanuješ u Sloveniji.",
                  "Datum rojstva — upiši datum rođenja.",
                  "Naslov v tujini pred prihodom v Republiko Slovenijo — upiši adresu na kojoj si živeo pre dolaska.",
                  "Kontaktni podatki (e-naslov, telefon) — upiši mejl i broj telefona na kojima si dostupan.",
                  "Datum prihoda v Republiko Slovenijo — upiši stvarni datum dolaska u formatu DD.MM.GGGG.",
                  "V Sloveniji boste bivali — označi stalno ili začasno. Za privremeni boravak upiši predviđene datume od i do.",
                  "Vloga se nanaša na — označi obdobje od i upiši početni datum ili označi obdobje, ko so izpolnjeni pogoji ako tražiš da se utvrdi period u kojem ispunjavaš uslove rezidentstva."
                ]
              },
              {
                "title": "Razlog prihoda oziroma bivanja",
                "markdown": "- Označi stvarni razlog. Opcije za rad razlikuju zaposlenje kod slovenačkog poslodavca na teritoriji Slovenije, dnevni dolazak na posao iz druge države, rad kod slovenačkog poslodavca pretežno izvan Slovenije (više od 183 dana u kalendarskoj godini) i upućivanje na rad u Sloveniju od stranog poslodavca.\n- Ako obavljaš delatnost u Sloveniji, označi opravljanje dejavnosti v Sloveniji. Ako dolaziš kao partner, dete ili drugi izdržavani član porodice, u Ime/priimek upiši ime i prezime te osobe, u DŠ njen poreski broj, u razmerje vaš odnos, a u čas bivanja v Sloveniji predviđeno trajanje boravka.\n- Opcija 1., 2. ali 3. točka prvega odstavka 7. člena ZDoh-2 odnosi se na posebne slučajeve, uključujući određene diplomatske i konzularne statuse i rad za međunarodne organizacije ili ustanove EU. Pre označavanja proveri tačne uslove u uputstvu.\n- Ako nijedna prethodna opcija ne odgovara, označi drugi razlogi i navedi konkretan razlog, na primer studiranje, penzionisanje ili lečenje.",
                "type": "actions",
                "items": [
                  "Označi stvarni razlog. Opcije za rad razlikuju zaposlenje kod slovenačkog poslodavca na teritoriji Slovenije, dnevni dolazak na posao iz druge države, rad kod slovenačkog poslodavca pretežno izvan Slovenije (više od 183 dana u kalendarskoj godini) i upućivanje na rad u Sloveniju od stranog poslodavca.",
                  "Ako obavljaš delatnost u Sloveniji, označi opravljanje dejavnosti v Sloveniji. Ako dolaziš kao partner, dete ili drugi izdržavani član porodice, u Ime/priimek upiši ime i prezime te osobe, u DŠ njen poreski broj, u razmerje vaš odnos, a u čas bivanja v Sloveniji predviđeno trajanje boravka.",
                  "Opcija 1., 2. ali 3. točka prvega odstavka 7. člena ZDoh-2 odnosi se na posebne slučajeve, uključujući određene diplomatske i konzularne statuse i rad za međunarodne organizacije ili ustanove EU. Pre označavanja proveri tačne uslove u uputstvu.",
                  "Ako nijedna prethodna opcija ne odgovara, označi drugi razlogi i navedi konkretan razlog, na primer studiranje, penzionisanje ili lečenje."
                ]
              },
              {
                "title": "Izjava o zakonskem stanu",
                "markdown": "- Označi da li si sam ili u braku odnosno vanbračnoj zajednici, i da li imaš decu. Gde je primenljivo, označi da li partner ili deca žive v tujini ili v Sloveniji. Ako žive u različitim državama, razjasni to u Drugi podatki.",
                "type": "actions",
                "items": [
                  "Označi da li si sam ili u braku odnosno vanbračnoj zajednici, i da li imaš decu. Gde je primenljivo, označi da li partner ili deca žive v tujini ili v Sloveniji. Ako žive u različitim državama, razjasni to u Drugi podatki."
                ]
              },
              {
                "title": "Vezi v Sloveniji in vezi v tujini",
                "markdown": "- Središče vaših osebnih interesov — označi gde su ti najvažnije lične veze, na primer gde žive partner ili deca. Ako označiš TUJINA, upiši državu. Ako nemaš lične veze ni u jednoj državi, obrazac ima opciju OSEBNIH VEZI NIMAM V NOBENI DRŽAVI.\n- Središče vaših ekonomskih interesov — označi gde su ti glavni posao, delatnost, imovina ili ulaganja. Ako su u inostranstvu, upiši državu.\n- Običajno bivališče — označi državu u kojoj redovno živiš u ustaljenom toku života. Ako označiš TUJINA, upiši državu. Obrazac ovde pita gde uobičajeno živiš duže od jedne godine.",
                "type": "actions",
                "items": [
                  "Središče vaših osebnih interesov — označi gde su ti najvažnije lične veze, na primer gde žive partner ili deca. Ako označiš TUJINA, upiši državu. Ako nemaš lične veze ni u jednoj državi, obrazac ima opciju OSEBNIH VEZI NIMAM V NOBENI DRŽAVI.",
                  "Središče vaših ekonomskih interesov — označi gde su ti glavni posao, delatnost, imovina ili ulaganja. Ako su u inostranstvu, upiši državu.",
                  "Običajno bivališče — označi državu u kojoj redovno živiš u ustaljenom toku života. Ako označiš TUJINA, upiši državu. Obrazac ovde pita gde uobičajeno živiš duže od jedne godine."
                ]
              },
              {
                "title": "Drugi podatki",
                "markdown": "- Objasni važne okolnosti koje prethodna polja ne pokrivaju, na primer kada si se vratio u Sloveniju ili zašto su tvoje lične i ekonomske veze u različitim državama.",
                "type": "actions",
                "items": [
                  "Objasni važne okolnosti koje prethodna polja ne pokrivaju, na primer kada si se vratio u Sloveniju ili zašto su tvoje lične i ekonomske veze u različitim državama."
                ]
              },
              {
                "title": "Priloge i potpis",
                "markdown": "- U Priloge označi kopije koje šalješ i dopiši ostale dokaze. U V/Na upiši mesto, u dne datum, a u Podpis davčnega zavezanca/ke se potpiši. Potpisom potvrđuješ da su podaci istiniti, tačni i potpuni.",
                "type": "actions",
                "items": [
                  "U Priloge označi kopije koje šalješ i dopiši ostale dokaze. U V/Na upiši mesto, u dne datum, a u Podpis davčnega zavezanca/ke se potpiši. Potpisom potvrđuješ da su podaci istiniti, tačni i potpuni."
                ]
              }
            ],
            "en": [
              {
                "title": "Identifikacija posameznika",
                "markdown": "- Ime in priimek — enter your full name.\n- Davčna številka — enter your Slovenian tax number.\n- Naslov v Sloveniji — enter the address where you live in Slovenia.\n- Datum rojstva — enter your date of birth.\n- Naslov v tujini pred prihodom v Republiko Slovenijo — enter the address where you lived before arriving.\n- Kontaktni podatki (e-naslov, telefon) — enter an email address and phone number where you can be reached.\n- Datum prihoda v Republiko Slovenijo — enter your actual arrival date in DD.MM.YYYY format.\n- V Sloveniji boste bivali — select stalno (permanently) or začasno (temporarily). For a temporary stay, enter the expected start and end dates.\n- Vloga se nanaša na — select obdobje od and enter the start date, or choose obdobje, ko so izpolnjeni pogoji to request a decision for the period in which you meet the tax residence conditions.",
                "type": "actions",
                "items": [
                  "Ime in priimek — enter your full name.",
                  "Davčna številka — enter your Slovenian tax number.",
                  "Naslov v Sloveniji — enter the address where you live in Slovenia.",
                  "Datum rojstva — enter your date of birth.",
                  "Naslov v tujini pred prihodom v Republiko Slovenijo — enter the address where you lived before arriving.",
                  "Kontaktni podatki (e-naslov, telefon) — enter an email address and phone number where you can be reached.",
                  "Datum prihoda v Republiko Slovenijo — enter your actual arrival date in DD.MM.YYYY format.",
                  "V Sloveniji boste bivali — select stalno (permanently) or začasno (temporarily). For a temporary stay, enter the expected start and end dates.",
                  "Vloga se nanaša na — select obdobje od and enter the start date, or choose obdobje, ko so izpolnjeni pogoji to request a decision for the period in which you meet the tax residence conditions."
                ]
              },
              {
                "title": "Razlog prihoda oziroma bivanja",
                "markdown": "- Select the actual reason. The employment options distinguish work in Slovenia for a Slovenian employer, daily commuting from another country, work mainly outside Slovenia for a Slovenian employer (more than 183 days in the calendar year), and an assignment to Slovenia by a foreign employer.\n- If you carry out a business or professional activity in Slovenia, select opravljanje dejavnosti v Sloveniji. If you are coming as a partner, child or other dependant, enter that person’s name in Ime/priimek, tax number in DŠ, your relationship in razmerje and the expected duration in čas bivanja v Sloveniji.\n- 1., 2. ali 3. točka prvega odstavka 7. člena ZDoh-2 covers special cases, including certain diplomatic or consular statuses and work for international organizations or EU institutions. Check the precise conditions before selecting it.\n- If none of the earlier options applies, select drugi razlogi and specify the reason, such as studying, retirement or medical treatment.",
                "type": "actions",
                "items": [
                  "Select the actual reason. The employment options distinguish work in Slovenia for a Slovenian employer, daily commuting from another country, work mainly outside Slovenia for a Slovenian employer (more than 183 days in the calendar year), and an assignment to Slovenia by a foreign employer.",
                  "If you carry out a business or professional activity in Slovenia, select opravljanje dejavnosti v Sloveniji. If you are coming as a partner, child or other dependant, enter that person’s name in Ime/priimek, tax number in DŠ, your relationship in razmerje and the expected duration in čas bivanja v Sloveniji.",
                  "1., 2. ali 3. točka prvega odstavka 7. člena ZDoh-2 covers special cases, including certain diplomatic or consular statuses and work for international organizations or EU institutions. Check the precise conditions before selecting it.",
                  "If none of the earlier options applies, select drugi razlogi and specify the reason, such as studying, retirement or medical treatment."
                ]
              },
              {
                "title": "Izjava o zakonskem stanu",
                "markdown": "- Indicate whether you are single, married or in a cohabiting relationship, and whether you have children. Where relevant, mark whether your partner or children live v tujini (abroad) or v Sloveniji (in Slovenia). If they live in different countries, explain in Drugi podatki.",
                "type": "actions",
                "items": [
                  "Indicate whether you are single, married or in a cohabiting relationship, and whether you have children. Where relevant, mark whether your partner or children live v tujini (abroad) or v Sloveniji (in Slovenia). If they live in different countries, explain in Drugi podatki."
                ]
              },
              {
                "title": "Vezi v Sloveniji in vezi v tujini",
                "markdown": "- Središče vaših osebnih interesov — indicate where your main personal ties are, such as where your partner or children live. If you select TUJINA, enter the country. If you have no personal ties in any country, use OSEBNIH VEZI NIMAM V NOBENI DRŽAVI.\n- Središče vaših ekonomskih interesov — indicate where your main employment, business activity, property or investments are. If abroad, enter the country.\n- Običajno bivališče — indicate the country where you normally live as part of your regular life. If you select TUJINA, enter the country. The form asks where you have habitually lived for more than one year.",
                "type": "actions",
                "items": [
                  "Središče vaših osebnih interesov — indicate where your main personal ties are, such as where your partner or children live. If you select TUJINA, enter the country. If you have no personal ties in any country, use OSEBNIH VEZI NIMAM V NOBENI DRŽAVI.",
                  "Središče vaših ekonomskih interesov — indicate where your main employment, business activity, property or investments are. If abroad, enter the country.",
                  "Običajno bivališče — indicate the country where you normally live as part of your regular life. If you select TUJINA, enter the country. The form asks where you have habitually lived for more than one year."
                ]
              },
              {
                "title": "Drugi podatki",
                "markdown": "- Explain important circumstances not captured by earlier fields, such as when you returned to Slovenia or why your personal and economic ties are in different countries.",
                "type": "actions",
                "items": [
                  "Explain important circumstances not captured by earlier fields, such as when you returned to Slovenia or why your personal and economic ties are in different countries."
                ]
              },
              {
                "title": "Priloge and signature",
                "markdown": "- Under Priloge, mark the copies you are enclosing and list any other evidence. Enter the place in V/Na and the date in dne, then sign in Podpis davčnega zavezanca/ke. Your signature confirms that the information is true, accurate and complete.",
                "type": "actions",
                "items": [
                  "Under Priloge, mark the copies you are enclosing and list any other evidence. Enter the place in V/Na and the date in dne, then sign in Podpis davčnega zavezanca/ke. Your signature confirms that the information is true, accurate and complete."
                ]
              }
            ],
            "sl": [
              {
                "title": "Identifikacija posameznika",
                "markdown": "- Ime in priimek — vpiši svoje polno ime in priimek.\n- Davčna številka — vpiši slovensko davčno številko.\n- Naslov v Sloveniji — vpiši naslov, na katerem prebivaš v Sloveniji.\n- Datum rojstva — vpiši datum rojstva.\n- Naslov v tujini pred prihodom v Republiko Slovenijo — vpiši naslov, na katerem si prebival pred prihodom.\n- Kontaktni podatki (e-naslov, telefon) — vpiši e-naslov in telefonsko številko, na katerih si dosegljiv.\n- Datum prihoda v Republiko Slovenijo — vpiši dejanski datum prihoda v obliki DD.MM.LLLL.\n- V Sloveniji boste bivali — označi stalno ali začasno. Pri začasnem bivanju vpiši predvidena datuma od in do.\n- Vloga se nanaša na — označi obdobje od in vpiši začetni datum ali označi obdobje, ko so izpolnjeni pogoji, če želiš ugotovitev za obdobje, v katerem izpolnjuješ pogoje za rezidenta.",
                "type": "actions",
                "items": [
                  "Ime in priimek — vpiši svoje polno ime in priimek.",
                  "Davčna številka — vpiši slovensko davčno številko.",
                  "Naslov v Sloveniji — vpiši naslov, na katerem prebivaš v Sloveniji.",
                  "Datum rojstva — vpiši datum rojstva.",
                  "Naslov v tujini pred prihodom v Republiko Slovenijo — vpiši naslov, na katerem si prebival pred prihodom.",
                  "Kontaktni podatki (e-naslov, telefon) — vpiši e-naslov in telefonsko številko, na katerih si dosegljiv.",
                  "Datum prihoda v Republiko Slovenijo — vpiši dejanski datum prihoda v obliki DD.MM.LLLL.",
                  "V Sloveniji boste bivali — označi stalno ali začasno. Pri začasnem bivanju vpiši predvidena datuma od in do.",
                  "Vloga se nanaša na — označi obdobje od in vpiši začetni datum ali označi obdobje, ko so izpolnjeni pogoji, če želiš ugotovitev za obdobje, v katerem izpolnjuješ pogoje za rezidenta."
                ]
              },
              {
                "title": "Razlog prihoda oziroma bivanja",
                "markdown": "- Označi dejanski razlog. Možnosti za delo ločujejo zaposlitev pri slovenskem delodajalcu na ozemlju Slovenije, dnevni prihod na delo iz druge države, delo pri slovenskem delodajalcu pretežno zunaj Slovenije (več kot 183 dni v koledarskem letu) in napotitev na delo v Slovenijo s strani tujega delodajalca.\n- Če v Sloveniji opravljaš dejavnost, označi opravljanje dejavnosti v Sloveniji. Če prihajaš kot partner, otrok ali drug vzdrževani družinski član, v Ime/priimek vpiši ime in priimek te osebe, v DŠ njeno davčno številko, v razmerje vajino razmerje in v čas bivanja v Sloveniji predvideno trajanje bivanja.\n- Možnost 1., 2. ali 3. točka prvega odstavka 7. člena ZDoh-2 se nanaša na posebne primere, med drugim na določene diplomatske in konzularne statuse ter delo za mednarodne organizacije ali ustanove EU. Preden jo označiš, preveri natančne pogoje v navodilih.\n- Če nobena prejšnja možnost ne ustreza, označi drugi razlogi in navedi dejanski razlog, na primer študij, upokojitev ali zdravljenje.",
                "type": "actions",
                "items": [
                  "Označi dejanski razlog. Možnosti za delo ločujejo zaposlitev pri slovenskem delodajalcu na ozemlju Slovenije, dnevni prihod na delo iz druge države, delo pri slovenskem delodajalcu pretežno zunaj Slovenije (več kot 183 dni v koledarskem letu) in napotitev na delo v Slovenijo s strani tujega delodajalca.",
                  "Če v Sloveniji opravljaš dejavnost, označi opravljanje dejavnosti v Sloveniji. Če prihajaš kot partner, otrok ali drug vzdrževani družinski član, v Ime/priimek vpiši ime in priimek te osebe, v DŠ njeno davčno številko, v razmerje vajino razmerje in v čas bivanja v Sloveniji predvideno trajanje bivanja.",
                  "Možnost 1., 2. ali 3. točka prvega odstavka 7. člena ZDoh-2 se nanaša na posebne primere, med drugim na določene diplomatske in konzularne statuse ter delo za mednarodne organizacije ali ustanove EU. Preden jo označiš, preveri natančne pogoje v navodilih.",
                  "Če nobena prejšnja možnost ne ustreza, označi drugi razlogi in navedi dejanski razlog, na primer študij, upokojitev ali zdravljenje."
                ]
              },
              {
                "title": "Izjava o zakonskem stanu",
                "markdown": "- Označi, ali si samski ali v zakonski oziroma zunajzakonski zvezi in ali imaš otroke. Kjer je ustrezno, označi, ali partner ali otroci živijo v tujini ali v Sloveniji. Če živijo v različnih državah, to pojasni v Drugi podatki.",
                "type": "actions",
                "items": [
                  "Označi, ali si samski ali v zakonski oziroma zunajzakonski zvezi in ali imaš otroke. Kjer je ustrezno, označi, ali partner ali otroci živijo v tujini ali v Sloveniji. Če živijo v različnih državah, to pojasni v Drugi podatki."
                ]
              },
              {
                "title": "Vezi v Sloveniji in vezi v tujini",
                "markdown": "- Središče vaših osebnih interesov — označi, kje imaš najpomembnejše osebne vezi, na primer kje živijo partner ali otroci. Če označiš TUJINA, vpiši državo. Če osebnih vezi nimaš v nobeni državi, obrazec ponuja možnost OSEBNIH VEZI NIMAM V NOBENI DRŽAVI.\n- Središče vaših ekonomskih interesov — označi, kje imaš glavno zaposlitev, dejavnost, premoženje ali naložbe. Če so v tujini, vpiši državo.\n- Običajno bivališče — označi državo, v kateri redno prebivaš v ustaljenem teku življenja. Če označiš TUJINA, vpiši državo. Obrazec tu sprašuje, kje običajno prebivaš več kot eno leto.",
                "type": "actions",
                "items": [
                  "Središče vaših osebnih interesov — označi, kje imaš najpomembnejše osebne vezi, na primer kje živijo partner ali otroci. Če označiš TUJINA, vpiši državo. Če osebnih vezi nimaš v nobeni državi, obrazec ponuja možnost OSEBNIH VEZI NIMAM V NOBENI DRŽAVI.",
                  "Središče vaših ekonomskih interesov — označi, kje imaš glavno zaposlitev, dejavnost, premoženje ali naložbe. Če so v tujini, vpiši državo.",
                  "Običajno bivališče — označi državo, v kateri redno prebivaš v ustaljenem teku življenja. Če označiš TUJINA, vpiši državo. Obrazec tu sprašuje, kje običajno prebivaš več kot eno leto."
                ]
              },
              {
                "title": "Drugi podatki",
                "markdown": "- Pojasni pomembne okoliščine, ki jih prejšnja polja ne zajemajo, na primer kdaj si se vrnil v Slovenijo ali zakaj so tvoje osebne in ekonomske vezi v različnih državah.",
                "type": "actions",
                "items": [
                  "Pojasni pomembne okoliščine, ki jih prejšnja polja ne zajemajo, na primer kdaj si se vrnil v Slovenijo ali zakaj so tvoje osebne in ekonomske vezi v različnih državah."
                ]
              },
              {
                "title": "Priloge in podpis",
                "markdown": "- V Priloge označi kopije, ki jih pošiljaš, in dopiši druga dokazila. V V/Na vpiši kraj, v dne datum, v Podpis davčnega zavezanca/ke pa se podpiši. S podpisom potrdiš, da so podatki resnični, točni in popolni.",
                "type": "actions",
                "items": [
                  "V Priloge označi kopije, ki jih pošiljaš, in dopiši druga dokazila. V V/Na vpiši kraj, v dne datum, v Podpis davčnega zavezanca/ke pa se podpiši. S podpisom potrdiš, da so podatki resnični, točni in popolni."
                ]
              }
            ]
          }
        },
        "en": "## Identifikacija posameznika\n\n- Ime in priimek — enter your full name.\n- Davčna številka — enter your Slovenian tax number.\n- Naslov v Sloveniji — enter the address where you live in Slovenia.\n- Datum rojstva — enter your date of birth.\n- Naslov v tujini pred prihodom v Republiko Slovenijo — enter the address where you lived before arriving.\n- Kontaktni podatki (e-naslov, telefon) — enter an email address and phone number where you can be reached.\n- Datum prihoda v Republiko Slovenijo — enter your actual arrival date in DD.MM.YYYY format.\n- V Sloveniji boste bivali — select stalno (permanently) or začasno (temporarily). For a temporary stay, enter the expected start and end dates.\n- Vloga se nanaša na — select obdobje od and enter the start date, or choose obdobje, ko so izpolnjeni pogoji to request a decision for the period in which you meet the tax residence conditions.\n\n## Razlog prihoda oziroma bivanja\n\n- Select the actual reason. The employment options distinguish work in Slovenia for a Slovenian employer, daily commuting from another country, work mainly outside Slovenia for a Slovenian employer (more than 183 days in the calendar year), and an assignment to Slovenia by a foreign employer.\n- If you carry out a business or professional activity in Slovenia, select opravljanje dejavnosti v Sloveniji. If you are coming as a partner, child or other dependant, enter that person’s name in Ime/priimek, tax number in DŠ, your relationship in razmerje and the expected duration in čas bivanja v Sloveniji.\n- 1., 2. ali 3. točka prvega odstavka 7. člena ZDoh-2 covers special cases, including certain diplomatic or consular statuses and work for international organizations or EU institutions. Check the precise conditions before selecting it.\n- If none of the earlier options applies, select drugi razlogi and specify the reason, such as studying, retirement or medical treatment.\n\n## Izjava o zakonskem stanu\n\n- Indicate whether you are single, married or in a cohabiting relationship, and whether you have children. Where relevant, mark whether your partner or children live v tujini (abroad) or v Sloveniji (in Slovenia). If they live in different countries, explain in Drugi podatki.\n\n## Vezi v Sloveniji in vezi v tujini\n\n- Središče vaših osebnih interesov — indicate where your main personal ties are, such as where your partner or children live. If you select TUJINA, enter the country. If you have no personal ties in any country, use OSEBNIH VEZI NIMAM V NOBENI DRŽAVI.\n- Središče vaših ekonomskih interesov — indicate where your main employment, business activity, property or investments are. If abroad, enter the country.\n- Običajno bivališče — indicate the country where you normally live as part of your regular life. If you select TUJINA, enter the country. The form asks where you have habitually lived for more than one year.\n\n## Drugi podatki\n\n- Explain important circumstances not captured by earlier fields, such as when you returned to Slovenia or why your personal and economic ties are in different countries.\n\n## Priloge and signature\n\n- Under Priloge, mark the copies you are enclosing and list any other evidence. Enter the place in V/Na and the date in dne, then sign in Podpis davčnega zavezanca/ke. Your signature confirms that the information is true, accurate and complete.",
        "sl": "## Identifikacija posameznika\n\n- Ime in priimek — vpiši svoje polno ime in priimek.\n- Davčna številka — vpiši slovensko davčno številko.\n- Naslov v Sloveniji — vpiši naslov, na katerem prebivaš v Sloveniji.\n- Datum rojstva — vpiši datum rojstva.\n- Naslov v tujini pred prihodom v Republiko Slovenijo — vpiši naslov, na katerem si prebival pred prihodom.\n- Kontaktni podatki (e-naslov, telefon) — vpiši e-naslov in telefonsko številko, na katerih si dosegljiv.\n- Datum prihoda v Republiko Slovenijo — vpiši dejanski datum prihoda v obliki DD.MM.LLLL.\n- V Sloveniji boste bivali — označi stalno ali začasno. Pri začasnem bivanju vpiši predvidena datuma od in do.\n- Vloga se nanaša na — označi obdobje od in vpiši začetni datum ali označi obdobje, ko so izpolnjeni pogoji, če želiš ugotovitev za obdobje, v katerem izpolnjuješ pogoje za rezidenta.\n\n## Razlog prihoda oziroma bivanja\n\n- Označi dejanski razlog. Možnosti za delo ločujejo zaposlitev pri slovenskem delodajalcu na ozemlju Slovenije, dnevni prihod na delo iz druge države, delo pri slovenskem delodajalcu pretežno zunaj Slovenije (več kot 183 dni v koledarskem letu) in napotitev na delo v Slovenijo s strani tujega delodajalca.\n- Če v Sloveniji opravljaš dejavnost, označi opravljanje dejavnosti v Sloveniji. Če prihajaš kot partner, otrok ali drug vzdrževani družinski član, v Ime/priimek vpiši ime in priimek te osebe, v DŠ njeno davčno številko, v razmerje vajino razmerje in v čas bivanja v Sloveniji predvideno trajanje bivanja.\n- Možnost 1., 2. ali 3. točka prvega odstavka 7. člena ZDoh-2 se nanaša na posebne primere, med drugim na določene diplomatske in konzularne statuse ter delo za mednarodne organizacije ali ustanove EU. Preden jo označiš, preveri natančne pogoje v navodilih.\n- Če nobena prejšnja možnost ne ustreza, označi drugi razlogi in navedi dejanski razlog, na primer študij, upokojitev ali zdravljenje.\n\n## Izjava o zakonskem stanu\n\n- Označi, ali si samski ali v zakonski oziroma zunajzakonski zvezi in ali imaš otroke. Kjer je ustrezno, označi, ali partner ali otroci živijo v tujini ali v Sloveniji. Če živijo v različnih državah, to pojasni v Drugi podatki.\n\n## Vezi v Sloveniji in vezi v tujini\n\n- Središče vaših osebnih interesov — označi, kje imaš najpomembnejše osebne vezi, na primer kje živijo partner ali otroci. Če označiš TUJINA, vpiši državo. Če osebnih vezi nimaš v nobeni državi, obrazec ponuja možnost OSEBNIH VEZI NIMAM V NOBENI DRŽAVI.\n- Središče vaših ekonomskih interesov — označi, kje imaš glavno zaposlitev, dejavnost, premoženje ali naložbe. Če so v tujini, vpiši državo.\n- Običajno bivališče — označi državo, v kateri redno prebivaš v ustaljenem teku življenja. Če označiš TUJINA, vpiši državo. Obrazec tu sprašuje, kje običajno prebivaš več kot eno leto.\n\n## Drugi podatki\n\n- Pojasni pomembne okoliščine, ki jih prejšnja polja ne zajemajo, na primer kdaj si se vrnil v Slovenijo ali zakaj so tvoje osebne in ekonomske vezi v različnih državah.\n\n## Priloge in podpis\n\n- V Priloge označi kopije, ki jih pošiljaš, in dopiši druga dokazila. V V/Na vpiši kraj, v dne datum, v Podpis davčnega zavezanca/ke pa se podpiši. S podpisom potrdiš, da so podatki resnični, točni in popolni."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "c6f6245d-a788-51fb-94f9-7427e237811d",
      "vrstni_red": 4,
      "naziv": {
        "sr": "Podnesi zahtev FURS-u",
        "en": "Submit the application to FURS",
        "sl": "Vloži vlogo pri FURS-u"
      },
      "opis": {
        "sr": "## Kako predaješ zahtev?\n\n- U eDavki izaberi Lastni dokument (NF-LD) i dodaj popunjen i potpisan obrazac sa dokazima. Sačuvaj potvrdu o predaji.\n- Zahtev možeš predati i lično, poštom ili mejlom kao potpisan sken sa prilozima. Za kontakt kreni od finansijskog ureda u kojem si upisan u poreski registar, kako upućuje obaveštenje FURS-a.\n\n## Da li se plaća taksa?\n\n- eDavki navodi da za podnošenje ovog zahteva nema administrativne takse.",
        "_meta": {
          "slug": "submit-residency-application",
          "summary": {
            "sr": "Pošalji potpisani zahtev i dokazila preko eDavki, mejlom, poštom ili ih predaj lično.",
            "en": "Submit the signed application and evidence through eDavki, by email, by post or in person.",
            "sl": "Podpisano vlogo in dokazila oddaj prek eDavkov, po e-pošti, po pošti ali osebno."
          },
          "required": true,
          "sources": [
            {
              "title": "eDavki – Ugotovitev rezidentskega statusa po ZDoh-2",
              "url": "https://edavki.durs.si/EdavkiPortal/OpenPortal/CommonPages/Opdynp/PageD.aspx?category=ugotovitev_rezidentstvo_fo"
            },
            {
              "title": "FURS – Obvestilo davčnim zavezancem ob prihodu v Republiko Slovenijo",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/rezid_st_prihod_ob.n.sl.pdf"
            },
            {
              "title": "FURS – Finančni uradi",
              "url": "https://www.fu.gov.si/kontakti/kontaktni_center_furs/#c6535"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Kako predaješ zahtev?",
                "markdown": "- U eDavki izaberi Lastni dokument (NF-LD) i dodaj popunjen i potpisan obrazac sa dokazima. Sačuvaj potvrdu o predaji.\n- Zahtev možeš predati i lično, poštom ili mejlom kao potpisan sken sa prilozima. Za kontakt kreni od finansijskog ureda u kojem si upisan u poreski registar, kako upućuje obaveštenje FURS-a.",
                "type": "location",
                "items": [
                  "U eDavki izaberi Lastni dokument (NF-LD) i dodaj popunjen i potpisan obrazac sa dokazima. Sačuvaj potvrdu o predaji.",
                  "Zahtev možeš predati i lično, poštom ili mejlom kao potpisan sken sa prilozima. Za kontakt kreni od finansijskog ureda u kojem si upisan u poreski registar, kako upućuje obaveštenje FURS-a."
                ]
              },
              {
                "title": "Da li se plaća taksa?",
                "markdown": "- eDavki navodi da za podnošenje ovog zahteva nema administrativne takse.",
                "type": "fees",
                "items": [
                  "eDavki navodi da za podnošenje ovog zahteva nema administrativne takse."
                ]
              }
            ],
            "en": [
              {
                "title": "How do you submit the application?",
                "markdown": "- In eDavki, select Lastni dokument (NF-LD), attach the completed and signed form and evidence, and keep proof of submission.\n- You can also submit in person, by post or by email as a signed scan with attachments. For contact details, start with the financial office where you are registered for tax, as the FURS notice advises.",
                "type": "location",
                "items": [
                  "In eDavki, select Lastni dokument (NF-LD), attach the completed and signed form and evidence, and keep proof of submission.",
                  "You can also submit in person, by post or by email as a signed scan with attachments. For contact details, start with the financial office where you are registered for tax, as the FURS notice advises."
                ]
              },
              {
                "title": "Is there a fee?",
                "markdown": "- eDavki states that there is no administrative fee for filing this application.",
                "type": "fees",
                "items": [
                  "eDavki states that there is no administrative fee for filing this application."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kako oddaš vlogo?",
                "markdown": "- V eDavkih izberi Lastni dokument (NF-LD) in dodaj izpolnjen in podpisan obrazec z dokazili. Shrani potrdilo o oddaji.\n- Vlogo lahko oddaš tudi osebno, po pošti ali po e-pošti kot podpisan sken s prilogami. Za stik začni pri finančnem uradu, pri katerem si vpisan v davčni register, kot svetuje obvestilo FURS-a.",
                "type": "location",
                "items": [
                  "V eDavkih izberi Lastni dokument (NF-LD) in dodaj izpolnjen in podpisan obrazec z dokazili. Shrani potrdilo o oddaji.",
                  "Vlogo lahko oddaš tudi osebno, po pošti ali po e-pošti kot podpisan sken s prilogami. Za stik začni pri finančnem uradu, pri katerem si vpisan v davčni register, kot svetuje obvestilo FURS-a."
                ]
              },
              {
                "title": "Ali je treba plačati takso?",
                "markdown": "- eDavki navaja, da za vložitev te vloge ni upravne takse.",
                "type": "fees",
                "items": [
                  "eDavki navaja, da za vložitev te vloge ni upravne takse."
                ]
              }
            ]
          }
        },
        "en": "## How do you submit the application?\n\n- In eDavki, select Lastni dokument (NF-LD), attach the completed and signed form and evidence, and keep proof of submission.\n- You can also submit in person, by post or by email as a signed scan with attachments. For contact details, start with the financial office where you are registered for tax, as the FURS notice advises.\n\n## Is there a fee?\n\n- eDavki states that there is no administrative fee for filing this application.",
        "sl": "## Kako oddaš vlogo?\n\n- V eDavkih izberi Lastni dokument (NF-LD) in dodaj izpolnjen in podpisan obrazec z dokazili. Shrani potrdilo o oddaji.\n- Vlogo lahko oddaš tudi osebno, po pošti ali po e-pošti kot podpisan sken s prilogami. Za stik začni pri finančnem uradu, pri katerem si vpisan v davčni register, kot svetuje obvestilo FURS-a.\n\n## Ali je treba plačati takso?\n\n- eDavki navaja, da za vložitev te vloge ni upravne takse."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "cfb49632-4b96-5595-b294-8cb08acdeabc",
      "vrstni_red": 5,
      "naziv": {
        "sr": "Prati obradu i po potrebi dopuni zahtev",
        "en": "Track the application and respond if asked",
        "sl": "Spremljaj obravnavo in po potrebi dopolni vlogo"
      },
      "opis": {
        "sr": "## Kako odgovaraš na zahtev za dopunu?\n\n- Sačuvaj kopiju zahteva i priloga. Ako FURS traži dodatne dokaze, pročitaj koje okolnosti treba potkrepiti, kako da pošalješ odgovor i koji je rok iz poziva.\n- Ako FURS traži dokaz o mestu stanovanja porodice ili drugoj vezi, dostavi dokument koji pokriva relevantni period ili objasni okolnosti prema uputstvu iz poziva.",
        "_meta": {
          "slug": "follow-residency-application",
          "summary": {
            "sr": "Prati obaveštenja i dopuni zahtev ako FURS zatraži dokaze ili pojašnjenje.",
            "en": "Watch for notices and respond if FURS asks for evidence or clarification.",
            "sl": "Spremljaj obvestila in dopolni vlogo, če FURS zahteva dokazila ali pojasnila."
          },
          "required": false,
          "sources": [
            {
              "title": "eDavki – Vloga za ugotavljanje rezidentskega statusa – prihod v RS",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/rezid_st_prihod.i.sl.pdf"
            },
            {
              "title": "eDavki – Navodilo za izpolnjevanje vloge – prihod v RS",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/rezid_st_prihod.n.docx"
            }
          ],
          "documents": [
            {
              "slug": "family-residence-evidence",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Priloži ako je potrebno da dokažeš adresu partnera ili dece ili ako FURS zatraži dopunu.",
                "en": "Attach this if you need to substantiate your partner’s or children’s address or FURS asks for it.",
                "sl": "Priloži, če moraš dokazati naslov partnerja ali otrok ali če FURS zahteva dopolnitev."
              }
            }
          ],
          "sections": {
            "sr": [
              {
                "title": "Kako odgovaraš na zahtev za dopunu?",
                "markdown": "- Sačuvaj kopiju zahteva i priloga. Ako FURS traži dodatne dokaze, pročitaj koje okolnosti treba potkrepiti, kako da pošalješ odgovor i koji je rok iz poziva.\n- Ako FURS traži dokaz o mestu stanovanja porodice ili drugoj vezi, dostavi dokument koji pokriva relevantni period ili objasni okolnosti prema uputstvu iz poziva.",
                "type": "actions",
                "items": [
                  "Sačuvaj kopiju zahteva i priloga. Ako FURS traži dodatne dokaze, pročitaj koje okolnosti treba potkrepiti, kako da pošalješ odgovor i koji je rok iz poziva.",
                  "Ako FURS traži dokaz o mestu stanovanja porodice ili drugoj vezi, dostavi dokument koji pokriva relevantni period ili objasni okolnosti prema uputstvu iz poziva."
                ]
              }
            ],
            "en": [
              {
                "title": "How do you respond to a request for more evidence?",
                "markdown": "- Keep a copy of the application and attachments. If FURS asks for additional evidence, check what you must demonstrate, how to respond and the deadline stated in the notice.\n- If FURS asks for evidence of where your family lives or of another tie, submit evidence covering the relevant period or explain the circumstances as directed in the notice.",
                "type": "actions",
                "items": [
                  "Keep a copy of the application and attachments. If FURS asks for additional evidence, check what you must demonstrate, how to respond and the deadline stated in the notice.",
                  "If FURS asks for evidence of where your family lives or of another tie, submit evidence covering the relevant period or explain the circumstances as directed in the notice."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kako odgovoriš na poziv za dopolnitev?",
                "markdown": "- Shrani kopijo vloge in prilog. Če FURS zahteva dodatna dokazila, preveri, katere okoliščine moraš dokazati, kako pošlješ odgovor in kateri rok je naveden v pozivu.\n- Če FURS zahteva dokazilo o prebivališču družine ali drugi vezi, predloži dokument za ustrezno obdobje oziroma pojasni okoliščine po navodilih v pozivu.",
                "type": "actions",
                "items": [
                  "Shrani kopijo vloge in prilog. Če FURS zahteva dodatna dokazila, preveri, katere okoliščine moraš dokazati, kako pošlješ odgovor in kateri rok je naveden v pozivu.",
                  "Če FURS zahteva dokazilo o prebivališču družine ali drugi vezi, predloži dokument za ustrezno obdobje oziroma pojasni okoliščine po navodilih v pozivu."
                ]
              }
            ]
          }
        },
        "en": "## How do you respond to a request for more evidence?\n\n- Keep a copy of the application and attachments. If FURS asks for additional evidence, check what you must demonstrate, how to respond and the deadline stated in the notice.\n- If FURS asks for evidence of where your family lives or of another tie, submit evidence covering the relevant period or explain the circumstances as directed in the notice.",
        "sl": "## Kako odgovoriš na poziv za dopolnitev?\n\n- Shrani kopijo vloge in prilog. Če FURS zahteva dodatna dokazila, preveri, katere okoliščine moraš dokazati, kako pošlješ odgovor in kateri rok je naveden v pozivu.\n- Če FURS zahteva dokazilo o prebivališču družine ali drugi vezi, predloži dokument za ustrezno obdobje oziroma pojasni okoliščine po navodilih v pozivu."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "22be5be9-56a6-5c74-bfdd-2a27c578fdb2",
      "vrstni_red": 6,
      "naziv": {
        "sr": "Proveri odluku i obavesti isplatioce",
        "en": "Check the decision and notify your payers",
        "sl": "Preveri odločbo in obvesti izplačevalce"
      },
      "opis": {
        "sr": "## Šta dobijaš od FURS-a?\n\n- FURS izdaje odločbo o ugotovitvi rezidentskega statusa. Proveri utvrđeni status i period na koji se odluka odnosi. Sačuvaj kopiju i pročitaj pouku o pravnom leku ako smatraš da je nešto pogrešno.\n\n## Koga obaveštavaš i šta dalje proveravaš?\n\n- Obavesti isplatioce prihoda u Sloveniji, na primer poslodavca ili studentski servis, o utvrđenom ili promenjenom statusu i dostavi im odluku FURS-a.\n- Proveri poreske obaveze za period iz odluke. Slovenački rezidenti načelno prijavljuju oporezivi prihod iz Slovenije i inostranstva. Nerezidenti u Sloveniji podležu porezu na prihode sa izvorom u Sloveniji, uz primenu odgovarajućeg međunarodnog sporazuma.",
        "_meta": {
          "slug": "receive-residency-decision",
          "summary": {
            "sr": "Proveri status i period u odluci FURS-a pa je prosledi isplatiocima prihoda u Sloveniji.",
            "en": "Check the status and period in the FURS decision, then share it with your Slovenian income payers.",
            "sl": "Preveri status in obdobje iz odločbe FURS-a ter jo posreduj izplačevalcem dohodkov v Sloveniji."
          },
          "required": true,
          "sources": [
            {
              "title": "FURS – Obvestilo davčnim zavezancem ob prihodu v Republiko Slovenijo",
              "url": "https://edavki.durs.si/OpenPortal/Dokumenti/rezid_st_prihod_ob.n.sl.pdf"
            },
            {
              "title": "FURS – Sem nerezident in pridobivam obdavčljive dohodke v Sloveniji",
              "url": "https://www.fu.gov.si/zivljenjski_dogodki_prebivalci/sem_nerezident_in_pridobivam_obdavcljive_dohodke_v_sloveniji/"
            }
          ],
          "documents": [
            {
              "slug": "tax-residency-status-decision",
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
                "title": "Šta dobijaš od FURS-a?",
                "markdown": "- FURS izdaje odločbo o ugotovitvi rezidentskega statusa. Proveri utvrđeni status i period na koji se odluka odnosi. Sačuvaj kopiju i pročitaj pouku o pravnom leku ako smatraš da je nešto pogrešno.",
                "type": "result",
                "items": [
                  "FURS izdaje odločbo o ugotovitvi rezidentskega statusa. Proveri utvrđeni status i period na koji se odluka odnosi. Sačuvaj kopiju i pročitaj pouku o pravnom leku ako smatraš da je nešto pogrešno."
                ]
              },
              {
                "title": "Koga obaveštavaš i šta dalje proveravaš?",
                "markdown": "- Obavesti isplatioce prihoda u Sloveniji, na primer poslodavca ili studentski servis, o utvrđenom ili promenjenom statusu i dostavi im odluku FURS-a.\n- Proveri poreske obaveze za period iz odluke. Slovenački rezidenti načelno prijavljuju oporezivi prihod iz Slovenije i inostranstva. Nerezidenti u Sloveniji podležu porezu na prihode sa izvorom u Sloveniji, uz primenu odgovarajućeg međunarodnog sporazuma.",
                "type": "actions",
                "items": [
                  "Obavesti isplatioce prihoda u Sloveniji, na primer poslodavca ili studentski servis, o utvrđenom ili promenjenom statusu i dostavi im odluku FURS-a.",
                  "Proveri poreske obaveze za period iz odluke. Slovenački rezidenti načelno prijavljuju oporezivi prihod iz Slovenije i inostranstva. Nerezidenti u Sloveniji podležu porezu na prihode sa izvorom u Sloveniji, uz primenu odgovarajućeg međunarodnog sporazuma."
                ]
              }
            ],
            "en": [
              {
                "title": "What do you receive from FURS?",
                "markdown": "- FURS issues an odločba o ugotovitvi rezidentskega statusa, a decision establishing tax residence. Check the status and the period covered. Keep a copy and read the appeal instructions if you think something is incorrect.",
                "type": "result",
                "items": [
                  "FURS issues an odločba o ugotovitvi rezidentskega statusa, a decision establishing tax residence. Check the status and the period covered. Keep a copy and read the appeal instructions if you think something is incorrect."
                ]
              },
              {
                "title": "Who must you notify and what should you check next?",
                "markdown": "- Tell your Slovenian income payers, such as your employer or student employment service, about the established or changed status and give them the FURS decision.\n- Check your tax obligations for the period in the decision. Slovenian tax residents generally report taxable income from Slovenia and abroad. Non-residents are taxed in Slovenia on Slovenian-source income, subject to the applicable treaty.",
                "type": "actions",
                "items": [
                  "Tell your Slovenian income payers, such as your employer or student employment service, about the established or changed status and give them the FURS decision.",
                  "Check your tax obligations for the period in the decision. Slovenian tax residents generally report taxable income from Slovenia and abroad. Non-residents are taxed in Slovenia on Slovenian-source income, subject to the applicable treaty."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kaj prejmeš od FURS-a?",
                "markdown": "- FURS izda odločbo o ugotovitvi rezidentskega statusa. Preveri ugotovljeni status in obdobje, na katero se odločba nanaša. Shrani kopijo in preberi pravni pouk, če meniš, da je kaj napačno.",
                "type": "result",
                "items": [
                  "FURS izda odločbo o ugotovitvi rezidentskega statusa. Preveri ugotovljeni status in obdobje, na katero se odločba nanaša. Shrani kopijo in preberi pravni pouk, če meniš, da je kaj napačno."
                ]
              },
              {
                "title": "Koga obvestiš in kaj preveriš?",
                "markdown": "- Obvesti izplačevalce dohodkov v Sloveniji, na primer delodajalca ali študentski servis, o ugotovljenem ali spremenjenem statusu in jim predloži odločbo FURS-a.\n- Preveri davčne obveznosti za obdobje iz odločbe. Slovenski rezidenti praviloma prijavljajo obdavčljive dohodke iz Slovenije in tujine. Nerezidenti v Sloveniji plačujejo davek od dohodkov z virom v Sloveniji ob upoštevanju ustreznega mednarodnega sporazuma.",
                "type": "actions",
                "items": [
                  "Obvesti izplačevalce dohodkov v Sloveniji, na primer delodajalca ali študentski servis, o ugotovljenem ali spremenjenem statusu in jim predloži odločbo FURS-a.",
                  "Preveri davčne obveznosti za obdobje iz odločbe. Slovenski rezidenti praviloma prijavljajo obdavčljive dohodke iz Slovenije in tujine. Nerezidenti v Sloveniji plačujejo davek od dohodkov z virom v Sloveniji ob upoštevanju ustreznega mednarodnega sporazuma."
                ]
              }
            ]
          }
        },
        "en": "## What do you receive from FURS?\n\n- FURS issues an odločba o ugotovitvi rezidentskega statusa, a decision establishing tax residence. Check the status and the period covered. Keep a copy and read the appeal instructions if you think something is incorrect.\n\n## Who must you notify and what should you check next?\n\n- Tell your Slovenian income payers, such as your employer or student employment service, about the established or changed status and give them the FURS decision.\n- Check your tax obligations for the period in the decision. Slovenian tax residents generally report taxable income from Slovenia and abroad. Non-residents are taxed in Slovenia on Slovenian-source income, subject to the applicable treaty.",
        "sl": "## Kaj prejmeš od FURS-a?\n\n- FURS izda odločbo o ugotovitvi rezidentskega statusa. Preveri ugotovljeni status in obdobje, na katero se odločba nanaša. Shrani kopijo in preberi pravni pouk, če meniš, da je kaj napačno.\n\n## Koga obvestiš in kaj preveriš?\n\n- Obvesti izplačevalce dohodkov v Sloveniji, na primer delodajalca ali študentski servis, o ugotovljenem ali spremenjenem statusu in jim predloži odločbo FURS-a.\n- Preveri davčne obveznosti za obdobje iz odločbe. Slovenski rezidenti praviloma prijavljajo obdavčljive dohodke iz Slovenije in tujine. Nerezidenti v Sloveniji plačujejo davek od dohodkov z virom v Sloveniji ob upoštevanju ustreznega mednarodnega sporazuma."
      },
      "ciljna_skupina": "ALL"
    }
  ],
  "institutions": [
    "furs"
  ]
}'::jsonb;
    process_id uuid;
    step record;
    doc record;
    doc_id uuid;
    link jsonb;
    document_ids jsonb := '{}';
    institution_ids jsonb;
    missing_institution text;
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

    -- An explicit list manages links only for this guide. Legacy manifests leave them as they are.
    if content ? 'institutions' then
        select coalesce(jsonb_object_agg(i.koda, i.id), '{}'::jsonb)
        into institution_ids
        from public.ustanove i
        where (content->'institutions') ? i.koda;

        select code into missing_institution
        from jsonb_array_elements_text(content->'institutions') as institutions(code)
        where not (institution_ids ? code)
        limit 1;
        if found then
            raise exception 'Unknown institution % in %. Use a code from public.ustanove.',
                missing_institution, content->>'koda';
        end if;

        delete from public.postopek_ustanove
        where postopek_id = process_id
          and not exists (
              select 1 from jsonb_each_text(institution_ids) as i(code, id)
              where i.id::uuid = ustanova_id
          );
        insert into public.postopek_ustanove (postopek_id, ustanova_id, vrstni_red)
        select process_id, (institution_ids->>code)::uuid, position::smallint
        from jsonb_array_elements_text(content->'institutions') with ordinality as institutions(code, position)
        on conflict (postopek_id, ustanova_id) do update set vrstni_red = excluded.vrstni_red;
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
        "sr": "Dokaz o pravu stanovanja na adresi",
        "en": "Proof of the right to live at the address",
        "sl": "Dokazilo o pravici do prebivanja na naslovu"
      },
      "kratek_opis": {
        "sr": "Pripremi dokaz da imaš pravo da boraviš na adresi koju prijavljuješ.",
        "en": "Prepare proof that you have the right to live at the address you are registering.",
        "sl": "Pripravite dokazilo, da imate pravico prebivati na naslovu, ki ga prijavljate."
      },
      "podroben_opis": {
        "sr": "Primeri su ugovor o zakupu ili podzakupu i saglasnost vlasnika. U zavisnosti od smeštaja, traži odgovarajući dokaz od vlasnika ili pružaoca smeštaja.",
        "_meta": {
          "slug": "right-to-reside-at-address",
          "type": "ostalo"
        },
        "en": "Examples include a tenancy or subletting agreement and the owner''s consent. Ask the owner or accommodation provider for suitable evidence for your accommodation.",
        "sl": "Primeri so najemna ali podnajemna pogodba in soglasje lastnika. Ustrezno dokazilo glede na vrsto nastanitve zahtevajte od lastnika ali ponudnika nastanitve."
      },
      "pristojna_ustanova": {
        "sr": "Vlasnik ili pružalac smeštaja, prema vrsti dokaza",
        "en": "Owner or accommodation provider, depending on the type of evidence",
        "sl": "Lastnik ali ponudnik nastanitve, odvisno od vrste dokazila"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 1
    },
    "passport": {
      "id": "3a80059b-4c17-5be4-b9e4-cfdba6774d6d",
      "naziv": {
        "sr": "Važeći pasoš",
        "en": "Valid passport",
        "sl": "Veljaven potni list"
      },
      "kratek_opis": {
        "sr": "Pripremi važeći pasoš.",
        "en": "Prepare a valid passport.",
        "sl": "Pripravi veljaven potni list."
      },
      "podroben_opis": {
        "sr": "Ako ti treba novi pasoš, obrati se nadležnom organu svoje države. Način predaje i posebne uslove važenja proveri u uputstvu za korak.",
        "_meta": {
          "slug": "passport",
          "type": "licni_dokument"
        },
        "en": "If you need a new passport, contact the competent authority in your country. Check the instructions for this step for submission details and any special validity requirements.",
        "sl": "Če potrebuješ nov potni list, se obrni na pristojni organ svoje države. Način oddaje in posebne pogoje veljavnosti preveri v navodilih za korak."
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje pasoša",
        "en": "The authority in your country responsible for issuing passports",
        "sl": "Organ tvoje države, pristojen za izdajo potnih listov"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 2
    },
    "national-identity-card": {
      "id": "4971891d-f595-50ea-b39c-5dace08e7a63",
      "naziv": {
        "sr": "Lična karta",
        "en": "Identity card",
        "sl": "Osebna izkaznica"
      },
      "kratek_opis": {
        "sr": "Ličnom kartom možeš da dokažeš identitet.",
        "en": "You can use an identity card to prove your identity.",
        "sl": "Z osebno izkaznico lahko dokažeš istovetnost."
      },
      "podroben_opis": {
        "sr": "Ličnu kartu izdaje nadležni organ države koja ti izdaje dokument.",
        "_meta": {
          "slug": "national-identity-card",
          "type": "licni_dokument"
        },
        "en": "The competent authority of the country issuing your identity card is responsible for issuing it.",
        "sl": "Osebno izkaznico izda pristojni organ države, ki ti izdaja dokument."
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje lične karte",
        "en": "The authority in your country responsible for issuing identity cards",
        "sl": "Organ tvoje države, pristojen za izdajo osebnih izkaznic"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 3
    },
    "temporary-address-power-of-attorney": {
      "id": "63ccb865-aad8-57db-9a94-1d545ab00013",
      "naziv": {
        "sr": "Pisano punomoćje za prijavu adrese",
        "en": "Written authorisation for address registration",
        "sl": "Pisno pooblastilo za prijavo naslova"
      },
      "kratek_opis": {
        "sr": "Potrebno ako ovlastiš drugu osobu da prijavi tvoju adresu.",
        "en": "Required if you authorise another person to register your address.",
        "sl": "To je obvezno, če pooblastite drugo osebo, da registrira vaš naslov."
      },
      "podroben_opis": {
        "sr": "Daj potpisano punomoćje osobi koja podnosi prijavu u tvoje ime. Ona ga prilaže uz prijavu.",
        "_meta": {
          "slug": "temporary-address-power-of-attorney",
          "type": "ostalo"
        },
        "en": "Give a signed power of attorney to the person submitting the application on your behalf. They will attach it to the application.",
        "sl": "Podpisano pooblastilo izročite osebi, ki v vašem imenu vlaga prijavo. Priložila ga bo k prijavi."
      },
      "pristojna_ustanova": {
        "sr": "Osoba koja daje punomoćje",
        "en": "The person giving the power of attorney",
        "sl": "Oseba, ki podeli pooblastilo"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 4
    },
    "temporary-address-registration-form": {
      "id": "957d8419-76e7-5d13-ba66-9e810cbc6a24",
      "naziv": {
        "sr": "Vloga za prijavo začasnega prebivališča (DOCX)",
        "en": "Temporary address registration form (DOCX)",
        "sl": "Vloga za prijavo začasnega prebivališča (DOCX)"
      },
      "kratek_opis": {
        "sr": "Opcioni obrazac za prijavu privremene adrese.",
        "en": "Optional form for registering a temporary address.",
        "sl": "Neobvezni obrazec za prijavo začasnega prebivališča."
      },
      "podroben_opis": {
        "sr": "U delu NASLOV PRIJAVE upiši opštinu (Občina), naselje, ulicu, kućni broj (Hišna številka) i broj stana (Številka stanovanja) ako postoji. U Kontaktni podatki navedi kontakt za dopunu. Odeljak 1.A služi za prijavu druge osobe ili maloletnog deteta.",
        "_meta": {
          "slug": "temporary-address-registration-form",
          "type": "obrazac"
        },
        "en": "Under NASLOV PRIJAVE (address to register), enter the municipality (Občina), settlement, street, house number (Hišna številka) and flat number (Številka stanovanja), if there is one. Under Kontaktni podatki (contact details), give your contact details in case the authority needs further information. Section 1.A is for registering another person or a minor child.",
        "sl": "V razdelek NASLOV PRIJAVE vpišite občino (Občina), naselje, ulico, hišno številko (Hišna številka) in številko stanovanja (Številka stanovanja), če obstaja. V razdelek Kontaktni podatki vpišite podatke za primer, da vas mora organ prositi za dopolnitev. Razdelek 1.A je namenjen prijavi druge osebe ali mladoletnega otroka."
      },
      "pristojna_ustanova": {
        "sr": "eUprava",
        "en": "eUprava",
        "sl": "eUprava"
      },
      "obrazec_url": "https://e-uprava.gov.si/.download/vloge/datoteka?file=22114"
    },
    "temporary-address-registration-certificate": {
      "id": "3cce36db-31f0-5bd6-8c5e-84aadb0f54ce",
      "naziv": {
        "sr": "Potvrda o prijavi ili odjavi privremenog prebivališta",
        "en": "Certificate of registration or deregistration of temporary residence",
        "sl": "Potrdilo o prijavi ali odjavi začasnega prebivališča"
      },
      "kratek_opis": {
        "sr": "Pripremi potvrdu koja dokazuje prijavu ili odjavu privremene adrese.",
        "en": "Prepare a certificate showing that your temporary address was registered or deregistered.",
        "sl": "Pripravi potrdilo o prijavi ali odjavi začasnega naslova."
      },
      "podroben_opis": {
        "sr": "Potvrdu zatraži od organa koji je evidentirao prijavu ili odjavu privremenog prebivališta.",
        "_meta": {
          "slug": "temporary-address-registration-certificate",
          "type": "potvrda"
        },
        "en": "Request the certificate from the authority that recorded the registration or deregistration of your temporary residence.",
        "sl": "Za potrdilo zaprosi pri organu, ki je evidentiral prijavo ali odjavo začasnega prebivališča."
      },
      "pristojna_ustanova": {
        "sr": "Organ nadležan za evidenciju privremenog prebivališta",
        "en": "The authority responsible for temporary residence records",
        "sl": "Organ, pristojen za evidenco začasnega prebivališča"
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
    },
    "en": "Check who is reporting your address, what evidence you are preparing, and when the reporting deadline is.",
    "sl": "Preverite, kdo prijavlja vaš naslov, kakšna dokazila pripravljate in kdaj je rok za prijavo."
  },
  "vrstni_red": 3,
  "steps": [
    {
      "id": "31c6063f-b648-5d8e-982d-b519dd1ba4ac",
      "vrstni_red": 1,
      "naziv": {
        "sr": "Proveri ko prijavljuje adresu",
        "en": "Check who registers your address",
        "sl": "Preverite, kdo prijavi vaš naslov"
      },
      "opis": {
        "sr": "## Ko podnosi prijavu?\n\n- Ovaj vodič je za studente sa dozvolom za privremeni boravak, potvrdom o prijavi boravka ili dugoročnom vizom.\n- Ako u studentskom domu boraviš duže od 7 dana, proveri sa upravom doma da li je podnela prijavu.\n- U privatnom stanu obično prijavljuješ adresu sam, osim ako je za to zadužen registrovani pružalac smeštaja.\n\n## Od kada teče rok?\n\n- Ako već imaš dokument o boravku, rok je 8 dana od useljenja.\n- Ako već živiš na adresi, rok je 8 dana od uručenja dokumenta.\n- Ako te smeštaj vodi kao gosta, obavesti ga o uručenju dokumenta u roku od 3 dana.",
        "_meta": {
          "slug": "check-registration-duty",
          "summary": {
            "sr": "Rok zavisi od datuma useljenja i od toga kada ti je uručen dokument o boravku.",
            "en": "The deadline depends on the date of your move and when you were issued with your residence document.",
            "sl": "Rok je odvisen od datuma vselitve in od tega, kdaj vam je bila vročena listina o prebivanju."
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
            ],
            "en": [
              {
                "title": "Who registers your address?",
                "markdown": "- This guide is for students with a temporary residence permit, a residence registration certificate or a long-stay visa.\n- If you stay in a student residence for more than 7 days, ask its management whether it has registered your address.\n- In a private flat, you usually register the address yourself, unless a registered accommodation provider is responsible for doing so.",
                "type": "eligibility",
                "items": [
                  "This guide is for students with a temporary residence permit, a residence registration certificate or a long-stay visa.",
                  "If you stay in a student residence for more than 7 days, ask its management whether it has registered your address.",
                  "In a private flat, you usually register the address yourself, unless a registered accommodation provider is responsible for doing so."
                ]
              },
              {
                "title": "When does the deadline start?",
                "markdown": "- If you already have a residence document, the deadline is 8 days from the day you move in.\n- If you already live at the address, the deadline is 8 days from the day the document is served on you.\n- If your accommodation provider lists you as a guest, tell them within 3 days of receiving the document.",
                "type": "deadline",
                "items": [
                  "If you already have a residence document, the deadline is 8 days from the day you move in.",
                  "If you already live at the address, the deadline is 8 days from the day the document is served on you.",
                  "If your accommodation provider lists you as a guest, tell them within 3 days of receiving the document."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kdo vloži prijavo?",
                "markdown": "- Ta vodič je namenjen študentom z dovoljenjem za začasno prebivanje, potrdilom o prijavi prebivanja ali vizumom za dolgoročno bivanje.\n- Če v študentskem domu bivate več kot 7 dni, pri upravi doma preverite, ali vas je prijavila.\n- V zasebnem stanovanju naslov praviloma prijavite sami, razen če je za to odgovoren registrirani ponudnik nastanitve.",
                "type": "eligibility",
                "items": [
                  "Ta vodič je namenjen študentom z dovoljenjem za začasno prebivanje, potrdilom o prijavi prebivanja ali vizumom za dolgoročno bivanje.",
                  "Če v študentskem domu bivate več kot 7 dni, pri upravi doma preverite, ali vas je prijavila.",
                  "V zasebnem stanovanju naslov praviloma prijavite sami, razen če je za to odgovoren registrirani ponudnik nastanitve."
                ]
              },
              {
                "title": "Od kdaj teče rok?",
                "markdown": "- Če že imate listino o prebivanju, je rok 8 dni od vselitve.\n- Če na naslovu že prebivate, je rok 8 dni od vročitve listine.\n- Če vas ponudnik nastanitve vodi kot gosta, ga o vročitvi listine obvestite v 3 dneh.",
                "type": "deadline",
                "items": [
                  "Če že imate listino o prebivanju, je rok 8 dni od vselitve.",
                  "Če na naslovu že prebivate, je rok 8 dni od vročitve listine.",
                  "Če vas ponudnik nastanitve vodi kot gosta, ga o vročitvi listine obvestite v 3 dneh."
                ]
              }
            ]
          }
        },
        "en": "## Who registers your address?\n\n- This guide is for students with a temporary residence permit, a residence registration certificate or a long-stay visa.\n- If you stay in a student residence for more than 7 days, ask its management whether it has registered your address.\n- In a private flat, you usually register the address yourself, unless a registered accommodation provider is responsible for doing so.\n\n## When does the deadline start?\n\n- If you already have a residence document, the deadline is 8 days from the day you move in.\n- If you already live at the address, the deadline is 8 days from the day the document is served on you.\n- If your accommodation provider lists you as a guest, tell them within 3 days of receiving the document.",
        "sl": "## Kdo vloži prijavo?\n\n- Ta vodič je namenjen študentom z dovoljenjem za začasno prebivanje, potrdilom o prijavi prebivanja ali vizumom za dolgoročno bivanje.\n- Če v študentskem domu bivate več kot 7 dni, pri upravi doma preverite, ali vas je prijavila.\n- V zasebnem stanovanju naslov praviloma prijavite sami, razen če je za to odgovoren registrirani ponudnik nastanitve.\n\n## Od kdaj teče rok?\n\n- Če že imate listino o prebivanju, je rok 8 dni od vselitve.\n- Če na naslovu že prebivate, je rok 8 dni od vročitve listine.\n- Če vas ponudnik nastanitve vodi kot gosta, ga o vročitvi listine obvestite v 3 dneh."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "83bdf46f-99ff-5c86-a512-c118c0317b9e",
      "vrstni_red": 2,
      "naziv": {
        "sr": "Pripremi dokaz o pravu stanovanja",
        "en": "Prepare proof of your right to live at the address",
        "sl": "Pripravite dokazilo o pravici do prebivanja na naslovu"
      },
      "opis": {
        "sr": "## Ako prijavljuješ adresu sam\n\n- Pripremi jedan dokaz, na primer ugovor o zakupu ili podzakupu, ili saglasnost vlasnika ili jednog suvlasnika.\n- Ako te roditelji i nakon punoletstva moraju izdržavati i prijavljuješ se na njihovoj adresi, ovaj dokaz se ne traži.\n- Ako druga osoba prijavljuje adresu u tvoje ime, daj joj pisano punomoćje.\n\n## Ako te prijavljuje dom\n\n- Pokaži jednu važeću identifikacionu ispravu.\n- Ako si državljanin EU, možeš pokazati ličnu kartu. Ako si iz zemlje van EU, pripremi pasoš ili proveri s domom koju drugu važeću ispravu možeš da pokažeš.\n- Daj domu ime, prezime, državljanstvo, EMŠO i podatak o važenju dokumenta o boravku.",
        "_meta": {
          "slug": "prepare-address-proof",
          "summary": {
            "sr": "Izaberi dokumentaciju prema tome ko podnosi prijavu.",
            "en": "Select the documentation according to who is submitting the application.",
            "sl": "Izberite dokumentacijo glede na to, kdo vlaga vlogo."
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
                "sr": "Prilažeš kada samostalno prijavljuješ adresu i za tebe ne važi zakonski izuzetak.",
                "en": "Provide this if you register your address yourself and no statutory exemption applies.",
                "sl": "Dokazilo predložite, če naslov prijavljate sami in za vas ne velja zakonska izjema."
              }
            },
            {
              "slug": "passport",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ako te prijavljuje dom i za identifikaciju koristiš pasoš, pokaži ga na uvid.",
                "en": "If your student residence registers you and you use your passport as identification, show it to the residence staff.",
                "sl": "Če vas prijavi študentski dom in se izkažete s potnim listom, ga pokažite na vpogled."
              }
            },
            {
              "slug": "national-identity-card",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Ako te prijavljuje dom, kao državljanin EU možeš pokazati važeću ličnu kartu. Ako si iz zemlje van EU, proveri sa domom da li prihvata tvoju ličnu kartu kao identifikacionu ispravu.",
                "en": "If your student residence registers you and you are an EU citizen, you can show a valid identity card. If you are from outside the EU, ask the residence whether it accepts your identity card as proof of identity.",
                "sl": "Če vas prijavlja študentski dom, lahko kot državljan EU pokažete veljavno osebno izkaznico. Če prihajate iz države zunaj EU, pri študentskem domu preverite, ali sprejema vašo osebno izkaznico kot dokazilo o istovetnosti."
              }
            },
            {
              "slug": "temporary-address-power-of-attorney",
              "roles": [
                "potreban"
              ],
              "requirement": "conditional",
              "condition": {
                "sr": "Kada tvoj zahtev podnosi punomoćnik.",
                "en": "When an authorised representative submits the registration on your behalf.",
                "sl": "Kadar prijavo v vašem imenu vloži pooblaščenec."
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
            ],
            "en": [
              {
                "title": "If you register the address yourself",
                "markdown": "- Prepare one piece of evidence, such as a tenancy or subletting agreement or consent from the owner or one of the co-owners.\n- If your parents are required to support you after you reach adulthood and you are registering at their address, this evidence is not required.\n- If someone registers your address on your behalf, give them written authorisation.",
                "type": "actions",
                "items": [
                  "Prepare one piece of evidence, such as a tenancy or subletting agreement or consent from the owner or one of the co-owners.",
                  "If your parents are required to support you after you reach adulthood and you are registering at their address, this evidence is not required.",
                  "If someone registers your address on your behalf, give them written authorisation."
                ]
              },
              {
                "title": "If your student residence registers you",
                "markdown": "- Show a valid identification document.\n- If you are an EU citizen, you can show an identity card. If you are from outside the EU, prepare a passport or ask the student residence which other valid document you can show.\n- Give the residence staff your first name, surname, nationality, EMŠO and the validity details of your residence document.",
                "type": "actions",
                "items": [
                  "Show a valid identification document.",
                  "If you are an EU citizen, you can show an identity card. If you are from outside the EU, prepare a passport or ask the student residence which other valid document you can show.",
                  "Give the residence staff your first name, surname, nationality, EMŠO and the validity details of your residence document."
                ]
              }
            ],
            "sl": [
              {
                "title": "Če naslov prijavljate sami",
                "markdown": "- Pripravite eno dokazilo, na primer najemno ali podnajemno pogodbo ali soglasje lastnika ali enega od solastnikov.\n- Če so vas starši dolžni preživljati tudi po polnoletnosti in se prijavljate na njihovem naslovu, dokazila ne potrebujete.\n- Če naslov v vašem imenu prijavlja druga oseba, ji dajte pisno pooblastilo.",
                "type": "actions",
                "items": [
                  "Pripravite eno dokazilo, na primer najemno ali podnajemno pogodbo ali soglasje lastnika ali enega od solastnikov.",
                  "Če so vas starši dolžni preživljati tudi po polnoletnosti in se prijavljate na njihovem naslovu, dokazila ne potrebujete.",
                  "Če naslov v vašem imenu prijavlja druga oseba, ji dajte pisno pooblastilo."
                ]
              },
              {
                "title": "Če vas prijavi študentski dom",
                "markdown": "- Pokažite veljaven identifikacijski dokument.\n- Če ste državljan EU, lahko pokažete osebno izkaznico. Če prihajate iz države zunaj EU, pripravite potni list ali pri študentskem domu preverite, kateri drug veljaven dokument lahko predložite.\n- Domu sporočite ime, priimek, državljanstvo, EMŠO in podatek o veljavnosti listine o prebivanju.",
                "type": "actions",
                "items": [
                  "Pokažite veljaven identifikacijski dokument.",
                  "Če ste državljan EU, lahko pokažete osebno izkaznico. Če prihajate iz države zunaj EU, pripravite potni list ali pri študentskem domu preverite, kateri drug veljaven dokument lahko predložite.",
                  "Domu sporočite ime, priimek, državljanstvo, EMŠO in podatek o veljavnosti listine o prebivanju."
                ]
              }
            ]
          }
        },
        "en": "## If you register the address yourself\n\n- Prepare one piece of evidence, such as a tenancy or subletting agreement or consent from the owner or one of the co-owners.\n- If your parents are required to support you after you reach adulthood and you are registering at their address, this evidence is not required.\n- If someone registers your address on your behalf, give them written authorisation.\n\n## If your student residence registers you\n\n- Show a valid identification document.\n- If you are an EU citizen, you can show an identity card. If you are from outside the EU, prepare a passport or ask the student residence which other valid document you can show.\n- Give the residence staff your first name, surname, nationality, EMŠO and the validity details of your residence document.",
        "sl": "## Če naslov prijavljate sami\n\n- Pripravite eno dokazilo, na primer najemno ali podnajemno pogodbo ali soglasje lastnika ali enega od solastnikov.\n- Če so vas starši dolžni preživljati tudi po polnoletnosti in se prijavljate na njihovem naslovu, dokazila ne potrebujete.\n- Če naslov v vašem imenu prijavlja druga oseba, ji dajte pisno pooblastilo.\n\n## Če vas prijavi študentski dom\n\n- Pokažite veljaven identifikacijski dokument.\n- Če ste državljan EU, lahko pokažete osebno izkaznico. Če prihajate iz države zunaj EU, pripravite potni list ali pri študentskem domu preverite, kateri drug veljaven dokument lahko predložite.\n- Domu sporočite ime, priimek, državljanstvo, EMŠO in podatek o veljavnosti listine o prebivanju."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "3ffde704-397f-595c-a983-a299d7274254",
      "vrstni_red": 3,
      "naziv": {
        "sr": "Podnesi prijavu ili proveri predaju preko doma",
        "en": "Submit the registration or check that your student residence has submitted it",
        "sl": "Oddajte prijavo ali preverite, ali jo je oddal študentski dom"
      },
      "opis": {
        "sr": "## Kako popunjavaš prijavu?\n\n- Obrazac je opcionalan. Za sebe upiši Ime, Priimek i EMŠO ali dat. roj. (EMŠO ili datum rođenja). Odeljak 1.A preskoči.\n- Prepiši adresu iz ugovora ili saglasnosti, uključujući broj stana ako postoji.\n- Naslov za vročanje v RS može biti samo prijavljena stalna ili privremena adresa u Sloveniji.\n\n## Kako predaješ prijavu?\n\n- Lično u bilo kojoj upravnoj jedinici (upravna enota) ili preko eUprave uz elektronsku prijavu i potpis.\n- Za poštu upiši mesto i datum, potpiši prijavu i pošalji je s prilozima. Sken možeš poslati i mejlom izabranoj upravnoj jedinici.\n\n## Troškovi\n\n- Prijava je besplatna.",
        "_meta": {
          "slug": "submit-address-registration",
          "summary": {
            "sr": "Ako te dom već prijavljuje, proveri predaju kod uprave doma i pređi na poslednji korak.",
            "en": "If your student residence handles registration, check with its management that it has submitted the registration, then go to the final step.",
            "sl": "Če za prijavo skrbi študentski dom, pri upravi doma preverite, ali jo je oddala, in nadaljujte na zadnji korak."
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
            ],
            "en": [
              {
                "title": "How do you fill in the registration?",
                "markdown": "- The form is optional. For yourself, enter Ime (first name), Priimek (surname) and EMŠO ali dat. roj. (EMŠO or date of birth). Skip section 1.A.\n- Copy the address from the agreement or the owner''s consent, including the flat number if there is one.\n- Naslov za vročanje v RS (address for service in Slovenia) must be a registered permanent or temporary address in Slovenia.",
                "type": "actions",
                "items": [
                  "The form is optional. For yourself, enter Ime (first name), Priimek (surname) and EMŠO ali dat. roj. (EMŠO or date of birth). Skip section 1.A.",
                  "Copy the address from the agreement or the owner''s consent, including the flat number if there is one.",
                  "Naslov za vročanje v RS (address for service in Slovenia) must be a registered permanent or temporary address in Slovenia."
                ]
              },
              {
                "title": "How do you submit the registration?",
                "markdown": "- Submit it in person at any administrative unit (upravna enota), or through eUprava using electronic sign-in and a signature.\n- To submit by post, enter the place and date, sign the registration and send it with its attachments. You can also email a scan to the administrative unit of your choice.",
                "type": "location",
                "items": [
                  "Submit it in person at any administrative unit (upravna enota), or through eUprava using electronic sign-in and a signature.",
                  "To submit by post, enter the place and date, sign the registration and send it with its attachments. You can also email a scan to the administrative unit of your choice."
                ]
              },
              {
                "title": "Costs",
                "markdown": "- Registration is free.",
                "type": "fees",
                "items": [
                  "Registration is free."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kako izpolnite prijavo?",
                "markdown": "- Obrazec ni obvezen. Zase vpišite Ime, Priimek in EMŠO ali dat. roj. (EMŠO ali datum rojstva). Razdelek 1.A preskočite.\n- Prepišite naslov iz pogodbe ali soglasja, vključno s številko stanovanja, če obstaja.\n- Naslov za vročanje v RS je lahko samo prijavljeni stalni ali začasni naslov v Sloveniji.",
                "type": "actions",
                "items": [
                  "Obrazec ni obvezen. Zase vpišite Ime, Priimek in EMŠO ali dat. roj. (EMŠO ali datum rojstva). Razdelek 1.A preskočite.",
                  "Prepišite naslov iz pogodbe ali soglasja, vključno s številko stanovanja, če obstaja.",
                  "Naslov za vročanje v RS je lahko samo prijavljeni stalni ali začasni naslov v Sloveniji."
                ]
              },
              {
                "title": "Kako oddate prijavo?",
                "markdown": "- Osebno na kateri koli upravni enoti ali prek eUprave z elektronsko prijavo in podpisom.\n- Za oddajo po pošti vpišite kraj in datum, podpišite prijavo ter jo pošljite s prilogami. Sken lahko pošljete tudi po e-pošti na izbrano upravno enoto.",
                "type": "location",
                "items": [
                  "Osebno na kateri koli upravni enoti ali prek eUprave z elektronsko prijavo in podpisom.",
                  "Za oddajo po pošti vpišite kraj in datum, podpišite prijavo ter jo pošljite s prilogami. Sken lahko pošljete tudi po e-pošti na izbrano upravno enoto."
                ]
              },
              {
                "title": "Stroški",
                "markdown": "- Prijava je brezplačna.",
                "type": "fees",
                "items": [
                  "Prijava je brezplačna."
                ]
              }
            ]
          }
        },
        "en": "## How do you fill in the registration?\n\n- The form is optional. For yourself, enter Ime (first name), Priimek (surname) and EMŠO ali dat. roj. (EMŠO or date of birth). Skip section 1.A.\n- Copy the address from the agreement or the owner''s consent, including the flat number if there is one.\n- Naslov za vročanje v RS (address for service in Slovenia) must be a registered permanent or temporary address in Slovenia.\n\n## How do you submit the registration?\n\n- Submit it in person at any administrative unit (upravna enota), or through eUprava using electronic sign-in and a signature.\n- To submit by post, enter the place and date, sign the registration and send it with its attachments. You can also email a scan to the administrative unit of your choice.\n\n## Costs\n\n- Registration is free.",
        "sl": "## Kako izpolnite prijavo?\n\n- Obrazec ni obvezen. Zase vpišite Ime, Priimek in EMŠO ali dat. roj. (EMŠO ali datum rojstva). Razdelek 1.A preskočite.\n- Prepišite naslov iz pogodbe ali soglasja, vključno s številko stanovanja, če obstaja.\n- Naslov za vročanje v RS je lahko samo prijavljeni stalni ali začasni naslov v Sloveniji.\n\n## Kako oddate prijavo?\n\n- Osebno na kateri koli upravni enoti ali prek eUprave z elektronsko prijavo in podpisom.\n- Za oddajo po pošti vpišite kraj in datum, podpišite prijavo ter jo pošljite s prilogami. Sken lahko pošljete tudi po e-pošti na izbrano upravno enoto.\n\n## Stroški\n\n- Prijava je brezplačna."
      },
      "ciljna_skupina": "ALL"
    },
    {
      "id": "92d4c24c-36a5-51a4-9a7b-3630f0da10b9",
      "vrstni_red": 4,
      "naziv": {
        "sr": "Proveri prijavu i po potrebi zatraži potvrdu",
        "en": "Check the registration and request a certificate if needed",
        "sl": "Preverite prijavo in po potrebi zahtevajte potrdilo"
      },
      "opis": {
        "sr": "## Kako proveravaš prijavu?\n\n- Ako te prijavio dom, proveri sa upravom doma da li je prijava završena.\n- Ako ti treba dokaz, zatraži Potrdilo o prebivališčih preko eUprave ili lično u upravnoj jedinici.\n\n## Koliko važi prijava?\n\n- Prijava važi do 2 godine, odnosno kraće ako ti dokument o boravku ranije ističe.",
        "_meta": {
          "slug": "confirm-address-registration",
          "summary": {
            "sr": "Proveri da li je upisana adresa na kojoj stvarno stanuješ.",
            "en": "Check that the address where you actually live is registered.",
            "sl": "Preverite, ali je registriran naslov, na katerem dejansko prebivate."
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
            ],
            "en": [
              {
                "title": "How do you check the registration?",
                "markdown": "- If your student residence registered you, ask its management whether the registration is complete.\n- If you need proof, request a certificate of residence (Potrdilo o prebivališčih) through eUprava or in person at an administrative unit.",
                "type": "actions",
                "items": [
                  "If your student residence registered you, ask its management whether the registration is complete.",
                  "If you need proof, request a certificate of residence (Potrdilo o prebivališčih) through eUprava or in person at an administrative unit."
                ]
              },
              {
                "title": "How long is the registration valid?",
                "markdown": "- The registration is valid for up to 2 years, or for less time if your residence document expires sooner.",
                "type": "result",
                "items": [
                  "The registration is valid for up to 2 years, or for less time if your residence document expires sooner."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kako preverite prijavo?",
                "markdown": "- Če vas je prijavil študentski dom, pri upravi doma preverite, ali je prijava zaključena.\n- Če potrebujete dokazilo, zahtevajte Potrdilo o prebivališčih prek eUprave ali osebno na upravni enoti.",
                "type": "actions",
                "items": [
                  "Če vas je prijavil študentski dom, pri upravi doma preverite, ali je prijava zaključena.",
                  "Če potrebujete dokazilo, zahtevajte Potrdilo o prebivališčih prek eUprave ali osebno na upravni enoti."
                ]
              },
              {
                "title": "Kako dolgo velja prijava?",
                "markdown": "- Prijava velja največ 2 leti oziroma manj, če vaša listina o prebivanju poteče prej.",
                "type": "result",
                "items": [
                  "Prijava velja največ 2 leti oziroma manj, če vaša listina o prebivanju poteče prej."
                ]
              }
            ]
          }
        },
        "en": "## How do you check the registration?\n\n- If your student residence registered you, ask its management whether the registration is complete.\n- If you need proof, request a certificate of residence (Potrdilo o prebivališčih) through eUprava or in person at an administrative unit.\n\n## How long is the registration valid?\n\n- The registration is valid for up to 2 years, or for less time if your residence document expires sooner.",
        "sl": "## Kako preverite prijavo?\n\n- Če vas je prijavil študentski dom, pri upravi doma preverite, ali je prijava zaključena.\n- Če potrebujete dokazilo, zahtevajte Potrdilo o prebivališčih prek eUprave ali osebno na upravni enoti.\n\n## Kako dolgo velja prijava?\n\n- Prijava velja največ 2 leti oziroma manj, če vaša listina o prebivanju poteče prej."
      },
      "ciljna_skupina": "ALL"
    }
  ],
  "institutions": [
    "upravna_enota"
  ]
}'::jsonb;
    process_id uuid;
    step record;
    doc record;
    doc_id uuid;
    link jsonb;
    document_ids jsonb := '{}';
    institution_ids jsonb;
    missing_institution text;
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

    -- An explicit list manages links only for this guide. Legacy manifests leave them as they are.
    if content ? 'institutions' then
        select coalesce(jsonb_object_agg(i.koda, i.id), '{}'::jsonb)
        into institution_ids
        from public.ustanove i
        where (content->'institutions') ? i.koda;

        select code into missing_institution
        from jsonb_array_elements_text(content->'institutions') as institutions(code)
        where not (institution_ids ? code)
        limit 1;
        if found then
            raise exception 'Unknown institution % in %. Use a code from public.ustanove.',
                missing_institution, content->>'koda';
        end if;

        delete from public.postopek_ustanove
        where postopek_id = process_id
          and not exists (
              select 1 from jsonb_each_text(institution_ids) as i(code, id)
              where i.id::uuid = ustanova_id
          );
        insert into public.postopek_ustanove (postopek_id, ustanova_id, vrstni_red)
        select process_id, (institution_ids->>code)::uuid, position::smallint
        from jsonb_array_elements_text(content->'institutions') with ordinality as institutions(code, position)
        on conflict (postopek_id, ustanova_id) do update set vrstni_red = excluded.vrstni_red;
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

-- Guide: tecaj_slovenscine_zip
-- Imports one validated guide atomically. Generated seed data comes from process.json and Markdown.
-- Used by the AuslenderSI Python importer and local Supabase initialization.
do $import$
declare
    content jsonb := '{
  "koda": "tecaj_slovenscine_zip",
  "ciljna_skupina": "NON_EU",
  "drzava_koda": null,
  "documents": {
    "zip-application-form": {
      "id": "6e86dc06-14ce-5bf0-8363-6e5222128a26",
      "naziv": {
        "sr": "Zahtev za ZIP – Priloga 1",
        "en": "ZIP application form – Priloga 1",
        "sl": "Zahtevek za ZIP – Priloga 1"
      },
      "kratek_opis": {
        "sr": "Preuzmi zvanični obrazac i zaokruži tačku 1.",
        "en": "Download the official form and circle option 1.",
        "sl": "Prenesi uradni obrazec in obkroži točko 1."
      },
      "podroben_opis": {
        "sr": "Popuni podatke i potpiši zahtev pre predaje upravnoj enoti.",
        "_meta": {
          "slug": "zip-application-form",
          "type": "obrazac"
        },
        "en": "Fill in your details and sign the form before submitting it to the administrative unit.",
        "sl": "Izpolni podatke in podpiši zahtevek pred oddajo upravni enoti."
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota",
        "en": "Administrative unit",
        "sl": "Upravna enota"
      },
      "obrazec_url": "https://pisrs.si/api/datoteke/integracije/358438243",
      "polozaj_na_seznamu": 1
    },
    "passport": {
      "id": "3a80059b-4c17-5be4-b9e4-cfdba6774d6d",
      "naziv": {
        "sr": "Važeći pasoš",
        "en": "Valid passport",
        "sl": "Veljaven potni list"
      },
      "kratek_opis": {
        "sr": "Pripremi važeći pasoš.",
        "en": "Prepare a valid passport.",
        "sl": "Pripravi veljaven potni list."
      },
      "podroben_opis": {
        "sr": "Ako ti treba novi pasoš, obrati se nadležnom organu svoje države. Način predaje i posebne uslove važenja proveri u uputstvu za korak.",
        "_meta": {
          "slug": "passport",
          "type": "licni_dokument"
        },
        "en": "If you need a new passport, contact the competent authority in your country. Check the instructions for this step for submission details and any special validity requirements.",
        "sl": "Če potrebuješ nov potni list, se obrni na pristojni organ svoje države. Način oddaje in posebne pogoje veljavnosti preveri v navodilih za korak."
      },
      "pristojna_ustanova": {
        "sr": "Organ tvoje države zadužen za izdavanje pasoša",
        "en": "The authority in your country responsible for issuing passports",
        "sl": "Organ tvoje države, pristojen za izdajo potnih listov"
      },
      "obrazec_url": null,
      "polozaj_na_seznamu": 2
    },
    "zip-eligibility-certificate": {
      "id": "a254b6a1-b139-5e4b-8afe-310f12407f77",
      "naziv": {
        "sr": "Potvrda o ispunjenosti uslova za ZIP",
        "en": "ZIP eligibility certificate",
        "sl": "Potrdilo o izpolnjevanju pogojev za ZIP"
      },
      "kratek_opis": {
        "sr": "Dobijaš je od upravne enote ako ispunjavaš uslove.",
        "en": "The administrative unit issues this if you meet the conditions.",
        "sl": "Če izpolnjuješ pogoje, ti jo izda upravna enota."
      },
      "podroben_opis": {
        "sr": "Predaj potvrdu izvođaču za upis i sačuvaj je za prvo besplatno polaganje.",
        "_meta": {
          "slug": "zip-eligibility-certificate",
          "type": "potvrda"
        },
        "en": "Submit the certificate when enrolling and keep it for your first free exam attempt.",
        "sl": "Potrdilo oddaj izvajalcu za vpis in ga shrani za prvi brezplačni preizkus."
      },
      "pristojna_ustanova": {
        "sr": "Upravna enota",
        "en": "Administrative unit",
        "sl": "Upravna enota"
      },
      "obrazec_url": null
    },
    "zip-enrolment-confirmation": {
      "id": "2eb29055-0364-5e02-bf46-31fc10f02c5a",
      "naziv": {
        "sr": "Potvrda o upisu na ZIP",
        "en": "ZIP enrolment confirmation",
        "sl": "Potrdilo o vpisu v program ZIP"
      },
      "kratek_opis": {
        "sr": "Dobijaš je od izvođača pri upisu.",
        "en": "The provider gives you this when you enrol.",
        "sl": "Ob vpisu ti jo izda izvajalec."
      },
      "podroben_opis": {
        "sr": "Sačuvaj Potrdilo o vpisu nakon predaje potvrde upravne enote.",
        "_meta": {
          "slug": "zip-enrolment-confirmation",
          "type": "potvrda"
        },
        "en": "Keep the Potrdilo o vpisu after submitting the administrative unit''s certificate.",
        "sl": "Po oddaji potrdila upravne enote shrani Potrdilo o vpisu."
      },
      "pristojna_ustanova": {
        "sr": "Ovlašćeni izvođač ZIP-a",
        "en": "Authorised ZIP provider",
        "sl": "Pooblaščeni izvajalec ZIP"
      },
      "obrazec_url": null
    },
    "zip-completion-certificate": {
      "id": "361a6482-0351-5190-8807-d94b125b487f",
      "naziv": {
        "sr": "Potvrda o završenom pohađanju ZIP-a",
        "en": "ZIP course completion certificate",
        "sl": "Potrdilo o zaključeni udeležbi v programu ZIP"
      },
      "kratek_opis": {
        "sr": "Dobijaš je od izvođača po završetku programa.",
        "en": "The provider issues this when you complete the programme.",
        "sl": "Po zaključku programa ti jo izda izvajalec."
      },
      "podroben_opis": {
        "sr": "Ako želiš prvo besplatno polaganje nakon kursa, potrebna ti je i ova potvrda. Rok za izlazak na ispit je godinu dana od njenog izdavanja.",
        "_meta": {
          "slug": "zip-completion-certificate",
          "type": "potvrda"
        },
        "en": "You also need this certificate for your first free exam after the course. Take the exam within one year of its issue date.",
        "sl": "Če želiš po tečaju prvi brezplačni preizkus, potrebuješ tudi to potrdilo. Izpita se moraš udeležiti v enem letu od izdaje potrdila."
      },
      "pristojna_ustanova": {
        "sr": "Ovlašćeni izvođač ZIP-a",
        "en": "Authorised ZIP provider",
        "sl": "Pooblaščeni izvajalec ZIP"
      },
      "obrazec_url": null
    },
    "slovenian-exam-certificate": {
      "id": "25369739-34d5-5942-9d51-99054cb6c50f",
      "naziv": {
        "sr": "Uverenje o znanju slovenačkog jezika",
        "en": "Slovenian language exam certificate",
        "sl": "Spričevalo o znanju slovenskega jezika"
      },
      "kratek_opis": {
        "sr": "Dobijaš ga nakon položenog ispita.",
        "en": "You receive this after passing the exam.",
        "sl": "Dobiš ga po uspešno opravljenem izpitu."
      },
      "podroben_opis": {
        "sr": "Sačuvaj uverenje (spričevalo). Na njemu je naveden nivo ispita koji si položio.",
        "_meta": {
          "slug": "slovenian-exam-certificate",
          "type": "potvrda"
        },
        "en": "Keep the spričevalo. It records the level of the exam you passed.",
        "sl": "Shrani spričevalo, na katerem je zapisana raven opravljenega izpita."
      },
      "pristojna_ustanova": {
        "sr": "Ovlašćeni izvođač ispita",
        "en": "Authorised exam provider",
        "sl": "Pooblaščeni izvajalec preizkusa"
      },
      "obrazec_url": null
    }
  },
  "naziv": {
    "sr": "Kurs slovenačkog ZIP za 22,60 € (oko 6 meseci)",
    "en": "ZIP Slovenian course for €22.60 (around 6 months)",
    "sl": "Tečaj slovenščine ZIP za 22,60 € (približno 6 mesecev)"
  },
  "opis": {
    "sr": "Za potvrdu za upis plaćaš upravnu taksu od 22,60 €. Program pokriva 180 školskih časova nastave i obavezni materijal. Prevoz i dodatni pribor plaćaš sam.",
    "_meta": {
      "target": "NON_EU",
      "status": "published"
    },
    "en": "The enrolment certificate costs €22.60 in administrative fees. The programme covers 180 teaching hours and required materials. You pay for travel and any extra supplies.",
    "sl": "Za potrdilo za vpis plačaš upravno takso 22,60 €. Program krije 180 pedagoških ur pouka in obvezno gradivo. Prevoz in dodatne pripomočke plačaš sam."
  },
  "vrstni_red": 10,
  "steps": [
    {
      "id": "253ecf13-09cf-5ce9-a827-ae07d2c8011d",
      "vrstni_red": 1,
      "naziv": {
        "sr": "Proveri da li imaš pravo na ZIP",
        "en": "Check if you qualify for ZIP",
        "sl": "Preveri, ali izpolnjuješ pogoje za ZIP"
      },
      "opis": {
        "sr": "## Ko može da se prijavi?\n\n- Ako si državljanin zemlje van EU, EEP i Švajcarske, proveri da li imaš jedan od sledećih statusa u Sloveniji.\n- Imaš dozvolu za stalni boravak ili dozvolu za privremeni boravak izdatu na najmanje godinu dana. Gleda se period na koji je dozvola izdata.\n- Imaš dozvolu kao član porodice slovenačkog državljanina ili državljanina EU. Za ovaj slučaj nema uslova da dozvola važi najmanje godinu dana.\n- Imaš priznatu privremenu zaštitu.\n\n## Kada ne ispunjavaš uslove?\n\n- Pravo nemaš ako si u Sloveniji završio neki nivo školovanja na slovenačkom ili si trenutno upisan u redovni obrazovni program koji se u Sloveniji izvodi na slovenačkom.\n- Ako studiraš na engleskom, proveri ostale uslove. Redovne studije na slovenačkom isključuju pravo na ZIP.\n- Pravo nemaš ni ako već imaš potvrdu o položenom slovenačkom na osnovnom ili višem nivou ili si već iskoristio pravo na ZIP.",
        "_meta": {
          "slug": "check-zip-eligibility",
          "summary": {
            "sr": "Proveri državljanstvo, boravišni status i uslove koji se odnose na školovanje i znanje jezika.",
            "en": "Check your nationality, residence status, education and language qualifications.",
            "sl": "Preveri državljanstvo, status prebivanja in pogoje glede šolanja in znanja jezika."
          },
          "required": true,
          "sources": [
            {
              "title": "Infotujci – Tečaj slovenskega jezika (ZIP)",
              "url": "https://infotujci.si/vsebina/drzavljani-izven-eu/slovenski-jezik/tecaj-slovenskega-jezika-zacetna-integracija-priseljencev-zip/"
            },
            {
              "title": "Uradni list – Zakon o tujcih (106. člen)",
              "url": "https://www.uradni-list.si/glasilo-uradni-list-rs/vsebina/2025-01-1891"
            }
          ],
          "documents": [],
          "sections": {
            "sr": [
              {
                "title": "Ko može da se prijavi?",
                "markdown": "- Ako si državljanin zemlje van EU, EEP i Švajcarske, proveri da li imaš jedan od sledećih statusa u Sloveniji.\n- Imaš dozvolu za stalni boravak ili dozvolu za privremeni boravak izdatu na najmanje godinu dana. Gleda se period na koji je dozvola izdata.\n- Imaš dozvolu kao član porodice slovenačkog državljanina ili državljanina EU. Za ovaj slučaj nema uslova da dozvola važi najmanje godinu dana.\n- Imaš priznatu privremenu zaštitu.",
                "type": "eligibility",
                "items": [
                  "Ako si državljanin zemlje van EU, EEP i Švajcarske, proveri da li imaš jedan od sledećih statusa u Sloveniji.",
                  "Imaš dozvolu za stalni boravak ili dozvolu za privremeni boravak izdatu na najmanje godinu dana. Gleda se period na koji je dozvola izdata.",
                  "Imaš dozvolu kao član porodice slovenačkog državljanina ili državljanina EU. Za ovaj slučaj nema uslova da dozvola važi najmanje godinu dana.",
                  "Imaš priznatu privremenu zaštitu."
                ]
              },
              {
                "title": "Kada ne ispunjavaš uslove?",
                "markdown": "- Pravo nemaš ako si u Sloveniji završio neki nivo školovanja na slovenačkom ili si trenutno upisan u redovni obrazovni program koji se u Sloveniji izvodi na slovenačkom.\n- Ako studiraš na engleskom, proveri ostale uslove. Redovne studije na slovenačkom isključuju pravo na ZIP.\n- Pravo nemaš ni ako već imaš potvrdu o položenom slovenačkom na osnovnom ili višem nivou ili si već iskoristio pravo na ZIP.",
                "type": "warning",
                "items": [
                  "Pravo nemaš ako si u Sloveniji završio neki nivo školovanja na slovenačkom ili si trenutno upisan u redovni obrazovni program koji se u Sloveniji izvodi na slovenačkom.",
                  "Ako studiraš na engleskom, proveri ostale uslove. Redovne studije na slovenačkom isključuju pravo na ZIP.",
                  "Pravo nemaš ni ako već imaš potvrdu o položenom slovenačkom na osnovnom ili višem nivou ili si već iskoristio pravo na ZIP."
                ]
              }
            ],
            "en": [
              {
                "title": "Who can apply?",
                "markdown": "- If you are a national of a country outside the EU, EEA and Switzerland, check whether you have one of the following statuses in Slovenia.\n- You have a permanent residence permit or a temporary residence permit issued for at least one year. Check the period the permit was issued for.\n- You hold a residence permit as the family member of a Slovenian or EU citizen. The one-year minimum permit validity does not apply in this case.\n- You have been granted temporary protection.",
                "type": "eligibility",
                "items": [
                  "If you are a national of a country outside the EU, EEA and Switzerland, check whether you have one of the following statuses in Slovenia.",
                  "You have a permanent residence permit or a temporary residence permit issued for at least one year. Check the period the permit was issued for.",
                  "You hold a residence permit as the family member of a Slovenian or EU citizen. The one-year minimum permit validity does not apply in this case.",
                  "You have been granted temporary protection."
                ]
              },
              {
                "title": "When are you ineligible?",
                "markdown": "- You are ineligible if you completed any level of education in Slovenian in Slovenia or are currently enrolled in a regular education programme taught in Slovenian in Slovenia.\n- If you study in English, check the other conditions. Regular studies taught in Slovenian rule out eligibility for ZIP.\n- You are also ineligible if you already hold a certificate for passing a Slovenian exam at basic level or higher, or have already used your entitlement to ZIP.",
                "type": "warning",
                "items": [
                  "You are ineligible if you completed any level of education in Slovenian in Slovenia or are currently enrolled in a regular education programme taught in Slovenian in Slovenia.",
                  "If you study in English, check the other conditions. Regular studies taught in Slovenian rule out eligibility for ZIP.",
                  "You are also ineligible if you already hold a certificate for passing a Slovenian exam at basic level or higher, or have already used your entitlement to ZIP."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kdo se lahko prijavi?",
                "markdown": "- Če si državljan države zunaj EU, EGP in Švice, preveri, ali imaš v Sloveniji enega od naslednjih statusov.\n- Imaš dovoljenje za stalno prebivanje ali dovoljenje za začasno prebivanje, izdano za najmanj eno leto. Upošteva se obdobje, za katero je bilo dovoljenje izdano.\n- Imaš dovoljenje za prebivanje kot družinski član slovenskega državljana ali državljana EU. V tem primeru dovoljenju ni treba veljati najmanj eno leto.\n- Imaš priznano začasno zaščito.",
                "type": "eligibility",
                "items": [
                  "Če si državljan države zunaj EU, EGP in Švice, preveri, ali imaš v Sloveniji enega od naslednjih statusov.",
                  "Imaš dovoljenje za stalno prebivanje ali dovoljenje za začasno prebivanje, izdano za najmanj eno leto. Upošteva se obdobje, za katero je bilo dovoljenje izdano.",
                  "Imaš dovoljenje za prebivanje kot družinski član slovenskega državljana ali državljana EU. V tem primeru dovoljenju ni treba veljati najmanj eno leto.",
                  "Imaš priznano začasno zaščito."
                ]
              },
              {
                "title": "Kdaj ne izpolnjuješ pogojev?",
                "markdown": "- Do programa nisi upravičen, če si v Sloveniji končal katerokoli stopnjo šolanja v slovenščini ali si trenutno vpisan v redni izobraževalni program, ki v Sloveniji poteka v slovenščini.\n- Če študiraš v angleščini, preveri še ostale pogoje. Redni študij v slovenščini izključuje pravico do programa ZIP.\n- Prav tako nisi upravičen, če že imaš potrdilo o opravljenem izpitu iz slovenščine na osnovni ali višji ravni ali si že izkoristil pravico do programa ZIP.",
                "type": "warning",
                "items": [
                  "Do programa nisi upravičen, če si v Sloveniji končal katerokoli stopnjo šolanja v slovenščini ali si trenutno vpisan v redni izobraževalni program, ki v Sloveniji poteka v slovenščini.",
                  "Če študiraš v angleščini, preveri še ostale pogoje. Redni študij v slovenščini izključuje pravico do programa ZIP.",
                  "Prav tako nisi upravičen, če že imaš potrdilo o opravljenem izpitu iz slovenščine na osnovni ali višji ravni ali si že izkoristil pravico do programa ZIP."
                ]
              }
            ]
          }
        },
        "en": "## Who can apply?\n\n- If you are a national of a country outside the EU, EEA and Switzerland, check whether you have one of the following statuses in Slovenia.\n- You have a permanent residence permit or a temporary residence permit issued for at least one year. Check the period the permit was issued for.\n- You hold a residence permit as the family member of a Slovenian or EU citizen. The one-year minimum permit validity does not apply in this case.\n- You have been granted temporary protection.\n\n## When are you ineligible?\n\n- You are ineligible if you completed any level of education in Slovenian in Slovenia or are currently enrolled in a regular education programme taught in Slovenian in Slovenia.\n- If you study in English, check the other conditions. Regular studies taught in Slovenian rule out eligibility for ZIP.\n- You are also ineligible if you already hold a certificate for passing a Slovenian exam at basic level or higher, or have already used your entitlement to ZIP.",
        "sl": "## Kdo se lahko prijavi?\n\n- Če si državljan države zunaj EU, EGP in Švice, preveri, ali imaš v Sloveniji enega od naslednjih statusov.\n- Imaš dovoljenje za stalno prebivanje ali dovoljenje za začasno prebivanje, izdano za najmanj eno leto. Upošteva se obdobje, za katero je bilo dovoljenje izdano.\n- Imaš dovoljenje za prebivanje kot družinski član slovenskega državljana ali državljana EU. V tem primeru dovoljenju ni treba veljati najmanj eno leto.\n- Imaš priznano začasno zaščito.\n\n## Kdaj ne izpolnjuješ pogojev?\n\n- Do programa nisi upravičen, če si v Sloveniji končal katerokoli stopnjo šolanja v slovenščini ali si trenutno vpisan v redni izobraževalni program, ki v Sloveniji poteka v slovenščini.\n- Če študiraš v angleščini, preveri še ostale pogoje. Redni študij v slovenščini izključuje pravico do programa ZIP.\n- Prav tako nisi upravičen, če že imaš potrdilo o opravljenem izpitu iz slovenščine na osnovni ali višji ravni ali si že izkoristil pravico do programa ZIP."
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "d11c61a7-9de6-507d-b2ff-c197eb17d416",
      "vrstni_red": 2,
      "naziv": {
        "sr": "Popuni obrazac za ZIP",
        "en": "Complete the ZIP application form",
        "sl": "Izpolni zahtevek za ZIP"
      },
      "opis": {
        "sr": "## Kako da popuniš obrazac?\n\n- Ime – upiši ime kako je navedeno u pasošu.\n- Priimek – upiši prezime kako je navedeno u pasošu.\n- Datum rojstva – upiši datum rođenja.\n- Kraj in država rojstva – upiši mesto i državu rođenja.\n- Naslov prebivališča – upiši adresu prebivališta u Sloveniji.\n- Vrsta osebnega dokumenta – upiši vrstu isprave, na primer potni list.\n- Zahtevek oddajam za – zaokruži tačku 1 za ZIP (enotni program) i prvi besplatan ispit. Tačka 2 je za poseban neformalni program na nivou preživljavanja.\n- Izjavljam – pročitaj izjavu o školovanju i prethodnom ispitu i proveri da li ispunjavaš uslove pre potpisivanja.\n- Kraj in datum – upiši mesto i datum potpisivanja.\n- Podpis vlagatelja/-ice – potpiši zahtev.",
        "_meta": {
          "slug": "fill-zip-form",
          "summary": {
            "sr": "Preuzmi Priloga 1, zaokruži tačku 1 i potpiši zahtev.",
            "en": "Download Priloga 1, circle option 1 and sign the application.",
            "sl": "Prenesi obrazec Priloga 1, obkroži točko 1 in podpiši zahtevek."
          },
          "required": true,
          "sources": [
            {
              "title": "PISRS – Zahtevek (Priloga 1)",
              "url": "https://pisrs.si/api/datoteke/integracije/358438243"
            },
            {
              "title": "Infotujci – Tečaj slovenskega jezika (ZIP)",
              "url": "https://infotujci.si/vsebina/drzavljani-izven-eu/slovenski-jezik/tecaj-slovenskega-jezika-zacetna-integracija-priseljencev-zip/"
            }
          ],
          "documents": [
            {
              "slug": "zip-application-form",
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
                "title": "Kako da popuniš obrazac?",
                "markdown": "- Ime – upiši ime kako je navedeno u pasošu.\n- Priimek – upiši prezime kako je navedeno u pasošu.\n- Datum rojstva – upiši datum rođenja.\n- Kraj in država rojstva – upiši mesto i državu rođenja.\n- Naslov prebivališča – upiši adresu prebivališta u Sloveniji.\n- Vrsta osebnega dokumenta – upiši vrstu isprave, na primer potni list.\n- Zahtevek oddajam za – zaokruži tačku 1 za ZIP (enotni program) i prvi besplatan ispit. Tačka 2 je za poseban neformalni program na nivou preživljavanja.\n- Izjavljam – pročitaj izjavu o školovanju i prethodnom ispitu i proveri da li ispunjavaš uslove pre potpisivanja.\n- Kraj in datum – upiši mesto i datum potpisivanja.\n- Podpis vlagatelja/-ice – potpiši zahtev.",
                "type": "actions",
                "items": [
                  "Ime – upiši ime kako je navedeno u pasošu.",
                  "Priimek – upiši prezime kako je navedeno u pasošu.",
                  "Datum rojstva – upiši datum rođenja.",
                  "Kraj in država rojstva – upiši mesto i državu rođenja.",
                  "Naslov prebivališča – upiši adresu prebivališta u Sloveniji.",
                  "Vrsta osebnega dokumenta – upiši vrstu isprave, na primer potni list.",
                  "Zahtevek oddajam za – zaokruži tačku 1 za ZIP (enotni program) i prvi besplatan ispit. Tačka 2 je za poseban neformalni program na nivou preživljavanja.",
                  "Izjavljam – pročitaj izjavu o školovanju i prethodnom ispitu i proveri da li ispunjavaš uslove pre potpisivanja.",
                  "Kraj in datum – upiši mesto i datum potpisivanja.",
                  "Podpis vlagatelja/-ice – potpiši zahtev."
                ]
              }
            ],
            "en": [
              {
                "title": "How do you fill in the form?",
                "markdown": "- Ime – enter your given name as it appears in your passport.\n- Priimek – enter your surname as it appears in your passport.\n- Datum rojstva – enter your date of birth.\n- Kraj in država rojstva – enter your place and country of birth.\n- Naslov prebivališča – enter your residential address in Slovenia.\n- Vrsta osebnega dokumenta – enter your document type, for example potni list for a passport.\n- Zahtevek oddajam za – circle option 1 for ZIP (enotni program) and the first free exam. Option 2 is for the separate informal course at survival level.\n- Izjavljam – read the declaration about schooling and previous exams, and check that you meet the conditions before signing.\n- Kraj in datum – enter the place and date of signing.\n- Podpis vlagatelja/-ice – sign the application.",
                "type": "actions",
                "items": [
                  "Ime – enter your given name as it appears in your passport.",
                  "Priimek – enter your surname as it appears in your passport.",
                  "Datum rojstva – enter your date of birth.",
                  "Kraj in država rojstva – enter your place and country of birth.",
                  "Naslov prebivališča – enter your residential address in Slovenia.",
                  "Vrsta osebnega dokumenta – enter your document type, for example potni list for a passport.",
                  "Zahtevek oddajam za – circle option 1 for ZIP (enotni program) and the first free exam. Option 2 is for the separate informal course at survival level.",
                  "Izjavljam – read the declaration about schooling and previous exams, and check that you meet the conditions before signing.",
                  "Kraj in datum – enter the place and date of signing.",
                  "Podpis vlagatelja/-ice – sign the application."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kako izpolniš obrazec?",
                "markdown": "- Ime – vpiši ime, kot je navedeno v potnem listu.\n- Priimek – vpiši priimek, kot je naveden v potnem listu.\n- Datum rojstva – vpiši datum rojstva.\n- Kraj in država rojstva – vpiši kraj in državo rojstva.\n- Naslov prebivališča – vpiši naslov prebivališča v Sloveniji.\n- Vrsta osebnega dokumenta – vpiši vrsto dokumenta, na primer potni list.\n- Zahtevek oddajam za – obkroži točko 1 za ZIP (enotni program) in prvi brezplačni preizkus. Točka 2 je namenjena neformalnemu programu na preživetveni ravni.\n- Izjavljam – preberi izjavo o šolanju in predhodnem izpitu ter pred podpisom preveri, ali izpolnjuješ pogoje.\n- Kraj in datum – vpiši kraj in datum podpisa.\n- Podpis vlagatelja/-ice – podpiši zahtevek.",
                "type": "actions",
                "items": [
                  "Ime – vpiši ime, kot je navedeno v potnem listu.",
                  "Priimek – vpiši priimek, kot je naveden v potnem listu.",
                  "Datum rojstva – vpiši datum rojstva.",
                  "Kraj in država rojstva – vpiši kraj in državo rojstva.",
                  "Naslov prebivališča – vpiši naslov prebivališča v Sloveniji.",
                  "Vrsta osebnega dokumenta – vpiši vrsto dokumenta, na primer potni list.",
                  "Zahtevek oddajam za – obkroži točko 1 za ZIP (enotni program) in prvi brezplačni preizkus. Točka 2 je namenjena neformalnemu programu na preživetveni ravni.",
                  "Izjavljam – preberi izjavo o šolanju in predhodnem izpitu ter pred podpisom preveri, ali izpolnjuješ pogoje.",
                  "Kraj in datum – vpiši kraj in datum podpisa.",
                  "Podpis vlagatelja/-ice – podpiši zahtevek."
                ]
              }
            ]
          }
        },
        "en": "## How do you fill in the form?\n\n- Ime – enter your given name as it appears in your passport.\n- Priimek – enter your surname as it appears in your passport.\n- Datum rojstva – enter your date of birth.\n- Kraj in država rojstva – enter your place and country of birth.\n- Naslov prebivališča – enter your residential address in Slovenia.\n- Vrsta osebnega dokumenta – enter your document type, for example potni list for a passport.\n- Zahtevek oddajam za – circle option 1 for ZIP (enotni program) and the first free exam. Option 2 is for the separate informal course at survival level.\n- Izjavljam – read the declaration about schooling and previous exams, and check that you meet the conditions before signing.\n- Kraj in datum – enter the place and date of signing.\n- Podpis vlagatelja/-ice – sign the application.",
        "sl": "## Kako izpolniš obrazec?\n\n- Ime – vpiši ime, kot je navedeno v potnem listu.\n- Priimek – vpiši priimek, kot je naveden v potnem listu.\n- Datum rojstva – vpiši datum rojstva.\n- Kraj in država rojstva – vpiši kraj in državo rojstva.\n- Naslov prebivališča – vpiši naslov prebivališča v Sloveniji.\n- Vrsta osebnega dokumenta – vpiši vrsto dokumenta, na primer potni list.\n- Zahtevek oddajam za – obkroži točko 1 za ZIP (enotni program) in prvi brezplačni preizkus. Točka 2 je namenjena neformalnemu programu na preživetveni ravni.\n- Izjavljam – preberi izjavo o šolanju in predhodnem izpitu ter pred podpisom preveri, ali izpolnjuješ pogoje.\n- Kraj in datum – vpiši kraj in datum podpisa.\n- Podpis vlagatelja/-ice – podpiši zahtevek."
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "7aed32db-733e-541b-9812-832de84550fb",
      "vrstni_red": 3,
      "naziv": {
        "sr": "Predaj zahtev, plati 22,60 € i preuzmi potvrdu",
        "en": "Submit the application, pay €22.60 and get your certificate",
        "sl": "Oddaj zahtevek, plačaj 22,60 € in prevzemi potrdilo"
      },
      "opis": {
        "sr": "## Kako predaješ zahtev?\n\n- Prema Infotujci, potpisan zahtev možeš predati bilo kojoj upravnoj enoti u Sloveniji lično, poštom ili mejlom. Na spisku upravnih enota pronađi adresu ili mejl izabrane enote.\n- Za ličnu predaju ponesi važeći pasoš za identifikaciju. Drži pri ruci dokument kojim možeš da proveriš svoj boravišni status ako enota zatraži podatke ili dopunu.\n\n## Koliko plaćaš?\n\n- Upravna taksa iznosi 22,60 € i plaća se pre izdavanja potvrde. Proveri način plaćanja kod enote kojoj predaješ zahtev.\n- Taksa je za potvrdu. Nastava i obavezni nastavni materijal su pokriveni programom.\n\n## Šta dobijaš?\n\n- Ako upravna enota utvrdi da ispunjavaš uslove, izdaje ti Potrdilo o izpolnjevanju pogojev. Sačuvaj potvrdu za upis i eventualni ispit.",
        "_meta": {
          "slug": "submit-zip-application",
          "summary": {
            "sr": "Pošalji potpisan zahtev upravnoj enoti. Za ličnu predaju ponesi važeći pasoš.",
            "en": "Submit the signed application to an administrative unit. Bring a valid passport if applying in person.",
            "sl": "Podpisani zahtevek pošlji upravni enoti. Za osebno oddajo prinesi veljaven potni list."
          },
          "required": true,
          "sources": [
            {
              "title": "Infotujci – Tečaj slovenskega jezika (ZIP)",
              "url": "https://infotujci.si/vsebina/drzavljani-izven-eu/slovenski-jezik/tecaj-slovenskega-jezika-zacetna-integracija-priseljencev-zip/"
            },
            {
              "title": "GOV.SI – Upravne enote",
              "url": "https://www.gov.si/drzavni-organi/upravne-enote/"
            },
            {
              "title": "Uradni list – Uredba o zagotavljanju pomoči pri vključevanju tujcev",
              "url": "https://www.uradni-list.si/glasilo-uradni-list-rs/vsebina/2024-01-0817"
            }
          ],
          "documents": [
            {
              "slug": "zip-application-form",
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
              "requirement": "conditional",
              "condition": {
                "sr": "Ako zahtev predaješ lično, ponesi važeći pasoš za identifikaciju.",
                "en": "Bring a valid passport for identification if you submit the application in person.",
                "sl": "Če zahtevek oddaš osebno, prinesi veljaven potni list za identifikacijo."
              }
            },
            {
              "slug": "zip-eligibility-certificate",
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
                "title": "Kako predaješ zahtev?",
                "markdown": "- Prema Infotujci, potpisan zahtev možeš predati bilo kojoj upravnoj enoti u Sloveniji lično, poštom ili mejlom. Na spisku upravnih enota pronađi adresu ili mejl izabrane enote.\n- Za ličnu predaju ponesi važeći pasoš za identifikaciju. Drži pri ruci dokument kojim možeš da proveriš svoj boravišni status ako enota zatraži podatke ili dopunu.",
                "type": "location",
                "items": [
                  "Prema Infotujci, potpisan zahtev možeš predati bilo kojoj upravnoj enoti u Sloveniji lično, poštom ili mejlom. Na spisku upravnih enota pronađi adresu ili mejl izabrane enote.",
                  "Za ličnu predaju ponesi važeći pasoš za identifikaciju. Drži pri ruci dokument kojim možeš da proveriš svoj boravišni status ako enota zatraži podatke ili dopunu."
                ]
              },
              {
                "title": "Koliko plaćaš?",
                "markdown": "- Upravna taksa iznosi 22,60 € i plaća se pre izdavanja potvrde. Proveri način plaćanja kod enote kojoj predaješ zahtev.\n- Taksa je za potvrdu. Nastava i obavezni nastavni materijal su pokriveni programom.",
                "type": "fees",
                "items": [
                  "Upravna taksa iznosi 22,60 € i plaća se pre izdavanja potvrde. Proveri način plaćanja kod enote kojoj predaješ zahtev.",
                  "Taksa je za potvrdu. Nastava i obavezni nastavni materijal su pokriveni programom."
                ]
              },
              {
                "title": "Šta dobijaš?",
                "markdown": "- Ako upravna enota utvrdi da ispunjavaš uslove, izdaje ti Potrdilo o izpolnjevanju pogojev. Sačuvaj potvrdu za upis i eventualni ispit.",
                "type": "result",
                "items": [
                  "Ako upravna enota utvrdi da ispunjavaš uslove, izdaje ti Potrdilo o izpolnjevanju pogojev. Sačuvaj potvrdu za upis i eventualni ispit."
                ]
              }
            ],
            "en": [
              {
                "title": "How do you submit the application?",
                "markdown": "- According to Infotujci, you can submit the signed application to any Slovenian administrative unit in person, by post or by email. Find the address or email of the unit you choose in the official directory.\n- Bring a valid passport for identification if applying in person. Keep the document showing your residence status handy in case the unit requests information or further evidence.",
                "type": "location",
                "items": [
                  "According to Infotujci, you can submit the signed application to any Slovenian administrative unit in person, by post or by email. Find the address or email of the unit you choose in the official directory.",
                  "Bring a valid passport for identification if applying in person. Keep the document showing your residence status handy in case the unit requests information or further evidence."
                ]
              },
              {
                "title": "What do you pay?",
                "markdown": "- The administrative fee is €22.60 and is payable before the certificate is issued. Check payment instructions with the unit handling your application.\n- The fee is for issuing the certificate. The programme covers tuition and required course materials.",
                "type": "fees",
                "items": [
                  "The administrative fee is €22.60 and is payable before the certificate is issued. Check payment instructions with the unit handling your application.",
                  "The fee is for issuing the certificate. The programme covers tuition and required course materials."
                ]
              },
              {
                "title": "What do you receive?",
                "markdown": "- If the administrative unit confirms you qualify, it issues the Potrdilo o izpolnjevanju pogojev. Keep it for enrolment and for the exam if you decide to take it.",
                "type": "result",
                "items": [
                  "If the administrative unit confirms you qualify, it issues the Potrdilo o izpolnjevanju pogojev. Keep it for enrolment and for the exam if you decide to take it."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kako oddaš zahtevek?",
                "markdown": "- Po navodilih portala Infotujci lahko podpisani zahtevek oddaš na kateri koli upravni enoti v Sloveniji osebno, po pošti ali po e-pošti. Na seznamu upravnih enot poišči naslov ali e-naslov izbrane enote.\n- Za osebno oddajo prinesi veljaven potni list za identifikacijo. Pripravi tudi dokument, s katerim lahko preveriš svoj status prebivanja, če upravna enota zahteva podatke ali dopolnitev.",
                "type": "location",
                "items": [
                  "Po navodilih portala Infotujci lahko podpisani zahtevek oddaš na kateri koli upravni enoti v Sloveniji osebno, po pošti ali po e-pošti. Na seznamu upravnih enot poišči naslov ali e-naslov izbrane enote.",
                  "Za osebno oddajo prinesi veljaven potni list za identifikacijo. Pripravi tudi dokument, s katerim lahko preveriš svoj status prebivanja, če upravna enota zahteva podatke ali dopolnitev."
                ]
              },
              {
                "title": "Koliko plačaš?",
                "markdown": "- Upravna taksa znaša 22,60 € in se plača pred izdajo potrdila. Način plačila preveri pri enoti, na kateri oddaš zahtevek.\n- Taksa je za potrdilo. Pouk in obvezno učno gradivo krije program.",
                "type": "fees",
                "items": [
                  "Upravna taksa znaša 22,60 € in se plača pred izdajo potrdila. Način plačila preveri pri enoti, na kateri oddaš zahtevek.",
                  "Taksa je za potrdilo. Pouk in obvezno učno gradivo krije program."
                ]
              },
              {
                "title": "Kaj dobiš?",
                "markdown": "- Če upravna enota ugotovi, da izpolnjuješ pogoje, ti izda Potrdilo o izpolnjevanju pogojev. Shrani ga za vpis in morebitni izpit.",
                "type": "result",
                "items": [
                  "Če upravna enota ugotovi, da izpolnjuješ pogoje, ti izda Potrdilo o izpolnjevanju pogojev. Shrani ga za vpis in morebitni izpit."
                ]
              }
            ]
          }
        },
        "en": "## How do you submit the application?\n\n- According to Infotujci, you can submit the signed application to any Slovenian administrative unit in person, by post or by email. Find the address or email of the unit you choose in the official directory.\n- Bring a valid passport for identification if applying in person. Keep the document showing your residence status handy in case the unit requests information or further evidence.\n\n## What do you pay?\n\n- The administrative fee is €22.60 and is payable before the certificate is issued. Check payment instructions with the unit handling your application.\n- The fee is for issuing the certificate. The programme covers tuition and required course materials.\n\n## What do you receive?\n\n- If the administrative unit confirms you qualify, it issues the Potrdilo o izpolnjevanju pogojev. Keep it for enrolment and for the exam if you decide to take it.",
        "sl": "## Kako oddaš zahtevek?\n\n- Po navodilih portala Infotujci lahko podpisani zahtevek oddaš na kateri koli upravni enoti v Sloveniji osebno, po pošti ali po e-pošti. Na seznamu upravnih enot poišči naslov ali e-naslov izbrane enote.\n- Za osebno oddajo prinesi veljaven potni list za identifikacijo. Pripravi tudi dokument, s katerim lahko preveriš svoj status prebivanja, če upravna enota zahteva podatke ali dopolnitev.\n\n## Koliko plačaš?\n\n- Upravna taksa znaša 22,60 € in se plača pred izdajo potrdila. Način plačila preveri pri enoti, na kateri oddaš zahtevek.\n- Taksa je za potrdilo. Pouk in obvezno učno gradivo krije program.\n\n## Kaj dobiš?\n\n- Če upravna enota ugotovi, da izpolnjuješ pogoje, ti izda Potrdilo o izpolnjevanju pogojev. Shrani ga za vpis in morebitni izpit."
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "b2265d30-fc14-5c6a-a6a0-af46cc1c4146",
      "vrstni_red": 4,
      "naziv": {
        "sr": "Pronađi izvođača i upiši se",
        "en": "Find a ZIP provider and enrol",
        "sl": "Poišči izvajalca in se vpiši"
      },
      "opis": {
        "sr": "## Kako da se upišeš?\n\n- Na mapi Infotujci izaberi filter Začetna integracija priseljencev (ZIP) i pronađi ovlašćenog izvođača u mestu koje ti odgovara.\n- Pitaj kada kreće sledeća grupa i ima li mesta. Predaj Potrdilo o izpolnjevanju pogojev, preuzmi Potrdilo o vpisu i dogovori početno testiranje.\n\n## Mejl za izvođača\n\n- Zameni ime u uglastim zagradama i pošalji poruku izabranom izvođaču.\n- Zadeva: Prijava na tečaj slovenščine ZIP\n- Spoštovani, želim se prijaviti na tečaj slovenščine v okviru programa Začetna integracija priseljencev (ZIP). Potrdilo upravne enote o izpolnjevanju pogojev že imam. Kdaj se začne naslednja skupina, ali imate še prosta mesta in kako se lahko prijavim na uvodno testiranje? Hvala in lep pozdrav, [ime in priimek]",
        "_meta": {
          "slug": "enrol-with-zip-provider",
          "summary": {
            "sr": "Na zvaničnoj mapi izaberi ZIP izvođača, predaj mu potvrdu i dogovori početno testiranje.",
            "en": "Choose a ZIP provider from the official map, hand over your certificate and arrange a placement test.",
            "sl": "Na uradnem zemljevidu izberi izvajalca, mu oddaj potrdilo in se dogovori za uvodno testiranje."
          },
          "required": true,
          "sources": [
            {
              "title": "Infotujci – Zemljevid izvajalcev programov",
              "url": "https://infotujci.si/brezplacni-tecaji-slovenskega-jezika/"
            },
            {
              "title": "Infotujci – Tečaj slovenskega jezika (ZIP)",
              "url": "https://infotujci.si/vsebina/drzavljani-izven-eu/slovenski-jezik/tecaj-slovenskega-jezika-zacetna-integracija-priseljencev-zip/"
            },
            {
              "title": "Uradni list – Uredba o zagotavljanju pomoči pri vključevanju tujcev",
              "url": "https://www.uradni-list.si/glasilo-uradni-list-rs/vsebina/2024-01-0817"
            }
          ],
          "documents": [
            {
              "slug": "zip-eligibility-certificate",
              "roles": [
                "potreban"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "zip-enrolment-confirmation",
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
                "title": "Kako da se upišeš?",
                "markdown": "- Na mapi Infotujci izaberi filter Začetna integracija priseljencev (ZIP) i pronađi ovlašćenog izvođača u mestu koje ti odgovara.\n- Pitaj kada kreće sledeća grupa i ima li mesta. Predaj Potrdilo o izpolnjevanju pogojev, preuzmi Potrdilo o vpisu i dogovori početno testiranje.",
                "type": "actions",
                "items": [
                  "Na mapi Infotujci izaberi filter Začetna integracija priseljencev (ZIP) i pronađi ovlašćenog izvođača u mestu koje ti odgovara.",
                  "Pitaj kada kreće sledeća grupa i ima li mesta. Predaj Potrdilo o izpolnjevanju pogojev, preuzmi Potrdilo o vpisu i dogovori početno testiranje."
                ]
              },
              {
                "title": "Mejl za izvođača",
                "markdown": "- Zameni ime u uglastim zagradama i pošalji poruku izabranom izvođaču.\n- Zadeva: Prijava na tečaj slovenščine ZIP\n- Spoštovani, želim se prijaviti na tečaj slovenščine v okviru programa Začetna integracija priseljencev (ZIP). Potrdilo upravne enote o izpolnjevanju pogojev že imam. Kdaj se začne naslednja skupina, ali imate še prosta mesta in kako se lahko prijavim na uvodno testiranje? Hvala in lep pozdrav, [ime in priimek]",
                "type": "actions",
                "items": [
                  "Zameni ime u uglastim zagradama i pošalji poruku izabranom izvođaču.",
                  "Zadeva: Prijava na tečaj slovenščine ZIP",
                  "Spoštovani, želim se prijaviti na tečaj slovenščine v okviru programa Začetna integracija priseljencev (ZIP). Potrdilo upravne enote o izpolnjevanju pogojev že imam. Kdaj se začne naslednja skupina, ali imate še prosta mesta in kako se lahko prijavim na uvodno testiranje? Hvala in lep pozdrav, [ime in priimek]"
                ]
              }
            ],
            "en": [
              {
                "title": "How do you enrol?",
                "markdown": "- On the Infotujci map, select the Začetna integracija priseljencev (ZIP) filter and find an authorised provider in a location that works for you.\n- Ask when the next group starts and whether there are places available. Submit your Potrdilo o izpolnjevanju pogojev, collect the Potrdilo o vpisu and arrange a placement test.",
                "type": "actions",
                "items": [
                  "On the Infotujci map, select the Začetna integracija priseljencev (ZIP) filter and find an authorised provider in a location that works for you.",
                  "Ask when the next group starts and whether there are places available. Submit your Potrdilo o izpolnjevanju pogojev, collect the Potrdilo o vpisu and arrange a placement test."
                ]
              },
              {
                "title": "Email to the provider",
                "markdown": "- Replace the name in square brackets and send the message to your chosen provider.\n- Zadeva: Prijava na tečaj slovenščine ZIP\n- Spoštovani, želim se prijaviti na tečaj slovenščine v okviru programa Začetna integracija priseljencev (ZIP). Potrdilo upravne enote o izpolnjevanju pogojev že imam. Kdaj se začne naslednja skupina, ali imate še prosta mesta in kako se lahko prijavim na uvodno testiranje? Hvala in lep pozdrav, [ime in priimek]",
                "type": "actions",
                "items": [
                  "Replace the name in square brackets and send the message to your chosen provider.",
                  "Zadeva: Prijava na tečaj slovenščine ZIP",
                  "Spoštovani, želim se prijaviti na tečaj slovenščine v okviru programa Začetna integracija priseljencev (ZIP). Potrdilo upravne enote o izpolnjevanju pogojev že imam. Kdaj se začne naslednja skupina, ali imate še prosta mesta in kako se lahko prijavim na uvodno testiranje? Hvala in lep pozdrav, [ime in priimek]"
                ]
              }
            ],
            "sl": [
              {
                "title": "Kako se vpišeš?",
                "markdown": "- Na zemljevidu portala Infotujci izberi filter Začetna integracija priseljencev (ZIP) in poišči pooblaščenega izvajalca v kraju, ki ti ustreza.\n- Vprašaj, kdaj začne naslednja skupina in ali so še prosta mesta. Oddaj Potrdilo o izpolnjevanju pogojev, prevzemi Potrdilo o vpisu in se dogovori za uvodno testiranje.",
                "type": "actions",
                "items": [
                  "Na zemljevidu portala Infotujci izberi filter Začetna integracija priseljencev (ZIP) in poišči pooblaščenega izvajalca v kraju, ki ti ustreza.",
                  "Vprašaj, kdaj začne naslednja skupina in ali so še prosta mesta. Oddaj Potrdilo o izpolnjevanju pogojev, prevzemi Potrdilo o vpisu in se dogovori za uvodno testiranje."
                ]
              },
              {
                "title": "E-pošta izvajalcu",
                "markdown": "- Zamenjaj ime v oglatih oklepajih in sporočilo pošlji izbranemu izvajalcu.\n- Zadeva: Prijava na tečaj slovenščine ZIP\n- Spoštovani, želim se prijaviti na tečaj slovenščine v okviru programa Začetna integracija priseljencev (ZIP). Potrdilo upravne enote o izpolnjevanju pogojev že imam. Kdaj se začne naslednja skupina, ali imate še prosta mesta in kako se lahko prijavim na uvodno testiranje? Hvala in lep pozdrav, [ime in priimek]",
                "type": "actions",
                "items": [
                  "Zamenjaj ime v oglatih oklepajih in sporočilo pošlji izbranemu izvajalcu.",
                  "Zadeva: Prijava na tečaj slovenščine ZIP",
                  "Spoštovani, želim se prijaviti na tečaj slovenščine v okviru programa Začetna integracija priseljencev (ZIP). Potrdilo upravne enote o izpolnjevanju pogojev že imam. Kdaj se začne naslednja skupina, ali imate še prosta mesta in kako se lahko prijavim na uvodno testiranje? Hvala in lep pozdrav, [ime in priimek]"
                ]
              }
            ]
          }
        },
        "en": "## How do you enrol?\n\n- On the Infotujci map, select the Začetna integracija priseljencev (ZIP) filter and find an authorised provider in a location that works for you.\n- Ask when the next group starts and whether there are places available. Submit your Potrdilo o izpolnjevanju pogojev, collect the Potrdilo o vpisu and arrange a placement test.\n\n## Email to the provider\n\n- Replace the name in square brackets and send the message to your chosen provider.\n- Zadeva: Prijava na tečaj slovenščine ZIP\n- Spoštovani, želim se prijaviti na tečaj slovenščine v okviru programa Začetna integracija priseljencev (ZIP). Potrdilo upravne enote o izpolnjevanju pogojev že imam. Kdaj se začne naslednja skupina, ali imate še prosta mesta in kako se lahko prijavim na uvodno testiranje? Hvala in lep pozdrav, [ime in priimek]",
        "sl": "## Kako se vpišeš?\n\n- Na zemljevidu portala Infotujci izberi filter Začetna integracija priseljencev (ZIP) in poišči pooblaščenega izvajalca v kraju, ki ti ustreza.\n- Vprašaj, kdaj začne naslednja skupina in ali so še prosta mesta. Oddaj Potrdilo o izpolnjevanju pogojev, prevzemi Potrdilo o vpisu in se dogovori za uvodno testiranje.\n\n## E-pošta izvajalcu\n\n- Zamenjaj ime v oglatih oklepajih in sporočilo pošlji izbranemu izvajalcu.\n- Zadeva: Prijava na tečaj slovenščine ZIP\n- Spoštovani, želim se prijaviti na tečaj slovenščine v okviru programa Začetna integracija priseljencev (ZIP). Potrdilo upravne enote o izpolnjevanju pogojev že imam. Kdaj se začne naslednja skupina, ali imate še prosta mesta in kako se lahko prijavim na uvodno testiranje? Hvala in lep pozdrav, [ime in priimek]"
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "2a256a2c-bdf5-535c-a793-16dcd1b01d68",
      "vrstni_red": 5,
      "naziv": {
        "sr": "Uradi početno testiranje i pohađaj kurs",
        "en": "Take the placement test and attend the course",
        "sl": "Opravi uvodno testiranje in obiskuj tečaj"
      },
      "opis": {
        "sr": "## Kako izgleda kurs?\n\n- Izvođač proverava tvoje znanje slovenačkog i raspoređuje te u grupu. Na testiranju reci ako ti posao, briga o deci ili druge obaveze utiču na raspoloživost.\n- Program obuhvata 180 školskih časova i obično traje oko šest meseci. Tačan raspored i datum početka dobijaš od izvođača.\n- Ako na internoj proveri ne dostigneš očekivane rezultate, možeš dobiti još 60 časova.\n\n## Kada počinje kurs?\n\n- Uredba propisuje da izvođač treba da te uključi u program u roku od dva meseca od dana kada je primio potvrdu upravne enote.\n\n## Šta plaćaš tokom kursa?\n\n- Sam pokrivaš prevoz i dodatni pribor ili materijal. Program pokriva nastavu i obavezni nastavni materijal.\n\n## Šta dobijaš posle kursa?\n\n- Izvođač izdaje Potrdilo o zaključeni udeležbi v enotnem programu. Sačuvaj ga ako planiraš da polažeš ispit.",
        "_meta": {
          "slug": "attend-zip-course",
          "summary": {
            "sr": "Na testiranju reci koji ti termini odgovaraju. Posle kursa sačuvaj potvrdu o završenom pohađanju.",
            "en": "Tell the provider when you are available at the placement test. Keep your completion certificate after the course.",
            "sl": "Na testiranju povej, kateri termini ti ustrezajo. Po tečaju shrani potrdilo o zaključeni udeležbi."
          },
          "required": true,
          "sources": [
            {
              "title": "Infotujci – Tečaj slovenskega jezika (ZIP)",
              "url": "https://infotujci.si/vsebina/drzavljani-izven-eu/slovenski-jezik/tecaj-slovenskega-jezika-zacetna-integracija-priseljencev-zip/"
            },
            {
              "title": "Uradni list – Uredba o zagotavljanju pomoči pri vključevanju tujcev",
              "url": "https://www.uradni-list.si/glasilo-uradni-list-rs/vsebina/2024-01-0817"
            }
          ],
          "documents": [
            {
              "slug": "zip-completion-certificate",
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
                "title": "Kako izgleda kurs?",
                "markdown": "- Izvođač proverava tvoje znanje slovenačkog i raspoređuje te u grupu. Na testiranju reci ako ti posao, briga o deci ili druge obaveze utiču na raspoloživost.\n- Program obuhvata 180 školskih časova i obično traje oko šest meseci. Tačan raspored i datum početka dobijaš od izvođača.\n- Ako na internoj proveri ne dostigneš očekivane rezultate, možeš dobiti još 60 časova.",
                "type": "actions",
                "items": [
                  "Izvođač proverava tvoje znanje slovenačkog i raspoređuje te u grupu. Na testiranju reci ako ti posao, briga o deci ili druge obaveze utiču na raspoloživost.",
                  "Program obuhvata 180 školskih časova i obično traje oko šest meseci. Tačan raspored i datum početka dobijaš od izvođača.",
                  "Ako na internoj proveri ne dostigneš očekivane rezultate, možeš dobiti još 60 časova."
                ]
              },
              {
                "title": "Kada počinje kurs?",
                "markdown": "- Uredba propisuje da izvođač treba da te uključi u program u roku od dva meseca od dana kada je primio potvrdu upravne enote.",
                "type": "deadline",
                "items": [
                  "Uredba propisuje da izvođač treba da te uključi u program u roku od dva meseca od dana kada je primio potvrdu upravne enote."
                ]
              },
              {
                "title": "Šta plaćaš tokom kursa?",
                "markdown": "- Sam pokrivaš prevoz i dodatni pribor ili materijal. Program pokriva nastavu i obavezni nastavni materijal.",
                "type": "fees",
                "items": [
                  "Sam pokrivaš prevoz i dodatni pribor ili materijal. Program pokriva nastavu i obavezni nastavni materijal."
                ]
              },
              {
                "title": "Šta dobijaš posle kursa?",
                "markdown": "- Izvođač izdaje Potrdilo o zaključeni udeležbi v enotnem programu. Sačuvaj ga ako planiraš da polažeš ispit.",
                "type": "result",
                "items": [
                  "Izvođač izdaje Potrdilo o zaključeni udeležbi v enotnem programu. Sačuvaj ga ako planiraš da polažeš ispit."
                ]
              }
            ],
            "en": [
              {
                "title": "What happens during the course?",
                "markdown": "- The provider assesses your Slovenian and assigns you to a group. At the placement test, say if work, childcare or other commitments affect your availability.\n- The programme includes 180 teaching hours and typically takes around six months. The provider will give you the schedule and start date.\n- If you fall short of the expected learning outcomes on the internal assessment, you can receive another 60 hours.",
                "type": "actions",
                "items": [
                  "The provider assesses your Slovenian and assigns you to a group. At the placement test, say if work, childcare or other commitments affect your availability.",
                  "The programme includes 180 teaching hours and typically takes around six months. The provider will give you the schedule and start date.",
                  "If you fall short of the expected learning outcomes on the internal assessment, you can receive another 60 hours."
                ]
              },
              {
                "title": "When does the course start?",
                "markdown": "- The regulation requires the provider to include you in the programme within two months of receiving the administrative unit''s certificate.",
                "type": "deadline",
                "items": [
                  "The regulation requires the provider to include you in the programme within two months of receiving the administrative unit''s certificate."
                ]
              },
              {
                "title": "What do you pay during the course?",
                "markdown": "- You cover travel and any extra learning supplies or materials. The programme covers tuition and required course materials.",
                "type": "fees",
                "items": [
                  "You cover travel and any extra learning supplies or materials. The programme covers tuition and required course materials."
                ]
              },
              {
                "title": "What do you receive after the course?",
                "markdown": "- The provider issues a Potrdilo o zaključeni udeležbi v enotnem programu. Keep it if you plan to take the exam.",
                "type": "result",
                "items": [
                  "The provider issues a Potrdilo o zaključeni udeležbi v enotnem programu. Keep it if you plan to take the exam."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kako poteka tečaj?",
                "markdown": "- Izvajalec preveri tvoje znanje slovenščine in te razporedi v skupino. Na testiranju povej, če delo, skrb za otroke ali druge obveznosti vplivajo na tvojo razpoložljivost.\n- Program obsega 180 pedagoških ur in običajno traja približno šest mesecev. Točen urnik in datum začetka sporoči izvajalec.\n- Če na internem preizkusu ne dosežeš pričakovanih učnih rezultatov, lahko dobiš še 60 ur.",
                "type": "actions",
                "items": [
                  "Izvajalec preveri tvoje znanje slovenščine in te razporedi v skupino. Na testiranju povej, če delo, skrb za otroke ali druge obveznosti vplivajo na tvojo razpoložljivost.",
                  "Program obsega 180 pedagoških ur in običajno traja približno šest mesecev. Točen urnik in datum začetka sporoči izvajalec.",
                  "Če na internem preizkusu ne dosežeš pričakovanih učnih rezultatov, lahko dobiš še 60 ur."
                ]
              },
              {
                "title": "Kdaj se začne tečaj?",
                "markdown": "- Po uredbi te mora izvajalec vključiti v program najpozneje v dveh mesecih od prejema potrdila upravne enote.",
                "type": "deadline",
                "items": [
                  "Po uredbi te mora izvajalec vključiti v program najpozneje v dveh mesecih od prejema potrdila upravne enote."
                ]
              },
              {
                "title": "Kaj plačaš med tečajem?",
                "markdown": "- Prevoz ter dodatne učne pripomočke ali dodatno gradivo plačaš sam. Pouk in obvezno učno gradivo krije program.",
                "type": "fees",
                "items": [
                  "Prevoz ter dodatne učne pripomočke ali dodatno gradivo plačaš sam. Pouk in obvezno učno gradivo krije program."
                ]
              },
              {
                "title": "Kaj dobiš po tečaju?",
                "markdown": "- Izvajalec izda Potrdilo o zaključeni udeležbi v enotnem programu. Shrani ga, če nameravaš opravljati izpit.",
                "type": "result",
                "items": [
                  "Izvajalec izda Potrdilo o zaključeni udeležbi v enotnem programu. Shrani ga, če nameravaš opravljati izpit."
                ]
              }
            ]
          }
        },
        "en": "## What happens during the course?\n\n- The provider assesses your Slovenian and assigns you to a group. At the placement test, say if work, childcare or other commitments affect your availability.\n- The programme includes 180 teaching hours and typically takes around six months. The provider will give you the schedule and start date.\n- If you fall short of the expected learning outcomes on the internal assessment, you can receive another 60 hours.\n\n## When does the course start?\n\n- The regulation requires the provider to include you in the programme within two months of receiving the administrative unit''s certificate.\n\n## What do you pay during the course?\n\n- You cover travel and any extra learning supplies or materials. The programme covers tuition and required course materials.\n\n## What do you receive after the course?\n\n- The provider issues a Potrdilo o zaključeni udeležbi v enotnem programu. Keep it if you plan to take the exam.",
        "sl": "## Kako poteka tečaj?\n\n- Izvajalec preveri tvoje znanje slovenščine in te razporedi v skupino. Na testiranju povej, če delo, skrb za otroke ali druge obveznosti vplivajo na tvojo razpoložljivost.\n- Program obsega 180 pedagoških ur in običajno traja približno šest mesecev. Točen urnik in datum začetka sporoči izvajalec.\n- Če na internem preizkusu ne dosežeš pričakovanih učnih rezultatov, lahko dobiš še 60 ur.\n\n## Kdaj se začne tečaj?\n\n- Po uredbi te mora izvajalec vključiti v program najpozneje v dveh mesecih od prejema potrdila upravne enote.\n\n## Kaj plačaš med tečajem?\n\n- Prevoz ter dodatne učne pripomočke ali dodatno gradivo plačaš sam. Pouk in obvezno učno gradivo krije program.\n\n## Kaj dobiš po tečaju?\n\n- Izvajalec izda Potrdilo o zaključeni udeležbi v enotnem programu. Shrani ga, če nameravaš opravljati izpit."
      },
      "ciljna_skupina": "NON_EU"
    },
    {
      "id": "cb650bbc-2611-520e-afca-61dea774b72a",
      "vrstni_red": 6,
      "naziv": {
        "sr": "Prijavi se za prvo besplatno polaganje",
        "en": "Register for your first free Slovenian exam",
        "sl": "Prijavi se na prvi brezplačni preizkus"
      },
      "opis": {
        "sr": "## Kako se prijavljuješ?\n\n- Izaberi nivo koji ti treba. Infotujci navodi A1 (vstopna raven), A2–B1 (osnovna raven), B2 (višja raven) i C1–C2 (raven odličnosti).\n- Proveri termine i prijavi se kod ovlašćenog izvođača koji nudi taj nivo. Ispit možeš polagati i kod drugog izvođača.\n- Za polaganje nakon ZIP-a predaj Potrdilo o izpolnjevanju pogojev iz upravne enote i Potrdilo o zaključeni udeležbi v enotnem programu od izvođača. Koristi potvrdu koju već imaš za ZIP.\n\n## Do kada polažeš?\n\n- Izađi na ispit u roku od godinu dana od izdavanja potvrde o završenom pohađanju ZIP-a. Rezerviši termin dovoljno rano da i sam ispit bude u tom roku.\n\n## Šta je pokriveno?\n\n- Prvo polaganje je besplatno. Ako ne položiš, sledeće polaganje plaćaš sam. Prevoz snosiš sam.\n\n## Šta dobijaš ako položiš?\n\n- Dobijaš javno važeće uverenje o položenom ispitu (spričevalo).",
        "_meta": {
          "slug": "take-first-slovenian-exam",
          "summary": {
            "sr": "Ako želiš zvanično uverenje o znanju, izaberi nivo i rezerviši termin kod ovlašćenog izvođača.",
            "en": "If you want an official language certificate, select your level and book with an authorised exam provider.",
            "sl": "Če želiš javno veljavno potrdilo o znanju, izberi raven in se prijavi pri pooblaščenem izvajalcu."
          },
          "required": false,
          "sources": [
            {
              "title": "Infotujci – Brezplačni preizkus znanja",
              "url": "https://infotujci.si/vsebina/drzavljani-izven-eu/slovenski-jezik/brezplacni-preizkus-znanja/"
            },
            {
              "title": "Center za slovenščino – Roki izpitov",
              "url": "https://centerslo.si/izpiti/roki-izpitov/"
            },
            {
              "title": "Uradni list – Uredba o zagotavljanju pomoči pri vključevanju tujcev",
              "url": "https://www.uradni-list.si/glasilo-uradni-list-rs/vsebina/2024-01-0817"
            }
          ],
          "documents": [
            {
              "slug": "zip-eligibility-certificate",
              "roles": [
                "potreban"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "zip-completion-certificate",
              "roles": [
                "potreban"
              ],
              "requirement": "required",
              "condition": null
            },
            {
              "slug": "slovenian-exam-certificate",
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
                "title": "Kako se prijavljuješ?",
                "markdown": "- Izaberi nivo koji ti treba. Infotujci navodi A1 (vstopna raven), A2–B1 (osnovna raven), B2 (višja raven) i C1–C2 (raven odličnosti).\n- Proveri termine i prijavi se kod ovlašćenog izvođača koji nudi taj nivo. Ispit možeš polagati i kod drugog izvođača.\n- Za polaganje nakon ZIP-a predaj Potrdilo o izpolnjevanju pogojev iz upravne enote i Potrdilo o zaključeni udeležbi v enotnem programu od izvođača. Koristi potvrdu koju već imaš za ZIP.",
                "type": "actions",
                "items": [
                  "Izaberi nivo koji ti treba. Infotujci navodi A1 (vstopna raven), A2–B1 (osnovna raven), B2 (višja raven) i C1–C2 (raven odličnosti).",
                  "Proveri termine i prijavi se kod ovlašćenog izvođača koji nudi taj nivo. Ispit možeš polagati i kod drugog izvođača.",
                  "Za polaganje nakon ZIP-a predaj Potrdilo o izpolnjevanju pogojev iz upravne enote i Potrdilo o zaključeni udeležbi v enotnem programu od izvođača. Koristi potvrdu koju već imaš za ZIP."
                ]
              },
              {
                "title": "Do kada polažeš?",
                "markdown": "- Izađi na ispit u roku od godinu dana od izdavanja potvrde o završenom pohađanju ZIP-a. Rezerviši termin dovoljno rano da i sam ispit bude u tom roku.",
                "type": "deadline",
                "items": [
                  "Izađi na ispit u roku od godinu dana od izdavanja potvrde o završenom pohađanju ZIP-a. Rezerviši termin dovoljno rano da i sam ispit bude u tom roku."
                ]
              },
              {
                "title": "Šta je pokriveno?",
                "markdown": "- Prvo polaganje je besplatno. Ako ne položiš, sledeće polaganje plaćaš sam. Prevoz snosiš sam.",
                "type": "fees",
                "items": [
                  "Prvo polaganje je besplatno. Ako ne položiš, sledeće polaganje plaćaš sam. Prevoz snosiš sam."
                ]
              },
              {
                "title": "Šta dobijaš ako položiš?",
                "markdown": "- Dobijaš javno važeće uverenje o položenom ispitu (spričevalo).",
                "type": "result",
                "items": [
                  "Dobijaš javno važeće uverenje o položenom ispitu (spričevalo)."
                ]
              }
            ],
            "en": [
              {
                "title": "How do you book?",
                "markdown": "- Choose the level you need. Infotujci lists A1 (vstopna raven), A2–B1 (osnovna raven), B2 (višja raven) and C1–C2 (raven odličnosti).\n- Check exam dates and book with an authorised provider offering that level. You can take the exam with a different provider.\n- For the exam after ZIP, submit the administrative unit''s Potrdilo o izpolnjevanju pogojev and the provider''s Potrdilo o zaključeni udeležbi v enotnem programu. Use the eligibility certificate you already have for ZIP.",
                "type": "actions",
                "items": [
                  "Choose the level you need. Infotujci lists A1 (vstopna raven), A2–B1 (osnovna raven), B2 (višja raven) and C1–C2 (raven odličnosti).",
                  "Check exam dates and book with an authorised provider offering that level. You can take the exam with a different provider.",
                  "For the exam after ZIP, submit the administrative unit''s Potrdilo o izpolnjevanju pogojev and the provider''s Potrdilo o zaključeni udeležbi v enotnem programu. Use the eligibility certificate you already have for ZIP."
                ]
              },
              {
                "title": "When must you take the exam?",
                "markdown": "- Sit the exam within one year of the date your ZIP completion certificate was issued. Book early enough for the exam itself to take place before the deadline.",
                "type": "deadline",
                "items": [
                  "Sit the exam within one year of the date your ZIP completion certificate was issued. Book early enough for the exam itself to take place before the deadline."
                ]
              },
              {
                "title": "What''s covered?",
                "markdown": "- The first exam attempt is free. If you do not pass, you pay for the next attempt. You cover your travel costs.",
                "type": "fees",
                "items": [
                  "The first exam attempt is free. If you do not pass, you pay for the next attempt. You cover your travel costs."
                ]
              },
              {
                "title": "What do you get if you pass?",
                "markdown": "- You receive an officially recognised exam certificate (spričevalo).",
                "type": "result",
                "items": [
                  "You receive an officially recognised exam certificate (spričevalo)."
                ]
              }
            ],
            "sl": [
              {
                "title": "Kako se prijaviš?",
                "markdown": "- Izberi raven, ki jo potrebuješ. Portal Infotujci navaja A1 (vstopna raven), A2–B1 (osnovna raven), B2 (višja raven) in C1–C2 (raven odličnosti).\n- Preveri termine in se prijavi pri pooblaščenem izvajalcu, ki izvaja preizkus na tej ravni. Izpit lahko opravljaš tudi pri drugem izvajalcu.\n- Po ZIP-u predloži Potrdilo o izpolnjevanju pogojev upravne enote in Potrdilo o zaključeni udeležbi v enotnem programu, ki ga izda izvajalec. Uporabi potrdilo, ki ga že imaš za ZIP.",
                "type": "actions",
                "items": [
                  "Izberi raven, ki jo potrebuješ. Portal Infotujci navaja A1 (vstopna raven), A2–B1 (osnovna raven), B2 (višja raven) in C1–C2 (raven odličnosti).",
                  "Preveri termine in se prijavi pri pooblaščenem izvajalcu, ki izvaja preizkus na tej ravni. Izpit lahko opravljaš tudi pri drugem izvajalcu.",
                  "Po ZIP-u predloži Potrdilo o izpolnjevanju pogojev upravne enote in Potrdilo o zaključeni udeležbi v enotnem programu, ki ga izda izvajalec. Uporabi potrdilo, ki ga že imaš za ZIP."
                ]
              },
              {
                "title": "Do kdaj moraš opravljati preizkus?",
                "markdown": "- Izpita se udeleži v enem letu od izdaje potrdila o zaključeni udeležbi v programu ZIP. Prijavi se dovolj zgodaj, da bo tudi izpit v tem roku.",
                "type": "deadline",
                "items": [
                  "Izpita se udeleži v enem letu od izdaje potrdila o zaključeni udeležbi v programu ZIP. Prijavi se dovolj zgodaj, da bo tudi izpit v tem roku."
                ]
              },
              {
                "title": "Kaj je krito?",
                "markdown": "- Prvi preizkus je brezplačen. Če ga ne opraviš, naslednjega plačaš sam. Stroške prevoza kriješ sam.",
                "type": "fees",
                "items": [
                  "Prvi preizkus je brezplačen. Če ga ne opraviš, naslednjega plačaš sam. Stroške prevoza kriješ sam."
                ]
              },
              {
                "title": "Kaj dobiš, če opraviš preizkus?",
                "markdown": "- Dobiš javno veljavno spričevalo o opravljenem izpitu.",
                "type": "result",
                "items": [
                  "Dobiš javno veljavno spričevalo o opravljenem izpitu."
                ]
              }
            ]
          }
        },
        "en": "## How do you book?\n\n- Choose the level you need. Infotujci lists A1 (vstopna raven), A2–B1 (osnovna raven), B2 (višja raven) and C1–C2 (raven odličnosti).\n- Check exam dates and book with an authorised provider offering that level. You can take the exam with a different provider.\n- For the exam after ZIP, submit the administrative unit''s Potrdilo o izpolnjevanju pogojev and the provider''s Potrdilo o zaključeni udeležbi v enotnem programu. Use the eligibility certificate you already have for ZIP.\n\n## When must you take the exam?\n\n- Sit the exam within one year of the date your ZIP completion certificate was issued. Book early enough for the exam itself to take place before the deadline.\n\n## What''s covered?\n\n- The first exam attempt is free. If you do not pass, you pay for the next attempt. You cover your travel costs.\n\n## What do you get if you pass?\n\n- You receive an officially recognised exam certificate (spričevalo).",
        "sl": "## Kako se prijaviš?\n\n- Izberi raven, ki jo potrebuješ. Portal Infotujci navaja A1 (vstopna raven), A2–B1 (osnovna raven), B2 (višja raven) in C1–C2 (raven odličnosti).\n- Preveri termine in se prijavi pri pooblaščenem izvajalcu, ki izvaja preizkus na tej ravni. Izpit lahko opravljaš tudi pri drugem izvajalcu.\n- Po ZIP-u predloži Potrdilo o izpolnjevanju pogojev upravne enote in Potrdilo o zaključeni udeležbi v enotnem programu, ki ga izda izvajalec. Uporabi potrdilo, ki ga že imaš za ZIP.\n\n## Do kdaj moraš opravljati preizkus?\n\n- Izpita se udeleži v enem letu od izdaje potrdila o zaključeni udeležbi v programu ZIP. Prijavi se dovolj zgodaj, da bo tudi izpit v tem roku.\n\n## Kaj je krito?\n\n- Prvi preizkus je brezplačen. Če ga ne opraviš, naslednjega plačaš sam. Stroške prevoza kriješ sam.\n\n## Kaj dobiš, če opraviš preizkus?\n\n- Dobiš javno veljavno spričevalo o opravljenem izpitu."
      },
      "ciljna_skupina": "NON_EU"
    }
  ],
  "institutions": [
    "upravna_enota"
  ]
}'::jsonb;
    process_id uuid;
    step record;
    doc record;
    doc_id uuid;
    link jsonb;
    document_ids jsonb := '{}';
    institution_ids jsonb;
    missing_institution text;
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

    -- An explicit list manages links only for this guide. Legacy manifests leave them as they are.
    if content ? 'institutions' then
        select coalesce(jsonb_object_agg(i.koda, i.id), '{}'::jsonb)
        into institution_ids
        from public.ustanove i
        where (content->'institutions') ? i.koda;

        select code into missing_institution
        from jsonb_array_elements_text(content->'institutions') as institutions(code)
        where not (institution_ids ? code)
        limit 1;
        if found then
            raise exception 'Unknown institution % in %. Use a code from public.ustanove.',
                missing_institution, content->>'koda';
        end if;

        delete from public.postopek_ustanove
        where postopek_id = process_id
          and not exists (
              select 1 from jsonb_each_text(institution_ids) as i(code, id)
              where i.id::uuid = ustanova_id
          );
        insert into public.postopek_ustanove (postopek_id, ustanova_id, vrstni_red)
        select process_id, (institution_ids->>code)::uuid, position::smallint
        from jsonb_array_elements_text(content->'institutions') with ordinality as institutions(code, position)
        on conflict (postopek_id, ustanova_id) do update set vrstni_red = excluded.vrstni_red;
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
