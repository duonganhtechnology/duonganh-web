-- Bật bảo vệ RLS: trước đây mọi bảng đều tắt RLS, ai có anon key (công khai trong index.html)
-- đều đọc/ghi/xóa được. Sau lệnh này: ai cũng XEM được máy móc và bài viết, chưa ai GHI được.
-- Quyền ghi cho tài khoản quản trị sẽ thêm ở migration sau.
alter table public.products enable row level security;
alter table public.posts enable row level security;
alter table public.vehicles enable row level security;
alter table public.technicians enable row level security;
alter table public.suppliers enable row level security;

create policy "public read products" on public.products for select to anon, authenticated using (true);
create policy "public read posts" on public.posts for select to anon, authenticated using (true);
