alter table public.koraki
    add column podroben_opis jsonb not null default '{}'
    check (jsonb_typeof(podroben_opis) = 'object');

-- Keep opis and its structured metadata intact for existing clients.
update public.koraki as k
set podroben_opis = coalesce((
    select jsonb_object_agg(lang, k.opis -> lang)
    from unnest(array['sl', 'en', 'sr']) as languages(lang)
    where jsonb_typeof(k.opis -> lang) = 'string'
      and k.opis ->> lang ~ '[^[:space:]]'
), '{}'::jsonb);
