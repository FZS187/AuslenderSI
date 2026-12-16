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
        "sr": "Priloži pasoš ili njegovu overenu kopiju."
      },
      "podroben_opis": {
        "sr": "Po opštem pravilu iz člana 33, pasoš mora da važi najmanje tri meseca duže od planiranog boravka. Ako ti treba novi pasoš, obrati se nadležnom organu svoje države.",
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
        "sr": "## Šta treba da uradiš?\n\nPopuni obrazac 11/1 za **izdavanje** prve dozvole za privremeni boravak radi studiranja (dovoljenje za začasno prebivanje zaradi študija). Pripremi priloge, predaj zahtev i prati uputstvo nadležnog organa za davanje biometrijskih podataka.\n\n## Kome je ovaj korak namenjen?\n\nOvde je opisan prvi zahtev po članu 44 Zakona o strancima (ZTuj-2) za državljane trećih zemalja izvan EU i EGP koji su primljeni na odgovarajući program u Sloveniji. Korak obuhvata i razmenu ili osposobljavanje kada program i ustanova ispunjavaju uslove iz člana 44. Ako imaš švajcarsko državljanstvo ili dolaziš na studentsku mobilnost s dozvolom druge članice EU, proveri da li za tebe važi poseban režim.\n\nZa izdavanje dozvole moraš dokazati svrhu boravka i ispuniti opšte uslove, uključujući važeću putnu ispravu, odgovarajuće zdravstveno osiguranje i dovoljna sredstva za izdržavanje. Organ proverava i da li postoje zakonski razlozi za odbijanje.\n\n## Šta ti je potrebno?\n\nPogledaj listu dokumenata uz ovaj korak. Pored obaveznih priloga, postoje različiti načini da dokažeš finansiranje. Organ može tražiti dodatne dokaze u pojedinačnom slučaju. Ako navedeš da si obavezno zdravstveno osiguran u Sloveniji, upravna enota proverava taj podatak službenim putem. Ona pribavlja i podatke iz odgovarajućih slovenačkih evidencija, dok potvrdu iz kaznene evidencije matične države prilažeš ti.\n\n## Gde možeš dobiti potrebne dokumente?\n\nPreuzmi zvanični obrazac iz liste dokumenata. Dokaz o prijemu ili upisu prvo zatraži od ustanove koja vodi tvoj program. Uz svaki prilog u listi je naveden izdavalac kome možeš da se obratiš.\n\n## Kako se popunjava obrazac?\n\n### 1. Označi vrstu zahteva i dodaj fotografiju\n\nOznači **IZDAJO**. U prostor za fotografiju stavi fotografiju prema uputstvu organa ili upiši elektronski referentni broj u **Ref. št.**. U zaglavlju **organ, pristojen za sprejem prošnje** navodi se organ koji prima zahtev.\n\n### 2. Upiši lične podatke i adrese\n\n- **1. EMŠO, če je določena** – tvoj slovenački matični broj, ako ti je već dodeljen.\n- **2. Priimek in ime** – prezime pa ime, onako kako pišu u pasošu.\n- **3. Priimek pred sklenitvijo zakonske zveze** – prezime pre sklapanja braka, ako se podatak odnosi na tebe.\n- **4. Spol** – pol.\n- **5. Državljanstvo** – država čije državljanstvo imaš.\n- **6. Rojstni datum (dan, mesec, leto)** – datum rođenja, redom dan, mesec i godina.\n- **7. Rojstni kraj (država, kraj)** – država i mesto rođenja.\n- **8. Zakonski stan** – bračni status.\n- **9. Poklic** – zanimanje.\n- **10. Zadnje stalno oziroma začasno prebivališče v tujini ali v Republiki Sloveniji** – poslednja stalna ili privremena adresa u inostranstvu ili Sloveniji. Navedi državu, mesto, ulicu i broj.\n- **11. Nameravani kraj prebivanja v Republiki Sloveniji oziroma sedanje začasno prebivališče v Republiki Sloveniji** – za prvi zahtev upiši mesto, ulicu i broj adrese na kojoj nameravaš da boraviš u Sloveniji.\n- **12. Naslov, na katerega naj se vlagatelju vročajo pošiljke** – prema fusnoti obrasca, ovo se popunjava kod produženja.\n\n### 3. Upiši svrhu boravka i podatke iz priloga\n\n- **13. Datum vstopa na območje Republike Slovenije** – upiši datum ulaska ako si već ušao. Ako zahtev podnosiš pre ulaska, proveri kod organa kako da postupiš s ovom rubrikom.\n- **14. Razlog ali namen prebivanja v Republiki Sloveniji** – navedi svrhu boravka, na primer študij, u skladu s priloženim dokazom.\n- **15. Imetnik vizuma za dolgoročno bivanje** i ostali statusi ispod te rubrike – prema fusnoti, popunjava se u navedenim situacijama. To obuhvata slovenačku vizu za dugoročni boravak, prethodnu plavu kartu EU, prethodnu ICT dozvolu, prethodnu dozvolu radi istraživanja ili studiranja, status člana porodice bivšeg imaoca istraživačke dozvole i prestanak međunarodne ili privremene zaštite. Označi **DA** ili **NE** prema svom statusu.\n- **16. Država članica EU, v kateri je izdano dovoljenje za prebivanje zaradi študija in veljavnost dovoljenja (do)** – ako imaš studentsku boravišnu dozvolu druge članice EU, upiši državu i datum isteka dozvole.\n- **17. Način zagotovitve (viri) sredstev za preživljanje** – navedi izvor sredstava koji možeš da potkrepiš prilogom.\n- **18. Podatek o zdravstvenem zavarovanju** – navedi podatke o osiguranju. Ako si obavezno osiguran u Sloveniji, navedi tu činjenicu.\n- **19. Vrsta in številka potnega lista oziroma druge listine, datum in kraj izdaje ter njena veljavnost** – prepiši vrstu i broj isprave, mesto i datum izdavanja i datum do kog važi.\n- **20. Način osebne vročitve dovoljenja za začasno prebivanje** – prema fusnoti, popunjava se kod produženja ili izdavanja naredne dozvole. Za prvi zahtev prati uputstvo organa o ličnom preuzimanju.\n\n### 4. Datiraj i potpiši zahtev\n\nU **21. Datum vložitve prošnje** upiši datum predaje, a u **22. Podpis vlagatelja** podnosilac se potpisuje. Rubrike pod **IZPOLNI URADNA OSEBA** ostavi službeniku. Službenik popunjava i evidenciju o uzimanju otisaka ili nemogućnosti njihovog uzimanja na trećoj strani.\n\n## Gde se predaje zahtev?\n\n- Ako zakonito boraviš u Sloveniji, Infotujci navodi da zahtev možeš predati u bilo kojoj upravnoj jedinici (upravna enota). U zvaničnom imeniku proveri kontakt, termin i mesto prijema.\n- Ako podnosiš zahtev iz inostranstva, obrati se nadležnom slovenačkom diplomatskom predstavništvu ili konzulatu. U imeniku predstavništava pronađi kontakt koji pokriva tvoju zemlju i proveri prijem zahteva.\n- Obrazovna ustanova može podneti zahtev u tvoje ime. Proveri s ustanovom da li to radi i s organom gde i kada daješ biometrijske podatke.\n\n## Rokovi i troškovi\n\nAko predaješ zahtev u Sloveniji po članu 44 stav 6 ZTuj-2, predaj ga **pre isteka dozvoljenog boravka**. Ako podnosiš iz inostranstva, opšte pravilo je da prvu dozvolu pribaviš pre ulaska u Sloveniju, uz zakonske izuzetke.\n\nTaksna tarifa navodi **50 EUR** za izdavanje dozvole za privremeni boravak kod nadležnog organa u Sloveniji (stavka 15) i **102 EUR** kao konzularnu taksu za prvu dozvolu (stavka 61). Ukupan iznos za svoj slučaj i način plaćanja proveri kod organa koji prima zahtev.\n\n## Na šta treba da obratiš pažnju?\n\n- Proveri da si označio **IZDAJO** i da si u polje 11 uneo planiranu adresu u Sloveniji.\n- Proveri da se podaci iz pasoša, rubrike o osiguranju i navedeni izvor izdržavanja slažu sa prilozima.\n- Ako ti ističe dozvoljeni boravak, proveri kod organa da li po tvom osnovu predaje imaš pravo na potvrdu koja omogućava boravak dok se odlučuje o zahtevu.\n\n## Šta dobijaš završetkom ovog koraka?\n\nPredajom zahteva pokrećeš postupak. Zahtevi za boravak radi studiranja razmatraju se prioritetno. Ako si zahtev predao na vreme u Sloveniji i ispunjavaš uslove iz člana 44 stav 6, organ izdaje potvrdu koja omogućava boravak radi studiranja do konačne odluke o zahtevu. Ako odobri zahtev, organ će te uputiti gde da lično preuzmeš boravišnu karticu.",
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
                "markdown": "Popuni obrazac 11/1 za **izdavanje** prve dozvole za privremeni boravak radi studiranja (dovoljenje za začasno prebivanje zaradi študija). Pripremi priloge, predaj zahtev i prati uputstvo nadležnog organa za davanje biometrijskih podataka."
              },
              {
                "title": "Kome je ovaj korak namenjen?",
                "markdown": "Ovde je opisan prvi zahtev po članu 44 Zakona o strancima (ZTuj-2) za državljane trećih zemalja izvan EU i EGP koji su primljeni na odgovarajući program u Sloveniji. Korak obuhvata i razmenu ili osposobljavanje kada program i ustanova ispunjavaju uslove iz člana 44. Ako imaš švajcarsko državljanstvo ili dolaziš na studentsku mobilnost s dozvolom druge članice EU, proveri da li za tebe važi poseban režim.\n\nZa izdavanje dozvole moraš dokazati svrhu boravka i ispuniti opšte uslove, uključujući važeću putnu ispravu, odgovarajuće zdravstveno osiguranje i dovoljna sredstva za izdržavanje. Organ proverava i da li postoje zakonski razlozi za odbijanje."
              },
              {
                "title": "Šta ti je potrebno?",
                "markdown": "Pogledaj listu dokumenata uz ovaj korak. Pored obaveznih priloga, postoje različiti načini da dokažeš finansiranje. Organ može tražiti dodatne dokaze u pojedinačnom slučaju. Ako navedeš da si obavezno zdravstveno osiguran u Sloveniji, upravna enota proverava taj podatak službenim putem. Ona pribavlja i podatke iz odgovarajućih slovenačkih evidencija, dok potvrdu iz kaznene evidencije matične države prilažeš ti."
              },
              {
                "title": "Gde možeš dobiti potrebne dokumente?",
                "markdown": "Preuzmi zvanični obrazac iz liste dokumenata. Dokaz o prijemu ili upisu prvo zatraži od ustanove koja vodi tvoj program. Uz svaki prilog u listi je naveden izdavalac kome možeš da se obratiš."
              },
              {
                "title": "Kako se popunjava obrazac?",
                "markdown": "### 1. Označi vrstu zahteva i dodaj fotografiju\n\nOznači **IZDAJO**. U prostor za fotografiju stavi fotografiju prema uputstvu organa ili upiši elektronski referentni broj u **Ref. št.**. U zaglavlju **organ, pristojen za sprejem prošnje** navodi se organ koji prima zahtev.\n\n### 2. Upiši lične podatke i adrese\n\n- **1. EMŠO, če je določena** – tvoj slovenački matični broj, ako ti je već dodeljen.\n- **2. Priimek in ime** – prezime pa ime, onako kako pišu u pasošu.\n- **3. Priimek pred sklenitvijo zakonske zveze** – prezime pre sklapanja braka, ako se podatak odnosi na tebe.\n- **4. Spol** – pol.\n- **5. Državljanstvo** – država čije državljanstvo imaš.\n- **6. Rojstni datum (dan, mesec, leto)** – datum rođenja, redom dan, mesec i godina.\n- **7. Rojstni kraj (država, kraj)** – država i mesto rođenja.\n- **8. Zakonski stan** – bračni status.\n- **9. Poklic** – zanimanje.\n- **10. Zadnje stalno oziroma začasno prebivališče v tujini ali v Republiki Sloveniji** – poslednja stalna ili privremena adresa u inostranstvu ili Sloveniji. Navedi državu, mesto, ulicu i broj.\n- **11. Nameravani kraj prebivanja v Republiki Sloveniji oziroma sedanje začasno prebivališče v Republiki Sloveniji** – za prvi zahtev upiši mesto, ulicu i broj adrese na kojoj nameravaš da boraviš u Sloveniji.\n- **12. Naslov, na katerega naj se vlagatelju vročajo pošiljke** – prema fusnoti obrasca, ovo se popunjava kod produženja.\n\n### 3. Upiši svrhu boravka i podatke iz priloga\n\n- **13. Datum vstopa na območje Republike Slovenije** – upiši datum ulaska ako si već ušao. Ako zahtev podnosiš pre ulaska, proveri kod organa kako da postupiš s ovom rubrikom.\n- **14. Razlog ali namen prebivanja v Republiki Sloveniji** – navedi svrhu boravka, na primer študij, u skladu s priloženim dokazom.\n- **15. Imetnik vizuma za dolgoročno bivanje** i ostali statusi ispod te rubrike – prema fusnoti, popunjava se u navedenim situacijama. To obuhvata slovenačku vizu za dugoročni boravak, prethodnu plavu kartu EU, prethodnu ICT dozvolu, prethodnu dozvolu radi istraživanja ili studiranja, status člana porodice bivšeg imaoca istraživačke dozvole i prestanak međunarodne ili privremene zaštite. Označi **DA** ili **NE** prema svom statusu.\n- **16. Država članica EU, v kateri je izdano dovoljenje za prebivanje zaradi študija in veljavnost dovoljenja (do)** – ako imaš studentsku boravišnu dozvolu druge članice EU, upiši državu i datum isteka dozvole.\n- **17. Način zagotovitve (viri) sredstev za preživljanje** – navedi izvor sredstava koji možeš da potkrepiš prilogom.\n- **18. Podatek o zdravstvenem zavarovanju** – navedi podatke o osiguranju. Ako si obavezno osiguran u Sloveniji, navedi tu činjenicu.\n- **19. Vrsta in številka potnega lista oziroma druge listine, datum in kraj izdaje ter njena veljavnost** – prepiši vrstu i broj isprave, mesto i datum izdavanja i datum do kog važi.\n- **20. Način osebne vročitve dovoljenja za začasno prebivanje** – prema fusnoti, popunjava se kod produženja ili izdavanja naredne dozvole. Za prvi zahtev prati uputstvo organa o ličnom preuzimanju.\n\n### 4. Datiraj i potpiši zahtev\n\nU **21. Datum vložitve prošnje** upiši datum predaje, a u **22. Podpis vlagatelja** podnosilac se potpisuje. Rubrike pod **IZPOLNI URADNA OSEBA** ostavi službeniku. Službenik popunjava i evidenciju o uzimanju otisaka ili nemogućnosti njihovog uzimanja na trećoj strani."
              },
              {
                "title": "Gde se predaje zahtev?",
                "markdown": "- Ako zakonito boraviš u Sloveniji, Infotujci navodi da zahtev možeš predati u bilo kojoj upravnoj jedinici (upravna enota). U zvaničnom imeniku proveri kontakt, termin i mesto prijema.\n- Ako podnosiš zahtev iz inostranstva, obrati se nadležnom slovenačkom diplomatskom predstavništvu ili konzulatu. U imeniku predstavništava pronađi kontakt koji pokriva tvoju zemlju i proveri prijem zahteva.\n- Obrazovna ustanova može podneti zahtev u tvoje ime. Proveri s ustanovom da li to radi i s organom gde i kada daješ biometrijske podatke."
              },
              {
                "title": "Rokovi i troškovi",
                "markdown": "Ako predaješ zahtev u Sloveniji po članu 44 stav 6 ZTuj-2, predaj ga **pre isteka dozvoljenog boravka**. Ako podnosiš iz inostranstva, opšte pravilo je da prvu dozvolu pribaviš pre ulaska u Sloveniju, uz zakonske izuzetke.\n\nTaksna tarifa navodi **50 EUR** za izdavanje dozvole za privremeni boravak kod nadležnog organa u Sloveniji (stavka 15) i **102 EUR** kao konzularnu taksu za prvu dozvolu (stavka 61). Ukupan iznos za svoj slučaj i način plaćanja proveri kod organa koji prima zahtev."
              },
              {
                "title": "Na šta treba da obratiš pažnju?",
                "markdown": "- Proveri da si označio **IZDAJO** i da si u polje 11 uneo planiranu adresu u Sloveniji.\n- Proveri da se podaci iz pasoša, rubrike o osiguranju i navedeni izvor izdržavanja slažu sa prilozima.\n- Ako ti ističe dozvoljeni boravak, proveri kod organa da li po tvom osnovu predaje imaš pravo na potvrdu koja omogućava boravak dok se odlučuje o zahtevu."
              },
              {
                "title": "Šta dobijaš završetkom ovog koraka?",
                "markdown": "Predajom zahteva pokrećeš postupak. Zahtevi za boravak radi studiranja razmatraju se prioritetno. Ako si zahtev predao na vreme u Sloveniji i ispunjavaš uslove iz člana 44 stav 6, organ izdaje potvrdu koja omogućava boravak radi studiranja do konačne odluke o zahtevu. Ako odobri zahtev, organ će te uputiti gde da lično preuzmeš boravišnu karticu."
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
        "sr": "## Šta treba da uradiš?\n\nPrati uputstvo organa o davanju otisaka prstiju i fotografiji. Otisci se obično uzimaju prilikom predaje zahteva, pa biometriju i predaju možeš obaviti tokom iste posete. Ako zahtev u tvoje ime predaje obrazovna ustanova, proveri kada i gde treba da dođeš radi biometrije.\n\n## Gde se daju biometrijski podaci?\n\nOtiske daješ na upravnoj jedinici u Sloveniji ili u slovenačkom diplomatskom predstavništvu odnosno konzulatu u inostranstvu, prema mestu predaje i uputstvu organa. Ako organ već ima tvoje otiske u odgovarajućoj evidenciji ili ih ne može uzeti, službenik određuje kako se postupa u tvom slučaju.\n\nFotografija ili njen elektronski referentni broj pripadaju dokumentaciji iz prvog koraka.",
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
                "markdown": "Prati uputstvo organa o davanju otisaka prstiju i fotografiji. Otisci se obično uzimaju prilikom predaje zahteva, pa biometriju i predaju možeš obaviti tokom iste posete. Ako zahtev u tvoje ime predaje obrazovna ustanova, proveri kada i gde treba da dođeš radi biometrije."
              },
              {
                "title": "Gde se daju biometrijski podaci?",
                "markdown": "Otiske daješ na upravnoj jedinici u Sloveniji ili u slovenačkom diplomatskom predstavništvu odnosno konzulatu u inostranstvu, prema mestu predaje i uputstvu organa. Ako organ već ima tvoje otiske u odgovarajućoj evidenciji ili ih ne može uzeti, službenik određuje kako se postupa u tvom slučaju.\n\nFotografija ili njen elektronski referentni broj pripadaju dokumentaciji iz prvog koraka."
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
        "sr": "## Šta radi upravna jedinica?\n\nUpravna jedinica (upravna enota) proverava obrazac, priloge i uslove za dozvolu. Zahtevi za boravak radi studiranja razmatraju se prioritetno. Ako si naveo da si obavezno zdravstveno osiguran u Sloveniji, upravna jedinica proverava taj podatak službenim putem.\n\n## Šta ti treba da uradiš?\n\nPrati obaveštenja o zahtevu. Ako dobiješ poziv za dopunu, dostavi konkretan dokaz koji je naveden u pozivu, u roku i na način koji je organ odredio.",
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
                "title": "Šta radi upravna jedinica?",
                "markdown": "Upravna jedinica (upravna enota) proverava obrazac, priloge i uslove za dozvolu. Zahtevi za boravak radi studiranja razmatraju se prioritetno. Ako si naveo da si obavezno zdravstveno osiguran u Sloveniji, upravna jedinica proverava taj podatak službenim putem."
              },
              {
                "title": "Šta ti treba da uradiš?",
                "markdown": "Prati obaveštenja o zahtevu. Ako dobiješ poziv za dopunu, dostavi konkretan dokaz koji je naveden u pozivu, u roku i na način koji je organ odredio."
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
        "sr": "## Šta se dešava u ovom koraku?\n\nNadležni organ odlučuje o zahtevu na osnovu provere uslova i priloženih dokaza. Prati zvanična obaveštenja organa.\n\nAko je zahtev odobren, organ će ti dati uputstvo za lično preuzimanje dozvole. Ako dobiješ odluku kojom zahtev nije odobren, pročitaj obrazloženje i pouku o pravnom sredstvu u dostavljenoj odluci.",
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
                "title": "Šta se dešava u ovom koraku?",
                "markdown": "Nadležni organ odlučuje o zahtevu na osnovu provere uslova i priloženih dokaza. Prati zvanična obaveštenja organa.\n\nAko je zahtev odobren, organ će ti dati uputstvo za lično preuzimanje dozvole. Ako dobiješ odluku kojom zahtev nije odobren, pročitaj obrazloženje i pouku o pravnom sredstvu u dostavljenoj odluci."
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
        "sr": "## Šta treba da uradiš?\n\nAko je zahtev odobren, lično preuzmi karticu dozvole za privremeni boravak radi studiranja (izkaznica dovoljenja za začasno prebivanje). U obaveštenju proveri kod kog organa preuzimaš karticu i da li je potreban termin. Mesto preuzimanja zavisi od okolnosti podnošenja i boravka.\n\n## Šta dobijaš završetkom ovog koraka?\n\nDobijaš svoju boravišnu karticu. Na njoj proveri lične podatke i datum isteka. Kada stanuješ u Sloveniji, proveri i obavezu prijave privremene adrese iz sledećeg koraka.",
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
                "markdown": "Ako je zahtev odobren, lično preuzmi karticu dozvole za privremeni boravak radi studiranja (izkaznica dovoljenja za začasno prebivanje). U obaveštenju proveri kod kog organa preuzimaš karticu i da li je potreban termin. Mesto preuzimanja zavisi od okolnosti podnošenja i boravka."
              },
              {
                "title": "Šta dobijaš završetkom ovog koraka?",
                "markdown": "Dobijaš svoju boravišnu karticu. Na njoj proveri lične podatke i datum isteka. Kada stanuješ u Sloveniji, proveri i obavezu prijave privremene adrese iz sledećeg koraka."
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
        "sr": "## Šta treba da uradiš?\n\nPrijavi adresu na kojoj stvarno boraviš u Sloveniji (prijava začasnega prebivališča). Ako si u domu ili drugom smeštaju koji prijavu obavlja za stanare, proveri s pružaocem smeštaja da li je on zadužen za tvoju prijavu.\n\nAko prijavljuješ adresu samostalno, obrati se upravnoj jedinici (upravna enota) ili koristi eUpravu ako imaš odgovarajuću elektronsku identifikaciju. Pripremi dokaz o pravu stanovanja na adresi ako se traži u tvom slučaju.\n\n## Rok\n\nAko već stanuješ na adresi kad ti je dozvola uručena, prijava se po pravilu obavlja u roku od **osam dana od uručenja**. Ako se useljavaš nakon što si dobio dozvolu, rok je po pravilu **osam dana od useljenja**. Ako si kod pružaoca smeštaja koji te prvobitno vodi kao gosta, obavesti ga o uručenju dozvole u roku od tri dana kako bi mogao da izvrši prijavu.",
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
                "markdown": "Prijavi adresu na kojoj stvarno boraviš u Sloveniji (prijava začasnega prebivališča). Ako si u domu ili drugom smeštaju koji prijavu obavlja za stanare, proveri s pružaocem smeštaja da li je on zadužen za tvoju prijavu.\n\nAko prijavljuješ adresu samostalno, obrati se upravnoj jedinici (upravna enota) ili koristi eUpravu ako imaš odgovarajuću elektronsku identifikaciju. Pripremi dokaz o pravu stanovanja na adresi ako se traži u tvom slučaju."
              },
              {
                "title": "Rok",
                "markdown": "Ako već stanuješ na adresi kad ti je dozvola uručena, prijava se po pravilu obavlja u roku od **osam dana od uručenja**. Ako se useljavaš nakon što si dobio dozvolu, rok je po pravilu **osam dana od useljenja**. Ako si kod pružaoca smeštaja koji te prvobitno vodi kao gosta, obavesti ga o uručenju dozvole u roku od tri dana kako bi mogao da izvrši prijavu."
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
