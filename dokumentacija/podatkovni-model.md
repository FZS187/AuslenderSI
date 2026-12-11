# Podatkovni model

Model opisuje samostojno inicialno shemo PostgreSQL za Supabase. Shema uporablja Supabase Auth in razširitev pgvector. [SQL shema](../backend/schema-supabase-auth.sql)

## 1. ER diagram

```mermaid
erDiagram
    jezik ||--o{ users : "jezik profila"
    jezik ||--o{ proces_prevod : "jezik prevoda"
    jezik ||--o{ korak_prevod : "jezik prevoda"
    jezik ||--o{ dokument_prevod : "jezik prevoda"
    jezik ||--o{ proces_rag : "jezik odlomka"

    users ||--o{ user_drzavljanstvo : "ima državljanstva"
    drzava ||--o{ user_drzavljanstvo : "država državljanstva"
    users ||--o{ user_korak : "označi korak"
    users ||--o{ user_dokument : "pripravi dokument"
    users ||--o{ opomniki : "nastavi opomnik"

    proces ||--o{ proces_prevod : "ima prevode"
    proces ||--o{ proces_korak : "določa zaporedje"
    korak ||--o{ proces_korak : "se uporablja v procesu"
    korak ||--o{ korak_prevod : "ima prevode"
    korak ||--o{ korak_dokument : "določa vlogo dokumenta"
    dokument ||--o{ korak_dokument : "se uporablja pri koraku"
    dokument ||--o{ dokument_prevod : "ima prevode"
    korak ||--o{ user_korak : "stanje koraka"
    dokument ||--o{ user_dokument : "stanje dokumenta"

    proces |o--o{ opomniki : "kontekst procesa"
    korak |o--o{ opomniki : "kontekst koraka"
    dokument |o--o{ opomniki : "kontekst dokumenta"
    proces ||--o{ proces_rag : "ima odlomke"
    korak |o--o{ proces_rag : "kontekst koraka"

    jezik {
        text kod PK "sl, en, sr"
        text naziv
    }

    drzava {
        text kod PK "Koda države"
        text naziv
        boolean eu
    }

    users {
        uuid id PK, FK "auth.users.id"
        text email UK
        text puno_ime
        text jezik FK "Privzeto sr"
    }

    user_drzavljanstvo {
        uuid user_id PK, FK
        text drzava_kod PK, FK
    }

    proces {
        bigint id PK
        text slug UK
        tip_drzavljanstva tip_drzavljanstva "eu, ne_eu ali svi"
        boolean aktivan
    }

    proces_prevod {
        bigint proces_id PK, FK
        text jezik PK, FK
        text naziv
        text opis
    }

    korak {
        bigint id PK
        text slug UK
    }

    korak_prevod {
        bigint korak_id PK, FK
        text jezik PK, FK
        text naziv
        text kratak_opis
        text detaljan_opis "Markdown"
    }

    proces_korak {
        bigint proces_id PK, FK
        bigint korak_id PK, FK
        int redosled
        boolean obavezan
    }

    dokument {
        bigint id PK
        tip_dokumenta tip "obrazac, potvrda, licni_dokument ali ostalo"
        text file_url
    }

    dokument_prevod {
        bigint dokument_id PK, FK
        text jezik PK, FK
        text naziv
        text opis
    }

    korak_dokument {
        bigint korak_id PK, FK
        bigint dokument_id PK, FK
        uloga_dokumenta uloga PK "potreban, dobijate ali za_preuzimanje"
        boolean obavezan
    }

    user_korak {
        uuid user_id PK, FK
        bigint korak_id PK, FK
        boolean zavrsen
        timestamptz zavrsen_at
    }

    user_dokument {
        uuid user_id PK, FK
        bigint dokument_id PK, FK
        boolean posjeduje
        date vazi_do "Zadnji dan veljavnosti, opcijsko"
    }

    opomniki {
        bigint id PK
        uuid user_id FK
        bigint proces_id FK "Opcijsko"
        bigint korak_id FK "Opcijsko"
        bigint dokument_id FK "Opcijsko"
        text naslov
        text poruka
        timestamptz datum_opomnika
        boolean poslan
        boolean zavrsen
    }

    proces_rag {
        bigint id PK
        bigint proces_id FK
        bigint korak_id FK "Opcijsko"
        text jezik FK
        text sadrzaj
        vector embedding "1536 dimenzij"
    }
```

