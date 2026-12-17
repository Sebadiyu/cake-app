-- ============================================================
-- Claudia Celaibe — SETUP COMPLETO (todas las tablas + fotos)
-- Pegá TODO en Supabase → SQL Editor → New query → Run.
-- Es idempotente: podés correrlo aunque algunas tablas ya existan.
-- ============================================================

-- ---------- PEDIDOS ----------
create table if not exists public.pedidos (
  id              bigint generated always as identity primary key,
  created_at      timestamptz not null default now(),
  cliente         text not null,
  telefono        text,
  descripcion     text,
  fecha_entrega   date,
  total           numeric(12,2),
  sena            numeric(12,2),
  estado_pago     text default 'pendiente',
  estado_entrega  text default 'pendiente',
  notas           text
);
alter table public.pedidos enable row level security;
drop policy if exists "acceso_app_pedidos" on public.pedidos;
create policy "acceso_app_pedidos" on public.pedidos for all to anon using (true) with check (true);

-- ---------- CALCULADORA: INSUMOS ----------
create table if not exists public.insumos (
  id                bigint generated always as identity primary key,
  created_at        timestamptz not null default now(),
  nombre            text not null,
  unidad            text not null default 'g',
  precio_paquete    numeric(12,2) not null default 0,
  cantidad_paquete  numeric(12,3) not null default 1,
  categoria         text
);
alter table public.insumos enable row level security;
drop policy if exists "acceso_app_insumos" on public.insumos;
create policy "acceso_app_insumos" on public.insumos for all to anon using (true) with check (true);

-- ---------- CALCULADORA: RECETAS ----------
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
create policy "acceso_app_recetas" on public.recetas for all to anon using (true) with check (true);

-- ---------- GASTOS E INGRESOS: MOVIMIENTOS ----------
create table if not exists public.movimientos (
  id           bigint generated always as identity primary key,
  created_at   timestamptz not null default now(),
  fecha        date not null default current_date,
  tipo         text not null default 'gasto',   -- ingreso | gasto
  categoria    text,
  descripcion  text not null,
  monto        numeric(12,2) not null default 0,
  notas        text
);
alter table public.movimientos enable row level security;
drop policy if exists "acceso_app_movimientos" on public.movimientos;
create policy "acceso_app_movimientos" on public.movimientos for all to anon using (true) with check (true);

-- ---------- VITRINA (galería pública) ----------
create table if not exists public.vitrina (
  id           bigint generated always as identity primary key,
  created_at   timestamptz not null default now(),
  nombre       text not null,
  descripcion  text,
  precio       numeric(12,2),
  imagen_url   text,
  imagen_path  text,
  orden        integer not null default 0,
  destacada    boolean not null default false,
  visible      boolean not null default true
);
alter table public.vitrina enable row level security;
drop policy if exists "acceso_app_vitrina" on public.vitrina;
create policy "acceso_app_vitrina" on public.vitrina for all to anon using (true) with check (true);

-- ---------- STORAGE: bucket de fotos de la vitrina ----------
insert into storage.buckets (id, name, public)
values ('vitrina', 'vitrina', true)
on conflict (id) do nothing;

drop policy if exists "vitrina_read"   on storage.objects;
drop policy if exists "vitrina_insert" on storage.objects;
drop policy if exists "vitrina_update" on storage.objects;
drop policy if exists "vitrina_delete" on storage.objects;

create policy "vitrina_read"   on storage.objects for select using (bucket_id = 'vitrina');
create policy "vitrina_insert" on storage.objects for insert to anon with check (bucket_id = 'vitrina');
create policy "vitrina_update" on storage.objects for update to anon using (bucket_id = 'vitrina') with check (bucket_id = 'vitrina');
create policy "vitrina_delete" on storage.objects for delete to anon using (bucket_id = 'vitrina');
