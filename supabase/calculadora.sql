-- ============================================================
-- Claudia Celaibe — Tablas de la CALCULADORA (insumos + recetas)
-- Pegá y ejecutá en Supabase → SQL Editor → New query → Run
-- ============================================================

-- INSUMOS (catálogo de ingredientes)
create table if not exists public.insumos (
  id                bigint generated always as identity primary key,
  created_at        timestamptz not null default now(),
  nombre            text not null,
  unidad            text not null default 'g',   -- g | kg | ml | l | unidad
  precio_paquete    numeric(12,2) not null default 0,
  cantidad_paquete  numeric(12,3) not null default 1,
  categoria         text
);
alter table public.insumos enable row level security;
drop policy if exists "acceso_app_insumos" on public.insumos;
create policy "acceso_app_insumos" on public.insumos
  for all to anon using (true) with check (true);

-- RECETAS (tortas). ingredientes = JSON: [{ "insumo_id": 1, "cantidad": 500 }, ...]
create table if not exists public.recetas (
  id                bigint generated always as identity primary key,
  created_at        timestamptz not null default now(),
  nombre            text not null,
  porciones         text default '',
  mano_obra_pct     numeric(6,2) not null default 50,
  extras            numeric(12,2) not null default 0,
  decoracion        numeric(12,2) not null default 0,
  margen_pct        numeric(6,2) not null default 100,
  ingredientes      jsonb not null default '[]'::jsonb,
  notas             text
);
alter table public.recetas enable row level security;
drop policy if exists "acceso_app_recetas" on public.recetas;
create policy "acceso_app_recetas" on public.recetas
  for all to anon using (true) with check (true);
