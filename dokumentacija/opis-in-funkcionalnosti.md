# Opis projekta, funkcionalnosti in delovni tok

## 1. Opis problema in cilj projekta

Tuji študenti ob prihodu in bivanju v Sloveniji naletijo na številne birokratske ovire. Informacije o pridobitvi in podaljšanju dovoljenja za prebivanje ter odprtju bančnega računa so razpršene po različnih spletnih straneh (eUprava, upravne enote, fakultete, banke), pogosto zapisane v zapletenem pravnem jeziku in na voljo le v slovenščini.

**Auslender SI** rešuje ta problem tako, da uporabniku ponudi enotno, pregledno in večjezično mobilno rešitev, ki zapletene procese razdeli na jasne korake, prikaže točen seznam potrebnih dokumentov in omogoča sproten nadzor nad napredkom.

---

## 2. Vloge uporabnikov in funkcionalnosti

Aplikacija omogoča takojšen dostop do vseh informacij brez obvezne registracije, hkrati pa prijavljenim uporabnikom ponuja shranjevanje napredka in opomnike.

### Neprijavljeni uporabnik (`Uporabnik`)
* **Sprememba jezika:** Preklop med slovenskim (`SL`), angleškim (`EN`) in srbskim (`SR`) jezikom.
* **Izbira državljanstva.** Pred izbiro procesa uporabnik izbere državo državljanstva ali skupino EU oziroma izven EU.
* **Izbira procesa na glavnem meniju.** Aplikacija prikaže postopke, ki veljajo za izbrano skupino. Vodiči za določeno državo se prikažejo ob izbiri te države.
* **Pregled navodil po korakih (Roadmap).** Vsaka postavka predstavlja eno opravilo. Podrobnosti koraka vsebujejo celotna navodila za izvedbo in seznam dokumentov, ki jih mora uporabnik pripraviti vnaprej. Če takih dokumentov ni, aplikacija prikaže »Ni potrebnih dokumentov«.
* **Pregled seznama in podrobnosti dokumentov.** Seznam vključuje dokumente z vlogo `potreban` pri korakih izbranega procesa. Vsak dokument se prikaže enkrat, tudi kadar ga zahteva več korakov. Opis lahko vsebuje namen, način pridobitve in pristojno ustanovo.
* **Dostop do uradnih obrazcev:** Neposredne povezave za prenos uradnih PDF obrazcev in dostop do pristojnih portalov.
* **AI asistent:** Postavljanje vprašanj o procesih in dokumentih v začasnem pogovoru.
* **Registracija in prijava.** Uporabnik se lahko prek Supabase Auth prijavi z e-pošto in geslom ali z računom Google. Ob nastavitvi profila izbere državljanstvo.

### Prijavljeni uporabnik (`Prijavljeni uporabnik`)
Poleg vseh funkcionalnosti neprijavljenega uporabnika ima dostop še do:
* **Shranjenega profila.** Profil vsebuje polno ime, e-poštni naslov, jezik in tip državljanstva. Aplikacija pri prikazu procesov upošteva shranjeni tip državljanstva.
* **Prijave na postopek.** Uporabnik se prijavi na postopek ali se z njega odjavi. Ob ponovni prijavi lahko nadaljuje s shranjenim napredkom.
* **Označevanja opravljenih korakov.** Aplikacija beleži opravljene korake uporabnika v izbranem procesu.
* **Označevanja pripravljenih dokumentov.** Uporabnik označi zbrane dokumente in pri dokumentih z omejeno veljavnostjo vnese datum, do katerega veljajo. Pripravljenost, potek in obnovljeni datum veljajo v vseh procesih, ki uporabljajo isti dokument.
* **Pregleda napredka.** Aplikacija prikaže napredek po korakih in število pripravljenih dokumentov z veljavnim rokom ali brez omejitve veljavnosti (npr. *2 / 5 dokumentov pripravljenih – 40 %*).
* **Nastavitve opomnikov.** Uporabnik shrani termin za oddajo vloge ali preverjanje veljavnosti dokumenta. Dostava prek e-pošte in potisnih obvestil je načrtovana v zaledju.

---

## 3. Uporabniški tok (Workflow)

Spodnji diagram prikazuje potek uporabe aplikacije za neprijavljenega in prijavljenega uporabnika:

```mermaid
flowchart TD
    A["Odprtje aplikacije (Glavni meni)"] --> C{"Je uporabnik prijavljen?"}
    A --> AI["AI asistent (na voljo vsem)"]

    C -- "Ne" --> D["Izbira tipa državljanstva (EU ali ne-EU)"]
    D --> B["Izbira procesa s filtriranega seznama"]
    C -- "Da, uporabi tip iz profila" --> B
    B --> E["Prikaz korakov izbranega procesa"]

    E --> F["Pregled poljubnega koraka in podrobnosti"]
    E --> G["Pregled celotnega seznama in podrobnosti dokumentov"]
    E --> H["Prenos uradnih obrazcev prek povezav"]
    E --> AI

    E --> I{"Poskus označevanja napredka ali nastavitve opomnika"}
    I -- "Prijavljen" --> J["Shranjevanje napredka in opomnikov v profil"]
    I -- "Ni prijavljen" --> K["Prijava ali registracija in po potrebi nastavitev profila"]
    K --> E
```

---

## 4. Načrtovane nadgradnje v prihodnosti (izven obsega MVP)

* **Skeniranje in nalaganje dokumentov:** Slikanje dokumentov s kamero telefona ter osnovna OCR preverba čitljivosti.
* **Samodejno izpolnjevanje obrazcev:** Lokalno predizpolnjevanje PDF obrazcev z osebnimi podatki uporabnika na napravi.
* **Dodatni procesi:** Prijava na fakulteto, pridobitev davčne številke, študentsko delo in prijava začasnega prebivališča.
