create table public.uporabnik_postopki (
    uporabnik_id uuid not null default auth.uid() references public.uporabniki (id) on delete cascade,
    postopek_id uuid not null references public.postopki (id) on delete cascade,
    primary key (uporabnik_id, postopek_id)
);

create index uporabnik_postopki_postopek_idx on public.uporabnik_postopki (postopek_id);

alter table public.uporabnik_postopki enable row level security;

revoke all on table public.uporabnik_postopki from public, anon, authenticated;
grant select, insert on table public.uporabnik_postopki to authenticated;
grant all on table public.uporabnik_postopki to service_role;

create policy uporabnik_postopki_lastne_prijave on public.uporabnik_postopki
    for select to authenticated using ((select auth.uid()) = uporabnik_id);

create policy uporabnik_postopki_prijava on public.uporabnik_postopki
    for insert to authenticated with check ((select auth.uid()) = uporabnik_id);
