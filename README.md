# Auslender SI

[![CI](https://github.com/FZS187/AuslenderSI/actions/workflows/ci.yml/badge.svg)](https://github.com/FZS187/AuslenderSI/actions/workflows/ci.yml)

**Mobilni pomočnik za tuje študente v Sloveniji.**

Auslender SI je spletna in mobilna aplikacija (PWA + Android APK), ki tujim študentom pomaga pri urejanju ključnih administrativnih procesov v Sloveniji. Namesto iskanja razpršenih informacij po različnih portalih aplikacija združuje preverjena navodila po korakih, sezname potrebnih dokumentov, povezave do uradnih obrazcev ter AI asistenta na enem mestu.


## Glavne funkcionalnosti

* **Dostop za vse uporabnike (tudi brez prijave):** Pregled procesov, korakov, seznama dokumentov, uradnih obrazcev in uporaba AI asistenta brez obvezne registracije.
* **Prilagoditev glede na državljanstvo.** Aplikacija za državljane EU in tretjih držav prikaže ustrezne procese.
* **Interaktivni vodnik po korakih (Roadmap):** Jasen pregled poteka procesa od začetka do konca.
* **Seznam potrebnih dokumentov in podrobnosti:** Pojasnila o namenu dokumenta, načinu pridobitve, pristojni ustanovi ter neposredne povezave za prenos uradnih obrazcev.
* **Sledenje napredku (prijavljeni uporabniki):** Označevanje opravljenih korakov in pripravljenih dokumentov z vizualnim prikazom napredka.
* **Opomniki in obvestila (prijavljeni uporabniki):** Nastavitev opomnikov za pomembne roke in dokumente z obveščanjem prek e-pošte in potisnih obvestil (Push).
* **AI asistent (RAG):** Odgovarjanje na vprašanja uporabnikov izključno na podlagi preverjenih virov z navedbo povezav do uradnih dokumentov.
* **Večjezična podpora:** Uporabniški vmesnik in vsebine v slovenskem (`SL`), angleškem (`EN`) in srbskem (`SR`) jeziku.

---

## Tehnološki sklad

| Plast | Tehnologija |
|---|---|
| **Frontend (PWA)** | React (Vite), TypeScript, Tailwind CSS |
| **Mobilna aplikacija (APK)** | Capacitor |
| **Backend & Baza podatkov** | Supabase (PostgreSQL, Auth, Edge Functions, `pgvector`) |
| **AI Asistent** | Google Gemini API (RAG arhitektura) |
| **Obvestila** | E-pošta in potisna obvestila (Push) prek Supabase Edge Functions |
| **Gostovanje** | Vercel / Netlify |

---

## Dokumentacija

Podrobnejša projektna in tehnična dokumentacija se nahaja v mapi `dokumentacija/`:

* [Opis projekta, funkcionalnosti in delovni tok](dokumentacija/opis-in-funkcionalnosti.md)
* [Arhitektura sistema in načrtovane tehnologije](dokumentacija/arhitektura-in-tehnologije.md)
* [Podatkovni model](dokumentacija/podatkovni-model.md)
* [Backend in lokalni testi](backend/README.md)
* [Navodila za prispevanje in Git proces](CONTRIBUTING.md)

---

## Ekipa

* **Filip Sekulović**
* **Lola Novaković**
* **Veljko Stojanović**

---

## Stanje projekta

Repozitorij vsebuje spletno ogrodje, projekt Android in backend Supabase za prijavo, katalog in shranjevanje napredka. Lokalni začetni podatki vsebujejo vodiče za prvo študentsko dovoljenje za državljane Srbije, podaljšanje študentskega dovoljenja in odprtje bančnega računa v slovenščini, angleščini in srbščini.

[Podatkovni model](dokumentacija/podatkovni-model.md) opisuje shemo iz `backend/supabase/migrations/`.

## Kako zagnati projekt lokalno

- `frontend/` vsebuje React, TypeScript, Tailwind CSS, konfiguracijo PWA in odjemalca Supabase.
- `frontend/android/` vsebuje nativni projekt Capacitor.
- `backend/supabase/` vsebuje konfiguracijo, migracije in lokalne začetne podatke.

Za lokalni razvoj na Windows potrebuješ Node.js 22.12+ iz veje 22 ali Node.js 24+ ter Docker Desktop. Ukaze zaženi v PowerShellu.

### 1. Zaženi Supabase

Odpri Docker Desktop in počakaj, da se zažene. Nato iz korena repozitorija zaženi naslednje ukaze.

```powershell
cd backend
npx.cmd supabase@3.2.0 start
npx.cmd supabase@3.2.0 status
```

[Supabase Studio](http://127.0.0.1:54323/) omogoča pregled lokalne baze.

### 2. Nastavi povezavo s Supabase

Ob prvi nastavitvi v novem terminalu iz korena repozitorija kopiraj predlogo. Če `frontend/.env.local` že obstaja, ga odpri neposredno.

```powershell
Copy-Item frontend/.env.example frontend/.env.local
```

V `frontend/.env.local` nastavi `VITE_SUPABASE_URL` na **Project URL** iz izpisa `status` (privzeto `http://127.0.0.1:54321`) in `VITE_SUPABASE_PUBLISHABLE_KEY` na ključ **Publishable** iz istega izpisa.

### 3. Zaženi spletni vmesnik

V terminalu iz korena repozitorija zaženi naslednje ukaze.

```powershell
cd frontend
npm.cmd ci
npm.cmd run dev
```

Odpri [Auslender SI](http://127.0.0.1:5173/). Za ponovni zagon po prvi namestitvi zaženi Supabase in nato `npm.cmd run dev` iz mape `frontend/`.

### Preizkus PWA

V mapi `frontend/` zaženi `npm.cmd run build` in nato `npm.cmd run preview`. Predogled je privzeto na [vratih 4173](http://127.0.0.1:4173/), datoteke za objavo pa so v `frontend/dist/`.

### Android

Za gradnjo uporabi Android Studio, JDK 21 in Android SDK 36. V terminalu iz korena repozitorija zaženi naslednje ukaze po namestitvi odvisnosti v `frontend/`.

```powershell
cd frontend
npm.cmd run android:sync
npx.cmd cap open android
```

Za razvojni APK nastavi `JAVA_HOME` na JDK 21 in zaženi naslednje ukaze iz mape `frontend/android/`. Nastavi `ANDROID_HOME` na dejansko lokacijo SDK, če se razlikuje od privzete.

```powershell
$env:ANDROID_HOME = Join-Path $env:LOCALAPPDATA 'Android/Sdk'
.\gradlew.bat assembleDebug
```

Gradle shrani APK v `frontend/android/app/build/outputs/apk/debug/`.

---

## CI/CD in lokalno preverjanje

Repozitorij uporablja dva delovna toka GitHub Actions:

* **[`.github/workflows/ci.yml`](.github/workflows/ci.yml)** se samodejno zažene ob vsakem `push` dogodku in ob odprtju ali posodobitvi pull requesta v `main`. Sestavljen je iz treh opravil:
  * `frontend`: namestitev odvisnosti, `npm run lint`, Vitest testi (`npm test`), gradnja (`npm run build`) in objava artefakta `frontend-dist`.
  * `python`: statična analiza z `ruff`, preverjanje privzete vsebine z `import_process.py --preview` in zagon enotskih testov `unittest` pod `backend/content/`.
  * `backend`: zagon lokalnega Supabase z Dockerjem in izvedba integracijskih testov (`node --test`).
* **[`.github/workflows/build.yml`](.github/workflows/build.yml)** se zažene ročno (`workflow_dispatch`) ali ob potisku oznake `v*`. Izgradi razvojni Android APK (`app-debug.apk`), ga naloži kot artefakt `auslender-si-apk`, ob oznakah `v*` pa samodejno ustvari tudi GitHub Release s priloženim APK-jem.

### Kako lokalno ponoviti CI preverjanja

Ukaze zaženi v PowerShellu iz korena repozitorija (pred zagonom backend testov odpri Docker Desktop):

**Frontend (`frontend/`):**

```powershell
cd frontend
npm.cmd run lint
npm.cmd test
npm.cmd run build
```

**Python uvoznik vsebin (`backend/content/`):**

```powershell
ruff check --extend-ignore I001 backend/content
python backend/content/import_process.py backend/content/study-permit/process.json --preview
python -m unittest discover -s backend/content -p "test_*.py" -v
```

**Backend integracijski testi (`backend/`):**

```powershell
cd backend
npx.cmd supabase@3.2.0 start
node --test tests/backend.test.mjs
```

Po končanem testiranju lahko lokalni Supabase ustaviš z `npx.cmd supabase@3.2.0 stop --no-backup`.

### Prenos in namestitev Android APK iz GitHub Actions

1. **Ročna gradnja ali objava različice:**
   * Za ročno gradnjo v repozitoriju na GitHubu odpri **Actions → Build Android APK → Run workflow**, izberi želeno vejo in zaženi delovni tok.
   * Za uradno predajo ali objavo različice ustvari in potisni oznako oblike `v*` (npr. `v0.1.0`), kar poleg artefakta samodejno ustvari tudi **GitHub Release**.
2. **Prenos in priprava datoteke APK:**
   * Pri ročnem zagonu odpri zaključeni tek delovnega toka in v razdelku **Artifacts** prenesi `auslender-si-apk` ter razširi arhiv `.zip`, da dobiš datoteko `auslender-si-<oznaka-ali-veja>.apk`.
   * Pri objavljeni različici prenesi datoteko `.apk` neposredno iz razdelka **Releases**.
3. **Namestitev na napravo Android:**
   * Prenesi `.apk` na telefon Android (prek USB, lokalne mreže ali neposredno prek brskalnika).
   * Ob prvem poskusu namestitve v nastavitvah naprave dovoli **namestitev aplikacij iz neznanih virov** (*Install unknown apps*) za izbrani brskalnik oziroma upravitelja datotek.
   * Potrdi namestitev in po namestitvi zaženi aplikacijo **Auslender SI**, da preveriš delovanje na napravi.

> **Opomba glede konfiguracije okolja:** Dokler zaledje Supabase še ni gostovano v oblaku in skrivnosti repozitorija niso nastavljene, `build.yml` izpiše opozorilo v GitHub Actions ter vgradi nadomestne lokalne vrednosti (`http://127.0.0.1:54321` in `placeholder-key`), tako da se APK vedno uspešno zgradi. Ko bo produkcijski Supabase vzpostavljen, v **Settings → Secrets and variables → Actions** dodaj skrivnosti `VITE_SUPABASE_URL` in `VITE_SUPABASE_PUBLISHABLE_KEY`.
