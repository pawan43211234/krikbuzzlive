-- Guest mode: the app no longer uses Supabase Auth.
alter table public.predictions drop constraint if exists predictions_user_id_fkey;
alter table public.chat_messages drop constraint if exists chat_messages_user_id_fkey;
alter table public.predictions add column if not exists display_name text not null default 'Guest';

drop policy if exists "predictions read" on public.predictions;
drop policy if exists "prediction owner insert" on public.predictions;
drop policy if exists "prediction owner update" on public.predictions;
drop policy if exists "predictions public read" on public.predictions;
drop policy if exists "predictions guest insert" on public.predictions;
create policy "predictions public read" on public.predictions for select to anon, authenticated using (true);
create policy "predictions guest insert" on public.predictions for insert to anon with check (user_id is not null and char_length(display_name) between 1 and 50);

drop policy if exists "chat owner insert" on public.chat_messages;
drop policy if exists "chat guest insert" on public.chat_messages;
create policy "chat guest insert" on public.chat_messages for insert to anon with check (user_id is not null and char_length(user_name) between 1 and 50 and char_length(text) between 1 and 500);

grant select, insert on public.predictions to anon;
grant select, insert on public.chat_messages to anon;
grant usage, select on all sequences in schema public to anon;
