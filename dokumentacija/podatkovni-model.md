# Podatkovni model

ER diagram prikazuje tabele, stolpce in tuje ključe inicialne sheme PostgreSQL za Supabase. [SQL shema](../backend/schema-supabase-auth.sql)

## ER diagram

```mermaid
erDiagram
    proces ||--o{ proces_korak : "določa zaporedje"
    korak ||--o{ proces_korak : "se uporablja v procesu"
    korak ||--o{ korak_dokument : "določa vlogo dokumenta"
    dokument ||--o{ korak_dokument : "se uporablja pri koraku"
    users ||--o{ user_dokument : "pripravi dokument"
    dokument ||--o{ user_dokument : "stanje dokumenta"
    proces ||..o{ proces_rag : "ima odlomke"
    korak |o..o{ proces_rag : "kontekst koraka"
    users ||..o{ opomniki : "nastavi opomnik"
    proces |o..o{ opomniki : "kontekst procesa"
    korak |o..o{ opomniki : "kontekst koraka"
    dokument |o..o{ opomniki : "kontekst dokumenta"
    users ||--o{ user_korak : "označi korak"
    proces ||--o{ user_korak : "stanje v procesu"
    korak ||--o{ user_korak : "stanje koraka"

    users {
        uuid id PK, FK "auth.users.id"
        text email UK
        text puno_ime
        text drzavljanstvo "Koda države"
        tip_drzavljanstva tip_drzavljanstva
        text jezik "Privzeto sr"
    }

    proces {
        bigint id PK
        text slug UK
        text naziv
        text opis
        tip_drzavljanstva tip_drzavljanstva "eu, ne_eu ali svi"
        boolean aktivan
    }

    korak {
        bigint id PK
        text slug UK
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
        text naziv
        text opis
        tip_dokumenta tip
        text file_url
    }

    korak_dokument {
        bigint korak_id PK, FK
        bigint dokument_id PK, FK
        uloga_dokumenta uloga PK "potreban, dobijate ali za_preuzimanje"
        boolean obavezan
        text napomena
    }

    user_dokument {
        uuid user_id PK, FK
        bigint dokument_id PK, FK
        boolean posjeduje
        date vazi_do "Zadnji dan veljavnosti, opcijsko"
    }

    proces_rag {
        bigint id PK
        bigint proces_id FK
        bigint korak_id FK "Opcijsko"
        text jezik
        text sadrzaj
        vector embedding "1536 dimenzij"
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

    user_korak {
        uuid user_id PK, FK
        bigint proces_id PK, FK
        bigint korak_id PK, FK
        boolean zavrsen
        timestamptz zavrsen_at
    }

```

## Prijava in dostop

`public.users.id` je UUID in tuji ključ na `auth.users.id`. Ob registraciji prožilec ustvari profil. `puno_ime` ob prvem vpisu prebere iz razpoložljivih metapodatkov, `email` pa usklajuje z naslovom v Supabase Auth. Vsi stolpci `user_id` uporabljajo isti UUID.

Gostje imajo pravico do branja kataloga procesov, korakov in dokumentov ter njihovih povezav. RLS uporabniku omogoča dostop do lastnega profila, stanja dokumentov, napredka in opomnikov. Odlomke iz `proces_rag` pridobiva zaledje.

## Proces, koraki in dokumenti

`proces.tip_drzavljanstva` določa, ali je proces namenjen skupini `eu`, `ne_eu` ali `svi`. Profil hrani kodo države v `users.drzavljanstvo` in skupino v `users.tip_drzavljanstva`. `users.jezik` hrani nastavitev jezika.

`proces_korak` povezuje proces s korakom. Par `(proces_id, korak_id)` je primarni ključ, `(proces_id, redosled)` pa je enoličen. Naziv, kratek opis in navodila za izvedbo so v tabeli `korak`.

### Primer koraka pri pridobitvi vizuma

| Podatek | Primer vsebine |
|---|---|
| Naziv | Pridobi zdravstveno zavarovanje |
| Podroben opis | Na socialni službi prevzemi obrazec za zdravstveno zavarovanje. Z obrazcem pojdi k izbranemu zdravniku in opravi pregled splošne medicine. Nato se vrni na socialno službo, kjer urediš zdravstveno zavarovanje. |
| Potrebni dokumenti | Ni potrebnih dokumentov. |

To je en zapis v `korak` in ena povezava v `proces_korak` za izbrani proces. Vsa navodila so v `korak.detaljan_opis`.

`korak_dokument` povezuje korake z dokumenti. Primarni ključ `(korak_id, dokument_id, uloga)` dopušča več vlog istega dokumenta pri istem koraku.

- `potreban` pomeni, da uporabnik dokument potrebuje za izvedbo koraka.
- `dobijate` pomeni, da uporabnik dokument pridobi z izvedbo koraka.
- `za_preuzimanje` označuje gradivo za prenos ob koraku. Povezava do datoteke je v `dokument.file_url`.

Spisek dokumentov izbranega procesa se bere prek `proces_korak` in `korak_dokument`. Primer poizvedbe v SQL-u vključuje vlogi `potreban` in `za_preuzimanje`.

## Napredek, opomniki in AI

- `user_korak` hrani `zavrsen` in `zavrsen_at` za par uporabnika in koraka v izbranem procesu. Ključ je `(user_id, proces_id, korak_id)`.
- `user_dokument` hrani `posjeduje` in `vazi_do` za par `(user_id, dokument_id)`. Vsi procesi, ki uporabljajo isti dokument, preberejo isti rok za tega uporabnika.
- `opomniki` hrani uporabnika, termin in stanje opomnika. `proces_id`, `korak_id` in `dokument_id` so opcijski ločeni tuji ključi.
- `proces_rag` hrani besedilne odlomke za AI v določenem jeziku in vektorje s 1536 dimenzijami. Vsak odlomek pripada procesu. Povezava s korakom je opcijska.
