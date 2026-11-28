-- Execute only in the dedicated Parlons Français Supabase project.
-- Daily per-user quota. UTC day. Service role only, no client access.
create table if not exists public.tutor_daily_usage (
 user_id uuid not null,
 usage_day date not null,
 turns integer not null check (turns between 1 and 30),
 primary key(user_id,usage_day)
);
alter table public.tutor_daily_usage enable row level security;
revoke all on public.tutor_daily_usage from public, anon, authenticated;
grant select,insert,update on public.tutor_daily_usage to service_role;
create or replace function public.reserve_tutor_turn(p_user uuid)
returns boolean language plpgsql security invoker set search_path = ''
as $$
declare reserved integer;
begin
 insert into public.tutor_daily_usage(user_id,usage_day,turns)
 values (p_user,(now() at time zone 'UTC')::date,1)
 on conflict (user_id,usage_day) do update
 set turns = public.tutor_daily_usage.turns+1
 where public.tutor_daily_usage.turns<30
 returning turns into reserved;
 return reserved is not null;
end;
$$;
revoke all on function public.reserve_tutor_turn(uuid) from public,anon,authenticated;
grant execute on function public.reserve_tutor_turn(uuid) to service_role;
