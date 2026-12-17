-- ============================================================
-- Calculadora — "porciones" pasa de ENTERO a TEXTO libre
-- Permite escribir "10 porciones", "molde 24 cm", "1,5 kg", etc.
-- Correr UNA vez en el SQL Editor de Supabase.
-- ============================================================
alter table public.recetas alter column porciones drop default;
alter table public.recetas alter column porciones type text using porciones::text;
alter table public.recetas alter column porciones drop not null;
alter table public.recetas alter column porciones set default '';
