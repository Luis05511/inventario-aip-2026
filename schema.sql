-- Inventario AIP 2026: datos compartidos entre dispositivos.
-- Ejecutar en Supabase > SQL Editor, usando un usuario administrador.

create table if not exists public.inventory_items (
  id uuid primary key,
  room_id text not null check (room_id in ('aula1', 'aula2', 'aula3')),
  codigo text not null default '',
  cantidad text not null default '1',
  descripcion text not null default '',
  marca text not null default '',
  modelo text not null default '',
  serie text not null default '',
  color text not null default '',
  estado text not null default '',
  observacion text not null default '',
  sort_order bigint not null default 0,
  updated_at timestamptz not null default now()
);

-- Prevent a previously emptied inventory from being silently repopulated by
-- stale browser data the next time another device signs in.
create table if not exists public.inventory_state (
  id text primary key check (id = 'inventory'),
  initialized boolean not null default false
);
insert into public.inventory_state (id, initialized)
values ('inventory', false)
on conflict (id) do nothing;

alter table public.inventory_items enable row level security;
alter table public.inventory_state enable row level security;

revoke all on public.inventory_items from anon;
grant select, insert, update, delete on public.inventory_items to authenticated;
revoke all on public.inventory_state from anon;
grant select, insert, update on public.inventory_state to authenticated;

drop policy if exists "Authenticated users can read inventory" on public.inventory_items;
drop policy if exists "Authenticated users can add inventory" on public.inventory_items;
drop policy if exists "Authenticated users can update inventory" on public.inventory_items;
drop policy if exists "Authenticated users can delete inventory" on public.inventory_items;
drop policy if exists "Authenticated users can read inventory state" on public.inventory_state;
drop policy if exists "Authenticated users can update inventory state" on public.inventory_state;

create policy "Authenticated users can read inventory"
  on public.inventory_items for select to authenticated using (true);
create policy "Authenticated users can add inventory"
  on public.inventory_items for insert to authenticated with check (true);
create policy "Authenticated users can update inventory"
  on public.inventory_items for update to authenticated using (true) with check (true);
create policy "Authenticated users can delete inventory"
  on public.inventory_items for delete to authenticated using (true);
create policy "Authenticated users can read inventory state"
  on public.inventory_state for select to authenticated using (true);
create policy "Authenticated users can update inventory state"
  on public.inventory_state for all to authenticated using (true) with check (true);

-- Enable live updates on phones and computers using the same account.
do $$
begin
  if not exists (
    select 1 from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'inventory_items'
  ) then
    alter publication supabase_realtime add table public.inventory_items;
  end if;
end $$;
