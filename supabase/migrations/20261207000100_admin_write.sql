-- Chỉ tài khoản có email nằm trong bảng public.admins mới được thêm/sửa/xóa máy móc và bài viết.
-- Danh sách email KHÔNG nằm trong file này (repo công khai): thêm trực tiếp trong Supabase SQL Editor:
--   insert into public.admins (email) values ('email@cua-anh.com');
create table if not exists public.admins (
  email text primary key
);
alter table public.admins enable row level security;  -- không có policy: khách không đọc được danh sách

create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.admins
    where lower(email) = lower(coalesce(auth.jwt() ->> 'email', ''))
  );
$$;

revoke all on function public.is_admin() from public;
grant execute on function public.is_admin() to authenticated;

create policy "admin insert products" on public.products for insert to authenticated with check (public.is_admin());
create policy "admin update products" on public.products for update to authenticated using (public.is_admin()) with check (public.is_admin());
create policy "admin delete products" on public.products for delete to authenticated using (public.is_admin());

create policy "admin insert posts" on public.posts for insert to authenticated with check (public.is_admin());
create policy "admin update posts" on public.posts for update to authenticated using (public.is_admin()) with check (public.is_admin());
create policy "admin delete posts" on public.posts for delete to authenticated using (public.is_admin());
