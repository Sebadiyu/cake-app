-- ============================================================
-- Claudia Celaibe — Tabla de GASTOS E INGRESOS (movimientos)
-- Pegá y ejecutá en Supabase → SQL Editor → New query → Run
-- ============================================================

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
create policy "acceso_app_movimientos" on public.movimientos
  for all to anon using (true) with check (true);
