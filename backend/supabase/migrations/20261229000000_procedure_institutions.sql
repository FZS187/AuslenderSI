-- Add reusable institutions, M:N procedure links, optional 1:N step links, and catalog filtering by institution.

create table public.ustanove (
    id uuid primary key default gen_random_uuid(),
    koda text not null unique check (koda ~ '^[a-z0-9]+(?:_[a-z0-9]+)*$'),
    naziv jsonb not null check (jsonb_typeof(naziv) = 'object'),
    opis jsonb not null default '{}' check (jsonb_typeof(opis) = 'object'),
    ikona text,
    vrstni_red integer not null default 100 check (vrstni_red > 0)
);

-- Seed base institutions idempotently so content imports can link by stable koda.
insert into public.ustanove (koda, naziv, opis, ikona, vrstni_red)
values
    (
        'upravna_enota',
        '{"sl": "Upravna enota", "en": "Administrative Unit", "sr": "Upravna jedinica"}'::jsonb,
        '{"sl": "Upravna enota v Republiki Sloveniji", "en": "Administrative Unit in the Republic of Slovenia", "sr": "Upravna jedinica u Republici Sloveniji"}'::jsonb,
        'building',
        1
    ),
    (
        'furs',
        '{"sl": "FURS", "en": "FURS", "sr": "FURS"}'::jsonb,
        '{"sl": "Finančna uprava Republike Slovenije", "en": "Financial Administration of the Republic of Slovenia", "sr": "Finansijska uprava Republike Slovenije"}'::jsonb,
        'landmark',
        2
    ),
    (
        'banka',
        '{"sl": "Banka", "en": "Bank", "sr": "Banka"}'::jsonb,
        '{"sl": "Bančne storitve za odprtje in vodenje računa", "en": "Banking services for opening and managing an account", "sr": "Bankarske usluge za otvaranje i vođenje računa"}'::jsonb,
        'credit-card',
        3
    ),
    (
        'zzzs',
        '{"sl": "ZZZS", "en": "ZZZS", "sr": "ZZZS"}'::jsonb,
        '{"sl": "Zavod za zdravstveno zavarovanje Slovenije", "en": "Health Insurance Institute of Slovenia", "sr": "Zavod za zdravstveno osiguranje Slovenije"}'::jsonb,
        'heart-pulse',
        4
    ),
    (
        'predstavnistvo_v_tujini',
        '{"sl": "Predstavništvo Slovenije v tujini", "en": "Slovenian Diplomatic Mission Abroad", "sr": "Predstavništvo Slovenije u inostranstvu"}'::jsonb,
        '{"sl": "Veleposlaništvo ali konzulat Republike Slovenije v tujini", "en": "Embassy or consulate of the Republic of Slovenia abroad", "sr": "Ambasada ili konzulat Republike Slovenije u inostranstvu"}'::jsonb,
        'globe',
        5
    )
on conflict (koda) do nothing;

create table public.postopek_ustanove (
    postopek_id uuid not null references public.postopki (id) on delete cascade,
    ustanova_id uuid not null references public.ustanove (id) on delete restrict,
    vrstni_red smallint not null default 1 check (vrstni_red > 0),
    primary key (postopek_id, ustanova_id)
);

create index postopek_ustanove_ustanova_idx on public.postopek_ustanove (ustanova_id, postopek_id);

-- Optional 1:N link from a step to its responsible institution (keeps legacy imports backward-compatible).
alter table public.koraki
    add column ustanova_id uuid references public.ustanove (id) on delete set null;

create index koraki_ustanova_idx on public.koraki (ustanova_id) where ustanova_id is not null;

alter table public.ustanove enable row level security;
alter table public.postopek_ustanove enable row level security;

revoke all on table public.ustanove, public.postopek_ustanove from public, anon, authenticated;
grant all on table public.ustanove, public.postopek_ustanove to service_role;
grant select on table public.ustanove, public.postopek_ustanove to anon, authenticated;

create policy ustanove_javno_branje on public.ustanove
    for select to anon, authenticated using (true);

create policy postopek_ustanove_javno_branje on public.postopek_ustanove
    for select to anon, authenticated using (
        exists (
            select 1
            from public.postopki as process
            where process.id = postopek_ustanove.postopek_id
              and process.aktiven
        )
    );

-- Drop the 2-argument signature first to avoid PostgREST overload ambiguity.
drop function public.katalog_postopkov(text, text);

create function public.katalog_postopkov(
    drzavljanstvo text default null,
    skupina text default null,
    ustanova text default null
)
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
      and (
          ustanova is null
          or exists (
              select 1
              from public.postopek_ustanove as link
              join public.ustanove as institution on institution.id = link.ustanova_id
              where link.postopek_id = process.id
                and institution.koda = lower(btrim(ustanova))
          )
      )
    order by process.vrstni_red, process.koda;
$$;

revoke all on function public.katalog_postopkov(text, text, text) from public;
grant execute on function public.katalog_postopkov(text, text, text) to anon, authenticated;
