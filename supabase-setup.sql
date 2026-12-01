create table if not exists public.brand_flavours (
  brand text primary key check (brand in ('Hayati', 'PIXL', 'Higo', 'IVG', 'Elf Bar', 'Crystal')),
  flavours text[] not null default '{}',
  updated_at timestamptz not null default now()
);

alter table public.brand_flavours enable row level security;
grant select on public.brand_flavours to anon, authenticated;
grant insert, update on public.brand_flavours to authenticated;

drop policy if exists "Anyone can read brand flavours" on public.brand_flavours;
create policy "Anyone can read brand flavours"
  on public.brand_flavours for select
  to anon, authenticated
  using (true);

drop policy if exists "AVA admin can insert brand flavours" on public.brand_flavours;
create policy "AVA admin can insert brand flavours"
  on public.brand_flavours for insert
  to authenticated
  with check (lower(auth.jwt() ->> 'email') = lower('arkarkdup6@gmail.com'));

drop policy if exists "AVA admin can update brand flavours" on public.brand_flavours;
create policy "AVA admin can update brand flavours"
  on public.brand_flavours for update
  to authenticated
  using (lower(auth.jwt() ->> 'email') = lower('arkarkdup6@gmail.com'))
  with check (lower(auth.jwt() ->> 'email') = lower('arkarkdup6@gmail.com'));

insert into public.brand_flavours (brand, flavours) values
  ('Hayati', array['Blue Razz Cherry', 'Blue Razz Lemonade', 'Blueberry Raspberry', 'Blueberry Sour Raspberry', 'Cherry Ice', 'Double Apple', 'Grape Berry', 'Grape Mint', 'Lemon & Lime', 'Mr Blue', 'Peach Ice', 'Pink Lemonade', 'Strawberry Ice', 'Strawberry Kiwi', 'Summer Dream', 'Tropical Punch', 'Watermelon Ice']),
  ('PIXL', array['Blue Razz Cherry', 'Blue Razz Lemonade', 'Blueberry Sour Raspberry', 'Cherry Ice', 'Fizzy Cherry', 'Grape Ice', 'Lemon Lime', 'Mr Blue', 'Peach Ice', 'Pink Lemonade', 'Strawberry Kiwi', 'Triple Mango', 'Watermelon Ice']),
  ('Higo', array['Blue Razz Lemonade', 'Blueberry Raspberry', 'Cherry Ice', 'Cola Ice', 'Grape Ice', 'Lemon Lime', 'Mango Ice', 'Mixed Berries', 'Peach Ice', 'Strawberry Kiwi', 'Watermelon Ice']),
  ('IVG', array['Blue Raspberry Ice', 'Blue Sour Raspberry', 'Blueberry Cherry Cranberry', 'Cola Ice', 'Fruit Twist', 'Lemon Lime', 'Mango Ice', 'Mr Blue', 'Pineapple Ice', 'Rainbow', 'Spearmint', 'Strawberry Banana', 'Tropical Fruits', 'Watermelon Ice']),
  ('Elf Bar', array['Apple Peach', 'Banana Ice', 'Blue Razz Lemonade', 'Blueberry', 'Blueberry Sour Raspberry', 'Cotton Candy Ice', 'Grape', 'Kiwi Passionfruit Guava', 'Pineapple Mango Orange', 'Pink Lemonade', 'Strawberry Ice', 'Watermelon']),
  ('Crystal', array['Blue Razz Lemonade', 'Blueberry Pomegranate', 'Cherry Ice', 'Cotton Candy Ice', 'Grape Ice', 'Gummy Bear', 'Kiwi Passionfruit Guava', 'Lemon Lime', 'Menthol', 'Peach Ice', 'Pink Lemonade', 'Strawberry Burst', 'Triple Mango', 'Watermelon Ice'])
on conflict (brand) do nothing;

alter table public.brand_flavours
  drop constraint if exists brand_flavours_brand_check;

create table if not exists public.site_products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  brand text,
  category text not null,
  description text not null default '',
  price_label text not null default 'Ask in store',
  image_url text,
  image_path text,
  sort_order integer not null default 0,
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint site_products_name_category_key unique (name, category)
);

create index if not exists site_products_public_order_idx
  on public.site_products (is_active, sort_order, name);

alter table public.site_products enable row level security;
grant select on public.site_products to anon, authenticated;
grant insert, update, delete on public.site_products to authenticated;

drop policy if exists "Anyone can read site products" on public.site_products;
create policy "Anyone can read site products"
  on public.site_products for select
  to anon, authenticated
  using (true);

drop policy if exists "AVA admin can manage site products" on public.site_products;
create policy "AVA admin can manage site products"
  on public.site_products for all
  to authenticated
  using (lower(auth.jwt() ->> 'email') = lower('arkarkdup6@gmail.com'))
  with check (lower(auth.jwt() ->> 'email') = lower('arkarkdup6@gmail.com'));

