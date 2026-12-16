-- Comunidad del Cuaderno de Fuerza (16 dic 2026)
-- Pégalo entero en Supabase, SQL Editor, y dale a Run. Se puede repetir sin miedo.
--
-- Cómo funciona:
-- - Todo usuario aprobado sale en la clasificación con su puntuación.
-- - Quien no comparte sale como «Anónimo»: solo se ve su puntuación.
-- - Quien comparte sale con su alias, su desglose (fuerza y constancia) y sus
--   logros, que se publican en el muro en el momento en que los consigue.
-- - Si alguien deja de compartir, desaparece su nombre y sus logros del muro.
-- Nadie lee las tablas directamente: la app usa dos funciones, ranking() y muro(),
-- que ya devuelven solo lo que se puede ver.

create table if not exists public.comunidad (
  user_id     uuid primary key references auth.users(id) on delete cascade,
  alias       text check (alias is null or char_length(alias) between 2 and 24),
  publico     boolean not null default false,
  puntos      int not null default 0 check (puntos between 0 and 100),
  fuerza      int not null default 0 check (fuerza between 0 and 100),
  constancia  int not null default 0 check (constancia between 0 and 100),
  actualizado timestamptz not null default now()
);
alter table public.comunidad enable row level security;

drop policy if exists "comunidad: lo propio" on public.comunidad;
create policy "comunidad: lo propio" on public.comunidad
  for all using (auth.uid() = user_id and public.esta_aprobado())
  with check (auth.uid() = user_id and public.esta_aprobado());

create table if not exists public.comunidad_logros (
  id      bigserial primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  logro   text not null check (char_length(logro) <= 20),
  fecha   timestamptz not null default now(),
  unique (user_id, logro)
);
alter table public.comunidad_logros enable row level security;

-- Solo se puede publicar un logro propio y solo si compartes con la comunidad.
drop policy if exists "logros: publicar lo propio" on public.comunidad_logros;
create policy "logros: publicar lo propio" on public.comunidad_logros
  for insert with check (
    auth.uid() = user_id and public.esta_aprobado() and
    exists (select 1 from public.comunidad c where c.user_id = auth.uid() and c.publico)
  );
drop policy if exists "logros: borrar lo propio" on public.comunidad_logros;
create policy "logros: borrar lo propio" on public.comunidad_logros
  for delete using (auth.uid() = user_id);

-- Clasificación. Los anónimos salen sin nombre y sin desglose.
create or replace function public.ranking()
returns table (pos int, alias text, puntos int, fuerza int, constancia int, publico boolean, yo boolean)
language sql stable security definer set search_path = public as $$
  select (rank() over (order by c.puntos desc))::int,
         case when c.publico then c.alias end,
         c.puntos,
         case when c.publico or c.user_id = auth.uid() then c.fuerza end,
         case when c.publico or c.user_id = auth.uid() then c.constancia end,
         c.publico,
         c.user_id = auth.uid()
  from public.comunidad c
  join public.acceso a on a.user_id = c.user_id and a.estado = 'aprobado'
  where public.esta_aprobado()
  order by c.puntos desc
  limit 300;
$$;

-- Muro de logros: los últimos 40 de quienes comparten.
create or replace function public.muro()
returns table (alias text, logro text, fecha timestamptz, yo boolean)
language sql stable security definer set search_path = public as $$
  select c.alias, l.logro, l.fecha, l.user_id = auth.uid()
  from public.comunidad_logros l
  join public.comunidad c on c.user_id = l.user_id and c.publico
  join public.acceso a on a.user_id = l.user_id and a.estado = 'aprobado'
  where public.esta_aprobado()
  order by l.fecha desc
  limit 40;
$$;

revoke all on function public.ranking() from public, anon;
revoke all on function public.muro() from public, anon;
grant execute on function public.ranking() to authenticated;
grant execute on function public.muro() to authenticated;
