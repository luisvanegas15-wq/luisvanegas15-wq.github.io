-- Permite que SOLO tus correos aprueben, oculten y borren reseñas desde la página de administración.
-- Pega todo en Supabase → SQL Editor → Run. Se puede correr más de una vez.

drop policy if exists "admin ver todas" on public.resenas;
create policy "admin ver todas" on public.resenas for select to authenticated
  using ((auth.jwt() ->> 'email') in ('luisvanegas15@gmail.com', 'lvstudio.apps@gmail.com'));

drop policy if exists "admin aprobar" on public.resenas;
create policy "admin aprobar" on public.resenas for update to authenticated
  using ((auth.jwt() ->> 'email') in ('luisvanegas15@gmail.com', 'lvstudio.apps@gmail.com'))
  with check ((auth.jwt() ->> 'email') in ('luisvanegas15@gmail.com', 'lvstudio.apps@gmail.com'));

drop policy if exists "admin borrar" on public.resenas;
create policy "admin borrar" on public.resenas for delete to authenticated
  using ((auth.jwt() ->> 'email') in ('luisvanegas15@gmail.com', 'lvstudio.apps@gmail.com'));

grant select, delete on public.resenas to authenticated;
grant update (aprobada) on public.resenas to authenticated;
