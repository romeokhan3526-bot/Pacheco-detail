create table admins(user_id uuid primary key references auth.users on delete cascade);
alter table admins enable row level security;
create function is_admin() returns boolean language sql stable security definer set search_path=public
as $$select exists(select 1 from admins where user_id=auth.uid())$$;
create table content(id text primary key check(id in('draft','published')),data jsonb not null);
create table versions(id bigint generated always as identity primary key,data jsonb not null,created_at timestamptz default now());
create table bookings(id bigint generated always as identity primary key,created_at timestamptz default now(),
 status text not null default 'Pending' check(status in('Pending','Confirmed','Completed','Cancelled')),
 name text not null check(length(name)<=100),phone text not null check(length(phone)<=30),service text not null check(length(service)<=100),
 date date not null,time text not null check(length(time)<=8),address text not null check(length(address)<=200),
 details text check(length(details)<=2000),admin_notes text);
alter table content enable row level security;alter table versions enable row level security;alter table bookings enable row level security;
grant select on content to anon;grant insert on bookings to anon;
grant all on content,versions,bookings to authenticated;
create policy read_live on content for select using(id='published' or is_admin());
create policy admin_content on content for all using(is_admin()) with check(is_admin());
create policy admin_versions on versions for all using(is_admin()) with check(is_admin());
create policy request on bookings for insert with check(status='Pending' and admin_notes is null);
create policy admin_bookings on bookings for all using(is_admin()) with check(is_admin());
create function publish() returns void language plpgsql as $$begin
 if not is_admin() then raise exception 'not allowed';end if;
 insert into content select 'published',data from content where id='draft' on conflict(id) do update set data=excluded.data;
 insert into versions(data) select data from content where id='draft';end$$;
insert into storage.buckets(id,name,public,file_size_limit,allowed_mime_types)
 values('media','media',true,5242880,array['image/jpeg','image/png','image/webp']);
create policy admin_media on storage.objects for all using(bucket_id='media' and is_admin()) with check(bucket_id='media' and is_admin());
