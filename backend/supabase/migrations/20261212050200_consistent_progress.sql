update public.uporabnik_koraki
set opravljeno_ob = case when opravljeno then coalesce(opravljeno_ob, now()) end
where opravljeno <> (opravljeno_ob is not null);

update public.uporabnik_dokumenti
set pripravljeno_ob = case when pripravljeno then coalesce(pripravljeno_ob, now()) end
where pripravljeno <> (pripravljeno_ob is not null);

-- Preserve an explicit step state. Use existing document progress for missing steps.
insert into public.uporabnik_koraki (uporabnik_id, korak_id, opravljeno, opravljeno_ob)
select progress.uporabnik_id, document.zakljuci_korak_id, progress.pripravljeno, progress.pripravljeno_ob
from public.uporabnik_dokumenti as progress
join public.dokumenti as document on document.id = progress.dokument_id
where document.zakljuci_korak_id is not null
on conflict (uporabnik_id, korak_id) do nothing;

insert into public.uporabnik_dokumenti (uporabnik_id, dokument_id, pripravljeno, pripravljeno_ob)
select progress.uporabnik_id, document.id, progress.opravljeno, progress.opravljeno_ob
from public.uporabnik_koraki as progress
join public.dokumenti as document on document.zakljuci_korak_id = progress.korak_id
on conflict (uporabnik_id, dokument_id) do update
set pripravljeno = excluded.pripravljeno, pripravljeno_ob = excluded.pripravljeno_ob;

create function public.normaliziraj_cas_koraka()
returns trigger language plpgsql set search_path = '' as $$
begin
    new.opravljeno_ob := case when new.opravljeno then coalesce(new.opravljeno_ob, statement_timestamp()) end;
    return new;
end;
$$;

create function public.normaliziraj_cas_dokumenta()
returns trigger language plpgsql set search_path = '' as $$
begin
    new.pripravljeno_ob := case when new.pripravljeno then coalesce(new.pripravljeno_ob, statement_timestamp()) end;
    return new;
end;
$$;

create function public.uskladi_korak_iz_dokumenta()
returns trigger language plpgsql security invoker set search_path = '' as $$
begin
    if tg_op = 'DELETE' then
        update public.uporabnik_koraki as progress set opravljeno = false
        from public.dokumenti as document
        where document.id = old.dokument_id and progress.korak_id = document.zakljuci_korak_id
          and progress.uporabnik_id = old.uporabnik_id and progress.opravljeno;
    else
        insert into public.uporabnik_koraki as progress (uporabnik_id, korak_id, opravljeno, opravljeno_ob)
        select new.uporabnik_id, document.zakljuci_korak_id, new.pripravljeno, new.pripravljeno_ob
        from public.dokumenti as document
        where document.id = new.dokument_id and document.zakljuci_korak_id is not null
        on conflict (uporabnik_id, korak_id) do update
        set opravljeno = excluded.opravljeno, opravljeno_ob = excluded.opravljeno_ob
        where (progress.opravljeno, progress.opravljeno_ob) is distinct from (excluded.opravljeno, excluded.opravljeno_ob);
    end if;
    return null;
end;
$$;

create function public.uskladi_dokument_iz_koraka()
returns trigger language plpgsql security invoker set search_path = '' as $$
begin
    if tg_op = 'DELETE' then
        update public.uporabnik_dokumenti as progress set pripravljeno = false
        from public.dokumenti as document
        where document.zakljuci_korak_id = old.korak_id and progress.dokument_id = document.id
          and progress.uporabnik_id = old.uporabnik_id and progress.pripravljeno;
    else
        insert into public.uporabnik_dokumenti as progress (uporabnik_id, dokument_id, pripravljeno, pripravljeno_ob)
        select new.uporabnik_id, document.id, new.opravljeno, new.opravljeno_ob
        from public.dokumenti as document
        where document.zakljuci_korak_id = new.korak_id
        on conflict (uporabnik_id, dokument_id) do update
        set pripravljeno = excluded.pripravljeno, pripravljeno_ob = excluded.pripravljeno_ob
        where (progress.pripravljeno, progress.pripravljeno_ob) is distinct from (excluded.pripravljeno, excluded.pripravljeno_ob);
    end if;
    return null;
end;
$$;

revoke all on function public.normaliziraj_cas_koraka(), public.normaliziraj_cas_dokumenta(),
    public.uskladi_korak_iz_dokumenta(), public.uskladi_dokument_iz_koraka() from public, anon, authenticated;

create trigger normaliziraj_cas_koraka before insert or update on public.uporabnik_koraki
    for each row execute function public.normaliziraj_cas_koraka();
create trigger normaliziraj_cas_dokumenta before insert or update on public.uporabnik_dokumenti
    for each row execute function public.normaliziraj_cas_dokumenta();
-- Decide at the original write, before deferred trigger execution loses the nesting depth.
-- Mirrored writes and foreign-key cascades must not queue a second synchronization.
create trigger uskladi_korak_iz_dokumenta after insert or update of pripravljeno, pripravljeno_ob or delete on public.uporabnik_dokumenti
    for each row when (pg_trigger_depth() = 0) execute function public.uskladi_korak_iz_dokumenta();
create trigger uskladi_dokument_iz_koraka after insert or update of opravljeno, opravljeno_ob or delete on public.uporabnik_koraki
    for each row when (pg_trigger_depth() = 0) execute function public.uskladi_dokument_iz_koraka();
