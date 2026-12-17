create table if not exists public.scores (
  id bigint generated always as identity primary key,
  name text not null check (char_length(name) between 1 and 12),
  level int not null check (level between 1 and 100),
  seconds numeric not null check (seconds > 0),
  moves int not null check (moves >= 0),
  created_at timestamptz not null default now()
);

alter table public.scores enable row level security;

create policy "anyone can read scores" on public.scores for select using (true);
create policy "anyone can add scores" on public.scores for insert with check (true);
