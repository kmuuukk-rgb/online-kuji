-- Supabase SQL Editorで一度だけ実行してください。
create table if not exists public.lottery_state (
  id integer primary key check (id = 1),
  remaining_total integer not null check (remaining_total >= 0),
  remaining_wins integer not null check (remaining_wins >= 0 and remaining_wins <= remaining_total)
);

insert into public.lottery_state (id, remaining_total, remaining_wins)
values (1, 1100, 39)
on conflict (id) do nothing;

alter table public.lottery_state enable row level security;
drop policy if exists "Public can read lottery counts" on public.lottery_state;
create policy "Public can read lottery counts"
on public.lottery_state for select to anon using (true);

create or replace function public.draw_kuji()
returns table(is_win boolean, remaining_total integer, remaining_wins integer)
language plpgsql
security definer
set search_path = public
as $$
declare
  t integer;
  w integer;
  won boolean;
begin
  select s.remaining_total, s.remaining_wins
    into t, w
    from public.lottery_state s
    where s.id = 1
    for update;

  if not found or t <= 0 then
    raise exception 'SOLD_OUT';
  end if;

  won := (w > 0 and random() < (w::numeric / t::numeric));

  update public.lottery_state
    set remaining_total = t - 1,
        remaining_wins = w - case when won then 1 else 0 end
    where id = 1;

  return query select won, t - 1, w - case when won then 1 else 0 end;
end;
$$;

revoke all on function public.draw_kuji() from public;
grant execute on function public.draw_kuji() to anon, authenticated;
grant select on public.lottery_state to anon, authenticated;
