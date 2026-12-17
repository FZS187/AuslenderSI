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
        "sr": "Preuzmi slovenački obrazac i označi IZDAJO."
      },
      "podroben_opis": {
        "sr": "Popuni rubrike koje važe za prvu dozvolu prema objašnjenju u ovom koraku.",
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
        "sr": "Potrdilo iz kazenske evidence matične države prilažeš uz prvi zahtev."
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
        insert into public.koraki as k (id, postopek_id, naziv, opis, vrstni_red, ciljna_skupina)
        values (step.id, process_id, step.naziv, step.opis, step.vrstni_red, step.ciljna_skupina)
        on conflict (id) do update
            set naziv = k.naziv || excluded.naziv, opis = k.opis || excluded.opis,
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
        "sr": "## Šta treba da uradiš?\n\n- Preuzmi DR-02 iz checkliste i popuni ga čitljivo, velikim štampanim slovima.\n- Upiši lične podatke, stalnu adresu i podatke o poreskoj rezidentnosti.\n- Ako nemaš prijavljeno prebivalište u Sloveniji, navedi razlog u rubrici Razlog vpisa.\n- Potpiši obrazac i pripremi pasoš ili ličnu kartu i dokaze za podatke koje prijavljuješ.\n\n## Na šta da obratiš pažnju?\n\n- Pri prvom upisu ostavi polje Davčna številka prazno.\n- Ako zahtev predaje punomoćnik, pripremi i punomoćje.",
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
                "sr": "Ako za identifikaciju koristiš ličnu kartu, dovoljna je lična karta. Ponesi original za ličnu predaju ili pripremi kopiju za poštu ili punomoćnika."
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
                "markdown": "- Preuzmi DR-02 iz checkliste i popuni ga čitljivo, velikim štampanim slovima.\n- Upiši lične podatke, stalnu adresu i podatke o poreskoj rezidentnosti.\n- Ako nemaš prijavljeno prebivalište u Sloveniji, navedi razlog u rubrici Razlog vpisa.\n- Potpiši obrazac i pripremi pasoš ili ličnu kartu i dokaze za podatke koje prijavljuješ.",
                "type": "actions",
                "items": [
                  "Preuzmi DR-02 iz checkliste i popuni ga čitljivo, velikim štampanim slovima.",
                  "Upiši lične podatke, stalnu adresu i podatke o poreskoj rezidentnosti.",
                  "Ako nemaš prijavljeno prebivalište u Sloveniji, navedi razlog u rubrici Razlog vpisa.",
                  "Potpiši obrazac i pripremi pasoš ili ličnu kartu i dokaze za podatke koje prijavljuješ."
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
        "sr": "## Kako predaješ DR-02?\n\n- Lično: ponesi potpisan DR-02, original pasoša ili lične karte i priloge.\n- Poštom: pošalji potpisan DR-02, kopiju identifikacione isprave i priloge.\n- Preko punomoćnika: daj mu DR-02, punomoćje, kopiju svoje isprave i priloge.\n\n## Gde predaješ zahtev?\n\n- Izaberi finansijsku ispostavu FURS-a, osim Generalni finančni urad i Posebni finančni urad.\n\n## Koliko košta?\n\n- Za prijavu se ne plaća upravna taksa.",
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
                "markdown": "- Lično: ponesi potpisan DR-02, original pasoša ili lične karte i priloge.\n- Poštom: pošalji potpisan DR-02, kopiju identifikacione isprave i priloge.\n- Preko punomoćnika: daj mu DR-02, punomoćje, kopiju svoje isprave i priloge.",
                "type": "actions",
                "items": [
                  "Lično: ponesi potpisan DR-02, original pasoša ili lične karte i priloge.",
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
        insert into public.koraki as k (id, postopek_id, naziv, opis, vrstni_red, ciljna_skupina)
        values (step.id, process_id, step.naziv, step.opis, step.vrstni_red, step.ciljna_skupina)
        on conflict (id) do update
            set naziv = k.naziv || excluded.naziv, opis = k.opis || excluded.opis,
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
