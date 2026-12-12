alter table public.postopki
    add column ciljna_skupina text not null default 'ALL' check (ciljna_skupina in ('ALL', 'EU', 'NON_EU')),
    add column drzava_koda text references public.drzave (koda),
    add column aktiven boolean not null default true;

update public.postopki set ciljna_skupina = 'NON_EU', drzava_koda = 'RS' where koda = 'prvo_dovoljenje';
update public.postopki set ciljna_skupina = 'NON_EU' where koda = 'podaljsanje_dovoljenja';
update public.postopki set aktiven = false where koda = 'dodatni_studentski_koraki';

create table public.postopek_dokumenti (
    postopek_id uuid references public.postopki (id) on delete cascade,
    dokument_id uuid references public.dokumenti (id) on delete cascade,
    polozaj_na_seznamu smallint check (polozaj_na_seznamu > 0),
    primary key (postopek_id, dokument_id),
    unique (postopek_id, polozaj_na_seznamu)
);

create table public.korak_dokumenti (
    postopek_id uuid not null,
    korak_id uuid not null,
    dokument_id uuid not null,
    vloga text not null check (vloga in ('potreban', 'dobijate', 'za_preuzimanje')),
    obvezen boolean not null default true,
    primary key (korak_id, dokument_id, vloga),
    foreign key (postopek_id, korak_id) references public.koraki (postopek_id, id) on delete cascade,
    foreign key (postopek_id, dokument_id) references public.postopek_dokumenti (postopek_id, dokument_id) on delete cascade
);

create index postopek_dokumenti_dokument_idx on public.postopek_dokumenti (dokument_id);
create index korak_dokumenti_postopek_dokument_idx on public.korak_dokumenti (postopek_id, dokument_id);

alter table public.uporabnik_dokumenti add column vazi_do date;

-- Retire the draft triggers before moving any existing progress to shared document IDs.
drop trigger if exists zakljuci_korak_ob_pripravljenem_dokumentu on public.uporabnik_dokumenti;
drop trigger if exists uskladi_korak_po_spremembi_dokumenta on public.uporabnik_dokumenti;
drop trigger if exists uskladi_dokumente_po_spremembi_koraka on public.uporabnik_koraki;
drop function if exists public.zakljuci_korak_ob_pripravljenem_dokumentu();
drop function if exists public.uskladi_korak_po_spremembi_dokumenta();
drop function if exists public.uskladi_dokumente_po_spremembi_koraka();

-- Preserve IDs for the main guide and merge the three known aliases from the retired demo.
create temporary table legacy_document_links as
select document.id as legacy_id, coalesce(canonical.id, document.id) as dokument_id,
       document.postopek_id, document.korak_id,
       (to_jsonb(document)->>'polozaj_na_seznamu')::smallint as polozaj_na_seznamu
from public.dokumenti as document
left join (values ('identity'), ('passport'), ('srb-si-03')) as alias(code)
    on document.id = md5('auslender-si:document:dodatni_studentski_koraki:' || alias.code)::uuid
left join public.dokumenti as canonical
    on canonical.id = md5('auslender-si:document:prvo_dovoljenje:' || alias.code)::uuid;

insert into public.postopek_dokumenti (postopek_id, dokument_id, polozaj_na_seznamu)
select postopek_id, dokument_id, polozaj_na_seznamu from legacy_document_links;

-- The seed supplies exact roles for the ten known study-permit steps.
insert into public.korak_dokumenti (postopek_id, korak_id, dokument_id, vloga)
select link.postopek_id, link.korak_id, link.dokument_id, 'potreban'
from legacy_document_links as link
where link.korak_id is not null and not exists (
    select 1 from (values
        ('enrollment'), ('passport'), ('insurance'), ('criminal-record'), ('financial-means'),
        ('translations'), ('photo'), ('application-form'), ('submission'), ('collection')
    ) as seed_step(code)
    where link.korak_id = md5('auslender-si:step:prvo_dovoljenje:' || seed_step.code)::uuid
);

