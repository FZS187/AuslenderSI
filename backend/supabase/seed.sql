insert into public.postopki (koda, naziv, opis, vrstni_red, ciljna_skupina, drzava_koda)
values
    (
        'prvo_dovoljenje',
        '{
            "sl": "Prvo dovoljenje za prebivanje zaradi študija",
            "en": "First residence permit for studies",
            "sr": "Prva dozvola za boravak zbog studiranja"
        }'::jsonb,
        '{
            "sl": "Vodič za študente iz Srbije, ki prvič zaprosijo za začasno prebivanje zaradi študija v Sloveniji. Če v Sloveniji zakonito prebivaš, lahko prošnjo oddaš v Sloveniji. Pred potovanjem preveri pogoje vstopa in oddaje. [GOV.SI](https://www.gov.si/sr/predstavnistva/ambasada-republike-slovenije-u-beogradu/informacije-o-vizi/)",
            "en": "A guide for students from Serbia applying for their first temporary residence permit for study in Slovenia. You can apply in Slovenia if you are legally staying there. Check entry and filing requirements before travelling. [GOV.SI](https://www.gov.si/sr/predstavnistva/ambasada-republike-slovenije-u-beogradu/informacije-o-vizi/)",
            "sr": "Vodič za studente iz Srbije koji prvi put podnose zahtev za privremeni boravak radi studiranja u Sloveniji. Ako tamo zakonito boraviš, zahtev možeš podneti u Sloveniji. Pre puta proveri uslove ulaska i predaje. [GOV.SI](https://www.gov.si/sr/predstavnistva/ambasada-republike-slovenije-u-beogradu/informacije-o-vizi/)"
        }'::jsonb,
        1, 'NON_EU', 'RS'
    ),
    (
        'podaljsanje_dovoljenja',
        '{"sl":"Podaljšanje dovoljenja za prebivanje","en":"Residence permit renewal","sr":"Produženje dozvole za boravak"}',
        '{"sl":"Podaljšanje obstoječega dovoljenja za prebivanje.","en":"Renewing an existing residence permit.","sr":"Produženje postojeće dozvole za boravak."}',
        2, 'NON_EU', null
    ),
    (
        'bancni_racun',
        '{"sl":"Odprtje bančnega računa","en":"Opening a bank account","sr":"Otvaranje bankovnog računa"}',
        '{"sl":"Odprtje bančnega računa v Sloveniji.","en":"Opening a bank account in Slovenia.","sr":"Otvaranje bankovnog računa u Sloveniji."}',
        3, 'ALL', null
    )
on conflict (koda) do update
set naziv = excluded.naziv, opis = excluded.opis, vrstni_red = excluded.vrstni_red,
    ciljna_skupina = excluded.ciljna_skupina, drzava_koda = excluded.drzava_koda;

