# Začetni podatkovni model

Podatkovni model je zasnovan za relacijsko bazo podatkov **PostgreSQL (Supabase)** z razširitvijo **`pgvector`** za semantično iskanje pri AI asistentu.

## 1. Ključne zasnovne odločitve

1. **Večjezičnost prek `JSONB`:** Besedilna polja v več jezikih (`sl`, `en`, `sr`) so shranjena kot `JSONB` objekti v obliki `{"sl": "...", "en": "...", "sr": "..."}`. To ohranja shemo pregledno in poenostavlja poizvedbe brez podvajanja tabel za prevode.
2. **Prilagoditev glede na državljanstvo.** `procesi.ciljna_skupina` določa, komu je proces namenjen. `EU` velja za državljane EU, `NON_EU` za državljane tretjih držav in `ALL` za obe skupini. Aplikacija prikaže procese z vrednostjo `ALL` ali vrednostjo, ki ustreza uporabnikovemu državljanstvu.
3. **Brez shranjevanja uporabniških datotek in zgodovine AI:** Za uradne obrazce se hranijo izključno povezave za prenos (`obrazec_url`), pogovor z AI asistentom pa je začasen.
4. **Vrstni red korakov v procesu.** Tabela `proces_koraki` povezuje procese s koraki in hrani položaj koraka v posameznem procesu. Isti zapis v tabeli `koraki` se lahko uporabi v več procesih.

---

## 2. ER diagram

```mermaid
erDiagram
    uporabniki ||--o{ uporabnik_koraki : "oznaci"
    uporabniki ||--o{ uporabnik_dokumenti : "pripravi"
    uporabniki ||--o{ opomniki : "nastavi"

    procesi ||--o{ proces_koraki : "vsebuje"
    procesi ||--o{ proces_dokumenti : "ima dokumente"
    procesi ||--o{ opomniki : "se nanasa na"
    procesi ||--o{ baza_znanja_rag : "ima vire"

    koraki ||--o{ proces_koraki : "se uporablja v"
    koraki ||--o{ uporabnik_koraki : "status"
    proces_koraki ||--o{ korak_dokumenti : "določa vlogo dokumenta"
    proces_koraki |o--o{ opomniki : "rok koraka"

    dokumenti ||--o{ proces_dokumenti : "se uporablja v"
    proces_dokumenti ||--o{ korak_dokumenti : "se poveže s korakom"
    dokumenti ||--o{ uporabnik_dokumenti : "status"
    proces_dokumenti |o--o{ opomniki : "rok dokumenta"

    uporabniki {
        uuid id PK, FK "auth.users.id"
        text full_name
        text email
        varchar drzavljanstvo "EU ali NON_EU"
        varchar jezik "sl, en ali sr"
        timestamptz ustvarjeno
        text push_token "Opcijsko za potisna obvestila"
    }

    procesi {
        uuid id PK
        varchar koda UK "npr. prvo_dovoljenje"
        jsonb naziv "SL, EN, SR"
        jsonb opis "SL, EN, SR"
        varchar ikona
        varchar ciljna_skupina "EU, NON_EU ali ALL"
    }

    koraki {
        uuid id PK
        jsonb naziv "SL, EN, SR"
        jsonb podroben_opis "Navodila za izvedbo (SL, EN, SR)"
    }

    proces_koraki {
        uuid proces_id PK, FK
        uuid korak_id PK, FK
        int vrstni_red "Položaj znotraj procesa"
    }

    dokumenti {
        uuid id PK
        jsonb naziv "SL, EN, SR"
        jsonb kratek_opis "SL, EN, SR"
        jsonb podroben_opis "SL, EN, SR"
        jsonb pristojna_ustanova "SL, EN, SR"
        text obrazec_url "Povezava do PDF ali portala"
    }

    proces_dokumenti {
        uuid proces_id PK, FK
        uuid dokument_id PK, FK
        boolean zahtevan_za_proces "Privzeto false"
    }

    korak_dokumenti {
        uuid proces_id PK, FK
        uuid korak_id PK, FK
        uuid dokument_id PK, FK
        varchar vloga PK "ZAHTEVAN ali PRIDOBLJEN"
    }

    uporabnik_koraki {
        uuid id PK
        uuid uporabnik_id FK
        uuid korak_id FK
        boolean opravljeno
        timestamptz opravljeno_ob
    }

    uporabnik_dokumenti {
        uuid id PK
        uuid uporabnik_id FK
        uuid dokument_id FK
        boolean pripravljeno
        timestamptz pripravljeno_ob
        date velja_do "Zadnji dan veljavnosti, opcijsko"
    }

    opomniki {
        uuid id PK
        uuid uporabnik_id FK
        uuid proces_id FK
        uuid korak_id FK "Opcijski FK skupaj s proces_id"
        uuid dokument_id FK "Opcijski FK skupaj s proces_id"
        varchar naslov
        text opomba
        timestamptz rok_ob
        varchar kanal "EMAIL, PUSH ali BOTH"
        boolean poslano
    }

    baza_znanja_rag {
        uuid id PK
        uuid proces_id FK "Nullable"
        varchar naslov
        text vsebina
        text vir_url
        varchar jezik "sl, en ali sr"
        vector embedding "pgvector 768"
        timestamptz posodobljeno
    }
```

