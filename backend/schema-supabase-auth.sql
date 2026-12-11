-- =====================================================
-- Aplikacija za pomoc oko viza i administrativnih procesa
-- PostgreSQL
-- Podrzava: vise jezika (sadrzaj + jezik korisnika) i vise drzavljanstava po korisniku
-- =====================================================

-- Inicijalna šema za Supabase projekat sa dostupnim auth.users i pgvectorom.
BEGIN;

CREATE EXTENSION IF NOT EXISTS vector;   -- pgvector, potreban samo za proces_rag

CREATE TYPE tip_drzavljanstva AS ENUM ('eu', 'ne_eu', 'svi');
CREATE TYPE tip_dokumenta     AS ENUM ('obrazac', 'potvrda', 'licni_dokument', 'ostalo');
CREATE TYPE uloga_dokumenta   AS ENUM ('za_preuzimanje', 'potreban', 'dobijate');

-- -----------------------------------------------------
-- jezik   (jezici na kojima aplikacija nudi sadrzaj)
-- -----------------------------------------------------
CREATE TABLE jezik (
    kod                 TEXT PRIMARY KEY,              -- 'sr', 'sl', 'en', 'bs', ...
    naziv               TEXT NOT NULL
);

INSERT INTO jezik (kod, naziv) VALUES
    ('sl', 'Slovenščina'), ('en', 'English'), ('sr', 'Srpski');

-- -----------------------------------------------------
-- drzava   (sifrarnik drzava; po polju eu se odredjuje tip drzavljanstva)
-- -----------------------------------------------------
CREATE TABLE drzava (
    kod                 TEXT PRIMARY KEY,              -- ISO 3166-1 alpha-2: 'RS', 'BA', 'DE', 'SI'
    naziv               TEXT NOT NULL,
    eu                  BOOLEAN NOT NULL DEFAULT false -- true za EU (i po potrebi EEA/Svicarsku)
);

-- -----------------------------------------------------
-- users   (profil na istom UUID-u kao Supabase Auth korisnik)
-- -----------------------------------------------------
CREATE TABLE public.users (
    id                  UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    email               TEXT UNIQUE,
    puno_ime            TEXT,
    jezik               TEXT NOT NULL DEFAULT 'sr' REFERENCES public.jezik(kod)
);

-- Supabase Auth kreira profil i usklađuje e-poštu nakon promene na nalogu.
-- Ime iz metapodataka služi kao početna vrednost koju korisnik može urediti.
CREATE FUNCTION public.sync_users_profile_from_auth()
RETURNS trigger
LANGUAGE plpgsql
SECURITY DEFINER SET search_path = ''
AS $$
BEGIN
    INSERT INTO public.users (id, email, puno_ime)
    VALUES (
        NEW.id,
        NEW.email,
        COALESCE(
            NULLIF(btrim(NEW.raw_user_meta_data ->> 'puno_ime'), ''),
            NULLIF(btrim(NEW.raw_user_meta_data ->> 'full_name'), ''),
            NULLIF(btrim(NEW.raw_user_meta_data ->> 'name'), '')
        )
    )
    ON CONFLICT (id) DO UPDATE SET email = EXCLUDED.email;
    RETURN NEW;
END;
$$;

REVOKE EXECUTE ON FUNCTION public.sync_users_profile_from_auth() FROM PUBLIC, anon, authenticated;

CREATE TRIGGER auslendersi_sync_users_profile
AFTER INSERT OR UPDATE OF email ON auth.users
FOR EACH ROW EXECUTE FUNCTION public.sync_users_profile_from_auth();

INSERT INTO public.users (id, email, puno_ime)
SELECT id, email, COALESCE(
    NULLIF(btrim(raw_user_meta_data ->> 'puno_ime'), ''),
    NULLIF(btrim(raw_user_meta_data ->> 'full_name'), ''),
    NULLIF(btrim(raw_user_meta_data ->> 'name'), '')
)
FROM auth.users
ON CONFLICT (id) DO UPDATE SET email = EXCLUDED.email;

-- -----------------------------------------------------
-- user_drzavljanstvo   (korisnik moze imati vise drzavljanstava)
-- -----------------------------------------------------
CREATE TABLE user_drzavljanstvo (
    user_id             UUID NOT NULL DEFAULT auth.uid() REFERENCES public.users(id)  ON DELETE CASCADE,
    drzava_kod          TEXT   NOT NULL REFERENCES drzava(kod),
    PRIMARY KEY (user_id, drzava_kod)
);

