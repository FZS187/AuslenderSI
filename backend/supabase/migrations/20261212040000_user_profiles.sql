create table public.drzave (
    koda text primary key check (koda ~ '^[A-Z]{2}$'),
    clanica_eu boolean not null
);

alter table public.drzave enable row level security;
revoke all on table public.drzave from public, anon, authenticated;
grant select on table public.drzave to anon, authenticated;
create policy drzave_javno_branje on public.drzave
    for select to anon, authenticated using (true);

alter table public.uporabniki
    add column puno_ime text check (char_length(btrim(puno_ime)) between 1 and 100),
    add column drzavljanstvo text references public.drzave (koda);

grant insert (puno_ime, drzavljanstvo), update (puno_ime, drzavljanstvo)
    on table public.uporabniki to authenticated;

create function public.nastavi_tip_drzavljanstva()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
    if new.drzavljanstvo is not null then
        select case when country.clanica_eu then 'EU' else 'NON_EU' end
        into new.drzavljanstvo_tip
        from public.drzave as country
        where country.koda = new.drzavljanstvo;
    end if;
    return new;
end;
$$;

revoke all on function public.nastavi_tip_drzavljanstva() from public, anon, authenticated;

create trigger nastavi_tip_drzavljanstva
    before insert or update of drzavljanstvo, drzavljanstvo_tip on public.uporabniki
    for each row execute function public.nastavi_tip_drzavljanstva();
