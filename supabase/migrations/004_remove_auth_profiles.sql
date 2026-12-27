-- Remove the profile table and trigger that only existed for Supabase Auth.
drop trigger if exists on_auth_user_created on auth.users;
drop function if exists public.handle_new_user();
drop table if exists public.profiles;
