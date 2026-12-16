-- ============================================================
-- Claudia Celaibe — Tabla de PEDIDOS
-- Pegá y ejecutá esto en Supabase → SQL Editor → New query → Run
-- ============================================================

create table if not exists public.pedidos (
  id              bigint generated always as identity primary key,
  created_at      timestamptz not null default now(),
  cliente         text not null,
  telefono        text,
  descripcion     text,                 -- torta, sabor, relleno, tema
  fecha_entrega   date,                 -- formato AAAA-MM-DD
  total           numeric(12,2) default 0,
  sena            numeric(12,2) default 0,
  estado_pago     text not null default 'pendiente',   -- pendiente | senado | pagado
  estado_entrega  text not null default 'pendiente',   -- pendiente | en_proceso | listo | entregado
  notas           text
);

-- Seguridad a nivel de fila
alter table public.pedidos enable row level security;

-- Acceso para la app (clave publishable = rol anon).
-- Es una herramienta interna de uso propio; si más adelante querés
-- protegerla con login, reemplazamos esta política.
drop policy if exists "acceso_app_pedidos" on public.pedidos;
create policy "acceso_app_pedidos" on public.pedidos
  for all
  to anon
  using (true)
  with check (true);
