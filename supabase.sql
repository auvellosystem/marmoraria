-- Cole no Supabase: SQL Editor → New query → Run
create table if not exists slabs(id text primary key, data jsonb not null, updated_at timestamptz default now());
create table if not exists log(id bigint generated always as identity primary key, t bigint not null, data jsonb not null);
alter table slabs enable row level security;
alter table log enable row level security;
create policy "ler chapas" on slabs for select using (true);
create policy "gravar chapas" on slabs for all to authenticated using (true) with check (true);
create policy "ler historico" on log for select using (true);
create policy "gravar historico" on log for all to authenticated using (true) with check (true);

insert into storage.buckets(id,name,public) values('fotos','fotos',true) on conflict do nothing;
create policy "fotos leitura" on storage.objects for select using (bucket_id='fotos');
create policy "fotos envio" on storage.objects for insert to authenticated with check (bucket_id='fotos');
create policy "fotos edicao" on storage.objects for update to authenticated using (bucket_id='fotos');
create policy "fotos exclusao" on storage.objects for delete to authenticated using (bucket_id='fotos');

alter publication supabase_realtime add table slabs, log;