insert into public.uporabnik_dokumenti as current_progress (uporabnik_id, dokument_id, pripravljeno, pripravljeno_ob, vazi_do)
select progress.uporabnik_id, link.dokument_id, progress.pripravljeno, progress.pripravljeno_ob, progress.vazi_do
from public.uporabnik_dokumenti as progress
join legacy_document_links as link on link.legacy_id = progress.dokument_id
where link.legacy_id <> link.dokument_id
on conflict (uporabnik_id, dokument_id) do update
set pripravljeno = current_progress.pripravljeno or excluded.pripravljeno,
    pripravljeno_ob = greatest(current_progress.pripravljeno_ob, excluded.pripravljeno_ob),
    vazi_do = greatest(current_progress.vazi_do, excluded.vazi_do);

alter table public.opomniki drop constraint opomniki_postopek_id_dokument_id_fkey;
update public.opomniki as reminder set dokument_id = link.dokument_id
from legacy_document_links as link
where reminder.dokument_id = link.legacy_id and link.legacy_id <> link.dokument_id;
alter table public.opomniki add constraint opomniki_postopek_dokument_fkey
    foreign key (postopek_id, dokument_id) references public.postopek_dokumenti (postopek_id, dokument_id) on delete cascade;

delete from public.dokumenti as document using legacy_document_links as link
where document.id = link.legacy_id and link.legacy_id <> link.dokument_id;
drop table legacy_document_links;

alter table public.dokumenti
    drop constraint if exists dokumenti_zakljuci_korak_fkey,
    drop column postopek_id,
    drop column korak_id,
    drop column ciljna_skupina,
    drop column if exists na_kontrolnem_seznamu,
    drop column if exists polozaj_na_seznamu,
    add column if not exists zakljuci_korak_id uuid;

alter table public.dokumenti
    add constraint dokumenti_zakljuci_korak_fkey foreign key (zakljuci_korak_id) references public.koraki (id) on delete set null,
    add constraint dokumenti_zakljuci_korak_unique unique (zakljuci_korak_id);

alter table public.postopek_dokumenti enable row level security;
alter table public.korak_dokumenti enable row level security;
revoke all on public.postopek_dokumenti, public.korak_dokumenti from public, anon, authenticated;
grant select on public.postopek_dokumenti, public.korak_dokumenti to anon, authenticated;
grant all on public.postopek_dokumenti, public.korak_dokumenti to service_role;

alter policy postopki_javno_branje on public.postopki using (aktiven);
alter policy koraki_javno_branje on public.koraki using (
    exists (select 1 from public.postopki as process where process.id = koraki.postopek_id and process.aktiven)
);
create policy postopek_dokumenti_javno_branje on public.postopek_dokumenti for select to anon, authenticated using (
    exists (select 1 from public.postopki as process where process.id = postopek_dokumenti.postopek_id and process.aktiven)
);
create policy korak_dokumenti_javno_branje on public.korak_dokumenti for select to anon, authenticated using (
    exists (select 1 from public.postopki as process where process.id = korak_dokumenti.postopek_id and process.aktiven)
);
alter policy dokumenti_javno_branje on public.dokumenti using (
    exists (select 1 from public.postopek_dokumenti as link where link.dokument_id = dokumenti.id)
);

grant delete on public.uporabnik_postopki to authenticated;
create policy uporabnik_postopki_odjava on public.uporabnik_postopki
    for delete to authenticated using ((select auth.uid()) = uporabnik_id);

create function public.katalog_postopkov(drzavljanstvo text default null, skupina text default null)
returns setof public.postopki
language sql stable security invoker
set search_path = ''
as $$
    select process.*
    from public.postopki as process
    left join public.drzave as country on country.koda = upper(btrim(drzavljanstvo))
    where process.aktiven
      and (process.drzava_koda is null or process.drzava_koda = country.koda)
      and (process.ciljna_skupina = 'ALL' or process.ciljna_skupina = case
          when country.clanica_eu then 'EU'
          when country.koda is not null then 'NON_EU'
          when drzavljanstvo is null then skupina
      end)
    order by process.vrstni_red, process.koda;
$$;

revoke all on function public.katalog_postopkov(text, text) from public;
grant execute on function public.katalog_postopkov(text, text) to anon, authenticated;