-- Stable IDs refresh seed content while preserving saved progress.
with seed_steps (process_code, step_code, position, title, description) as (
    values
        (
            'prvo_dovoljenje',
            'enrollment',
            1,
            '{
                "sl": "Pridobi potrdilo o vpisu",
                "en": "Obtain proof of enrolment",
                "sr": "Pribavi potvrdu o upisu"
            }'::jsonb,
            '{
                "sl": "**Potrebno:** Osebni dokument in dokumentacija za vpis.\n\nPo opravljenem vpisu v referatu zaprosi za potrdilo za tekoče študijsko leto. Če fakulteta to omogoča, ga prenesi iz študentskega informacijskega sistema. Dodatni izvodi so uporabni pri drugih postopkih.\n\n**Rezultat:** Potrdilo o vpisu.",
                "en": "**Required:** Identification and the documents required for enrolment.\n\nAfter enrolling, request a certificate for the current academic year from student services. Download it from the student system if available. Extra copies may be useful for other procedures.\n\n**Result:** Certificate of enrolment.",
                "sr": "**Potrebno:** Lični dokument i dokumentacija za upis.\n\nPo završetku upisa zatraži potvrdu za tekuću akademsku godinu u studentskoj službi ili je preuzmi iz studentskog sistema ako fakultet to omogućava. Dodatni primerci mogu koristiti za druge postupke.\n\n**Dobijeno:** Potvrda o upisu."
            }'::jsonb
        ),
        (
            'prvo_dovoljenje',
            'passport',
            2,
            '{
                "sl": "Preveri veljavnost potnega lista",
                "en": "Check passport validity",
                "sr": "Proveri važenje pasoša"
            }'::jsonb,
            '{
                "sl": "**Potrebno:** Osebna izkaznica in obstoječi potni list, če ga imaš.\n\nPreveri, ali potni list velja vsaj tri mesece dlje od načrtovanega prebivanja. Po potrebi zaprosi za nov potni list pri srbskem MUP-u. Pripravi kopijo in pri upravni enoti preveri, kako jo overiti ob predložitvi izvirnika.\n\n**Rezultat:** Veljaven potni list ali overjena kopija.\n\n[Study in Slovenia](https://studyinslovenia.si/live/visa-and-residence-permit/temporary-residence-permit-for-studies/)",
                "en": "**Required:** Identity card and your current passport, if available.\n\nCheck that the passport is valid at least three months beyond the intended stay. If needed, request a new passport from the Serbian police. Make a copy and ask the Slovenian administrative unit how to certify it when presenting the original.\n\n**Result:** Valid passport or certified copy.\n\n[Study in Slovenia](https://studyinslovenia.si/live/visa-and-residence-permit/temporary-residence-permit-for-studies/)",
                "sr": "**Potrebno:** Lična karta i postojeći pasoš, ako ga imaš.\n\nProveri da li pasoš važi najmanje tri meseca duže od planiranog boravka. Ako je potrebno, zatraži novi pasoš u policijskoj upravi u Srbiji. Pripremi kopiju i proveri kod Upravne enote kako se overava uz original.\n\n**Dobijeno:** Važeći pasoš ili overena kopija.\n\n[Study in Slovenia](https://studyinslovenia.si/live/visa-and-residence-permit/temporary-residence-permit-for-studies/)"
            }'::jsonb
        ),
        (
            'prvo_dovoljenje',
            'insurance',
            3,
            '{
                "sl": "Uredi mednarodno zdravstveno zavarovanje",
                "en": "Arrange international health insurance",
                "sr": "Pribavi međunarodno zdravstveno osiguranje"
            }'::jsonb,
            '{
                "sl": "**Potrebno:** Potrdilo o vpisu, srbska zdravstvena kartica in osebni dokument.\n\nV pristojni poslovalnici RFZO zaprosi za obrazec SRB/SI 03 za študij v Sloveniji. Preveri, katere obrazce in izvide (tudi zdravniške ali zobozdravstvene, če jih zahtevajo) moraš prinesti. Oddaj zahtevano dokumentacijo in se pozanimaj o dodatnem izvodu za ZZZS.\n\n**Rezultat:** Obrazec SRB/SI 03 ali drugo ustrezno dokazilo o zdravstvenem zavarovanju.\n\n[RFZO](https://www.rfzo.rs/index.php/aktuelnosti/36-ino/452-slovenija-ino)",
                "en": "**Required:** Proof of enrolment, Serbian health insurance card and identification.\n\nAsk your local RFZO office for form SRB/SI 03 for study in Slovenia. Check which forms and reports you need, including medical or dental reports if requested. Submit the documents and ask about an extra copy for ZZZS.\n\n**Result:** Form SRB/SI 03 or other suitable evidence of health insurance.\n\n[RFZO](https://www.rfzo.rs/index.php/aktuelnosti/36-ino/452-slovenija-ino)",
                "sr": "**Potrebno:** Potvrda o upisu, srpska zdravstvena kartica i lični dokument.\n\nU nadležnoj filijali RFZO zatraži obrazac SRB/SI 03 za studiranje u Sloveniji. Proveri koje obrasce i nalaze treba da dostaviš, uključujući lekarski i stomatološki nalaz ako ih filijala traži. Predaj dokumentaciju i raspitaj se za dodatni primerak za ZZZS.\n\n**Dobijeno:** Obrazac SRB/SI 03 ili drugi odgovarajući dokaz o zdravstvenom osiguranju.\n\n[RFZO](https://www.rfzo.rs/index.php/aktuelnosti/36-ino/452-slovenija-ino)"
            }'::jsonb
        ),
        (
            'prvo_dovoljenje',
            'criminal-record',
            4,
            '{
                "sl": "Pridobi potrdilo iz kazenske evidence",
                "en": "Obtain a criminal record certificate",
                "sr": "Pribavi uverenje o nekažnjavanju"
            }'::jsonb,
            '{
                "sl": "**Potrebno:** Osebna izkaznica in dokazilo o plačani taksi, če je zahtevano.\n\nPri srbskem MUP-u ali prek eUprave zaprosi za potrdilo iz kazenske evidence za prebivanje v tujini. Gre za evidenco obsodb, sodno potrdilo o tekočem postopku je druga listina. Ob oddaji potrdilo ne sme biti starejše od treh mesecev. Pravočasno uredi overjen prevod v slovenščino.\n\n**Rezultat:** Potrdilo iz kazenske evidence z overjenim prevodom.\n\n[eUprava](https://euprava.gov.rs/usluge/00007?isNew=True) · [Study in Slovenia](https://studyinslovenia.si/live/visa-and-residence-permit/temporary-residence-permit-for-studies/)",
                "en": "**Required:** Identity card and proof of fee payment if required.\n\nRequest the Serbian Ministry of Interior criminal record certificate for residence abroad at a police office or via eUprava. It covers convictions. A court certificate about pending proceedings is a different document. The certificate must be no more than three months old at submission. Arrange a certified Slovenian translation in time.\n\n**Result:** Criminal record certificate with a certified Slovenian translation.\n\n[eUprava](https://euprava.gov.rs/usluge/00007?isNew=True) · [Study in Slovenia](https://studyinslovenia.si/live/visa-and-residence-permit/temporary-residence-permit-for-studies/)",
                "sr": "**Potrebno:** Lična karta i dokaz o uplati takse, ako se traži.\n\nU policijskoj upravi ili preko eUprave zatraži uverenje iz kaznene evidencije MUP-a za boravak u inostranstvu. Sudsko uverenje o krivičnom postupku je druga isprava. Pri predaji uverenje ne sme biti starije od tri meseca. Obezbedi overeni prevod na slovenački na vreme.\n\n**Dobijeno:** Uverenje o nekažnjavanju sa overenim prevodom.\n\n[eUprava](https://euprava.gov.rs/usluge/00007?isNew=True) · [Study in Slovenia](https://studyinslovenia.si/live/visa-and-residence-permit/temporary-residence-permit-for-studies/)"
            }'::jsonb
        ),
        (
            'prvo_dovoljenje',
            'financial-means',
            5,
            '{
                "sl": "Pripravi dokazilo o sredstvih za preživljanje",
                "en": "Prepare proof of financial means",
                "sr": "Pribavi dokaz o finansijskom izdržavanju"
            }'::jsonb,
            '{
                "sl": "**Potrebno:** Za izjavo starša potrebuješ njegov osebni dokument in podatke o študentu. Za drug način pripravi ustrezno dokazilo.\n\nČe te mora starš po veljavnem pravu preživljati, lahko predložiš njegovo overjeno in prevedeno izjavo. Med drugimi možnostmi so štipendija, lastni prihodki ali sredstva na računu. Pri pristojni upravni enoti preveri aktualni mesečni znesek in dokazila, ki jih sprejema.\n\n**Rezultat:** Overjena izjava o preživljanju ali drugo ustrezno dokazilo.\n\n[Infotujci](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/)",
                "en": "**Required:** For a parental statement, prepare the parent''s identification and the student''s details. For another option, prepare the relevant evidence.\n\nIf your parent is legally obliged to support you, you may submit a notarised, translated parental support statement. Other options include a scholarship, your own income or funds in a bank account. Check the current monthly amount and accepted evidence with the competent administrative unit.\n\n**Result:** Notarised parental support statement or other suitable evidence.\n\n[Infotujci](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/)",
                "sr": "**Potrebno:** Za izjavu roditelja pripremi njegov lični dokument i podatke o studentu. Za drugi način dokazivanja pripremi odgovarajući dokaz.\n\nAko roditelj po važećem pravu ima obavezu da te izdržava, možeš dostaviti njegovu overenu i prevedenu izjavu. Druge opcije uključuju stipendiju, sopstvene prihode ili sredstva na računu. Proveri važeći mesečni iznos i prihvatljive dokaze kod nadležne Upravne enote.\n\n**Dobijeno:** Overena izjava o izdržavanju ili drugi odgovarajući dokaz.\n\n[Infotujci](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/)"
            }'::jsonb
        ),
        (
            'prvo_dovoljenje',
            'translations',
            6,
            '{
                "sl": "Naroči overjene prevode v slovenščino",
                "en": "Arrange certified Slovenian translations",
                "sr": "Pribavi overene prevode na slovenački"
            }'::jsonb,
            '{
                "sl": "**Potrebno:** Potrdilo iz kazenske evidence, izjava o preživljanju, če jo uporabljaš, in druge listine, za katere je prevod zahtevan.\n\nListine predloži sodnemu tolmaču za slovenščino. Overjene prevode pripravi za oddajo z izvirniki. Pri pristojnem organu preveri, ali konkretno srbsko javno listino bilateralni sporazum oprošča dodatne overitve.\n\n**Rezultat:** Overjeni prevodi.\n\n[Imenik sodnih tolmačev](https://www.gov.si/podrocja/pravna-drzava-in-pravosodje/pravosodni-sistem/imenik-sodnih-tolmacev/) · [PISRS](https://pisrs.si/pregledPredpisa?id=ZAKO6701&tab=analiticni)",
                "en": "**Required:** Criminal record certificate, parental support statement if used, and any other documents requiring translation.\n\nGive the documents to a certified Slovenian translator. Submit the certified translations with the originals. Ask the authority whether the bilateral agreement exempts each Serbian public document from further legalisation.\n\n**Result:** Certified translations.\n\n[Imenik sodnih tolmačev](https://www.gov.si/podrocja/pravna-drzava-in-pravosodje/pravosodni-sistem/imenik-sodnih-tolmacev/) · [PISRS](https://pisrs.si/pregledPredpisa?id=ZAKO6701&tab=analiticni)",
                "sr": "**Potrebno:** Uverenje o nekažnjavanju, izjava o izdržavanju ako je koristiš i ostale isprave za koje se traži prevod.\n\nDostavi isprave ovlašćenom sudskom tumaču za slovenački. Pripremi overene prevode uz originale. Kod nadležnog organa proveri da li konkretna javna isprava iz Srbije spada pod bilateralno oslobađanje od dodatne overe.\n\n**Dobijeno:** Overeni prevodi.\n\n[Imenik sodnih tolmačev](https://www.gov.si/podrocja/pravna-drzava-in-pravosodje/pravosodni-sistem/imenik-sodnih-tolmacev/) · [PISRS](https://pisrs.si/pregledPredpisa?id=ZAKO6701&tab=analiticni)"
            }'::jsonb
        ),
        (
            'prvo_dovoljenje',
            'photo',
            7,
            '{
                "sl": "Pripravi biometrično fotografijo",
                "en": "Get a biometric photograph",
                "sr": "Izradi biometrijsku fotografiju"
            }'::jsonb,
            '{
                "sl": "**Potrebno:** Dokumenti niso potrebni.\n\nV fotografskem studiu naroči osebno fotografijo velikosti 35 × 45 mm, primerno za slovensko dovoljenje za prebivanje.\n\n**Rezultat:** Biometrična fotografija.",
                "en": "**Required:** No documents are required.\n\nAsk a photography studio for a 35 × 45 mm biometric photograph suitable for a Slovenian residence permit.\n\n**Result:** Biometric photograph.",
                "sr": "**Potrebno:** Nisu potrebni dokumenti.\n\nU fotografskom studiju zatraži biometrijsku fotografiju dimenzija 35 × 45 mm za slovenačku boravišnu dozvolu.\n\n**Dobijeno:** Biometrijska fotografija."
            }'::jsonb
        ),
        (
            'prvo_dovoljenje',
            'application-form',
            8,
            '{
                "sl": "Izpolni prošnjo za dovoljenje",
                "en": "Complete the application form",
                "sr": "Popuni zahtev za privremeni boravak"
            }'::jsonb,
            '{
                "sl": "**Potrebno:** Potni list, potrdilo o vpisu, naslov v Sloveniji in osebni podatki.\n\nPrenesi uradni obrazec, izpolni zahtevane podatke o sebi, študiju, naslovu, zavarovanju in sredstvih za preživljanje ter obrazec podpiši.\n\n**Rezultat:** Izpolnjena in podpisana prošnja.\n\n[Infotujci](https://infotujci.si/wp-content/uploads/2026/06/11d3d-Dovoljenje-za-zacasno-prebivanje-zaradi-studija-44.-clen.pdf)",
                "en": "**Required:** Passport, proof of enrolment, Slovenian address and personal details.\n\nDownload the official form. Enter the required personal, study, address, insurance and financial details, then sign it.\n\n**Result:** Completed and signed application.\n\n[Infotujci](https://infotujci.si/wp-content/uploads/2026/06/11d3d-Dovoljenje-za-zacasno-prebivanje-zaradi-studija-44.-clen.pdf)",
                "sr": "**Potrebno:** Pasoš, potvrda o upisu, adresa u Sloveniji i lični podaci.\n\nPreuzmi zvanični obrazac, unesi tražene lične podatke i podatke o studiranju, adresi, osiguranju i izdržavanju, pa ga potpiši.\n\n**Dobijeno:** Popunjen i potpisan zahtev.\n\n[Infotujci](https://infotujci.si/wp-content/uploads/2026/06/11d3d-Dovoljenje-za-zacasno-prebivanje-zaradi-studija-44.-clen.pdf)"
            }'::jsonb
        ),
        (
            'prvo_dovoljenje',
            'submission',
            9,
            '{
                "sl": "Oddaj prošnjo za dovoljenje",
                "en": "Submit the residence permit application",
                "sr": "Predaj zahtev za privremeni boravak"
            }'::jsonb,
            '{
                "sl": "**Potrebno:** Podpisana prošnja, veljaven potni list ali overjena kopija, potrdilo o vpisu, dokazilo o zavarovanju, potrdilo iz kazenske evidence z overjenim prevodom, dokazilo o sredstvih in biometrična fotografija.\n\nČe v Sloveniji zakonito prebivaš, se o oddaji pred iztekom dovoljenega bivanja dogovori z upravno enoto. Za oddajo iz Srbije preveri postopek pri Veleposlaništvu Slovenije v Beogradu. Ob oddaji predloži dokazila, uredi zajem prstnih odtisov in plačaj takso. Če organ zahteva dopolnitev, jo oddaj v določenem roku. Pri pravočasni oddaji v Sloveniji potrdilo omogoča prebivanje do odločitve. Pred potovanjem preveri pogoje ponovnega vstopa.\n\n**Rezultat:** Potrdilo o vloženi prošnji.\n\n[GOV.SI](https://www.gov.si/sr/predstavnistva/ambasada-republike-slovenije-u-beogradu/informacije-o-vizi/) · [Infotujci](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/)",
                "en": "**Required:** Signed form, valid passport or certified copy, proof of enrolment, insurance evidence, criminal record certificate with a certified translation, proof of funds and a biometric photograph.\n\nIf you are legally staying in Slovenia, arrange submission with an administrative unit before that stay expires. If applying from Serbia, check the instructions from the Slovenian Embassy in Belgrade. Submit the documents, provide fingerprints and pay the fee. Supply any further documents by the stated deadline. A receipt issued for a timely application in Slovenia allows you to stay while the application is decided. Check re-entry rules before travelling.\n\n**Result:** Application receipt.\n\n[GOV.SI](https://www.gov.si/sr/predstavnistva/ambasada-republike-slovenije-u-beogradu/informacije-o-vizi/) · [Infotujci](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/)",
                "sr": "**Potrebno:** Potpisan zahtev, važeći pasoš ili overena kopija, potvrda o upisu, dokaz o osiguranju, uverenje o nekažnjavanju sa overenim prevodom, dokaz o sredstvima i biometrijska fotografija.\n\nAko zakonito boraviš u Sloveniji, dogovori predaju u Upravnoj enoti pre isteka dozvoljenog boravka. Za predaju iz Srbije proveri postupak kod Ambasade Slovenije u Beogradu. Predaj dokumentaciju, daj otiske prstiju i plati taksu. Ako službenik zatraži dopunu, dostavi je u roku. Potvrda o blagovremeno podnetom zahtevu u Sloveniji omogućava boravak do odluke. Pre putovanja proveri uslove za ponovni ulazak.\n\n**Dobijeno:** Potvrda o podnetom zahtevu.\n\n[GOV.SI](https://www.gov.si/sr/predstavnistva/ambasada-republike-slovenije-u-beogradu/informacije-o-vizi/) · [Infotujci](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/)"
            }'::jsonb
        ),
        (
            'prvo_dovoljenje',
            'collection',
            10,
            '{
                "sl": "Prevzemi dovoljenje za prebivanje",
                "en": "Collect the residence permit",
                "sr": "Preuzmi dozvolu za privremeni boravak"
            }'::jsonb,
            '{
                "sl": "**Potrebno:** Veljaven potni list in potrdilo o oddani prošnji.\n\nPo odobritvi počakaj na obvestilo in kartico osebno prevzemi na navedenem mestu. Dovoljenje se izda za čas študija, največ za eno leto naenkrat. Za podaljšanje zaprosi pred iztekom.\n\n**Rezultat:** Biometrična kartica dovoljenja za začasno prebivanje.\n\n[Infotujci](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/)",
                "en": "**Required:** Valid passport and application receipt.\n\nOnce approved, wait for the collection notice and collect the card in person at the specified location. The permit covers the study period for up to one year at a time. Apply for renewal before it expires.\n\n**Result:** Biometric temporary residence permit card.\n\n[Infotujci](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/)",
                "sr": "**Potrebno:** Važeći pasoš i potvrda o podnetom zahtevu.\n\nPosle odobrenja sačekaj obaveštenje i lično preuzmi karticu na navedenom mestu. Dozvola se izdaje za period studiranja, do godinu dana, i može se produžiti. Podnesi zahtev za produženje pre isteka.\n\n**Dobijeno:** Biometrijska kartica dozvole za privremeni boravak.\n\n[Infotujci](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/)"
            }'::jsonb
        ),
        (
            'podaljsanje_dovoljenja',
            'check-renewal',
            1,
            '{
                "sl": "Preveri rok za podaljšanje",
                "en": "Check your renewal deadline",
                "sr": "Proveri rok za produženje"
            }'::jsonb,
            '{
                "sl": "Preveri datum izteka trenutnega dovoljenja in pridobi potrdilo o vpisu za novo študijsko leto. Vlogo oddaj pred iztekom dovoljenja.\n\n[Infotujci](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/)",
                "en": "Check your current permit''s expiration date and obtain proof of enrolment for the new academic year. Apply before the current permit expires.\n\n[Infotujci](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/)",
                "sr": "Proveri datum isteka dozvole i pribavi potvrdu o upisu za novu akademsku godinu. Podnesi zahtev pre isteka postojeće dozvole.\n\n[Infotujci](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/)"
            }'::jsonb
        ),
        (
            'podaljsanje_dovoljenja',
            'prepare-renewal',
            2,
            '{
                "sl": "Pripravi vlogo in dokazila",
                "en": "Prepare the application and supporting documents",
                "sr": "Pripremi zahtev i prateće dokaze"
            }'::jsonb,
            '{
                "sl": "Izpolni in podpiši obrazec za podaljšanje zaradi študija. Pripravi veljaven potni list, potrdilo o vpisu, dokazili o zavarovanju in sredstvih za preživljanje ter ustrezno fotografijo. Pri upravni enoti preveri, katera dodatna dokazila veljajo za tvoj primer.\n\n[Infotujci](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/)",
                "en": "Complete and sign the study permit renewal form. Prepare your valid passport, enrolment certificate, proof of insurance and financial means, and an appropriate photograph. Ask the administrative unit which additional documents apply to you.\n\n[Infotujci](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/)",
                "sr": "Popuni i potpiši zahtev za produženje studentske dozvole. Pripremi važeći pasoš, potvrdu o upisu, dokaze o osiguranju i sredstvima za izdržavanje i odgovarajuću fotografiju. Proveri u Upravnoj enoti da li traže dodatne priloge za tvoj slučaj.\n\n[Infotujci](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/)"
            }'::jsonb
        ),
        (
            'podaljsanje_dovoljenja',
            'submit-renewal',
            3,
            '{
                "sl": "Oddaj prošnjo za podaljšanje",
                "en": "Submit the renewal application",
                "sr": "Predaj zahtev za produženje"
            }'::jsonb,
            '{
                "sl": "Dogovori se z upravno enoto in oddaj podpisano vlogo z dokazili pred iztekom dovoljenja. Ob oddaji preveri takso in shrani potrdilo o vložitvi. Dopolnitev oddaj v roku, če jo organ zahteva.\n\n[Infotujci](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/)",
                "en": "Arrange submission with the administrative unit and apply with your supporting documents before expiry. Check the fee and retain the filing receipt. Respond by the stated deadline if the authority asks for more evidence.\n\n[Infotujci](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/)",
                "sr": "Dogovori predaju u Upravnoj enoti i predaj potpisani zahtev sa prilozima pre isteka dozvole. Proveri taksu i sačuvaj potvrdu o predaji. Dostavi dopunu u roku ako je organ zatraži.\n\n[Infotujci](https://infotujci.si/vsebina/drzavljani-izven-eu/dovoljenje-za-prebivanje/dovoljenje-za-zacasno-prebivanje-zaradi-studija/)"
            }'::jsonb
        ),
        (
            'bancni_racun',
            'choose-bank',
            1,
            '{
                "sl": "Izberi banko in vrsto računa",
                "en": "Choose a bank and account type",
                "sr": "Izaberi banku i vrstu računa"
            }'::jsonb,
            '{
                "sl": "Primerjaj stroške in pogoje. Če zakonito prebivaš v EU in izpolnjuješ pogoje, lahko pri banki vprašaš tudi za osnovni plačilni račun.\n\n[Banka Slovenije](https://www.bsi.si/sl/fizicne-osebe/pravica-do-osnovnega-placilnega-racuna)",
                "en": "Compare fees and terms. If you reside legally in the EU and meet the eligibility conditions, ask the bank about a basic payment account.\n\n[Banka Slovenije](https://www.bsi.si/sl/fizicne-osebe/pravica-do-osnovnega-placilnega-racuna)",
                "sr": "Uporedi troškove i uslove. Ako zakonito boraviš u EU i ispunjavaš uslove, možeš se u banci raspitati i za osnovni platni račun.\n\n[Banka Slovenije](https://www.bsi.si/sl/fizicne-osebe/pravica-do-osnovnega-placilnega-racuna)"
            }'::jsonb
        ),
        (
            'bancni_racun',
            'prepare-bank-documents',
            2,
            '{
                "sl": "Pripravi listine za banko",
                "en": "Prepare documents for the bank",
                "sr": "Pripremi dokumente za banku"
            }'::jsonb,
            '{
                "sl": "Pripravi veljaven osebni dokument in podatek o davčni številki. Pri izbrani banki preveri, katero dokazilo o zakonitem prebivanju ali drugo listino potrebuje za tvoj primer. Za slovensko davčno številko sledi navodilom FURS.\n\n[FURS](https://www.fu.gov.si/zivljenjski_dogodki_prebivalci/pridobitev_davcne_stevilke_za_tujca/)",
                "en": "Prepare valid identification and your tax identification number. Ask the bank what proof of lawful residence or other documents it needs in your case. Follow FURS instructions if you need a Slovenian tax number.\n\n[FURS](https://www.fu.gov.si/zivljenjski_dogodki_prebivalci/pridobitev_davcne_stevilke_za_tujca/)",
                "sr": "Pripremi važeći lični dokument i podatak o poreskom broju. Proveri kod izabrane banke koji dokaz o zakonitom boravku ili drugi dokument traži za tvoj slučaj. Ako ti treba slovenački poreski broj, prati uputstvo FURS-a.\n\n[FURS](https://www.fu.gov.si/zivljenjski_dogodki_prebivalci/pridobitev_davcne_stevilke_za_tujca/)"
            }'::jsonb
        ),
        (
            'bancni_racun',
            'submit-bank-application',
            3,
            '{
                "sl": "Oddaj zahtevo za odprtje računa",
                "en": "Apply to open the account",
                "sr": "Podnesi zahtev za otvaranje računa"
            }'::jsonb,
            '{
                "sl": "Pri banki oddaj zahtevo in pokaži zahtevane listine. Pred podpisom preveri stroške in pogoje. Če uveljavljaš pravico do osnovnega plačilnega računa, to izrecno navedi.\n\n[Banka Slovenije](https://www.bsi.si/sl/fizicne-osebe/pravica-do-osnovnega-placilnega-racuna)",
                "en": "Apply at the bank and present the requested documents. Review fees and terms before signing. If you are applying for a basic payment account, specify that account type.\n\n[Banka Slovenije](https://www.bsi.si/sl/fizicne-osebe/pravica-do-osnovnega-placilnega-racuna)",
                "sr": "Podnesi zahtev banci i pokaži tražene dokumente. Proveri troškove i uslove pre potpisivanja. Ako tražiš osnovni platni račun, navedi tu vrstu računa.\n\n[Banka Slovenije](https://www.bsi.si/sl/fizicne-osebe/pravica-do-osnovnega-placilnega-racuna)"
            }'::jsonb
        )
),
written_steps as (
    insert into public.koraki (id, postopek_id, vrstni_red, naziv, opis, ciljna_skupina)
    select md5('auslender-si:step:' || seed.process_code || ':' || seed.step_code)::uuid,
           process.id, seed.position, seed.title, seed.description, process.ciljna_skupina
    from seed_steps as seed
    join public.postopki as process on process.koda = seed.process_code
    on conflict (id) do update
    set vrstni_red = excluded.vrstni_red, naziv = excluded.naziv, opis = excluded.opis,
        ciljna_skupina = excluded.ciljna_skupina
    returning id, postopek_id
),
completion_steps (document_code, step_code) as (
    values
        ('enrolment-certificate', 'enrollment'),
        ('passport', 'passport'),
        ('srb-si-03', 'insurance'),
        ('criminal-record-certificate', 'criminal-record'),
        ('means-evidence', 'financial-means'),
        ('biometric-photo', 'photo'),
        ('study-application-form', 'application-form')
),
seed_documents (id_namespace, document_code, title, summary, details, authority, form_url) as (
    values
        (
            'prvo_dovoljenje',
            'identity',
            '{
                "sl": "Osebni dokument",
                "en": "Identification document",
                "sr": "Lični dokument"
            }'::jsonb,
            '{
                "sl": "Dokazilo o identiteti.",
                "en": "Proof of identity.",
                "sr": "Dokaz o identitetu."
            }'::jsonb,
            '{
                "sl": "Pripravi veljavno osebno izkaznico ali drug sprejemljiv osebni dokument.",
                "en": "Prepare a valid identity card or another accepted form of identification.",
                "sr": "Pripremi važeću ličnu kartu ili drugi dokument koji ustanova prihvata."
            }'::jsonb,
            '{
                "sl": "Pristojni organ za osebne dokumente",
                "en": "Relevant identity document authority",
                "sr": "Nadležni organ za lične dokumente"
            }'::jsonb,
            null
        ),
        (
            'prvo_dovoljenje',
            'enrolment-paperwork',
            '{
                "sl": "Dokumentacija za vpis",
                "en": "Enrolment paperwork",
                "sr": "Dokumentacija za upis"
            }'::jsonb,
            '{
                "sl": "Listine za dokončanje vpisa.",
                "en": "Documents needed to complete enrolment.",
                "sr": "Dokumentacija za završetak upisa."
            }'::jsonb,
            '{
                "sl": "Seznam zahtevanih listin preveri pri fakulteti.",
                "en": "Ask the faculty for its list of required documents.",
                "sr": "Proveri spisak potrebnih dokumenata kod fakulteta."
            }'::jsonb,
            '{
                "sl": "Fakulteta",
                "en": "Faculty",
                "sr": "Fakultet"
            }'::jsonb,
            null
        ),
        (
            'prvo_dovoljenje',
            'passport',
            '{
                "sl": "Veljaven potni list",
                "en": "Valid passport",
                "sr": "Važeći pasoš"
            }'::jsonb,
            '{
                "sl": "Izvirnik ali overjena kopija.",
                "en": "Original or certified copy.",
                "sr": "Original ili overena kopija."
            }'::jsonb,
            '{
                "sl": "Pripravi izvirnik in preveri veljavnost. Po potrebi zaprosi za nov potni list.",
                "en": "Prepare the original and check its validity. Apply for a new passport if necessary.",
                "sr": "Pripremi original i proveri važenje. Ako je potrebno, zatraži novi pasoš."
            }'::jsonb,
            '{
                "sl": "MUP Srbije",
                "en": "Serbian Ministry of Interior",
                "sr": "MUP Srbije"
            }'::jsonb,
            null
        ),
        (
            'prvo_dovoljenje',
            'enrolment-certificate',
            '{
                "sl": "Potrdilo o vpisu",
                "en": "Certificate of enrolment",
                "sr": "Potvrda o upisu na fakultet"
            }'::jsonb,
            '{
                "sl": "Dokazilo o vpisu v tekoče študijsko leto.",
                "en": "Proof of enrolment for the current academic year.",
                "sr": "Dokaz o upisu za tekuću akademsku godinu."
            }'::jsonb,
            '{
                "sl": "Pridobi ga v referatu ali v študentskem informacijskem sistemu, če je na voljo.",
                "en": "Request it from student services or download it from the student system if available.",
                "sr": "Zatraži je u studentskoj službi ili preuzmi iz studentskog sistema ako je dostupna."
            }'::jsonb,
            '{
                "sl": "Študentski referat",
                "en": "Student services",
                "sr": "Studentska služba"
            }'::jsonb,
            null
        ),
        (
            'prvo_dovoljenje',
            'health-card',
            '{
                "sl": "Srbska zdravstvena kartica",
                "en": "Serbian health insurance card",
                "sr": "Srpska zdravstvena kartica"
            }'::jsonb,
            '{
                "sl": "Dokazilo o zdravstvenem zavarovanju v Srbiji.",
                "en": "Evidence of health insurance in Serbia.",
                "sr": "Dokaz o zdravstvenom osiguranju u Srbiji."
            }'::jsonb,
            '{
                "sl": "Za obisk RFZO pripravi veljavno kartico.",
                "en": "Have your valid card ready when visiting RFZO.",
                "sr": "Pripremi važeću karticu za odlazak u RFZO."
            }'::jsonb,
            '{
                "sl": "RFZO",
                "en": "RFZO",
                "sr": "RFZO"
            }'::jsonb,
            null
        ),
        (
            'prvo_dovoljenje',
            'fee-proof',
            '{
                "sl": "Dokazilo o plačani taksi",
                "en": "Proof of fee payment",
                "sr": "Dokaz o uplati takse"
            }'::jsonb,
            '{
                "sl": "Dokazilo, če je za izdajo potrdila zahtevano plačilo.",
                "en": "Evidence if a fee is required for the certificate.",
                "sr": "Dokaz ako se za izdavanje uverenja traži uplata."
            }'::jsonb,
            '{
                "sl": "Plačilo uredi po navodilih MUP-a ali eUprave in shrani potrdilo.",
                "en": "Follow the Ministry of Interior or eUprava payment instructions and keep the receipt.",
                "sr": "Plati po instrukcijama MUP-a ili eUprave i sačuvaj potvrdu."
            }'::jsonb,
            '{
                "sl": "MUP Srbije",
                "en": "Serbian Ministry of Interior",
                "sr": "MUP Srbije"
            }'::jsonb,
            null
        ),
        (
            'prvo_dovoljenje',
            'parent-id',
            '{
                "sl": "Osebni dokument starša",
                "en": "Parent’s identification",
                "sr": "Lični dokument roditelja"
            }'::jsonb,
            '{
                "sl": "Potreben pri pripravi izjave starša.",
                "en": "Used when preparing a parental support statement.",
                "sr": "Koristi se za pripremu izjave roditelja."
            }'::jsonb,
            '{
                "sl": "Za overitev izjave pri notarju pripravi veljaven osebni dokument starša.",
                "en": "Have the parent’s valid identification ready for notarisation.",
                "sr": "Pripremi važeći lični dokument roditelja za overu izjave kod javnog beležnika."
            }'::jsonb,
            '{
                "sl": "Javni notar",
                "en": "Public notary",
                "sr": "Javni beležnik"
            }'::jsonb,
            null
        ),
        (
            'prvo_dovoljenje',
            'criminal-record-certificate',
            '{
                "sl": "Potrdilo iz kazenske evidence",
                "en": "Criminal record certificate",
                "sr": "Uverenje o nekažnjavanju"
            }'::jsonb,
            '{
                "sl": "Z overjenim prevodom v slovenščino. Ob oddaji ne sme biti starejše od treh mesecev.",
                "en": "With a certified Slovenian translation. The certificate must be no more than three months old at submission.",
                "sr": "Sa overenim prevodom na slovenački. Pri predaji ne sme biti starije od tri meseca."
            }'::jsonb,
            '{
                "sl": "Pridobi ga pri srbskem MUP-u ali prek eUprave in priloži overjen prevod sodnega tolmača.",
                "en": "Request it from the Serbian police or via eUprava and include a certified translation.",
                "sr": "Pribavi ga u MUP-u ili preko eUprave i priloži overeni prevod sudskog tumača."
            }'::jsonb,
            '{
                "sl": "MUP Srbije",
                "en": "Serbian Ministry of Interior",
                "sr": "MUP Srbije"
            }'::jsonb,
            null
        ),
        (
            'prvo_dovoljenje',
            'means-evidence',
            '{
                "sl": "Dokazilo o sredstvih za preživljanje",
                "en": "Proof of financial means",
                "sr": "Dokaz o finansijskom izdržavanju"
            }'::jsonb,
            '{
                "sl": "Overjena in prevedena izjava starša o preživljanju ali drugo ustrezno dokazilo o sredstvih.",
                "en": "Notarised and translated parental support statement or other suitable evidence of funds.",
                "sr": "Overena i prevedena izjava roditelja ili drugi odgovarajući dokaz o finansijskim sredstvima."
            }'::jsonb,
            '{
                "sl": "Glede na podlago pripravi prevedeno in overjeno izjavo, potrdilo o štipendiji, dohodku ali sredstvih na računu.",
                "en": "Depending on your circumstances, prepare a notarised and translated statement, scholarship evidence, income evidence or a bank statement.",
                "sr": "U zavisnosti od osnova, pripremi overenu prevedenu izjavu, dokaz o stipendiji, prihodima ili sredstvima na računu."
            }'::jsonb,
            '{
                "sl": "Izdajatelj dokazila ali notar",
                "en": "Evidence issuer or notary",
                "sr": "Izdavalac dokaza ili javni beležnik"
            }'::jsonb,
            null
        ),
        (
            'prvo_dovoljenje',
            'study-application-form',
            '{
                "sl": "Izpolnjena in podpisana prošnja za izdajo dovoljenja za začasno prebivanje zaradi študija",
                "en": "Completed and signed application for a temporary residence permit for studies",
                "sr": "Popunjen i potpisan zahtev za izdavanje dozvole za privremeni boravak na osnovu studiranja"
            }'::jsonb,
            '{
                "sl": "Uradni obrazec, ki ga izpolniš in podpišeš.",
                "en": "Official form to complete and sign.",
                "sr": "Zvanični obrazac „Prošnja za izdajo dovoljenja za začasno prebivanje zaradi študija“."
            }'::jsonb,
            '{
                "sl": "Prenesi obrazec Infotujci in ga podpisanega priloži k prošnji.",
                "en": "Download the Infotujci form and include the signed copy in your application.",
                "sr": "Preuzmi obrazac sa Infotujci i priloži potpisani primerak uz zahtev."
            }'::jsonb,
            '{
                "sl": "Upravna enota",
                "en": "Administrative unit",
                "sr": "Upravna enota"
            }'::jsonb,
            'https://infotujci.si/wp-content/uploads/2026/06/11d3d-Dovoljenje-za-zacasno-prebivanje-zaradi-studija-44.-clen.pdf'
        ),
        (
            'prvo_dovoljenje',
            'passport-copy',
            '{
                "sl": "Kopija potnega lista",
                "en": "Passport copy",
                "sr": "Kopija pasoša"
            }'::jsonb,
            '{
                "sl": "Kopija veljavnega potnega lista za vložitev prošnje.",
                "en": "Copy of the valid passport for the application.",
                "sr": "Kopija važećeg pasoša za predaju zahteva."
            }'::jsonb,
            '{
                "sl": "Pripravi kopijo in izvirnik. Pri upravni enoti preveri možnosti overitve kopije.",
                "en": "Prepare a copy and the original. Ask the administrative unit about copy certification.",
                "sr": "Pripremi kopiju i original. Kod Upravne enote proveri kako se kopija overava."
            }'::jsonb,
            '{
                "sl": "Upravna enota",
                "en": "Administrative unit",
                "sr": "Upravna enota"
            }'::jsonb,
            null
        ),
        (
            'prvo_dovoljenje',
            'srb-si-03',
            '{
                "sl": "Potrdilo o zdravstvenem zavarovanju",
                "en": "Proof of health insurance",
                "sr": "Potvrda o zdravstvenom osiguranju"
            }'::jsonb,
            '{
                "sl": "Obrazec SRB/SI 03 ali drugo ustrezno dokazilo o zavarovanju.",
                "en": "Form SRB/SI 03 or other suitable evidence of health insurance.",
                "sr": "Obrazac SRB/SI 03 ili drugi odgovarajući dokaz o osiguranju."
            }'::jsonb,
            '{
                "sl": "Veljaven obrazec pridobi pri pristojni poslovalnici RFZO.",
                "en": "Obtain a valid form from your local RFZO office.",
                "sr": "Važeći obrazac pribavi u nadležnoj filijali RFZO."
            }'::jsonb,
            '{
                "sl": "RFZO",
                "en": "RFZO",
                "sr": "RFZO"
            }'::jsonb,
            null
        ),
        (
            'prvo_dovoljenje',
            'certified-translations',
            '{
                "sl": "Overjeni prevodi",
                "en": "Certified translations",
                "sr": "Overeni prevodi"
            }'::jsonb,
            '{
                "sl": "Prevodi listin, za katere je prevod zahtevan.",
                "en": "Translations of documents for which translation is required.",
                "sr": "Prevodi isprava za koje se traži prevod."
            }'::jsonb,
            '{
                "sl": "Overjene prevode sodnega tolmača priloži skupaj z izvirniki.",
                "en": "Submit the translator-certified versions alongside the originals.",
                "sr": "Overene prevode sudskog tumača priloži uz originale."
            }'::jsonb,
            '{
                "sl": "Sodni tolmač",
                "en": "Certified translator",
                "sr": "Sudski tumač"
            }'::jsonb,
            null
        ),
        (
            'prvo_dovoljenje',
            'biometric-photo',
            '{
                "sl": "Biometrična fotografija",
                "en": "Biometric photograph",
                "sr": "Biometrijska fotografija"
            }'::jsonb,
            '{
                "sl": "Velikost 35 × 45 mm.",
                "en": "Size: 35 × 45 mm.",
                "sr": "Dimenzije 35 × 45 mm."
            }'::jsonb,
            '{
                "sl": "Pripravi fotografijo velikosti 35 × 45 mm za slovensko dovoljenje za prebivanje.",
                "en": "Prepare a 35 × 45 mm photograph for the Slovenian residence permit.",
                "sr": "Pripremi fotografiju dimenzija 35 × 45 mm za slovenačku boravišnu dozvolu."
            }'::jsonb,
            '{
                "sl": "Fotografski studio",
                "en": "Photography studio",
                "sr": "Fotografski studio"
            }'::jsonb,
            null
        ),
        (
            'prvo_dovoljenje',
            'application-receipt',
            '{
                "sl": "Potrdilo o vloženi prošnji",
                "en": "Application receipt",
                "sr": "Potvrda o podnetom zahtevu"
            }'::jsonb,
            '{
                "sl": "Dokazilo o oddani prošnji za dovoljenje.",
                "en": "Evidence that the permit application was submitted.",
                "sr": "Dokaz da je zahtev za dozvolu podnet."
            }'::jsonb,
            '{
                "sl": "Potrdilo, ki ga prejmeš ob oddaji, shrani do prevzema dovoljenja.",
                "en": "Keep the receipt from submission until you collect your residence permit.",
                "sr": "Potvrdu koju dobiješ pri predaji sačuvaj do preuzimanja dozvole."
            }'::jsonb,
            '{
                "sl": "Upravna enota",
                "en": "Administrative unit",
                "sr": "Upravna enota"
            }'::jsonb,
            null
        ),
        (
            'dodatni_studentski_koraki',
            'residence-permit',
            '{
                "sl": "Dovoljenje za začasno prebivanje",
                "en": "Temporary residence permit",
                "sr": "Dozvola za privremeni boravak"
            }'::jsonb,
            '{
                "sl": "Dokazilo o dovoljenju za začasno prebivanje v Sloveniji.",
                "en": "Evidence of permission to reside temporarily in Slovenia.",
                "sr": "Dokaz o odobrenom privremenom boravku u Sloveniji."
            }'::jsonb,
            '{
                "sl": "Za prijavo naslova pripravi veljavno kartico dovoljenja.",
                "en": "Prepare your valid permit card for address registration.",
                "sr": "Za prijavu adrese pripremi važeću karticu dozvole."
            }'::jsonb,
            '{
                "sl": "Upravna enota",
                "en": "Administrative unit",
                "sr": "Upravna enota"
            }'::jsonb,
            null
        ),
        (
            'podaljsanje_dovoljenja',
            'study-renewal-form',
            '{
                "sl": "Podpisana prošnja za podaljšanje zaradi študija",
                "en": "Signed study permit renewal application",
                "sr": "Potpisan zahtev za produženje studentske dozvole"
            }'::jsonb,
            '{
                "sl": "Izpolni obrazec in ga podpiši za tekočo vlogo.",
                "en": "Complete and sign the form for this application.",
                "sr": "Popuni i potpiši obrazac za ovu prijavu."
            }'::jsonb,
            '{
                "sl": "Izpolni obrazec in ga podpiši za tekočo vlogo.",
                "en": "Complete and sign the form for this application.",
                "sr": "Popuni i potpiši obrazac za ovu prijavu."
            }'::jsonb,
            '{
                "sl": "Upravna enota",
                "en": "Administrative unit",
                "sr": "Upravna enota"
            }'::jsonb,
            'https://infotujci.si/wp-content/uploads/2026/06/11d3d-Dovoljenje-za-zacasno-prebivanje-zaradi-studija-44.-clen.pdf'
        ),
        (
            'podaljsanje_dovoljenja',
            'health-insurance-evidence',
            '{
                "sl": "Dokazilo o ustreznem zdravstvenem zavarovanju",
                "en": "Proof of adequate health insurance",
                "sr": "Dokaz o odgovarajućem zdravstvenom osiguranju"
            }'::jsonb,
            '{
                "sl": "Dokazilo mora izkazovati kritje vsaj nujnih zdravstvenih storitev v Sloveniji.",
                "en": "Provide evidence covering at least emergency healthcare in Slovenia.",
                "sr": "Priloži dokaz koji pokriva najmanje hitne zdravstvene usluge u Sloveniji."
            }'::jsonb,
            '{
                "sl": "Dokazilo mora izkazovati kritje vsaj nujnih zdravstvenih storitev v Sloveniji.",
                "en": "Provide evidence covering at least emergency healthcare in Slovenia.",
                "sr": "Priloži dokaz koji pokriva najmanje hitne zdravstvene usluge u Sloveniji."
            }'::jsonb,
            '{
                "sl": "Pristojni nosilec zdravstvenega zavarovanja",
                "en": "Competent health insurance provider",
                "sr": "Nadležni pružalac zdravstvenog osiguranja"
            }'::jsonb,
            null
        ),
        (
            'bancni_racun',
            'tax-number',
            '{
                "sl": "Davčna številka",
                "en": "Tax identification number",
                "sr": "Poreski identifikacioni broj"
            }'::jsonb,
            '{
                "sl": "Pripravi podatek in dokazilo, če ga banka zahteva.",
                "en": "Have your tax number and any evidence the bank requests.",
                "sr": "Pripremi poreski broj i potvrdu ako je banka traži."
            }'::jsonb,
            '{
                "sl": "Pripravi podatek in dokazilo, če ga banka zahteva.",
                "en": "Have your tax number and any evidence the bank requests.",
                "sr": "Pripremi poreski broj i potvrdu ako je banka traži."
            }'::jsonb,
            '{
                "sl": "FURS",
                "en": "Financial Administration of Slovenia",
                "sr": "Finansijska uprava Slovenije (FURS)"
            }'::jsonb,
            null
        )
),
written_documents as (
    insert into public.dokumenti (
        id, naziv, kratek_opis, podroben_opis, pristojna_ustanova, obrazec_url, zakljuci_korak_id
    )
    select md5('auslender-si:document:' || seed.id_namespace || ':' || seed.document_code)::uuid,
           seed.title, seed.summary, seed.details, seed.authority, seed.form_url, completed_step.id
    from seed_documents as seed
    left join completion_steps as completion on completion.document_code = seed.document_code
    left join written_steps as completed_step
        on completed_step.id = md5('auslender-si:step:prvo_dovoljenje:' || completion.step_code)::uuid
    on conflict (id) do update
    set naziv = excluded.naziv, kratek_opis = excluded.kratek_opis, podroben_opis = excluded.podroben_opis,
        pristojna_ustanova = excluded.pristojna_ustanova, obrazec_url = excluded.obrazec_url,
        zakljuci_korak_id = excluded.zakljuci_korak_id
    returning id
),
seed_links (process_code, step_code, document_code, role, required) as (
    values
        ('prvo_dovoljenje', 'enrollment', 'identity', 'potreban', true),
        ('prvo_dovoljenje', 'enrollment', 'enrolment-paperwork', 'potreban', true),
        ('prvo_dovoljenje', 'enrollment', 'enrolment-certificate', 'dobijate', true),
        ('prvo_dovoljenje', 'passport', 'identity', 'potreban', true),
        ('prvo_dovoljenje', 'passport', 'passport', 'potreban', false),
        ('prvo_dovoljenje', 'passport', 'passport', 'dobijate', true),
        ('prvo_dovoljenje', 'passport', 'passport-copy', 'dobijate', true),
        ('prvo_dovoljenje', 'insurance', 'enrolment-certificate', 'potreban', true),
        ('prvo_dovoljenje', 'insurance', 'health-card', 'potreban', true),
        ('prvo_dovoljenje', 'insurance', 'identity', 'potreban', true),
        ('prvo_dovoljenje', 'insurance', 'srb-si-03', 'dobijate', true),
        ('prvo_dovoljenje', 'criminal-record', 'identity', 'potreban', true),
        ('prvo_dovoljenje', 'criminal-record', 'fee-proof', 'potreban', false),
        ('prvo_dovoljenje', 'criminal-record', 'criminal-record-certificate', 'dobijate', true),
        ('prvo_dovoljenje', 'financial-means', 'parent-id', 'potreban', false),
        ('prvo_dovoljenje', 'financial-means', 'means-evidence', 'dobijate', true),
        ('prvo_dovoljenje', 'translations', 'criminal-record-certificate', 'potreban', true),
        ('prvo_dovoljenje', 'translations', 'means-evidence', 'potreban', false),
        ('prvo_dovoljenje', 'translations', 'certified-translations', 'dobijate', true),
        ('prvo_dovoljenje', 'photo', 'biometric-photo', 'dobijate', true),
        ('prvo_dovoljenje', 'application-form', 'passport', 'potreban', true),
        ('prvo_dovoljenje', 'application-form', 'enrolment-certificate', 'potreban', true),
        ('prvo_dovoljenje', 'application-form', 'study-application-form', 'za_preuzimanje', false),
        ('prvo_dovoljenje', 'application-form', 'study-application-form', 'dobijate', true),
        ('prvo_dovoljenje', 'submission', 'enrolment-certificate', 'potreban', true),
        ('prvo_dovoljenje', 'submission', 'passport', 'potreban', true),
        ('prvo_dovoljenje', 'submission', 'srb-si-03', 'potreban', true),
        ('prvo_dovoljenje', 'submission', 'criminal-record-certificate', 'potreban', true),
        ('prvo_dovoljenje', 'submission', 'means-evidence', 'potreban', true),
        ('prvo_dovoljenje', 'submission', 'biometric-photo', 'potreban', true),
        ('prvo_dovoljenje', 'submission', 'study-application-form', 'potreban', true),
        ('prvo_dovoljenje', 'submission', 'application-receipt', 'dobijate', true),
        ('prvo_dovoljenje', 'collection', 'passport', 'potreban', true),
        ('prvo_dovoljenje', 'collection', 'application-receipt', 'potreban', true),
        ('prvo_dovoljenje', 'collection', 'residence-permit', 'dobijate', true),
        ('podaljsanje_dovoljenja', 'check-renewal', 'residence-permit', 'potreban', true),
        ('podaljsanje_dovoljenja', 'check-renewal', 'enrolment-certificate', 'potreban', false),
        ('podaljsanje_dovoljenja', 'prepare-renewal', 'passport', 'potreban', true),
        ('podaljsanje_dovoljenja', 'prepare-renewal', 'enrolment-certificate', 'potreban', true),
        ('podaljsanje_dovoljenja', 'prepare-renewal', 'health-insurance-evidence', 'potreban', true),
        ('podaljsanje_dovoljenja', 'prepare-renewal', 'means-evidence', 'potreban', true),
        ('podaljsanje_dovoljenja', 'prepare-renewal', 'biometric-photo', 'potreban', true),
        ('podaljsanje_dovoljenja', 'prepare-renewal', 'study-renewal-form', 'za_preuzimanje', false),
        ('podaljsanje_dovoljenja', 'prepare-renewal', 'study-renewal-form', 'dobijate', true),
        ('podaljsanje_dovoljenja', 'submit-renewal', 'passport', 'potreban', true),
        ('podaljsanje_dovoljenja', 'submit-renewal', 'enrolment-certificate', 'potreban', true),
        ('podaljsanje_dovoljenja', 'submit-renewal', 'health-insurance-evidence', 'potreban', true),
        ('podaljsanje_dovoljenja', 'submit-renewal', 'means-evidence', 'potreban', true),
        ('podaljsanje_dovoljenja', 'submit-renewal', 'biometric-photo', 'potreban', true),
        ('podaljsanje_dovoljenja', 'submit-renewal', 'study-renewal-form', 'potreban', true),
        ('podaljsanje_dovoljenja', 'submit-renewal', 'residence-permit', 'potreban', false),
        ('bancni_racun', 'prepare-bank-documents', 'identity', 'potreban', true),
        ('bancni_racun', 'prepare-bank-documents', 'tax-number', 'potreban', true),
        ('bancni_racun', 'prepare-bank-documents', 'passport', 'potreban', false),
        ('bancni_racun', 'prepare-bank-documents', 'residence-permit', 'potreban', false),
        ('bancni_racun', 'submit-bank-application', 'identity', 'potreban', true),
        ('bancni_racun', 'submit-bank-application', 'tax-number', 'potreban', true),
        ('bancni_racun', 'submit-bank-application', 'residence-permit', 'potreban', false)
),
checklists (process_code, document_code, position) as (
    values
        ('prvo_dovoljenje', 'enrolment-certificate', 1),
        ('prvo_dovoljenje', 'passport', 2),
        ('prvo_dovoljenje', 'srb-si-03', 3),
        ('prvo_dovoljenje', 'criminal-record-certificate', 4),
        ('prvo_dovoljenje', 'means-evidence', 5),
        ('prvo_dovoljenje', 'biometric-photo', 6),
        ('prvo_dovoljenje', 'study-application-form', 7),
        ('podaljsanje_dovoljenja', 'study-renewal-form', 1),
        ('podaljsanje_dovoljenja', 'passport', 2),
        ('podaljsanje_dovoljenja', 'enrolment-certificate', 3),
        ('podaljsanje_dovoljenja', 'health-insurance-evidence', 4),
        ('podaljsanje_dovoljenja', 'means-evidence', 5),
        ('podaljsanje_dovoljenja', 'biometric-photo', 6),
        ('podaljsanje_dovoljenja', 'residence-permit', 7),
        ('bancni_racun', 'identity', 1),
        ('bancni_racun', 'tax-number', 2)
),
written_process_documents as (
    insert into public.postopek_dokumenti (postopek_id, dokument_id, polozaj_na_seznamu)
    select distinct process.id, document.id, checklist.position
    from seed_links as link
    join public.postopki as process on process.koda = link.process_code
    join seed_documents as seed on seed.document_code = link.document_code
    join written_documents as document
        on document.id = md5('auslender-si:document:' || seed.id_namespace || ':' || seed.document_code)::uuid
    left join checklists as checklist
        on checklist.process_code = link.process_code and checklist.document_code = link.document_code
    on conflict (postopek_id, dokument_id) do update
    set polozaj_na_seznamu = excluded.polozaj_na_seznamu
    returning postopek_id, dokument_id
)
insert into public.korak_dokumenti (postopek_id, korak_id, dokument_id, vloga, obvezen)
select step.postopek_id, step.id, membership.dokument_id, link.role, link.required
from seed_links as link
join written_steps as step
    on step.id = md5('auslender-si:step:' || link.process_code || ':' || link.step_code)::uuid
join seed_documents as seed on seed.document_code = link.document_code
join written_process_documents as membership
    on membership.postopek_id = step.postopek_id
    and membership.dokument_id = md5('auslender-si:document:' || seed.id_namespace || ':' || seed.document_code)::uuid
on conflict (korak_id, dokument_id, vloga) do update
set obvezen = excluded.obvezen;
