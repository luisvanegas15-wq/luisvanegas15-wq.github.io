-- Reseñas de la web de LV Studio (proyecto Supabase Academia-LV)
-- Pega todo en Supabase → SQL Editor → Run. Se puede correr más de una vez.

create table if not exists public.resenas (
  id bigint generated always as identity primary key,
  creado timestamptz not null default now(),
  nombre text not null check (char_length(nombre) between 2 and 60),
  ciudad text check (ciudad is null or char_length(ciudad) <= 40),
  estrellas int not null check (estrellas between 1 and 5),
  comentario text not null check (char_length(comentario) between 10 and 500),
  autoriza boolean not null check (autoriza = true),
  aprobada boolean not null default false
);

alter table public.resenas enable row level security;

-- Cualquiera puede enviar una reseña, pero siempre queda pendiente de aprobación
drop policy if exists "enviar resena" on public.resenas;
create policy "enviar resena" on public.resenas
  for insert to anon with check (aprobada = false);

-- En la web solo se ven las reseñas que tú apruebas
drop policy if exists "ver aprobadas" on public.resenas;
create policy "ver aprobadas" on public.resenas
  for select to anon using (aprobada = true);

revoke all on public.resenas from anon;
grant insert (nombre, ciudad, estrellas, comentario, autoriza) on public.resenas to anon;
grant select (nombre, ciudad, estrellas, comentario, creado) on public.resenas to anon;
