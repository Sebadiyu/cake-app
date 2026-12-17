-- ============================================================
-- Calculadora — categoría de insumos (para filtrar)
-- Categorías: Masas · Rellenos · Cobertura/Decoración
-- Correr UNA vez en el SQL Editor de Supabase.
-- ============================================================
alter table public.insumos add column if not exists categoria text;