`user_tip_drzavljanstva` je pogled, ki iz tabel `users`, `user_drzavljanstvo` in `drzava` izračuna skupino uporabnika.

## 2. Uporabniki, državljanstvo in prevodi

### Profil in prijava

`public.users.id` je UUID in tuji ključ na `auth.users.id`. Ob vpisu računa v Supabase Auth prožilec `auslendersi_sync_users_profile` ustvari profil. Polje `puno_ime` ob prvem vpisu prebere iz razpoložljivih metapodatkov, polje `email` pa usklajuje z naslovom v Supabase Auth. Inicializacijska shema dopolni tudi profile že obstoječih računov. Uporabnik lahko v aplikaciji uredi svoje ime in jezik.

Supabase Auth upravlja prijavo z e-pošto in geslom ali z računom Google. V uporabniški profil se aplikacija poveže prek istega UUID-ja. [Prijava z Googlom](https://supabase.com/docs/guides/auth/social-sign-in/auth-google)

Gostje imajo pravico do branja kataloga, prevodov, držav in jezikov. RLS v zasebnih tabelah omejuje profil, državljanstva, napredek in opomnike na lastnika. Pogled `user_tip_drzavljanstva` upošteva pravice klicatelja, ker uporablja `security_invoker`. Odlomke iz `proces_rag` pridobiva zaledje.

### Izbira procesov

Uporabnik lahko v `user_drzavljanstvo` shrani več držav. Pogled vrne `eu`, če ima vsaj eno državljanstvo z `drzava.eu = true`, in `ne_eu`, če ima shranjena državljanstva brez te oznake. Pri profilu brez državljanstva je rezultat `NULL`, zato aplikacija uporabnika pozove k izbiri. Gost v aplikaciji izbere `eu` ali `ne_eu` brez profila.

Aplikacija prikaže aktivne zapise iz `proces`, ki ustrezajo uporabnikovi skupini ali imajo `tip_drzavljanstva = 'svi'`. Vrednost `svi` pomeni, da je proces namenjen obema skupinama.

### Jezik vsebine

Inicializacijski SQL v `jezik` vnese `sl`, `en` in `sr`. Privzeti jezik profila je `sr`. Vsaka tabela s prevodi ima največ en zapis za kombinacijo vsebine in jezika. Poizvedbe najprej izberejo prevod v jeziku uporabnika, nato prevod v nastavljenem rezervnem jeziku. Katalog držav in vsebinske prevode je treba vnesti pri pripravi podatkov.

## 3. Koraki procesa

`proces_korak` povezuje proces s koraki. `redosled` določa položaj v izbranem procesu in je enoličen skupaj s `proces_id`. Primarni ključ `(proces_id, korak_id)` zagotavlja eno povezavo istega koraka s posameznim procesom. Polje `obavezan` označi obveznost koraka v tem procesu.

Korak je eno opravilo na časovnici. Njegov `detaljan_opis` v izbranem zapisu `korak_prevod` lahko vsebuje več navodil za izvedbo. Uporabnik označi korak kot opravljen, ko zaključi celotno opravilo.

### Primer koraka pri pridobitvi vizuma

| Podatek | Primer vsebine |
|---|---|
| Naziv | Pridobi zdravstveno zavarovanje |
| Podroben opis | Na socialni službi prevzemi obrazec za zdravstveno zavarovanje. Z obrazcem pojdi k izbranemu zdravniku in opravi pregled splošne medicine. Nato se vrni na socialno službo, kjer urediš zdravstveno zavarovanje. |
| Potrebni dokumenti | Ni potrebnih dokumentov. |

V tem primeru je prevzem obrazca del navodil. Korak ima eno povezavo v `proces_korak` in nič povezav z vlogo `potreban`.

## 4. Dokumenti koraka in seznam za celoten proces

`korak_dokument` povezuje korake z dokumenti. Primarni ključ `(korak_id, dokument_id, uloga)` dopušča več vlog istega dokumenta pri istem koraku.

- `potreban` pomeni, da uporabnik dokument pripravi za izvedbo koraka.
- `dobijate` pomeni, da uporabnik dokument pridobi z izvedbo koraka.
- `za_preuzimanje` označuje gradivo za prenos ob koraku. Povezava do datoteke je v `dokument.file_url`.

| Korak | Dokument | `uloga` |
|---|---|---|
| Pridobi zdravstveno zavarovanje | Potrdilo o zdravstvenem zavarovanju | `dobijate` |
| Obišči upravno enoto | Potrdilo o zdravstvenem zavarovanju | `potreban` |
| Obišči upravno enoto | Potrdilo o začetku procesa izdaje vizuma | `dobijate` |

Za seznam potrebnih dokumentov aplikacija prebere korake izbranega procesa in zbere povezave z vlogo `potreban`. Združevanje po `dokument_id` prikaže dokument enkrat. `bool_or` označi dokument kot obvezen, če je obvezen pri vsaj enem koraku.

```sql
SELECT kd.dokument_id, bool_or(kd.obavezan) AS obavezan
FROM proces_korak AS pk
JOIN korak_dokument AS kd ON kd.korak_id = pk.korak_id
WHERE pk.proces_id = $1
  AND kd.uloga = 'potreban'
GROUP BY kd.dokument_id;
```

Za prikaz aplikacija doda podatke iz `dokument` in `dokument_prevod` ter stanje prijavljenega uporabnika iz `user_dokument`. Primer poizvedbe 3 v inicializacijskem SQL-u vključuje tudi `za_preuzimanje`. Za zaslon s potrebnimi dokumenti velja ožji filter iz zgornje poizvedbe.

## 5. Napredek in veljavnost

`user_korak` shrani `zavrsen` in `zavrsen_at` za enolični par `(user_id, korak_id)`. Vsi procesi, ki uporabljajo isti korak, prikažejo enak status za istega uporabnika.

`user_dokument` shrani `posjeduje` in `vazi_do` za enolični par `(user_id, dokument_id)`. Vsi procesi, ki uporabljajo isti dokument, preberejo isti rok za tega uporabnika. `vazi_do` označuje zadnji dan veljavnosti. Vrednost `NULL` označuje dokument brez roka. Ko uporabnik pridobi nov dokument, aplikacija posodobi obstoječi zapis.

Med pripravljene dokumente se štejejo tisti, pri katerih velja `posjeduje = true` in je `vazi_do` prazen, enak današnjemu datumu ali poznejši. Potek dokumenta spremeni njegovo pripravljenost. Zapis o opravljenem koraku še vedno beleži izvedbo opravila.

## 6. Opomniki in AI

### Opomniki

`opomniki` hrani uporabnika, naslov, sporočilo, `datum_opomnika` in stanji `poslan` ter `zavrsen`. Povezave `proces_id`, `korak_id` in `dokument_id` so opcijski ločeni tuji ključi. Če je naveden proces skupaj s korakom ali dokumentom, mora aplikacija preveriti njuno pripadnost procesu.

Pri pošiljanju aplikacija izbere zapadle opomnike, pri katerih velja `NOT poslan AND NOT zavrsen`. Primer poizvedbe 7 v inicializacijskem SQL-u preverja samo `poslan`. Izbira kanala pošiljanja in registracija naprav za potisna obvestila sta del načrtovane dostave.

### AI viri

`proces_rag` hrani jezikovno označen besedilni odlomek `sadrzaj` in `embedding` z 1536 dimenzijami. Vsak odlomek ima obvezen `proces_id` in opcijski `korak_id`. Vektorski indeks uporablja kosinusno razdaljo. Citiranje uradnih virov zahteva povezavo do izvornega URL-ja. Podpora za splošne odlomke, ki veljajo za več procesov, zahteva opcijski `proces_id`.
