-- Pipeline: Tabelle für Aufgaben, Projekte und Einstellungen.
-- In Supabase unter „SQL Editor“ einfügen und auf „Run“ klicken.

create table if not exists public.items (
  user_id    uuid        not null default auth.uid() references auth.users on delete cascade,
  kind       text        not null check (kind in ('tasks', 'projects', 'settings')),
  id         text        not null,
  data       jsonb       not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, kind, id)
);

-- Jede Person sieht und ändert nur ihre eigenen Einträge.
alter table public.items enable row level security;

drop policy if exists "eigene Einträge" on public.items;
create policy "eigene Einträge" on public.items
  for all to authenticated
  using (user_id = auth.uid())
  with check (user_id = auth.uid());
