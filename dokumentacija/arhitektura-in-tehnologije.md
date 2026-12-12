# Arhitektura sistema in načrtovane tehnologije

## 1. Pregled arhitekture

Aplikacija **Auslender SI** temelji na sodobni brezstrežniški (serverless) arhitekturi. Odjemalec je zasnovan kot **napredna spletna aplikacija (PWA)** z možnostjo pakiranja v **Android APK**, zaledni del pa temelji na platformi **Supabase** (PostgreSQL + `pgvector` + Edge Functions) in AI modelu **Google Gemini**.

```mermaid
flowchart LR
    subgraph Client ["Odjemalec: PWA / Android APK"]
        UI["React + Vite + Tailwind CSS"]
        CAP["Capacitor (APK in Push)"]
        UI <--> CAP
    end

    subgraph Backend ["Supabase (EU regija)"]
        AUTH["Supabase Auth"]
        DB[("PostgreSQL + pgvector")]
        EDGE["Supabase Edge Functions"]
        CRON["pg_cron / Scheduler"]
    end

    subgraph External ["Zunanje storitve"]
        GEMINI["Google Gemini API"]
        NOTIF["Email / Push storitev"]
    end

    UI <-->|"HTTPS / REST"| AUTH
    AUTH -->|"Ustvari ali uskladi profil uporabniki"| DB
    UI <-->|"Supabase API"| DB
    UI <-->|"Vprašanje za AI"| EDGE
    EDGE <-->|"Vektorsko iskanje (RAG)"| DB
    EDGE <-->|"Generiranje odgovora"| GEMINI
    CRON -->|"Preverjanje rokov"| EDGE
    EDGE -->|"Pošiljanje opomnikov"| NOTIF
```

---

## 2. Izbrane tehnologije in utemeljitev

### Frontend (PWA in mobilna aplikacija)
* **React (Vite) + TypeScript + Tailwind CSS:** Omogoča hiter razvoj odzivnega uporabniškega vmesnika, prilagojenega mobilnim zaslonom. TypeScript zagotavlja tipsko varnost med odjemalcem in zalednimi storitvami.
* **PWA (`vite-plugin-pwa`):** Aplikacija deluje neposredno v mobilnem brskalniku z možnostjo namestitve na domači zaslon (*Add to Home Screen*) brez potrebe po objavi v trgovinah App Store ali Google Play.
* **Capacitor:** Omogoča pakiranje iste spletne kode v namestitveno datoteko **Android `.apk`** ter dostop do nativnih zmožnosti naprave (npr. potisna obvestila).

### Zaledni sistem (Backend) in baza podatkov
* **Supabase (PostgreSQL).** `koraki.vrstni_red` določa vrstni red v postopku. `postopek_dokumenti` povezuje skupne dokumente s postopki, `korak_dokumenti` pa določa vlogo posamezne listine pri koraku. [Podatkovni model](podatkovni-model.md) · [Migracije](../backend/supabase/migrations/)
* **Dostop do podatkov.** Vlogi `anon` in `authenticated` lahko bereta javni katalog in ga filtrirata s funkcijo `katalog_postopkov`. RLS omeji dostop do profila `uporabniki`, prijav na postopke, napredka in opomnikov na lastnika računa.
* **Supabase Auth.** Upravlja registracijo in prijavo z e-pošto in geslom ali z računom Google. Prožilec na `auth.users` ustvari profil z istim UUID-jem in usklajuje e-poštni naslov.
* **Supabase Edge Functions (TypeScript):** Varno izvajanje zaledne logike (klici na Gemini API in pošiljanje obvestil), tako da API ključi nikoli niso izpostavljeni na odjemalcu.

### AI asistent (RAG arhitektura)
* **Google Gemini API + `pgvector`:** Za zanesljive in točne odgovore sistem uporablja pristop **RAG (Retrieval-Augmented Generation)**:
  1. Uporabnik pošlje vprašanje na Supabase Edge Function.
  2. Funkcija pretvori vprašanje v vektor in v tabeli `baza_znanja_rag` (`pgvector`) poišče ustrezne odlomke za izbrani postopek in jezik. Shema uporablja `vector(768)`, zato mora model za vektorizacijo vrniti 768 dimenzij.
  3. Najdeni odseki in vprašanje se posredujejo modelu **Gemini API** z navodilom, naj odgovarja izključno na podlagi priloženih virov in navede povezave do njih.
  4. Če ustreznih podatkov v bazi znanja ni, asistent to jasno navede.
* Pogovor z AI asistentom je **začasen** (shranjen le v pomnilniku odjemalca za čas seje), zato se zgodovina klepeta ne shranjuje v bazo.
* Tabela hrani besedilo, izvorno povezavo `vir_url` ter po potrebi povezavo `postopek_id` in vektor `embedding`.

### Obvestila in opomniki
* `opomniki` hrani termin `rok_ob`, kanal in stanje pošiljanja `poslano`. Opomnik pripada postopku in se lahko poveže s korakom ali dokumentom tega postopka.
* Načrtovana naloga (`pg_cron`) periodično sproži Edge Function, ki preveri zapadle opomnike in uporabniku pošlje **e-poštno sporočilo** (prek SMTP / Resend) in/ali **potisno obvestilo (Push)** (Web Push / Firebase Cloud Messaging prek Capacitorja).
* Izbira kanala pošiljanja in registracija naprav za potisna obvestila sta del načrtovane dostave.

### Gostovanje in skladnost z GDPR
* **Gostovanje odjemalca (PWA):** Vercel ali Netlify (samodejna objava ob spremembah v Git repozitoriju).
* **Regija podatkov:** Supabase projekt bo nameščen v **EU regiji** (npr. Frankfurt – `eu-central-1`) zaradi skladnosti z uredbo GDPR
