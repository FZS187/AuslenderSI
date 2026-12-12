alter table public.uporabniki
    add column email text unique,
    alter column drzavljanstvo_tip drop not null;

create function public.uskladi_profil_auth(user_id uuid, auth_email text, metadata jsonb)
returns void
language sql
security invoker
set search_path = ''
as $$
    insert into public.uporabniki as profile (id, email, puno_ime, drzavljanstvo, jezik)
    values (
        user_id,
        auth_email,
        left(coalesce(nullif(btrim(metadata->>'puno_ime'), ''),
                      nullif(btrim(metadata->>'full_name'), ''),
                      nullif(btrim(metadata->>'name'), '')), 100),
        (select country.koda from public.drzave as country
         where country.koda = upper(btrim(metadata->>'drzavljanstvo'))),
        (select case when lang in ('sl', 'en', 'sr') then lang else 'sl' end
         from lower(split_part(replace(coalesce(metadata->>'jezik', metadata->>'language', metadata->>'locale', ''), '_', '-'), '-', 1)) as language(lang))
    )
    on conflict (id) do update
    set email = excluded.email,
        puno_ime = coalesce(profile.puno_ime, excluded.puno_ime),
        drzavljanstvo = coalesce(profile.drzavljanstvo, excluded.drzavljanstvo);
$$;

revoke all on function public.uskladi_profil_auth(uuid, text, jsonb) from public, anon, authenticated;

create or replace function public.ustvari_profil_po_registraciji()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
    perform public.uskladi_profil_auth(new.id, new.email, new.raw_user_meta_data);
    return new;
end;
$$;

revoke all on function public.ustvari_profil_po_registraciji() from public, anon, authenticated;

drop trigger if exists ustvari_profil_po_registraciji on auth.users;
create trigger ustvari_profil_po_registraciji
    after insert or update of email, raw_user_meta_data on auth.users
    for each row execute function public.ustvari_profil_po_registraciji();

do $$
declare
    account record;
begin
    for account in select id, email, raw_user_meta_data from auth.users loop
        perform public.uskladi_profil_auth(account.id, account.email, account.raw_user_meta_data);
    end loop;
end;
$$;
