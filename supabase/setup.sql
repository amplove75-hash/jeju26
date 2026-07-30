-- 제주 가족여행 앱: 일정·메모·사진 공유용 Supabase 설정
-- Supabase Dashboard > SQL Editor에서 한 번 실행하세요.

create table if not exists public.trip_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now(),
  updated_by text
);

alter table public.trip_state enable row level security;

drop policy if exists "read own trip" on public.trip_state;
drop policy if exists "insert own trip" on public.trip_state;
drop policy if exists "update own trip" on public.trip_state;

create policy "read own trip" on public.trip_state
for select to authenticated using (auth.uid() = user_id);
create policy "insert own trip" on public.trip_state
for insert to authenticated with check (auth.uid() = user_id);
create policy "update own trip" on public.trip_state
for update to authenticated using (auth.uid() = user_id)
with check (auth.uid() = user_id);

-- Realtime publication에 아직 등록되지 않았을 때만 추가
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM pg_publication_tables
    WHERE pubname = 'supabase_realtime'
      AND schemaname = 'public'
      AND tablename = 'trip_state'
  ) THEN
    ALTER PUBLICATION supabase_realtime ADD TABLE public.trip_state;
  END IF;
END $$;

insert into storage.buckets (id, name, public)
values ('trip-photos', 'trip-photos', false)
on conflict (id) do update set public = false;

drop policy if exists "read own photos" on storage.objects;
drop policy if exists "upload own photos" on storage.objects;
drop policy if exists "update own photos" on storage.objects;
drop policy if exists "delete own photos" on storage.objects;

create policy "read own photos" on storage.objects
for select to authenticated
using (bucket_id = 'trip-photos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "upload own photos" on storage.objects
for insert to authenticated
with check (bucket_id = 'trip-photos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "update own photos" on storage.objects
for update to authenticated
using (bucket_id = 'trip-photos' and (storage.foldername(name))[1] = auth.uid()::text)
with check (bucket_id = 'trip-photos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "delete own photos" on storage.objects
for delete to authenticated
using (bucket_id = 'trip-photos' and (storage.foldername(name))[1] = auth.uid()::text);