-- Tip drzavljanstva se IZVODI iz drzavljanstava (ne cuva se):
--   bar jedno EU drzavljanstvo -> 'eu'; inace -> 'ne_eu'; nema nijedno -> NULL (pitaj korisnika)
CREATE VIEW user_tip_drzavljanstva WITH (security_invoker = true) AS
SELECT u.id AS user_id,
       CASE WHEN COUNT(ud.drzava_kod) = 0 THEN NULL
            WHEN bool_or(d.eu)               THEN 'eu'::tip_drzavljanstva
            ELSE                                  'ne_eu'::tip_drzavljanstva
       END AS tip
FROM users u
LEFT JOIN user_drzavljanstvo ud ON ud.user_id = u.id
LEFT JOIN drzava d              ON d.kod = ud.drzava_kod
GROUP BY u.id;

-- -----------------------------------------------------
-- proces   (npr. "Dobijanje vize prvi put") - podaci neovisni o jeziku
-- -----------------------------------------------------
CREATE TABLE proces (
    id                  BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    slug                TEXT NOT NULL UNIQUE,
    tip_drzavljanstva   tip_drzavljanstva NOT NULL,    -- eu / ne_eu / svi
    aktivan             BOOLEAN NOT NULL DEFAULT true
);

CREATE TABLE proces_prevod (
    proces_id           BIGINT NOT NULL REFERENCES proces(id) ON DELETE CASCADE,
    jezik               TEXT   NOT NULL REFERENCES jezik(kod),
    naziv               TEXT   NOT NULL,
    opis                TEXT,
    PRIMARY KEY (proces_id, jezik)
);

-- -----------------------------------------------------
-- korak   (npr. "Nabavka zdravstvenog osiguranja")
-- Korak je nezavisan od procesa, pa se moze koristiti u vise procesa.
-- -----------------------------------------------------
CREATE TABLE korak (
    id                  BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    slug                TEXT NOT NULL UNIQUE
);

CREATE TABLE korak_prevod (
    korak_id            BIGINT NOT NULL REFERENCES korak(id) ON DELETE CASCADE,
    jezik               TEXT   NOT NULL REFERENCES jezik(kod),
    naziv               TEXT   NOT NULL,
    kratak_opis         TEXT,                          -- prikaz u listi koraka
    detaljan_opis       TEXT   NOT NULL,               -- Markdown, stranica koraka
    PRIMARY KEY (korak_id, jezik)
);

-- -----------------------------------------------------
-- proces_korak   (veza proces <-> korak, sa redoslijedom)
-- -----------------------------------------------------
CREATE TABLE proces_korak (
    proces_id           BIGINT NOT NULL REFERENCES proces(id) ON DELETE CASCADE,
    korak_id            BIGINT NOT NULL REFERENCES korak(id)  ON DELETE CASCADE,
    redosled            INT NOT NULL,
    obavezan            BOOLEAN NOT NULL DEFAULT true,
    PRIMARY KEY (proces_id, korak_id),
    UNIQUE (proces_id, redosled)
);

-- -----------------------------------------------------
-- dokument   (opsti katalog obrazaca i dokumenata, isti za sve korisnike)
-- -----------------------------------------------------
CREATE TABLE dokument (
    id                  BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tip                 tip_dokumenta NOT NULL DEFAULT 'ostalo',
    file_url            TEXT                           -- link za preuzimanje (samo za obrasce)
);

CREATE TABLE dokument_prevod (
    dokument_id         BIGINT NOT NULL REFERENCES dokument(id) ON DELETE CASCADE,
    jezik               TEXT   NOT NULL REFERENCES jezik(kod),
    naziv               TEXT   NOT NULL,
    opis                TEXT,
    PRIMARY KEY (dokument_id, jezik)
);

-- -----------------------------------------------------
-- korak_dokument   (koji dokumenti pripadaju kom koraku)
-- -----------------------------------------------------
CREATE TABLE korak_dokument (
    korak_id            BIGINT NOT NULL REFERENCES korak(id)    ON DELETE CASCADE,
    dokument_id         BIGINT NOT NULL REFERENCES dokument(id) ON DELETE CASCADE,
    uloga               uloga_dokumenta NOT NULL DEFAULT 'potreban',
    obavezan            BOOLEAN NOT NULL DEFAULT true,
    PRIMARY KEY (korak_id, dokument_id, uloga)
);

