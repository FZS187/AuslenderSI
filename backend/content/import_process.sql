-- Upserts the validated catalog rows in one PostgreSQL transaction.
-- Applies an AuslenderSI process bundle to the active Supabase schema.
begin;
set local standard_conforming_strings = on;

do $import$
declare
    content jsonb := '__PROCESS_JSON__'::jsonb;
    process_id uuid;
    step record;
    document record;
begin
    insert into public.postopki (koda, naziv, opis, vrstni_red)
    values (content->>'koda', content->'naziv', content->'opis', (content->>'vrstni_red')::integer)
    on conflict (koda) do update
        set naziv = excluded.naziv, opis = excluded.opis, vrstni_red = excluded.vrstni_red
    returning id into process_id;

    for step in
        select * from jsonb_to_recordset(content->'steps') as
            data(id uuid, naziv jsonb, opis jsonb, vrstni_red integer, ciljna_skupina text, documents jsonb)
    loop
        if exists (
            select 1 from public.koraki existing
            where existing.postopek_id = process_id
              and (
                  existing.vrstni_red = step.vrstni_red
                  or existing.opis#>>'{_meta,slug}' = step.opis#>>'{_meta,slug}'
              )
              and not exists (
                  select 1 from jsonb_array_elements(content->'steps') imported
                  where (imported->>'id')::uuid = existing.id
              )
        ) then
            raise exception 'An existing step conflicts with step %', step.opis#>>'{_meta,slug}';
        end if;

        insert into public.koraki (id, postopek_id, naziv, opis, vrstni_red, ciljna_skupina)
        values (step.id, process_id, step.naziv, step.opis, step.vrstni_red, step.ciljna_skupina)
        on conflict (id) do update
            set naziv = excluded.naziv, opis = excluded.opis,
                vrstni_red = excluded.vrstni_red, ciljna_skupina = excluded.ciljna_skupina
            where koraki.postopek_id = excluded.postopek_id;
        if not found then
            raise exception 'Step % belongs to another process', step.id;
        end if;

        for document in
            select * from jsonb_to_recordset(step.documents) as
                data(id uuid, naziv jsonb, kratek_opis jsonb, podroben_opis jsonb,
                     pristojna_ustanova jsonb, obrazec_url text, ciljna_skupina text)
        loop
            if exists (
                select 1 from public.dokumenti existing
                where existing.postopek_id = process_id and existing.korak_id = step.id
                  and existing.id <> document.id
                  and (
                      existing.obrazec_url = document.obrazec_url
                      or existing.podroben_opis#>>'{_meta,slug}' = document.podroben_opis#>>'{_meta,slug}'
                  )
            ) then
                raise exception 'An existing document conflicts with document %', document.podroben_opis#>>'{_meta,slug}';
            end if;

            insert into public.dokumenti (
                id, postopek_id, korak_id, naziv, kratek_opis, podroben_opis,
                pristojna_ustanova, obrazec_url, ciljna_skupina
            )
            values (
                document.id, process_id, step.id, document.naziv, document.kratek_opis,
                document.podroben_opis, document.pristojna_ustanova, document.obrazec_url, document.ciljna_skupina
            )
            on conflict (id) do update
                set naziv = excluded.naziv, kratek_opis = excluded.kratek_opis,
                    podroben_opis = excluded.podroben_opis, pristojna_ustanova = excluded.pristojna_ustanova,
                    obrazec_url = excluded.obrazec_url, ciljna_skupina = excluded.ciljna_skupina
                where dokumenti.postopek_id = excluded.postopek_id and dokumenti.korak_id = excluded.korak_id;
            if not found then
                raise exception 'Document % belongs to another process or step', document.id;
            end if;
        end loop;
    end loop;
end
$import$;

commit;