create table if not exists public.site_content (
  id text primary key check (id = 'storefront'),
  topbar_message text not null default 'A welcoming local shop for adults',
  hero_eyebrow text not null default 'AVA · MORNINGSIDE, EDINBURGH',
  hero_title text not null default E'Your favourites.\nAll in one place.',
  hero_description text not null default 'Explore a considered range of vape products, e-liquids and nicotine pouches from the brands you know.',
  hero_button_label text not null default 'Explore the range',
  shop_heading text not null default 'Find your AVA',
  shop_description text not null default 'Browse by product type or discover your favourite brand.',
  category_filter_label text not null default 'Shop by category',
  brand_filter_label text not null default 'Shop by brand',
  local_perk text not null default 'Local Edinburgh shop',
  service_perk text not null default 'Friendly in-store help',
  legal_notice text not null default 'Vaping and nicotine products are for adults aged 18 and over only. Product range and availability may change; please ask in store for current details. Products are subject to current UK regulations. Use nicotine products responsibly and in accordance with local laws.',
  location_eyebrow text not null default 'COME SAY HELLO',
  location_title text not null default 'Visit AVA Vape',
  shop_address text not null default E'406 Morningside Road\nEdinburgh EH10 5HY\nUnited Kingdom',
  map_query text not null default '406 Morningside Road, Edinburgh EH10 5HY',
  directions_label text not null default 'Get directions',
  contact_phone text not null default '',
  contact_email text not null default '',
  footer_note text not null default '406 Morningside Road, Edinburgh EH10 5HY',
  hero_image_url text not null default 'image/hayati6k.webp',
  hero_image_path text,
  hero_image_urls jsonb not null default '[]'::jsonb,
  hero_image_paths jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.site_content
  add column if not exists category_filter_label text not null default 'Shop by category',
  add column if not exists brand_filter_label text not null default 'Shop by brand',
  add column if not exists hero_image_urls jsonb not null default '[]'::jsonb,
  add column if not exists hero_image_paths jsonb not null default '[]'::jsonb;

alter table public.site_content enable row level security;
grant select on public.site_content to anon, authenticated;
grant insert, update on public.site_content to authenticated;

drop policy if exists "Anyone can read site content" on public.site_content;
create policy "Anyone can read site content"
  on public.site_content for select
  to anon, authenticated
  using (true);

drop policy if exists "AVA admin can manage site content" on public.site_content;
create policy "AVA admin can manage site content"
  on public.site_content for all
  to authenticated
  using (lower(auth.jwt() ->> 'email') = lower('arkarkdup6@gmail.com'))
  with check (lower(auth.jwt() ->> 'email') = lower('arkarkdup6@gmail.com'));

insert into public.site_content (id)
values ('storefront')
on conflict (id) do nothing;

insert into public.site_products
  (name, brand, category, description, price_label, image_url, sort_order)
values
  ('Hayati', 'Hayati', 'Vape brands', 'Ask in store about current products and availability.', 'Ask in store', 'image/hayati.jpg', 10),
  ('PIXL', 'PIXL', 'Vape brands', 'Ask in store about current products and availability.', 'Ask in store', 'image/pixl.jpg', 20),
  ('Higo', 'Higo', 'Vape brands', 'Ask in store about current products and availability.', 'Ask in store', 'image/higo.jpg', 30),
  ('IVG', 'IVG', 'Vape brands', 'Ask in store about current products and availability.', 'Ask in store', 'image/ivg.jpg', 40),
  ('Elf Bar', 'Elf Bar', 'Vape brands', 'Ask in store about current products and availability.', 'Ask in store', null, 50),
  ('Crystal', 'Crystal', 'Vape brands', 'Ask in store about current products and availability.', 'Ask in store', null, 60),
  ('E-liquids', null, 'E-liquids', 'Explore available flavours and strengths in store.', 'Ask in store', null, 70),
  ('Nicotine pouches', null, 'Nicotine pouches', 'Ask in store about available options.', 'Ask in store', null, 80)
on conflict (name, category) do nothing;

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('product-images', 'product-images', true, 5242880, array['image/jpeg', 'image/png', 'image/webp'])
on conflict (id) do update
set public = excluded.public,
    file_size_limit = excluded.file_size_limit,
    allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "Anyone can read AVA product images" on storage.objects;
create policy "Anyone can read AVA product images"
  on storage.objects for select
  to public
  using (bucket_id = 'product-images');

drop policy if exists "AVA admin can upload product images" on storage.objects;
create policy "AVA admin can upload product images"
  on storage.objects for insert
  to authenticated
  with check (
    bucket_id = 'product-images'
    and lower(auth.jwt() ->> 'email') = lower('arkarkdup6@gmail.com')
  );

drop policy if exists "AVA admin can update product images" on storage.objects;
create policy "AVA admin can update product images"
  on storage.objects for update
  to authenticated
  using (
    bucket_id = 'product-images'
    and lower(auth.jwt() ->> 'email') = lower('arkarkdup6@gmail.com')
  )
  with check (
    bucket_id = 'product-images'
    and lower(auth.jwt() ->> 'email') = lower('arkarkdup6@gmail.com')
  );

drop policy if exists "AVA admin can delete product images" on storage.objects;
create policy "AVA admin can delete product images"
  on storage.objects for delete
  to authenticated
  using (
    bucket_id = 'product-images'
    and lower(auth.jwt() ->> 'email') = lower('arkarkdup6@gmail.com')
  );
