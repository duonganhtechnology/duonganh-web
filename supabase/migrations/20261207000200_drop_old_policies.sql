-- Xóa các policy cũ tạo trên dashboard: "Enable insert for authenticated users only" cho phép
-- BẤT KỲ tài khoản nào thêm dữ liệu (policy cộng dồn, nên nó vô hiệu hóa giới hạn is_admin()).
-- Policy đọc cũ trùng với "public read ..." nên xóa luôn cho gọn.
drop policy if exists "Enable insert for authenticated users only" on public.products;
drop policy if exists "Enable insert for authenticated users only" on public.posts;
drop policy if exists "Enable read access for all users" on public.products;
drop policy if exists "Enable read access for all users" on public.posts;