---

## 3. Opis tabel

| Tabela | Namen |
|---|---|
| **`uporabniki`** | Profil uporabnika, povezan z `auth.users` prek `id`. Hrani polno ime, e-poštni naslov, tip državljanstva (`EU` ali `NON_EU`), jezik, čas nastanka profila in opcijski žeton za potisna obvestila. |
| **`procesi`** | Šifrant administrativnih procesov (prvo dovoljenje, podaljšanje, bančni račun) s ciljno skupino `EU`, `NON_EU` ali `ALL`. |
| **`koraki`** | Skupni katalog korakov. Vsak zapis opisuje eno opravilo z nazivom in podrobnimi navodili (`podroben_opis`). Korak se lahko prek `proces_koraki` uporabi v več procesih. |
| **`proces_koraki`** | Povezave med procesi in koraki. Vsaka povezava določa položaj koraka v izbranem procesu. |
| **`dokumenti`** | Skupni katalog dokumentov z navodili za pridobitev, pristojno ustanovo in povezavo do uradnega obrazca (`obrazec_url`). |
| **`proces_dokumenti`** | Povezave M:N med procesi in dokumenti. Oznaka `zahtevan_za_proces` določa, ali je dokument zahtevan na ravni celotnega procesa. |
| **`korak_dokumenti`** | Povezave M:N med koraki v procesu in dokumenti tega procesa. Polje `vloga` določa, ali uporabnik dokument pri koraku potrebuje ali ga pri njem pridobi. |
| **`uporabnik_koraki`** | Evidenca opravljenih korakov za prijavljenega uporabnika. Enolični par `(uporabnik_id, korak_id)` določa skupno stanje koraka v vseh procesih, ki ga vsebujejo. |
| **`uporabnik_dokumenti`** | En zapis o pripravljenosti in veljavnosti za vsakega uporabnika in dokument (`UNIQUE (uporabnik_id, dokument_id)`). Vsi procesi, ki uporabljajo isti `dokument_id`, preberejo uporabnikov `velja_do` iz tega zapisa. |
| **`opomniki`** | Uporabniško nastavljeni opomniki za roke in dokumente s kanalom obveščanja (`EMAIL`, `PUSH`, `BOTH`) in zastavico `poslano`. Opomnik se lahko veže na korak ali dokument v izbranem procesu prek `(proces_id, korak_id)` oziroma `(proces_id, dokument_id)`. |
| **`baza_znanja_rag`** | Preverjeni vsebinski odseki iz uradnih virov z vektorskimi vložitvami (`embedding`) za semantično iskanje pri AI asistentu. |

