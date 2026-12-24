-- La puntuación de la comunidad ya no acaba en 100 (24 dic 2026).
-- Pégalo entero en Supabase, SQL Editor, y dale a Run. Se puede repetir sin miedo.
-- Quita el tope de 100 de puntos, fuerza y constancia; siguen sin poder ser negativos.

alter table public.comunidad drop constraint if exists comunidad_puntos_check;
alter table public.comunidad drop constraint if exists comunidad_fuerza_check;
alter table public.comunidad drop constraint if exists comunidad_constancia_check;

alter table public.comunidad add constraint comunidad_puntos_check     check (puntos >= 0);
alter table public.comunidad add constraint comunidad_fuerza_check     check (fuerza >= 0);
alter table public.comunidad add constraint comunidad_constancia_check check (constancia >= 0);