-- -----------------------------------------------------
-- user_dokument   (korisnikov status za dokument: posjedujem li ga i do kad vazi)
-- Red se pravi kada korisnik prvi put oznaci dokument.
-- -----------------------------------------------------
CREATE TABLE user_dokument (
    user_id             UUID NOT NULL DEFAULT auth.uid() REFERENCES public.users(id)    ON DELETE CASCADE,
    dokument_id         BIGINT NOT NULL REFERENCES dokument(id) ON DELETE CASCADE,
    posjeduje           BOOLEAN NOT NULL DEFAULT true,  -- oznaceno kao "complete"
    vazi_do             DATE,                           -- rok trajanja; NULL = ne istice
    PRIMARY KEY (user_id, dokument_id)
);

-- -----------------------------------------------------
-- proces_rag   (tekstualni "chunkovi" + embeddingi za AI pretragu / chatbot)
-- -----------------------------------------------------
CREATE TABLE proces_rag (
    id                  BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    proces_id           BIGINT NOT NULL REFERENCES proces(id) ON DELETE CASCADE,
    korak_id            BIGINT REFERENCES korak(id) ON DELETE CASCADE,   -- NULL = opsti dio procesa
    jezik               TEXT   NOT NULL REFERENCES jezik(kod),
    sadrzaj             TEXT   NOT NULL,
    embedding           vector(1536)                   -- dimenzija zavisi od modela
);

-- -----------------------------------------------------
-- opomniki   (podsjetnici korisnika)
-- Moze se vezati za proces, korak ili dokument (npr. "pasos istice za 30 dana")
-- Naslov i poruka se pisu na jeziku korisnika u trenutku pravljenja.
-- -----------------------------------------------------
CREATE TABLE opomniki (
    id                  BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id             UUID NOT NULL DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE CASCADE,
    proces_id           BIGINT REFERENCES proces(id)   ON DELETE SET NULL,
    korak_id            BIGINT REFERENCES korak(id)    ON DELETE SET NULL,
    dokument_id         BIGINT REFERENCES dokument(id) ON DELETE SET NULL,
    naslov              TEXT NOT NULL,
    poruka              TEXT,
    datum_opomnika      TIMESTAMPTZ NOT NULL,
    poslan              BOOLEAN NOT NULL DEFAULT false,
    zavrsen             BOOLEAN NOT NULL DEFAULT false
);

-- -----------------------------------------------------
-- user_korak   (napredak korisnika po koracima)
-- Namjerno BEZ proces_id: korak je zajednicki za sve procese,
-- pa kad je zavrsen u jednom procesu, automatski je zavrsen i u ostalim.
-- -----------------------------------------------------
CREATE TABLE user_korak (
    user_id             UUID NOT NULL DEFAULT auth.uid() REFERENCES public.users(id) ON DELETE CASCADE,
    korak_id            BIGINT NOT NULL REFERENCES korak(id) ON DELETE CASCADE,
    zavrsen             BOOLEAN NOT NULL DEFAULT false,
    zavrsen_at          TIMESTAMPTZ,
    PRIMARY KEY (user_id, korak_id)
);

-- -----------------------------------------------------
-- Indeksi
-- -----------------------------------------------------
CREATE INDEX idx_proces_tip        ON proces(tip_drzavljanstva) WHERE aktivan;
CREATE INDEX idx_proces_korak_k    ON proces_korak(korak_id);
CREATE INDEX idx_korak_dokument_d  ON korak_dokument(dokument_id);
CREATE INDEX idx_user_dokument_exp ON user_dokument(vazi_do) WHERE vazi_do IS NOT NULL;
CREATE INDEX idx_proces_rag_proces ON proces_rag(proces_id);
CREATE INDEX idx_proces_rag_vec    ON proces_rag USING hnsw (embedding vector_cosine_ops);
CREATE INDEX idx_opomniki_due      ON opomniki(datum_opomnika) WHERE NOT poslan;

