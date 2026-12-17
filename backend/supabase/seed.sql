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
        "sr": "## Šta treba da uradiš?\n\nPopuni obrazac 11/1 za **izdavanje** prve dozvole za privremeni boravak radi studiranja (dovoljenje za začasno prebivanje zaradi študija). Pripremi priloge, predaj zahtev i prati uputstvo nadležnog organa za davanje biometrijskih podataka.\n\n## Kome je ovaj korak namenjen?\n\nOvde je opisan prvi zahtev po članu 44 Zakona o strancima (ZTuj-2) za državljane trećih zemalja izvan EU i EGP koji su primljeni na odgovarajući program u Sloveniji. Korak obuhvata i razmenu ili osposobljavanje kada program i ustanova ispunjavaju uslove iz člana 44. Ako imaš švajcarsko državljanstvo ili dolaziš na studentsku mobilnost s dozvolom druge članice EU, proveri da li za tebe važi poseban režim.\n\nZa izdavanje dozvole moraš dokazati svrhu boravka i ispuniti opšte uslove, uključujući važeću putnu ispravu, odgovarajuće zdravstveno osiguranje i dovoljna sredstva za izdržavanje. Organ proverava i da li postoje zakonski razlozi za odbijanje.\n\n## Šta ti je potrebno?\n\nPriloži važeći pasoš ili njegovu overenu kopiju. Po opštem pravilu iz člana 33 ZTuj-2, pasoš mora da važi najmanje tri meseca duže od planiranog boravka.\n\nPogledaj listu dokumenata uz ovaj korak. Pored obaveznih priloga, postoje različiti načini da dokažeš finansiranje. Organ može tražiti dodatne dokaze u pojedinačnom slučaju. Ako navedeš da si obavezno zdravstveno osiguran u Sloveniji, upravna enota proverava taj podatak službenim putem. Ona pribavlja i podatke iz odgovarajućih slovenačkih evidencija, dok potvrdu iz kaznene evidencije matične države prilažeš ti.\n\n## Gde možeš dobiti potrebne dokumente?\n\nPreuzmi zvanični obrazac iz liste dokumenata. Dokaz o prijemu ili upisu prvo zatraži od ustanove koja vodi tvoj program. Uz svaki prilog u listi je naveden izdavalac kome možeš da se obratiš.\n\n## Kako se popunjava obrazac?\n\n### 1. Označi vrstu zahteva i dodaj fotografiju\n\nOznači **IZDAJO**. U prostor za fotografiju stavi fotografiju prema uputstvu organa ili upiši elektronski referentni broj u **Ref. št.**. U zaglavlju **organ, pristojen za sprejem prošnje** navodi se organ koji prima zahtev.\n\n### 2. Upiši lične podatke i adrese\n\n- **1. EMŠO, če je določena** – tvoj slovenački matični broj, ako ti je već dodeljen.\n- **2. Priimek in ime** – prezime pa ime, onako kako pišu u pasošu.\n- **3. Priimek pred sklenitvijo zakonske zveze** – prezime pre sklapanja braka, ako se podatak odnosi na tebe.\n- **4. Spol** – pol.\n- **5. Državljanstvo** – država čije državljanstvo imaš.\n- **6. Rojstni datum (dan, mesec, leto)** – datum rođenja, redom dan, mesec i godina.\n- **7. Rojstni kraj (država, kraj)** – država i mesto rođenja.\n- **8. Zakonski stan** – bračni status.\n- **9. Poklic** – zanimanje.\n- **10. Zadnje stalno oziroma začasno prebivališče v tujini ali v Republiki Sloveniji** – poslednja stalna ili privremena adresa u inostranstvu ili Sloveniji. Navedi državu, mesto, ulicu i broj.\n- **11. Nameravani kraj prebivanja v Republiki Sloveniji oziroma sedanje začasno prebivališče v Republiki Sloveniji** – za prvi zahtev upiši mesto, ulicu i broj adrese na kojoj nameravaš da boraviš u Sloveniji.\n- **12. Naslov, na katerega naj se vlagatelju vročajo pošiljke** – prema fusnoti obrasca, ovo se popunjava kod produženja.\n\n### 3. Upiši svrhu boravka i podatke iz priloga\n\n- **13. Datum vstopa na območje Republike Slovenije** – upiši datum ulaska ako si već ušao. Ako zahtev podnosiš pre ulaska, proveri kod organa kako da postupiš s ovom rubrikom.\n- **14. Razlog ali namen prebivanja v Republiki Sloveniji** – navedi svrhu boravka, na primer študij, u skladu s priloženim dokazom.\n- **15. Imetnik vizuma za dolgoročno bivanje** i ostali statusi ispod te rubrike – prema fusnoti, popunjava se u navedenim situacijama. To obuhvata slovenačku vizu za dugoročni boravak, prethodnu plavu kartu EU, prethodnu ICT dozvolu, prethodnu dozvolu radi istraživanja ili studiranja, status člana porodice bivšeg imaoca istraživačke dozvole i prestanak međunarodne ili privremene zaštite. Označi **DA** ili **NE** prema svom statusu.\n- **16. Država članica EU, v kateri je izdano dovoljenje za prebivanje zaradi študija in veljavnost dovoljenja (do)** – ako imaš studentsku boravišnu dozvolu druge članice EU, upiši državu i datum isteka dozvole.\n- **17. Način zagotovitve (viri) sredstev za preživljanje** – navedi izvor sredstava koji možeš da potkrepiš prilogom.\n- **18. Podatek o zdravstvenem zavarovanju** – navedi podatke o osiguranju. Ako si obavezno osiguran u Sloveniji, navedi tu činjenicu.\n- **19. Vrsta in številka potnega lista oziroma druge listine, datum in kraj izdaje ter njena veljavnost** – prepiši vrstu i broj isprave, mesto i datum izdavanja i datum do kog važi.\n- **20. Način osebne vročitve dovoljenja za začasno prebivanje** – prema fusnoti, popunjava se kod produženja ili izdavanja naredne dozvole. Za prvi zahtev prati uputstvo organa o ličnom preuzimanju.\n\n### 4. Datiraj i potpiši zahtev\n\nU **21. Datum vložitve prošnje** upiši datum predaje, a u **22. Podpis vlagatelja** podnosilac se potpisuje. Rubrike pod **IZPOLNI URADNA OSEBA** ostavi službeniku. Službenik popunjava i evidenciju o uzimanju otisaka ili nemogućnosti njihovog uzimanja na trećoj strani.\n\n## Gde se predaje zahtev?\n\n- Ako zakonito boraviš u Sloveniji, Infotujci navodi da zahtev možeš predati u bilo kojoj upravnoj jedinici (upravna enota). U zvaničnom imeniku proveri kontakt, termin i mesto prijema.\n- Ako podnosiš zahtev iz inostranstva, obrati se nadležnom slovenačkom diplomatskom predstavništvu ili konzulatu. U imeniku predstavništava pronađi kontakt koji pokriva tvoju zemlju i proveri prijem zahteva.\n- Obrazovna ustanova može podneti zahtev u tvoje ime. Proveri s ustanovom da li to radi i s organom gde i kada daješ biometrijske podatke.\n\n## Rokovi i troškovi\n\nAko predaješ zahtev u Sloveniji po članu 44 stav 6 ZTuj-2, predaj ga **pre isteka dozvoljenog boravka**. Ako podnosiš iz inostranstva, opšte pravilo je da prvu dozvolu pribaviš pre ulaska u Sloveniju, uz zakonske izuzetke.\n\nTaksna tarifa navodi **50 EUR** za izdavanje dozvole za privremeni boravak kod nadležnog organa u Sloveniji (stavka 15) i **102 EUR** kao konzularnu taksu za prvu dozvolu (stavka 61). Ukupan iznos za svoj slučaj i način plaćanja proveri kod organa koji prima zahtev.\n\n## Na šta treba da obratiš pažnju?\n\n- Proveri da si označio **IZDAJO** i da si u polje 11 uneo planiranu adresu u Sloveniji.\n- Proveri da se podaci iz pasoša, rubrike o osiguranju i navedeni izvor izdržavanja slažu sa prilozima.\n- Ako ti ističe dozvoljeni boravak, proveri kod organa da li po tvom osnovu predaje imaš pravo na potvrdu koja omogućava boravak dok se odlučuje o zahtevu.\n\n## Šta dobijaš završetkom ovog koraka?\n\nPredajom zahteva pokrećeš postupak. Zahtevi za boravak radi studiranja razmatraju se prioritetno. Ako si zahtev predao na vreme u Sloveniji i ispunjavaš uslove iz člana 44 stav 6, organ izdaje potvrdu koja omogućava boravak radi studiranja do konačne odluke o zahtevu. Ako odobri zahtev, organ će te uputiti gde da lično preuzmeš boravišnu karticu.",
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
                "markdown": "Priloži važeći pasoš ili njegovu overenu kopiju. Po opštem pravilu iz člana 33 ZTuj-2, pasoš mora da važi najmanje tri meseca duže od planiranog boravka.\n\nPogledaj listu dokumenata uz ovaj korak. Pored obaveznih priloga, postoje različiti načini da dokažeš finansiranje. Organ može tražiti dodatne dokaze u pojedinačnom slučaju. Ako navedeš da si obavezno zdravstveno osiguran u Sloveniji, upravna enota proverava taj podatak službenim putem. Ona pribavlja i podatke iz odgovarajućih slovenačkih evidencija, dok potvrdu iz kaznene evidencije matične države prilažeš ti."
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
        "sr": "## Proveri da li ti je broj već dodeljen\n\nAko već imaš slovenačku davčnu številku, koristi taj broj. Ako si ranije bio upisan u poreski registar, a ne možeš da pronađeš broj ili potvrdu, obrati se FURS-u da proveriš kako da dobiješ potvrdu o postojećem upisu.\n\n## Proveri kako se obavlja prvi upis\n\n- Ako imaš prijavljeno stalno ili privremeno prebivalište u Sloveniji, finansijska ispostava (finančni urad) vrši upis po službenoj dužnosti na osnovu centralnog registra stanovništva. Ako ti FURS pošalje poziv zbog podataka koji nedostaju, dostavi ih u roku od osam dana od prijema poziva.\n- Ako nemaš prijavljeno prebivalište u Sloveniji i broj ti je potreban zbog oporezivog prihoda, predaj DR-02 pre prve isplate. To važi i za oporezivi prihod od studentskog rada. Ako je osnov sticanje oporezive pokretne ili nepokretne imovine, predaj prijavu pre prvog sticanja te imovine.\n- Ako ti broj treba iz drugog razloga, recimo zbog otvaranja bankovnog računa, navedi svoj razlog u prijavi prema uputstvu za rubriku 16.\n\nPređi na korak 2 ako ti je potreban prvi upis na osnovu prijave. Ako si dobio poziv za dopunu službenog upisa, prati uputstvo iz poziva.",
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
                "title": "Proveri da li ti je broj već dodeljen",
                "markdown": "Ako već imaš slovenačku davčnu številku, koristi taj broj. Ako si ranije bio upisan u poreski registar, a ne možeš da pronađeš broj ili potvrdu, obrati se FURS-u da proveriš kako da dobiješ potvrdu o postojećem upisu."
              },
              {
                "title": "Proveri kako se obavlja prvi upis",
                "markdown": "- Ako imaš prijavljeno stalno ili privremeno prebivalište u Sloveniji, finansijska ispostava (finančni urad) vrši upis po službenoj dužnosti na osnovu centralnog registra stanovništva. Ako ti FURS pošalje poziv zbog podataka koji nedostaju, dostavi ih u roku od osam dana od prijema poziva.\n- Ako nemaš prijavljeno prebivalište u Sloveniji i broj ti je potreban zbog oporezivog prihoda, predaj DR-02 pre prve isplate. To važi i za oporezivi prihod od studentskog rada. Ako je osnov sticanje oporezive pokretne ili nepokretne imovine, predaj prijavu pre prvog sticanja te imovine.\n- Ako ti broj treba iz drugog razloga, recimo zbog otvaranja bankovnog računa, navedi svoj razlog u prijavi prema uputstvu za rubriku 16.\n\nPređi na korak 2 ako ti je potreban prvi upis na osnovu prijave. Ako si dobio poziv za dopunu službenog upisa, prati uputstvo iz poziva."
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
        "sr": "## Šta treba da pripremiš?\n\nPreuzmi slovenački obrazac DR-02 iz liste dokumenata ili ga uzmi u finansijskoj ispostavi. Popuni ga čitljivo, velikim štampanim slovima. Ako nema dovoljno mesta za podatke koje prijavljuješ, dodaj list sa odgovarajućim rubrikama.\n\nZa prvi upis bez stalnog ili privremenog prebivališta u Sloveniji obavezno navedi ime i prezime, datum i mesto rođenja, pol, državljanstvo, podatke o poreskoj rezidentnosti, stalnu adresu i razlog upisa. Dodaj ostale podatke koje prijavljuješ.\n\nPripremi **jednu identifikacionu ispravu**, pasoš ili ličnu kartu. Za ličnu predaju ponesi original. Za predaju poštom ili preko punomoćnika pripremi kopiju, a za predaju preko punomoćnika i punomoćje.\n\n## Lični podaci, poreska rezidentnost i adrese\n\n### 1. Davčna številka\n\nPri prvom upisu ostavi polje prazno. FURS ga popunjava. Ako na istom obrascu prijavljuješ promenu nakon upisa, upiši već dodeljeni slovenački poreski broj.\n\n### 2. Osebno ime\n\nUpiši ime u **Ime**, a prezime u **Priimek**, prema identifikacionoj ispravi.\n\n### 3. Datum rojstva i Kraj rojstva\n\nUpiši dan, mesec i godinu rođenja, pa mesto rođenja prema identifikacionoj ispravi.\n\n### 4. Spol i EMŠO\n\nUpiši oznaku **M** ili **Ž** u **Spol**. Slovenački matični broj upiši u **EMŠO** ako ti je već dodeljen.\n\n### 5. Državljanstvo\n\nUpiši svoje državljanstvo. Ako ih imaš više, navedi sva.\n\n### 6. Podatki o rezidentskem statusu\n\nU **Rezident Republike Slovenije** označi **da** ako si poreski rezident Slovenije. Ako si nerezident, označi **ne** i popuni **Država rezidentstva** i **Številka za davčne namene v državi rezidentstva**. Prepiši broj sa isprave na kojoj je naveden tvoj poreski identifikator u toj državi. Ako nisi siguran u status ili broj koji treba navesti, proveri kod FURS-a pre predaje.\n\n### 7. Naslov stalnega prebivališča\n\nUpiši stalnu adresu. **Država** je država, **Ulica in hišna številka** ulica i kućni broj, **Naselje** naselje, a **Pošta** poštanski broj i naziv pošte.\n\n### 8. Naslov začasnega prebivališča\n\nAko imaš privremenu adresu koju prijavljuješ, upiši državu, ulicu i broj, naselje, poštanski broj i naziv pošte.\n\n### 9. Naslov v Republiki Sloveniji za vročanje\n\nUpiši slovenačku adresu za dostavu poreskih pošiljaka ako ih želiš primati na adresi različitoj od stalne adrese. Uputstvo predviđa ovu rubriku i kada u Sloveniji imaš samo jedno privremeno i nemaš stalno prebivalište, a želiš dostavu na drugu adresu. Upiši ulicu i broj, naselje, poštanski broj i naziv pošte.\n\n## Dodatni podaci\n\n### 10. Računi v tujini\n\nAko prijavljuješ račune izvan Slovenije, za svaki upiši broj računa u **Številka** (IBAN ako ga banka koristi), naziv banke ili štedionice sa SWIFT/BIC oznakom u **Naziv banke ali hranilnice** i državu u **Ime države**. U delu **Datum** navedi oznaku **1** za otvaranje ili **2** za zatvaranje i odgovarajući datum. Podatke proveri na bankarskoj ispravi.\n\n### 11. Drugi podatki o fizični osebi\n\nZaokruži jednu oznaku prema svom statusu. Za studenta je predviđena **5 – študent/ka**, a za učenika **6 – dijak/inja**. Uz **1 – zaposlen/a** upiši naziv poslodavca u **Delodajalec**. Uz **2 – nezaposlen/a** naznači da li si prijavljen kod slovenačke službe za zapošljavanje (**1 – da**, **2 – ne**). Preostale oznake su **3 – upokojen/a** za penzionera i **4 – kmet/ica** za poljoprivrednika.\n\n### 12. Podatki o osebah, pooblaščenih za zastopanje\n\nAko imaš zastupnika, upiši njegovu poresku identifikaciju u **Davčna številka**, ime i prezime u **Osebno ime** i adresu u **Naslov prebivališča**. U **Vrsta zastopnika** upiši da li je zakonski zastupnik, punomoćnik ili druga vrsta zastupnika. U **Meje pooblastil** navedi za šta je ovlašćen, na primer *za pridobitev davčne številke*. U **e-potrdilo** navedi izdavaoca digitalnog sertifikata ako ga zastupnik ima. Uz datum označi **1** ako daješ ovlašćenje ili **2** ako je prestalo. Priloži punomoćje kada punomoćnik podnosi prijavu.\n\n### 13. Podatki o elektronskem naslovu in elektronskem potrdilu\n\nU **e-naslov** upiši adrese elektronske pošte koje imaš. U **e-potrdilo** upiši izdavaoce svojih digitalnih sertifikata ako ih imaš.\n\n### 14. Podatki o kapitalskih naložbah doma\n\nAko prijavljuješ ulaganje u Sloveniji, označi **1** za prijavu, **2** za promenu ili **3** za odjavu. Upiši poreski broj, poslovno ime i sedište preduzeća, iznos ulaganja i datum ulaska u ulaganje ili izlaska iz njega.\n\n### 15. Podatki o kapitalskih naložbah v tujini\n\nAko prijavljuješ ulaganje u inostranstvu, označi **1**, **2** ili **3** prema istoj podeli. Upiši poslovno ime, sedište i organizacioni oblik stranog preduzeća, iznos ulaganja i odgovarajući datum.\n\n## Razlog upisa, potpis i prilozi\n\n### 16. Razlog vpisa\n\nPopuni ovu rubriku ako nemaš stalno ni privremeno prebivalište u Sloveniji. Izaberi **1 – obdavčljivi dohodki** za oporezive prihode, na primer od studentskog rada, **2** za oporezivu pokretnu imovinu ili **3** za oporezivu nepokretnu imovinu. Ako izabereš **4 – drugo**, napiši stvarni razlog u **Opis razloga**, na primer *odprtje bančnega računa*.\n\n### 17. Podatki o postopkih zaradi insolventnosti ter drugih postopkih prenehanja\n\nOvo polje se odnosi na postupke koje prijavljuješ. Označi **1** za lični stečaj, **2** za stečaj zaostavštine ili **3** za drugi postupak prestanka. U odgovarajuće rubrike prepiši datume pravosnažnih odluka o početku i završetku, navedi način završetka i, uz oznaku **3**, vrstu drugog postupka.\n\n### 18. Drugo\n\nPo potrebi navedi druge podatke relevantne za poreski registar za koje obrazac nema posebnu rubriku i koje FURS ne može da pribavi iz službenih evidencija.\n\n### Mesto, datum, potpis i spisak priloga\n\nU **V/Na** navedi mesto, u **dne** datum, a potpiši se u **Podpis zavezanca**. Na kraju obrasca navedi isprave koje zaista prilažeš.\n\n## Gde dobijaš dokaze za podatke koje prijavljuješ?\n\nZa podatke koje FURS može dobiti iz službenih evidencija, isprave pribavlja FURS. Kada je dokaz potreban za podatak koji prijavljuješ, koristi odgovarajući dokument.\n\n- Za status studenta ili učenika zatraži potvrdu o upisu ili školovanju od studentske službe, odnosno škole.\n- Za stranu poresku rezidentnost zatraži potvrdu od nadležnog organa države u kojoj si poreski rezident. Za strani poreski broj koristi ispravu na kojoj je vidljiv tvoj poreski identifikator. Ako je nemaš, obrati se organu koji vodi poresku evidenciju u toj državi.\n- Za prijavu ili odjavu privremenog prebivališta koristi potvrdu organa koji je evidentirao adresu, ako je potrebna kao dokaz za podatak koji prijavljuješ.\n- Za strani račun koristi ispravu koju izdaje banka, na primer ugovor o otvaranju računa iz kojeg se vide podaci. Uputstvo navodi i dokaz o digitalnom sertifikatu, radnu dozvolu ili dokaz o ulaganju kada se prijavljuje odgovarajući podatak.",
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
                "title": "Šta treba da pripremiš?",
                "markdown": "Preuzmi slovenački obrazac DR-02 iz liste dokumenata ili ga uzmi u finansijskoj ispostavi. Popuni ga čitljivo, velikim štampanim slovima. Ako nema dovoljno mesta za podatke koje prijavljuješ, dodaj list sa odgovarajućim rubrikama.\n\nZa prvi upis bez stalnog ili privremenog prebivališta u Sloveniji obavezno navedi ime i prezime, datum i mesto rođenja, pol, državljanstvo, podatke o poreskoj rezidentnosti, stalnu adresu i razlog upisa. Dodaj ostale podatke koje prijavljuješ.\n\nPripremi **jednu identifikacionu ispravu**, pasoš ili ličnu kartu. Za ličnu predaju ponesi original. Za predaju poštom ili preko punomoćnika pripremi kopiju, a za predaju preko punomoćnika i punomoćje."
              },
              {
                "title": "Lični podaci, poreska rezidentnost i adrese",
                "markdown": "### 1. Davčna številka\n\nPri prvom upisu ostavi polje prazno. FURS ga popunjava. Ako na istom obrascu prijavljuješ promenu nakon upisa, upiši već dodeljeni slovenački poreski broj.\n\n### 2. Osebno ime\n\nUpiši ime u **Ime**, a prezime u **Priimek**, prema identifikacionoj ispravi.\n\n### 3. Datum rojstva i Kraj rojstva\n\nUpiši dan, mesec i godinu rođenja, pa mesto rođenja prema identifikacionoj ispravi.\n\n### 4. Spol i EMŠO\n\nUpiši oznaku **M** ili **Ž** u **Spol**. Slovenački matični broj upiši u **EMŠO** ako ti je već dodeljen.\n\n### 5. Državljanstvo\n\nUpiši svoje državljanstvo. Ako ih imaš više, navedi sva.\n\n### 6. Podatki o rezidentskem statusu\n\nU **Rezident Republike Slovenije** označi **da** ako si poreski rezident Slovenije. Ako si nerezident, označi **ne** i popuni **Država rezidentstva** i **Številka za davčne namene v državi rezidentstva**. Prepiši broj sa isprave na kojoj je naveden tvoj poreski identifikator u toj državi. Ako nisi siguran u status ili broj koji treba navesti, proveri kod FURS-a pre predaje.\n\n### 7. Naslov stalnega prebivališča\n\nUpiši stalnu adresu. **Država** je država, **Ulica in hišna številka** ulica i kućni broj, **Naselje** naselje, a **Pošta** poštanski broj i naziv pošte.\n\n### 8. Naslov začasnega prebivališča\n\nAko imaš privremenu adresu koju prijavljuješ, upiši državu, ulicu i broj, naselje, poštanski broj i naziv pošte.\n\n### 9. Naslov v Republiki Sloveniji za vročanje\n\nUpiši slovenačku adresu za dostavu poreskih pošiljaka ako ih želiš primati na adresi različitoj od stalne adrese. Uputstvo predviđa ovu rubriku i kada u Sloveniji imaš samo jedno privremeno i nemaš stalno prebivalište, a želiš dostavu na drugu adresu. Upiši ulicu i broj, naselje, poštanski broj i naziv pošte."
              },
              {
                "title": "Dodatni podaci",
                "markdown": "### 10. Računi v tujini\n\nAko prijavljuješ račune izvan Slovenije, za svaki upiši broj računa u **Številka** (IBAN ako ga banka koristi), naziv banke ili štedionice sa SWIFT/BIC oznakom u **Naziv banke ali hranilnice** i državu u **Ime države**. U delu **Datum** navedi oznaku **1** za otvaranje ili **2** za zatvaranje i odgovarajući datum. Podatke proveri na bankarskoj ispravi.\n\n### 11. Drugi podatki o fizični osebi\n\nZaokruži jednu oznaku prema svom statusu. Za studenta je predviđena **5 – študent/ka**, a za učenika **6 – dijak/inja**. Uz **1 – zaposlen/a** upiši naziv poslodavca u **Delodajalec**. Uz **2 – nezaposlen/a** naznači da li si prijavljen kod slovenačke službe za zapošljavanje (**1 – da**, **2 – ne**). Preostale oznake su **3 – upokojen/a** za penzionera i **4 – kmet/ica** za poljoprivrednika.\n\n### 12. Podatki o osebah, pooblaščenih za zastopanje\n\nAko imaš zastupnika, upiši njegovu poresku identifikaciju u **Davčna številka**, ime i prezime u **Osebno ime** i adresu u **Naslov prebivališča**. U **Vrsta zastopnika** upiši da li je zakonski zastupnik, punomoćnik ili druga vrsta zastupnika. U **Meje pooblastil** navedi za šta je ovlašćen, na primer *za pridobitev davčne številke*. U **e-potrdilo** navedi izdavaoca digitalnog sertifikata ako ga zastupnik ima. Uz datum označi **1** ako daješ ovlašćenje ili **2** ako je prestalo. Priloži punomoćje kada punomoćnik podnosi prijavu.\n\n### 13. Podatki o elektronskem naslovu in elektronskem potrdilu\n\nU **e-naslov** upiši adrese elektronske pošte koje imaš. U **e-potrdilo** upiši izdavaoce svojih digitalnih sertifikata ako ih imaš.\n\n### 14. Podatki o kapitalskih naložbah doma\n\nAko prijavljuješ ulaganje u Sloveniji, označi **1** za prijavu, **2** za promenu ili **3** za odjavu. Upiši poreski broj, poslovno ime i sedište preduzeća, iznos ulaganja i datum ulaska u ulaganje ili izlaska iz njega.\n\n### 15. Podatki o kapitalskih naložbah v tujini\n\nAko prijavljuješ ulaganje u inostranstvu, označi **1**, **2** ili **3** prema istoj podeli. Upiši poslovno ime, sedište i organizacioni oblik stranog preduzeća, iznos ulaganja i odgovarajući datum."
              },
              {
                "title": "Razlog upisa, potpis i prilozi",
                "markdown": "### 16. Razlog vpisa\n\nPopuni ovu rubriku ako nemaš stalno ni privremeno prebivalište u Sloveniji. Izaberi **1 – obdavčljivi dohodki** za oporezive prihode, na primer od studentskog rada, **2** za oporezivu pokretnu imovinu ili **3** za oporezivu nepokretnu imovinu. Ako izabereš **4 – drugo**, napiši stvarni razlog u **Opis razloga**, na primer *odprtje bančnega računa*.\n\n### 17. Podatki o postopkih zaradi insolventnosti ter drugih postopkih prenehanja\n\nOvo polje se odnosi na postupke koje prijavljuješ. Označi **1** za lični stečaj, **2** za stečaj zaostavštine ili **3** za drugi postupak prestanka. U odgovarajuće rubrike prepiši datume pravosnažnih odluka o početku i završetku, navedi način završetka i, uz oznaku **3**, vrstu drugog postupka.\n\n### 18. Drugo\n\nPo potrebi navedi druge podatke relevantne za poreski registar za koje obrazac nema posebnu rubriku i koje FURS ne može da pribavi iz službenih evidencija.\n\n### Mesto, datum, potpis i spisak priloga\n\nU **V/Na** navedi mesto, u **dne** datum, a potpiši se u **Podpis zavezanca**. Na kraju obrasca navedi isprave koje zaista prilažeš."
              },
              {
                "title": "Gde dobijaš dokaze za podatke koje prijavljuješ?",
                "markdown": "Za podatke koje FURS može dobiti iz službenih evidencija, isprave pribavlja FURS. Kada je dokaz potreban za podatak koji prijavljuješ, koristi odgovarajući dokument.\n\n- Za status studenta ili učenika zatraži potvrdu o upisu ili školovanju od studentske službe, odnosno škole.\n- Za stranu poresku rezidentnost zatraži potvrdu od nadležnog organa države u kojoj si poreski rezident. Za strani poreski broj koristi ispravu na kojoj je vidljiv tvoj poreski identifikator. Ako je nemaš, obrati se organu koji vodi poresku evidenciju u toj državi.\n- Za prijavu ili odjavu privremenog prebivališta koristi potvrdu organa koji je evidentirao adresu, ako je potrebna kao dokaz za podatak koji prijavljuješ.\n- Za strani račun koristi ispravu koju izdaje banka, na primer ugovor o otvaranju računa iz kojeg se vide podaci. Uputstvo navodi i dokaz o digitalnom sertifikatu, radnu dozvolu ili dokaz o ulaganju kada se prijavljuje odgovarajući podatak."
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
        "sr": "## Gde se predaje prijava?\n\nIzaberi finansijsku ispostavu FURS-a (finančni urad). Prijavu možeš predati u bilo kojoj finansijskoj ispostavi osim **Generalni finančni urad** i **Posebni finančni urad**. Adresu za posetu ili slanje poštom nađi u imeniku FURS-a među izvorima za ovaj korak.\n\n## Kako se predaje prijava?\n\nZa prvi upis stranog državljanina FURS navodi sledeće načine predaje.\n\n### Lično\n\nPonesi popunjen i potpisan DR-02, original pasoša ili lične karte i priloge koji dokazuju podatke koje prijavljuješ.\n\n### Preko punomoćnika\n\nPunomoćniku daj DR-02 popunjen tvojim podacima, punomoćje, kopiju svoje identifikacione isprave i potrebne priloge. Punomoćnik na šalteru pokazuje i svoju identifikacionu ispravu. Kada prijavu u tvoje ime podnosi pravno lice, samostalni preduzetnik ili pojedinac koji obavlja delatnost, eDavki navodi da prijavu podnosi elektronski preko portala.\n\n### Poštom\n\nPošalji potpisan DR-02, kopiju pasoša ili lične karte i potrebne priloge na poštansku adresu izabrane ispostave.\n\n## Šta važi za eDavki?\n\nPortal eDavki u opštem uputstvu navodi elektronsku predaju DR-02 kao sopstveni dokument (*lastni dokument*). Ako prvi put tražiš broj i nemaš pristup portalu, koristi jedan od načina predaje koje FURS navodi za prvi upis stranca.\n\n## Rok i troškovi\n\nAko prijavljuješ prvi oporezivi prihod bez prijavljenog prebivališta u Sloveniji, podnesi prijavu pre prve isplate. Ako je osnov oporeziva imovina, podnesi je pre prvog sticanja. Prema eDavki, upravne takse za prijavu nema.",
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
                "title": "Gde se predaje prijava?",
                "markdown": "Izaberi finansijsku ispostavu FURS-a (finančni urad). Prijavu možeš predati u bilo kojoj finansijskoj ispostavi osim **Generalni finančni urad** i **Posebni finančni urad**. Adresu za posetu ili slanje poštom nađi u imeniku FURS-a među izvorima za ovaj korak."
              },
              {
                "title": "Kako se predaje prijava?",
                "markdown": "Za prvi upis stranog državljanina FURS navodi sledeće načine predaje.\n\n### Lično\n\nPonesi popunjen i potpisan DR-02, original pasoša ili lične karte i priloge koji dokazuju podatke koje prijavljuješ.\n\n### Preko punomoćnika\n\nPunomoćniku daj DR-02 popunjen tvojim podacima, punomoćje, kopiju svoje identifikacione isprave i potrebne priloge. Punomoćnik na šalteru pokazuje i svoju identifikacionu ispravu. Kada prijavu u tvoje ime podnosi pravno lice, samostalni preduzetnik ili pojedinac koji obavlja delatnost, eDavki navodi da prijavu podnosi elektronski preko portala.\n\n### Poštom\n\nPošalji potpisan DR-02, kopiju pasoša ili lične karte i potrebne priloge na poštansku adresu izabrane ispostave."
              },
              {
                "title": "Šta važi za eDavki?",
                "markdown": "Portal eDavki u opštem uputstvu navodi elektronsku predaju DR-02 kao sopstveni dokument (*lastni dokument*). Ako prvi put tražiš broj i nemaš pristup portalu, koristi jedan od načina predaje koje FURS navodi za prvi upis stranca."
              },
              {
                "title": "Rok i troškovi",
                "markdown": "Ako prijavljuješ prvi oporezivi prihod bez prijavljenog prebivališta u Sloveniji, podnesi prijavu pre prve isplate. Ako je osnov oporeziva imovina, podnesi je pre prvog sticanja. Prema eDavki, upravne takse za prijavu nema."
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
        "sr": "## Prati poštu i odgovori ako se traži dopuna\n\nFURS navodi da potvrdu dobijaš u roku od osam dana od prijema potpune prijave, po pravilu poštom. Ako dobiješ poziv za dopunu, dostavi podatke ili isprave navedene u pozivu, u roku i na način koji je FURS naveo.\n\n## Sačuvaj potvrdu\n\nDobićeš **Potrdilo o dodeljeni davčni številki** od FURS-a. Proveri svoje lične podatke i sačuvaj potvrdu sa slovenačkim poreskim brojem.\n\nPromene podataka koje FURS ne pribavlja po službenoj dužnosti prijavi u roku od osam dana od nastanka promene.",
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
                "title": "Prati poštu i odgovori ako se traži dopuna",
                "markdown": "FURS navodi da potvrdu dobijaš u roku od osam dana od prijema potpune prijave, po pravilu poštom. Ako dobiješ poziv za dopunu, dostavi podatke ili isprave navedene u pozivu, u roku i na način koji je FURS naveo."
              },
              {
                "title": "Sačuvaj potvrdu",
                "markdown": "Dobićeš **Potrdilo o dodeljeni davčni številki** od FURS-a. Proveri svoje lične podatke i sačuvaj potvrdu sa slovenačkim poreskim brojem.\n\nPromene podataka koje FURS ne pribavlja po službenoj dužnosti prijavi u roku od osam dana od nastanka promene."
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
