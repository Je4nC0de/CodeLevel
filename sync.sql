create table public.progress (user_id uuid primary key references auth.users(id) on delete cascade, data jsonb not null, updated_at timestamptz default now());
alter table public.progress enable row level security;
create policy own_progress on public.progress for all to authenticated using (auth.uid()=user_id) with check (auth.uid()=user_id);