-- -----------------------------------------------------
-- Pristup preko Supabase API-ja
-- -----------------------------------------------------
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_drzavljanstvo ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_dokument ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_korak ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.opomniki ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.proces_rag ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON TABLE
    public.users, public.user_drzavljanstvo, public.user_tip_drzavljanstva,
    public.user_dokument, public.user_korak, public.opomniki, public.proces_rag,
    public.jezik, public.drzava, public.proces, public.proces_prevod,
    public.korak, public.korak_prevod, public.proces_korak,
    public.dokument, public.dokument_prevod, public.korak_dokument
    FROM PUBLIC, anon, authenticated;

GRANT ALL ON TABLE
    public.users, public.user_drzavljanstvo, public.user_dokument, public.user_korak,
    public.opomniki, public.proces_rag, public.jezik, public.drzava,
    public.proces, public.proces_prevod, public.korak, public.korak_prevod,
    public.proces_korak, public.dokument, public.dokument_prevod, public.korak_dokument
    TO service_role;

GRANT SELECT ON TABLE public.jezik, public.drzava, public.proces, public.proces_prevod,
    public.korak, public.korak_prevod, public.proces_korak, public.dokument,
    public.dokument_prevod, public.korak_dokument TO anon, authenticated;

GRANT SELECT ON TABLE public.users, public.user_tip_drzavljanstva TO authenticated;
GRANT SELECT ON TABLE public.user_tip_drzavljanstva TO service_role;
GRANT UPDATE (puno_ime, jezik) ON public.users TO authenticated;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE
    public.user_drzavljanstvo, public.user_dokument, public.user_korak TO authenticated;
GRANT SELECT, DELETE ON public.opomniki TO authenticated;
GRANT INSERT (user_id, proces_id, korak_id, dokument_id, naslov, poruka, datum_opomnika, zavrsen),
      UPDATE (proces_id, korak_id, dokument_id, naslov, poruka, datum_opomnika, zavrsen)
    ON public.opomniki TO authenticated;

CREATE POLICY users_read_own ON public.users
    FOR SELECT TO authenticated USING (id = (SELECT auth.uid()));

CREATE POLICY users_update_own ON public.users
    FOR UPDATE TO authenticated
    USING (id = (SELECT auth.uid()))
    WITH CHECK (id = (SELECT auth.uid()));

CREATE POLICY user_drzavljanstvo_own ON public.user_drzavljanstvo
    FOR ALL TO authenticated
    USING (user_id = (SELECT auth.uid()))
    WITH CHECK (user_id = (SELECT auth.uid()));

CREATE POLICY user_dokument_own ON public.user_dokument
    FOR ALL TO authenticated
    USING (user_id = (SELECT auth.uid()))
    WITH CHECK (user_id = (SELECT auth.uid()));

CREATE POLICY user_korak_own ON public.user_korak
    FOR ALL TO authenticated
    USING (user_id = (SELECT auth.uid()))
    WITH CHECK (user_id = (SELECT auth.uid()));

CREATE POLICY opomniki_own ON public.opomniki
    FOR ALL TO authenticated
    USING (user_id = (SELECT auth.uid()))
    WITH CHECK (user_id = (SELECT auth.uid()));

COMMIT;

-- =====================================================
-- PRIMJERI UPITA
-- :jezik = jezik korisnika (users.jezik), :fallback = jezik u kojem je sve prevedeno (npr. 'en')
-- COALESCE vraca prevod na jeziku korisnika, a ako ga nema, na fallback jeziku.
-- =====================================================

-- 0) Učitaj profil nakon prijave. :user_id je Supabase UUID korisnika.
-- SELECT id, email, puno_ime, jezik FROM users WHERE id = (SELECT auth.uid());

-- 0b) Korisnik postavlja drzavljanstva (vise njih)
-- INSERT INTO user_drzavljanstvo (user_id, drzava_kod) VALUES (:user_id, 'RS'), (:user_id, 'HR')
-- ON CONFLICT DO NOTHING;

-- 1) Procesi za korisnika (EU/ne-EU se izvodi iz njegovih drzavljanstava)
-- SELECT p.id, p.slug,
--        COALESCE(pj.naziv, pf.naziv) AS naziv,
--        COALESCE(pj.opis,  pf.opis)  AS opis
-- FROM proces p
-- JOIN user_tip_drzavljanstva t ON t.user_id = :user_id
-- LEFT JOIN proces_prevod pj ON pj.proces_id = p.id AND pj.jezik = :jezik
-- LEFT JOIN proces_prevod pf ON pf.proces_id = p.id AND pf.jezik = :fallback
-- WHERE p.aktivan AND p.tip_drzavljanstva IN ('svi', t.tip);

