create table profiles(id uuid primary key references auth.users on delete cascade,
  name text, class int, role text default 'student', approved boolean default false);
create table tests(id bigint generated always as identity primary key, title text not null,
  subject text, class int, is_public boolean default false, published boolean default true,
  questions jsonb not null);
create table attempts(id bigint generated always as identity primary key,
  test_id bigint references tests on delete cascade, user_id uuid references profiles on delete set null,
  name text, score int, total int, created_at timestamptz default now());

create function new_user() returns trigger language plpgsql security definer set search_path=public as $$
begin insert into profiles(id,name,class) values(new.id,new.raw_user_meta_data->>'name',
  (new.raw_user_meta_data->>'class')::int); return new; end $$;
create trigger on_signup after insert on auth.users for each row execute function new_user();

create function is_admin() returns boolean language sql security definer set search_path=public as
$$ select exists(select 1 from profiles where id=auth.uid() and role='admin') $$;

alter table profiles enable row level security;
alter table tests enable row level security;
alter table attempts enable row level security;
create policy a on profiles for all using(is_admin()) with check(is_admin());
create policy own on profiles for select using(id=auth.uid());
create policy a on tests for all using(is_admin()) with check(is_admin());
create policy a on attempts for all using(is_admin()) with check(is_admin());
create policy own on attempts for select using(user_id=auth.uid());

create function can_take(t tests) returns boolean language sql security definer set search_path=public as
$$ select t.published and (t.is_public or exists(select 1 from profiles p
   where p.id=auth.uid() and p.approved and p.class=t.class)) $$;

create function list_tests() returns table(id bigint,title text,subject text,class int,is_public boolean)
language sql security definer set search_path=public as
$$ select t.id,t.title,t.subject,t.class,t.is_public from tests t where can_take(t) order by t.id desc $$;

-- questions are sent without the answers
create function get_test(tid bigint) returns jsonb language sql security definer set search_path=public as
$$ select jsonb_build_object('title',t.title,'questions',
   (select jsonb_agg(q - 'a' order by n) from jsonb_array_elements(t.questions) with ordinality x(q,n)))
   from tests t where t.id=tid and can_take(t) $$;

create function submit_test(tid bigint, ans jsonb, guest text default null) returns jsonb
language plpgsql security definer set search_path=public as $$
declare t tests; s int; n int; who text;
begin
  select * into t from tests where id=tid;
  if t.id is null or not can_take(t) then raise exception 'This test is not available'; end if;
  if not t.is_public and exists(select 1 from attempts where test_id=tid and user_id=auth.uid())
    then raise exception 'You have already submitted this assignment'; end if;
  select count(*) filter (where ans->>(i::int-1) = q->>'a'), count(*) into s,n
    from jsonb_array_elements(t.questions) with ordinality x(q,i);
  who := coalesce((select name from profiles where id=auth.uid()), left(guest,60), 'Visitor');
  insert into attempts(test_id,user_id,name,score,total) values(tid,auth.uid(),who,s,n);
  return jsonb_build_object('name',who,'score',s,'total',n,'title',t.title);
end $$;
