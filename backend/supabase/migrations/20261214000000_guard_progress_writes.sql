create or replace function public.normaliziraj_cas_koraka()
returns trigger language plpgsql set search_path = '' as $$
begin
    if tg_op = 'UPDATE' and (new.id, new.uporabnik_id, new.korak_id)
        is distinct from (old.id, old.uporabnik_id, old.korak_id) then
        raise exception 'Step progress keys cannot be changed' using errcode = '23514';
    end if;

    new.opravljeno_ob := case when new.opravljeno then coalesce(new.opravljeno_ob, statement_timestamp()) end;
    return new;
end;
$$;

create or replace function public.normaliziraj_cas_dokumenta()
returns trigger language plpgsql set search_path = '' as $$
begin
    if tg_op = 'UPDATE' and (new.id, new.uporabnik_id, new.dokument_id)
        is distinct from (old.id, old.uporabnik_id, old.dokument_id) then
        raise exception 'Document progress keys cannot be changed' using errcode = '23514';
    end if;

    new.pripravljeno_ob := case when new.pripravljeno then coalesce(new.pripravljeno_ob, statement_timestamp()) end;
    return new;
end;
$$;

create function public.zakleni_uporabniski_napredek()
returns trigger language plpgsql security invoker set search_path = '' as $$
declare
    writer_id uuid;
    progress_namespace constant integer := hashtext('auslender-si:progress');
begin
    if current_user = 'authenticated' then
        writer_id := auth.uid();
    end if;

    -- RLS limits user writes to one account. Other writers can affect multiple accounts.
    if writer_id is null then
        perform pg_advisory_xact_lock(progress_namespace, 0);
    else
        perform pg_advisory_xact_lock_shared(progress_namespace, 0);
        perform pg_advisory_xact_lock(hashtextextended('auslender-si:progress:' || writer_id::text, 0));
    end if;

    return null;
end;
$$;

revoke all on function public.zakleni_uporabniski_napredek() from public, anon, authenticated;

-- Take the same transaction lock before either statement can lock a progress row.
-- Mirrored writes and foreign-key cascades do not acquire a second lock.
create trigger zakleni_uporabniski_napredek before insert or update or delete on public.uporabnik_koraki
    for each statement when (pg_trigger_depth() = 0) execute function public.zakleni_uporabniski_napredek();
create trigger zakleni_uporabniski_napredek before insert or update or delete on public.uporabnik_dokumenti
    for each statement when (pg_trigger_depth() = 0) execute function public.zakleni_uporabniski_napredek();