-- 2) Lista koraka u procesu + da li ga je korisnik vec zavrsio (u bilo kom procesu)
-- SELECT k.id, k.slug,
--        COALESCE(kj.naziv,       kf.naziv)       AS naziv,
--        COALESCE(kj.kratak_opis, kf.kratak_opis) AS kratak_opis,
--        pk.redosled, pk.obavezan,
--        COALESCE(uk.zavrsen, false) AS zavrsen
-- FROM proces_korak pk
-- JOIN korak k ON k.id = pk.korak_id
-- LEFT JOIN korak_prevod kj ON kj.korak_id = k.id AND kj.jezik = :jezik
-- LEFT JOIN korak_prevod kf ON kf.korak_id = k.id AND kf.jezik = :fallback
-- LEFT JOIN user_korak uk   ON uk.korak_id = k.id AND uk.user_id = :user_id
-- WHERE pk.proces_id = :proces_id
-- ORDER BY pk.redosled;

-- 3) "Vidi sve dokumente" - svi dokumenti potrebni za cijeli proces + status korisnika
--    GROUP BY da se dokument koji se trazi u vise koraka pojavi samo jednom.
-- SELECT d.id, COALESCE(dj.naziv, df.naziv) AS naziv, d.tip, d.file_url,
--        bool_or(kd.obavezan)                           AS obavezan,
--        COALESCE(ud.posjeduje, false)                  AS posjeduje,
--        ud.vazi_do,
--        (ud.vazi_do IS NOT NULL AND ud.vazi_do < CURRENT_DATE) AS istekao
-- FROM proces_korak pk
-- JOIN korak_dokument kd ON kd.korak_id = pk.korak_id
-- JOIN dokument d        ON d.id = kd.dokument_id
-- LEFT JOIN dokument_prevod dj ON dj.dokument_id = d.id AND dj.jezik = :jezik
-- LEFT JOIN dokument_prevod df ON df.dokument_id = d.id AND df.jezik = :fallback
-- LEFT JOIN user_dokument ud   ON ud.dokument_id = d.id AND ud.user_id = :user_id
-- WHERE pk.proces_id = :proces_id
--   AND kd.uloga IN ('potreban', 'za_preuzimanje')
-- GROUP BY d.id, dj.naziv, df.naziv, d.tip, d.file_url, ud.posjeduje, ud.vazi_do
-- ORDER BY naziv;

-- 4) Oznaci dokument kao "posjedujem" (sa rokom trajanja)
-- INSERT INTO user_dokument (user_id, dokument_id, posjeduje, vazi_do)
-- VALUES (:user_id, :dokument_id, true, :vazi_do)
-- ON CONFLICT (user_id, dokument_id)
-- DO UPDATE SET posjeduje = EXCLUDED.posjeduje, vazi_do = EXCLUDED.vazi_do;

-- 5) Stranica koraka - detalji + obrasci za preuzimanje
-- SELECT k.id, COALESCE(kj.naziv, kf.naziv) AS naziv,
--        COALESCE(kj.detaljan_opis, kf.detaljan_opis) AS detaljan_opis,
--        COALESCE(dj.naziv, df.naziv) AS dokument, d.file_url, kd.uloga
-- FROM korak k
-- LEFT JOIN korak_prevod kj ON kj.korak_id = k.id AND kj.jezik = :jezik
-- LEFT JOIN korak_prevod kf ON kf.korak_id = k.id AND kf.jezik = :fallback
-- LEFT JOIN korak_dokument kd ON kd.korak_id = k.id
-- LEFT JOIN dokument d        ON d.id = kd.dokument_id
-- LEFT JOIN dokument_prevod dj ON dj.dokument_id = d.id AND dj.jezik = :jezik
-- LEFT JOIN dokument_prevod df ON df.dokument_id = d.id AND df.jezik = :fallback
-- WHERE k.id = :korak_id;

-- 6) Dokumenti koji uskoro isticu (npr. u narednih 30 dana)
-- SELECT ud.user_id, ud.dokument_id, ud.vazi_do
-- FROM user_dokument ud
-- WHERE ud.posjeduje AND ud.vazi_do BETWEEN CURRENT_DATE AND CURRENT_DATE + 30;

-- 7) Opomnici koje treba poslati
-- SELECT * FROM opomniki WHERE NOT poslan AND datum_opomnika <= now();