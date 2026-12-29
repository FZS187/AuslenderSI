# Podatkovni model

Shemo PostgreSQL določajo [migracije Supabase](../backend/supabase/migrations/). Primeri za lokalni katalog so v [začetnih podatkih](../backend/supabase/seed.sql).

```mermaid
erDiagram
    auth_users ||--|| uporabniki : profil
    drzave o|--o{ uporabniki : drzavljanstvo
    drzave o|--o{ postopki : omejitev
    postopki ||--o{ koraki : vsebuje
    postopki ||--o{ postopek_ustanove : pristojnost
    ustanove ||--o{ postopek_ustanove : pokriva
    ustanove o|--o{ koraki : pristojna_ustanova
    postopki ||--o{ postopek_dokumenti : kontrolni_seznam
    dokumenti ||--o{ postopek_dokumenti : uporablja
    postopek_dokumenti ||--o{ korak_dokumenti : uporablja
    koraki ||--o{ korak_dokumenti : vloga_dokumenta
    koraki o|--o| dokumenti : zakljucni_dokument
    uporabniki ||--o{ uporabnik_postopki : prijava
    postopki ||--o{ uporabnik_postopki : prijava
    uporabniki ||--o{ uporabnik_koraki : napredek
    koraki ||--o{ uporabnik_koraki : napredek
    uporabniki ||--o{ uporabnik_dokumenti : napredek
    dokumenti ||--o{ uporabnik_dokumenti : napredek
    uporabniki ||--o{ opomniki : nastavi
    postopki ||--o{ opomniki : postopek
    koraki o|--o{ opomniki : korak
    postopek_dokumenti o|--o{ opomniki : dokument
    postopki o|--o{ baza_znanja_rag : viri
```

## Prijava in dostop

`uporabniki.id` je UUID iz `auth.users`. Prožilec za vsak račun ustvari profil in usklajuje `email` iz Supabase Auth. Ime prebere iz `puno_ime`, `full_name` ali `name`. Za začetni jezik upošteva podprti `jezik`, `language` ali `locale`. Če ob registraciji državljanstvo ni znano, ga uporabnik vnese po prijavi. `drzave.clanica_eu` določa `drzavljanstvo_tip`.

Javni katalog je dostopen vlogama `anon` in `authenticated`. RLS omeji profil, prijave na postopke, napredek in opomnike na lastnika računa. `uporabnik_postopki` je enoličen po paru `(uporabnik_id, postopek_id)`. Odjava iz postopka odstrani prijavo, uporabnik pa ohrani že zabeležen napredek.

## Postopki, koraki in dokumenti

- `postopki.ciljna_skupina` je `ALL`, `EU` ali `NON_EU`. `drzava_koda` po potrebi omeji vodič na določeno državo. `katalog_postopkov(drzavljanstvo, skupina, ustanova)` vrne ustrezne aktivne vodiče in po potrebi filtrira po kodi ustanove (`ustanove.koda`). Za prvo študentsko dovoljenje je v katalogu vodič za državljane Srbije.
- `ustanove` je skupni šifarnik pristojnih ustanov (npr. `upravna_enota`, `furs`, `banka`, `zzzs`, `predstavnistvo_v_tujini`) z enoličnim poljem `koda`, večjezičnima `naziv` in `opis`, izbirno ikono `ikona` ter vrstnim redom `vrstni_red`.
- `postopek_ustanove` povezuje postopke z eno ali več ustanovami (M:N), z enoličnim primarnim ključem `(postopek_id, ustanova_id)` in poljem `vrstni_red`. Javno branje je omejeno na aktivne postopke.
- `koraki.postopek_id` povezuje korak s postopkom, `vrstni_red` pa določa njegov položaj. Izbirni tuji ključ `koraki.ustanova_id` (1:N) označi ustanovo, pristojno za posamezen korak. `naziv` in `opis` sta večjezični polji JSONB.
- `dokumenti` vsebuje en zapis za isti dokument. Obstoječe polje `dokumenti.pristojna_ustanova` opisuje izdajatelja posamezne listine in ostaja neodvisno od šifarnika `ustanove`. `postopek_dokumenti` povezuje dokument s postopkom. Izpolnjen `polozaj_na_seznamu` dokument uvrsti na glavni seznam za predajo, zaporedje pa je enolično znotraj postopka.
- `korak_dokumenti` isti dokument poveže z več koraki. `vloga` označuje zahtevano listino (`potreban`), rezultat koraka (`dobijate`) ali gradivo za prenos (`za_preuzimanje`). `obvezen` loči obvezne listine od pogojnih. Korak za predajo prve prošnje ima sedem obveznih povezav v bazi.

## Napredek in veljavnost listin

`uporabnik_koraki` hrani stanje po paru `(uporabnik_id, korak_id)`. `uporabnik_dokumenti` hrani `pripravljeno`, `pripravljeno_ob` in izbirni datum `vazi_do` po paru `(uporabnik_id, dokument_id)`. Postopki, ki uporabljajo isti `dokument_id`, preberejo isto stanje. Za števec zbranih in veljavnih dokumentov odjemalec upošteva pripravljene listine brez datuma izteka ali z datumom `vazi_do`, ki še ni potekel.

`dokumenti.zakljuci_korak_id` poveže dokument s korakom, katerega izvedbo potrjuje. En korak ima največ en tak dokument. Prožilca uskladita stanje in čas označitve pri vpisu ali spremembi. Izbris ene oznake ponastavi povezano stanje. Pri ponastavitvi zaradi izbrisa koraka se datum veljavnosti dokumenta ohrani.

`opomniki` podpira povezavo na postopek in izbirno na korak ali dokument. `baza_znanja_rag` je predvidena za odlomke z izvornimi povezavami in vektorji s 768 dimenzijami. Dostava obvestil in AI asistent sta nadaljnji fazi.
