create table if not exists public.admin_users (
  user_id uuid primary key references auth.users (id) on delete cascade,
  created_at timestamptz not null default now()
);

create table if not exists public.products (
  id text primary key,
  name_en text not null,
  name_pt text not null,
  category text not null check (category in ('cases', 'chargers', 'cables', 'screen-protectors', 'earbuds', 'power-banks')),
  model_number text not null,
  compatible_models text[] not null default '{}',
  image_url text,
  regular_price numeric(10, 2) check (regular_price is null or regular_price >= 0),
  sale_price numeric(10, 2) check (sale_price is null or sale_price >= 0),
  sort_order integer not null default 0,
  active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint sale_price_requires_regular_price
    check (sale_price is null or (regular_price is not null and sale_price <= regular_price))
);

create or replace function public.set_product_updated_at()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists products_updated_at on public.products;
create trigger products_updated_at
before update on public.products
for each row execute function public.set_product_updated_at();

alter table public.admin_users enable row level security;
alter table public.products enable row level security;

revoke all on table public.admin_users, public.products from public, anon, authenticated;
grant select on public.admin_users to authenticated;
grant select on public.products to anon, authenticated;
grant insert, update, delete on public.products to authenticated;

drop policy if exists "Admins can view their own membership" on public.admin_users;
create policy "Admins can view their own membership"
on public.admin_users for select to authenticated
using (user_id = (select auth.uid()));

drop policy if exists "Anyone can read active products" on public.products;
create policy "Anyone can read active products"
on public.products for select to anon, authenticated
using (active);

drop policy if exists "Admins can read all products" on public.products;
create policy "Admins can read all products"
on public.products for select to authenticated
using (exists (
  select 1 from public.admin_users where user_id = (select auth.uid())
));

drop policy if exists "Admins can add products" on public.products;
create policy "Admins can add products"
on public.products for insert to authenticated
with check (exists (
  select 1 from public.admin_users where user_id = (select auth.uid())
));

drop policy if exists "Admins can edit products" on public.products;
create policy "Admins can edit products"
on public.products for update to authenticated
using (exists (
  select 1 from public.admin_users where user_id = (select auth.uid())
))
with check (exists (
  select 1 from public.admin_users where user_id = (select auth.uid())
));

drop policy if exists "Admins can remove products" on public.products;
create policy "Admins can remove products"
on public.products for delete to authenticated
using (exists (
  select 1 from public.admin_users where user_id = (select auth.uid())
));

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'product-images',
  'product-images',
  true,
  5242880,
  array['image/jpeg', 'image/png', 'image/webp']
)
on conflict (id) do update
set public = excluded.public,
    file_size_limit = excluded.file_size_limit,
    allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "Anyone can view product photos" on storage.objects;
create policy "Anyone can view product photos"
on storage.objects for select to anon, authenticated
using (bucket_id = 'product-images');

drop policy if exists "Admins can upload product photos" on storage.objects;
create policy "Admins can upload product photos"
on storage.objects for insert to authenticated
with check (
  bucket_id = 'product-images'
  and exists (select 1 from public.admin_users where user_id = (select auth.uid()))
);

drop policy if exists "Admins can update product photos" on storage.objects;
create policy "Admins can update product photos"
on storage.objects for update to authenticated
using (
  bucket_id = 'product-images'
  and exists (select 1 from public.admin_users where user_id = (select auth.uid()))
)
with check (
  bucket_id = 'product-images'
  and exists (select 1 from public.admin_users where user_id = (select auth.uid()))
);

drop policy if exists "Admins can delete product photos" on storage.objects;
create policy "Admins can delete product photos"
on storage.objects for delete to authenticated
using (
  bucket_id = 'product-images'
  and exists (select 1 from public.admin_users where user_id = (select auth.uid()))
);

insert into public.products (
  id, name_en, name_pt, category, model_number, compatible_models, sort_order
)
values
  ('wireless-rxwc02', 'Rixus RXWC02 Magnetic Wireless Charger', 'Carregador sem fios magnético Rixus RXWC02', 'chargers', 'RXWC02', '{}', 1),
  ('car-charger-rxcc01', 'Rixus RXCC01 Car Charger With Retractable Cable 60W', 'Carregador de carro Rixus RXCC01 com cabo retrátil 60 W', 'chargers', 'RXCC01', '{}', 2),
  ('power-bank-rxpj01', 'Rixus RXPJ01 PowerSnap', 'Rixus RXPJ01 PowerSnap', 'power-banks', 'RXPJ01', '{}', 3),
  ('case-90000812889', 'Rixus Aero Neon Shield Case with MagSafe · Black', 'Capa Rixus Aero Neon Shield compatível com MagSafe · Preta', 'cases', '90000812889', array['iPhone 16 Pro'], 4),
  ('screen-90000812833', 'Rixus Clear HD Tempered Glass With Fit Box', 'Película de vidro temperado Rixus Clear HD com caixa de aplicação', 'screen-protectors', '90000812833', array['iPhone 16 Pro'], 5),
  ('cable-us70001m', 'USB-C To USB-C Woven Cable 100cm 60W', 'Cabo entrançado USB-C para USB-C 100 cm 60 W', 'cables', 'US70001M', '{}', 6),
  ('case-90000812886', 'Rixus Aero Ribbed Shield Case with MagSafe · Burgundy', 'Capa Rixus Aero Ribbed Shield compatível com MagSafe · Bordô', 'cases', '90000812886', array['iPhone 16 Pro'], 7),
  ('earbuds-rxbh63c', 'Rixus RXBH63C Wireless Earbuds Touch Case Pro Beige', 'Auriculares sem fios Rixus RXBH63C Touch Case Pro bege', 'earbuds', 'RXBH63C', '{}', 8)
on conflict (id) do nothing;
