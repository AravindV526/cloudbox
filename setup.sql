-- Run in Supabase SQL Editor. Creates a private bucket with 10 MiB limit.
insert into storage.buckets (id,name,public,file_size_limit)
values ('cloudbox','cloudbox',false,10485760)
on conflict (id) do update set public=false,file_size_limit=10485760;
drop policy if exists "CloudBox Upload" on storage.objects;
drop policy if exists "CloudBox View" on storage.objects;
drop policy if exists "CloudBox Delete" on storage.objects;
create policy "CloudBox Upload" on storage.objects for insert to authenticated with check (bucket_id='cloudbox' and (storage.foldername(name))[1]=auth.uid()::text);
create policy "CloudBox View" on storage.objects for select to authenticated using (bucket_id='cloudbox' and (storage.foldername(name))[1]=auth.uid()::text);
create policy "CloudBox Delete" on storage.objects for delete to authenticated using (bucket_id='cloudbox' and (storage.foldername(name))[1]=auth.uid()::text);
