# Backend Auslender SI

## Lokalni zagon

Zaženi Docker Desktop. Iz mape `backend/` zaženi Supabase in preveri stanje.

```powershell
npx.cmd supabase@3.2.0 start
npx.cmd supabase@3.2.0 status
```

API je na [127.0.0.1:54321](http://127.0.0.1:54321/), [Supabase Studio](http://127.0.0.1:54323/) pa na vratih 54323. Sveža lokalna baza naloži migracije in podatke iz `supabase/seed.sql`. Če imaš obstoječo lokalno bazo, uporabi spodnje ukaze za posodobitev sheme in kataloga.

```powershell
npx.cmd supabase@3.2.0 migration up
python -X utf8 content/import_process.py content/study-permit/process.json --apply-local
```

The [content importer](content/README.md) generates the local seed from JSON and Markdown. The six-step study guide replaces the former demo catalog. An existing ten-step demo requires separate review before importing.

## Registracija in prijava

Supabase Auth upravlja e-pošto in geslo. Pri registraciji odjemalec v `options.data` pošlje `puno_ime` in dvočrkovno kodo `drzavljanstvo` iz tabele `drzave`. Baza za vsak račun ustvari profil v `uporabniki`, usklajuje e-poštni naslov in iz znane kode določi skupino `EU` ali `NON_EU`. Uporabnik brez državljanstva profil dopolni po prijavi. Sporočila za potrditev e-pošte in ponastavitev gesla so v lokalnem [Mailpitu](http://127.0.0.1:54324/).

Za Google OAuth v odjemalcu vrste **Web application** registriraj izvor `http://127.0.0.1:5173` in povratni URI `http://127.0.0.1:54321/auth/v1/callback`. V lokalni `backend/.env` nastavi `SUPABASE_AUTH_EXTERNAL_GOOGLE_CLIENT_ID` in `SUPABASE_AUTH_EXTERNAL_GOOGLE_CLIENT_SECRET`. Nato v razdelku `[auth.external.google]` datoteke `supabase/config.toml` nastavi `enabled = true` in znova zaženi Supabase. [Navodila Supabase za Google OAuth](https://supabase.com/docs/guides/auth/social-sign-in/auth-google#local-development)

## Katalog in napredek

- Za filtriran javni katalog uporabi RPC `katalog_postopkov`, na primer z `drzavljanstvo: 'RS'`. Brez kode države lahko uporabiš `skupina: 'EU'` ali `skupina: 'NON_EU'`. Z izbirnim parametrom `ustanova` (npr. `'upravna_enota'` ali `'furs'`) filtriraš po `ustanove.koda`.
- Za združevanje postopkov po ustanovah na rezultat RPC-ja dodaj relacijski izbor `postopek_ustanove(vrstni_red,ustanove(id,koda,naziv,ikona,vrstni_red))`. Pristojno ustanovo posameznega koraka prebereš prek `koraki(...,ustanove(id,koda,naziv))`. Polje `dokumenti.pristojna_ustanova` ostaja neodvisno in opisuje izdajatelja posamezne listine.
- Korake uredi po `koraki.vrstni_red`. Za hiter pregled korakov uporabi RPC `get_process_step_overview(procedure_id, target_group, requested_language)` (`id`, `slug`, `vrstni_red`, `obvezen`, `naziv`, `povzetek`, `jezik`). Podrobnosti posameznega koraka na zahtevo vrne `get_process_step_detail(procedure_id, step_id, target_group, requested_language)` (`id`, `podroben_opis`, `sekcije`, `viri`, `dokumenti`, `jezik`). Oba RPC-ja sta `SECURITY INVOKER`, normalizirata `bs`/`hr`/`cnr`/`mk` v `sr` in spoštujeta nadomestni vrstni red jezikov ter RLS.
- Za glavni seznam preberi `postopek_dokumenti(polozaj_na_seznamu,dokumenti(...))`, izberi zapise s položajem in jih uredi po njem. Dokumente posameznega koraka vrne `korak_dokumenti` z vlogo in oznako obveznosti.
- `uporabnik_postopki` hrani prijavo na postopek in podpira odjavo lastnika. `uporabnik_koraki` in `uporabnik_dokumenti` hranita napredek. Isti dokument ima skupen status in `vazi_do` v vseh postopkih.
- `dokumenti.zakljuci_korak_id` povezuje rezultat s korakom. Baza uskladi obe stanji pri označitvi, ponastavitvi ali brisanju. Sočasne spremembe prek obeh kontrolnikov za isti račun obdela zaporedno. Ključi obstoječega zapisa napredka so nespremenljivi.

## Terminalski API meni

V Windows dvoklikni [api-demo.cmd](api-demo.cmd). Iz mape `backend/` ga lahko zaženeš tudi z `node api-menu.mjs`. Potrebuješ Node.js in zagnan lokalni Supabase.

Prijavi se z e-pošto in geslom lokalnega računa, izberi postopek in vnesi številko koraka ali dokumenta, da spremeniš njegovo stanje. Ukaz `d 1` prikaže podrobnosti prve postavke, `0` pa te vrne v prejšnji meni. Terminal pokaže HTTP status in telo odgovora. Izpis skrije geslo in žetone.

## Backend testi

Iz mape `backend/` zaženi `python -B -m unittest discover -s content -v` za preverjanje vodnikov in datoteke `supabase/seed.sql`. Integracijski testi potrebujejo aktualne podatke iz te datoteke. Če ima `prvo_dovoljenje` deset korakov namesto šestih, preveri različico lokalnih podatkov. Za preizkus lahko uporabiš ločeno svežo lokalno instanco in tako ohraniš obstoječi napredek.

Test prebere državljanstvo iz profila prijavljenega uporabnika in ga pošlje funkciji `katalog_postopkov`. Za štiri objavljene postopke preveri naslednji vrstni red.

| Profil | Pričakovani postopki |
| --- | --- |
| Srbija (`RS`, `NON_EU`) | `prvo_dovoljenje`, `davcna_stevilka`, `prijava_zacasnega_prebivalisca`, `podaljsanje_dovoljenja`, `bank_account_nlb`, `bank_account_otp` |
| Hrvaška (`HR`, `EU`) | `davcna_stevilka`, `prijava_zacasnega_prebivalisca`, `eu_residence_registration`, `bank_account_nlb`, `bank_account_otp` |

Pri prvi izdaji dovoljenja test označi potni list (`passport`) kot pripravljen. Po ponovni prijavi poišče isti dokument na seznamu za podaljšanje in preveri `pripravljeno = true` v `uporabnik_dokumenti`. Stanje je vezano na uporabnika in dokument, zato je skupno obema postopkoma. Dvosmerno usklajevanje korakov in dokumentov testi preverijo z začasnimi povezanimi zapisi, ki jih po preizkusu odstranijo.

Pri zagnanem lokalnem Supabase-u iz mape `backend/` zaženi teste z Node.js.

```powershell
node --test tests/backend.test.mjs
```

For an isolated local Supabase stack on other loopback ports, set `AUSLENDERSI_TEST_API_PORT` and `AUSLENDERSI_TEST_MAILPIT_PORT` to the ports reported by that stack's CLI status.

Testi uporabljajo lokalna Supabase API in Mailpit ter po koncu odstranijo začasne račune in njihovo pošto. Test Google OAuth preverja konfiguracijo in odziv lokalnega ponudnika. Dejanska prijava v Google zahteva konfiguriran odjemalec OAuth in ročni preizkus.