### Uporabniški profil in prijava z Googlom

`uporabniki.id` se sklicuje na `auth.users.id`. Profilno polje `email` se sinhronizira z naslovom v Supabase Auth. Uporabnik ob nastavitvi profila izbere `drzavljanstvo`, ki določa prikaz procesov. `push_token` je namenjen potisnim obvestilom.

Prijavo z Googlom upravlja Supabase Auth. Povezavo z Googlovim računom hrani v `auth.identities`, prijavna žetona pa sta del seje Supabase Auth. Aplikacija po prijavi najde profil prek uporabnikovega `id`. [Prijava z Googlom](https://supabase.com/docs/guides/auth/social-sign-in/auth-google) · [Prijavne identitete](https://supabase.com/docs/guides/auth/identities)

## 4. Vrstni red korakov v procesu

Korak je eno opravilo na časovnici procesa. V `podroben_opis` so zapisana vsa navodila za izvedbo opravila, tudi kadar mora uporabnik obiskati več ustanov. Ko opravi celotno opravilo, v aplikaciji označi en korak kot opravljen.

Za proces, ki ustreza uporabnikovi skupini, aplikacija prebere vse korake, povezane z izbranim `proces_id` v `proces_koraki`, in jih razvrsti po `vrstni_red` naraščajoče.

- Primarni ključ `(proces_id, korak_id)` prepreči, da bi se isti korak v istem procesu pojavil večkrat.
- Omejitev `UNIQUE (proces_id, vrstni_red)` prepreči, da bi imela dva koraka v istem procesu isti položaj.
- `vrstni_red` je obvezno pozitivno celo število (`NOT NULL`, `CHECK (vrstni_red > 0)`).

Korak »Pridobi potrdilo o nekaznovanosti« ima en zapis v tabeli `koraki`. V tabeli `proces_koraki` ima na primer dve povezavi z istim `korak_id`.

| Proces | `vrstni_red` |
|---|---:|
| Prva pridobitev vizuma | 2 |
| Podaljšanje vizuma | 4 |

### Primer koraka pri pridobitvi vizuma

| Polje | Primer vsebine |
|---|---|
| Naziv | Pridobi zdravstveno zavarovanje |
| Podroben opis | Na socialni službi prevzemi obrazec za zdravstveno zavarovanje. Z obrazcem pojdi k izbranemu zdravniku in opravi pregled splošne medicine. Nato se vrni na socialno službo, kjer urediš zdravstveno zavarovanje. |
| Potrebni dokumenti | Ni potrebnih dokumentov. |

Prevzem obrazca, obisk zdravnika in vrnitev na socialno službo so navodila v enem `podroben_opis`. Ta korak ima v procesu eno povezavo v `proces_koraki` in nič povezav z vlogo `ZAHTEVAN`.

## 5. Dokumenti koraka in seznam dokumentov procesa

Tabela `proces_dokumenti` povezuje procese z dokumenti iz skupnega kataloga. Njen primarni ključ je `(proces_id, dokument_id)`. Kadar lahko uporabnik v več procesih uporabi isti dokument, povezave uporabijo isti `dokument_id`.

Korak lahko vključuje nič, enega ali več zahtevanih dokumentov. Seznam potrebnih dokumentov pri koraku sestavljajo povezave z vlogo `ZAHTEVAN`. Obrazec, ki ga uporabnik prevzame med izvajanjem koraka, je lahko del navodil v `podroben_opis`. Isti dokument se lahko uporabi v več korakih. Vsaka povezava v `korak_dokumenti` ima eno od dveh vlog.

- `ZAHTEVAN` pomeni, da mora uporabnik pripraviti dokument pred izvedbo koraka.
- `PRIDOBLJEN` pomeni, da uporabnik dokument pridobi z izvedbo koraka.

Sestavljeni tuji ključ `(proces_id, korak_id)` kaže na `proces_koraki`. Tuji ključ `(proces_id, dokument_id)` kaže na `proces_dokumenti`. Oba ključa zagotavljata, da sta korak in dokument povezana z istim procesom. Primarni ključ `(proces_id, korak_id, dokument_id, vloga)` prepreči podvojitev iste vloge dokumenta pri istem koraku.

| Korak | Dokument | `vloga` |
|---|---|---|
| Pridobi zdravstveno zavarovanje | Potrdilo o zdravstvenem zavarovanju | `PRIDOBLJEN` |
| Obišči upravno enoto | Potrdilo o zdravstvenem zavarovanju | `ZAHTEVAN` |
| Obišči upravno enoto | Potrdilo o začetku procesa izdaje vizuma | `PRIDOBLJEN` |

### Seznam dokumentov za celoten proces

Za vse uporabnike istega procesa velja isti seznam potrebnih dokumentov.

1. Za izbrani `proces_id` poišči povezave z vlogo `ZAHTEVAN` pri vseh korakih procesa.
2. Dodaj dokumente iz `proces_dokumenti` za isti `proces_id` z oznako `zahtevan_za_proces = true`.
3. Vsak `dokument_id` prikaži samo enkrat.

V prikazanem primeru je na seznamu potrdilo o zdravstvenem zavarovanju, ker je zahtevano za obisk upravne enote. Potrdilo o začetku procesa izdaje vizuma je prikazano pri koraku, kjer ga uporabnik pridobi. Na seznam potrebnih dokumentov se uvrsti, če je zahtevano pri drugem ustreznem koraku ali označeno kot zahtevano za celoten proces.

## 6. Napredek in veljavnost dokumentov

### Opravljeni koraki

Ko uporabnik označi korak kot opravljen, aplikacija shrani `opravljeno` in `opravljeno_ob` v `uporabnik_koraki` za par `(uporabnik_id, korak_id)`. Napredek izbranega procesa se izračuna iz njegovih korakov v `proces_koraki` in teh skupnih zapisov. Če je isti korak v dveh procesih, ga oba prikažeta kot opravljenega takoj po označitvi v enem od njiju.

### Veljavnost pripravljenih dokumentov

V `uporabnik_dokumenti.velja_do` se shrani zadnji dan veljavnosti dokumenta, ki ga je pridobil uporabnik. Uporabnik ob označitvi pripravljenega dokumenta z omejeno veljavnostjo vnese ta datum. Pri dokumentu brez roka veljavnosti je vrednost `NULL`.

Za vsak dokument, ki ga uporabnik spremlja, obstaja en zapis v `uporabnik_dokumenti`. Omejitev `UNIQUE (uporabnik_id, dokument_id)` zagotavlja en zapis za ta par. Vsi procesi, ki uporabljajo isti `dokument_id`, prikažejo isti `velja_do` za tega uporabnika. Če dva uporabnika spremljata isti dokument, ima vsak svoj zapis in svoj datum veljavnosti.

Če dokument poteče, je označen kot potekel na vseh seznamih, ki ga vključujejo. Ko uporabnik pridobi nov dokument, v istem zapisu označi pripravljenost ter posodobi `velja_do` in `pripravljeno_ob`.

- **Pripravljen.** `pripravljeno` je `true` in `velja_do` je `NULL` ali današnji oziroma poznejši datum.
- **Potekel.** `pripravljeno` je `true` in `velja_do` je pred današnjim datumom. Aplikacija prikaže, da je treba pridobiti nov dokument, in poteklega dokumenta ne šteje med pripravljene.
- **V pripravi.** Uporabnik dokumenta še ni označil kot pripravljenega.

Oznaka opravljenega koraka beleži izvedbo koraka. Vsak proces ob prikazu seznama izračuna pripravljenost iz skupnih zapisov o dokumentih. Rok za oddajo vloge se lahko vodi kot opomnik (`opomniki.rok_ob`).
