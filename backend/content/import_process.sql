-- Imports one validated guide atomically. Generated seed data comes from process.json and Markdown.
-- Used by the AuslenderSI Python importer and local Supabase initialization.
do $import$
declare
    content jsonb := '__PROCESS_JSON__'::jsonb;
    process_id uuid;
    step record;
    doc record;
    doc_id uuid;
    link jsonb;
    document_ids jsonb := '{}';
    institution_ids jsonb;
    missing_institution text;
begin
    insert into public.postopki as p (koda, naziv, opis, vrstni_red, ciljna_skupina, drzava_koda, aktiven)
    values (content->>'koda', content->'naziv', content->'opis', (content->>'vrstni_red')::integer,
            content->>'ciljna_skupina', content->>'drzava_koda', true)
    on conflict (koda) do update
        set naziv = p.naziv || excluded.naziv, opis = p.opis || excluded.opis,
            vrstni_red = excluded.vrstni_red, ciljna_skupina = excluded.ciljna_skupina,
            drzava_koda = excluded.drzava_koda, aktiven = true
    returning id into process_id;

    -- Never mix an unrelated demo or a renamed step with an existing user's guide.
    if exists (
        select 1 from public.koraki k where k.postopek_id = process_id
        and not exists (select 1 from jsonb_array_elements(content->'steps') s
                        where (s->>'id')::uuid = k.id)
    ) then
        raise exception 'Unmanaged steps in %. Review existing data before importing.', content->>'koda';
    end if;

    -- An explicit list manages links only for this guide. Legacy manifests leave them as they are.
    if content ? 'institutions' then
        select coalesce(jsonb_object_agg(i.koda, i.id), '{}'::jsonb)
        into institution_ids
        from public.ustanove i
        where (content->'institutions') ? i.koda;

        select code into missing_institution
        from jsonb_array_elements_text(content->'institutions') as institutions(code)
        where not (institution_ids ? code)
        limit 1;
        if found then
            raise exception 'Unknown institution % in %. Use a code from public.ustanove.',
                missing_institution, content->>'koda';
        end if;

        delete from public.postopek_ustanove
        where postopek_id = process_id
          and not exists (
              select 1 from jsonb_each_text(institution_ids) as i(code, id)
              where i.id::uuid = ustanova_id
          );
        insert into public.postopek_ustanove (postopek_id, ustanova_id, vrstni_red)
        select process_id, (institution_ids->>code)::uuid, position::smallint
        from jsonb_array_elements_text(content->'institutions') with ordinality as institutions(code, position)
        on conflict (postopek_id, ustanova_id) do update set vrstni_red = excluded.vrstni_red;
    end if;

    -- Resolve old step-scoped UUIDs by slug. New documents have a shared, step-independent UUID.
    for doc in select key, value from jsonb_each(content->'documents')
    loop
        doc_id := coalesce(
            (select d.id from public.dokumenti d where d.podroben_opis#>>'{_meta,slug}' = doc.key),
            (doc.value->>'id')::uuid
        );
        document_ids := document_ids || jsonb_build_object(doc.key, doc_id);
    end loop;
    if exists (
        select 1 from public.postopek_dokumenti pd
        where pd.postopek_id = process_id
          and not exists (select 1 from jsonb_each_text(document_ids) item where item.value::uuid = pd.dokument_id)
    ) then
        raise exception 'Unmanaged documents in %. Review existing links before importing.', content->>'koda';
    end if;

    -- Clear positions first so checklist items can swap places without a uniqueness conflict.
    update public.postopek_dokumenti set polozaj_na_seznamu = null where postopek_id = process_id;
    for doc in select key, value from jsonb_each(content->'documents')
    loop
        doc_id := (document_ids->>doc.key)::uuid;
        insert into public.dokumenti as d
            (id, naziv, kratek_opis, podroben_opis, pristojna_ustanova, obrazec_url)
        values (doc_id, doc.value->'naziv', doc.value->'kratek_opis', doc.value->'podroben_opis',
                doc.value->'pristojna_ustanova', doc.value->>'obrazec_url')
        on conflict (id) do update
            set naziv = d.naziv || excluded.naziv, kratek_opis = d.kratek_opis || excluded.kratek_opis,
                podroben_opis = d.podroben_opis || excluded.podroben_opis,
                pristojna_ustanova = d.pristojna_ustanova || excluded.pristojna_ustanova,
                obrazec_url = excluded.obrazec_url
            where d.podroben_opis#>>'{_meta,slug}' = doc.key;
        if not found then
            raise exception 'Conflicting document ID for %', doc.key;
        end if;
        insert into public.postopek_dokumenti (postopek_id, dokument_id, polozaj_na_seznamu)
        values (process_id, doc_id, (doc.value->>'polozaj_na_seznamu')::smallint)
        on conflict (postopek_id, dokument_id) do update
            set polozaj_na_seznamu = excluded.polozaj_na_seznamu;
    end loop;

    for step in select * from jsonb_to_recordset(content->'steps')
        as data(id uuid, naziv jsonb, opis jsonb, vrstni_red integer, ciljna_skupina text)
    loop
        -- The validated opis contains localized Markdown and one metadata object.
        insert into public.koraki as k (id, postopek_id, naziv, opis, podroben_opis, vrstni_red, ciljna_skupina)
        values (step.id, process_id, step.naziv, step.opis, step.opis - '_meta', step.vrstni_red, step.ciljna_skupina)
        on conflict (id) do update
            set naziv = k.naziv || excluded.naziv,
                -- A shallow merge would lose summaries and sections in languages omitted by this import.
                opis = k.opis || excluded.opis || jsonb_build_object('_meta',
                    coalesce(k.opis->'_meta', '{}') || (excluded.opis->'_meta') || jsonb_build_object(
                        'summary', coalesce(k.opis#>'{_meta,summary}', '{}') || (excluded.opis#>'{_meta,summary}'),
                        'sections', coalesce(k.opis#>'{_meta,sections}', '{}') || (excluded.opis#>'{_meta,sections}')
                    )),
                podroben_opis = k.podroben_opis || excluded.podroben_opis,
                vrstni_red = excluded.vrstni_red, ciljna_skupina = excluded.ciljna_skupina
            where k.postopek_id = process_id;
        if not found then
            raise exception 'Step % belongs to another process', step.id;
        end if;

        -- Replace only this step's role links, including placeholder roles from the catalog migration.
        delete from public.korak_dokumenti where postopek_id = process_id and korak_id = step.id;
        for link in select value from jsonb_array_elements(step.opis#>'{_meta,documents}')
        loop
            insert into public.korak_dokumenti (postopek_id, korak_id, dokument_id, vloga, obvezen)
            select process_id, step.id, (document_ids->>(link->>'slug'))::uuid, role, link->>'requirement' = 'required'
            from jsonb_array_elements_text(link->'roles') as roles(role);
        end loop;
    end loop;
end
$import$;
