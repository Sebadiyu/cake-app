-- ============================================================
-- Calculadora — agrega "Decoración personalizada" a las recetas
-- Monto fijo que se suma aparte (no escala con las porciones).
-- Correr UNA vez en el SQL Editor de Supabase.
-- ============================================================
alter table public.recetas add column if not exists decoracion numeric(12,2) not null default 0;
